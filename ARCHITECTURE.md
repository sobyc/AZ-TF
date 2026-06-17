# Azure Infrastructure Architecture Overview

## High-Level Architecture Diagram

```
┌──────────────────────────────────────────────────────────────────────────┐
│                         Internet / End Users                             │
└──────────────────────────────────────────┬───────────────────────────────┘
                                           │
                    ┌──────────────────────▼──────────────────────┐
                    │     Azure Front Door (Global Load Balancing│
                    │     + DDoS Protection + CDN)               │
                    └──────────────────────┬──────────────────────┘
                                           │
            ┌──────────────────────────────▼──────────────────────────┐
            │  Application Gateway (Regional L7 LB + WAF)             │
            │  - SSL/TLS Termination                                  │
            │  - Path-based Routing                                   │
            │  - WAF Rules                                            │
            └──────────────────────────────┬──────────────────────────┘
                                           │
    ┌──────────────────────────────────────▼──────────────────────────┐
    │                        HUB VNet (10.0.0.0/16)                   │
    │  ┌─────────────────────────────────────────────────────┐        │
    │  │ AzureFirewallSubnet (10.0.0.0/26)                  │        │
    │  │ - Azure Firewall (Inbound/Outbound Rules)          │        │
    │  │ - Network Policies & Inspection                    │        │
    │  │ - Public IP for outbound                           │        │
    │  └─────────────────────────────────────────────────────┘        │
    │                           │                                     │
    │                           │ (UDR routing)                       │
    │                           ▼                                     │
    │  ┌─────────────────────────────────────────────────────┐        │
    │  │ App Subnet (10.0.1.0/24)                            │        │
    │  │ - Virtual Machines (with Availability Set)          │        │
    │  │ - Load Balancer (Standard, Internal/External)       │        │
    │  │ - NSG Rules (Allow HTTP/HTTPS/SSH)                 │        │
    │  └─────────────────────────────────────────────────────┘        │
    │                           │                                     │
    │                           ▼                                     │
    │  ┌─────────────────────────────────────────────────────┐        │
    │  │ Private DNS Zone (internal.local)                   │        │
    │  │ - Database hostname resolution                      │        │
    │  │ - Service discovery                                 │        │
    │  └─────────────────────────────────────────────────────┘        │
    │                                                                 │
    │  ┌─────────────────────────────────────────────────────┐        │
    │  │ Monitoring & Observability                          │        │
    │  │ - Application Insights (APM)                        │        │
    │  │ - Action Groups (Alert Routing)                     │        │
    │  │ - Metric Alerts (CPU, Memory)                       │        │
    │  │ - Log Alerts (Error rates, Latency)                │        │
    │  └─────────────────────────────────────────────────────┘        │
    └──────────────────────────────────────────────────────────────────┘
         │                                              │
         │ VNet Peering                                 │ VNet Peering
         ▼                                              ▼
    ┌──────────────────┐                          ┌──────────────────┐
    │ SPOKE 1          │                          │ SPOKE 2          │
    │ (Production)     │                          │ (Database)       │
    │ 10.1.0.0/16      │                          │ 10.2.0.0/16      │
    │                  │                          │                  │
    │ - VM Scale Set   │                          │ - SQL Database   │
    │ - Load Balancer  │                          │ - Storage        │
    │ - Cache (Redis)  │                          │ - Private Link   │
    └──────────────────┘                          └──────────────────┘
```

---

## Data Flow Diagram

```
END USER REQUEST
        │
        ▼
    FRONT DOOR (Global, CDN)
        │ (Route to region)
        ▼
    APP GATEWAY (WAF, SSL/TLS)
        │ (Decrypt, inspect, re-route)
        ▼
    LOAD BALANCER (Layer 4)
        │ (Distribute to VMs)
        ▼
    VM INSTANCES (App Tier)
        │ ├─ Instance 1 (Zone 1)
        │ ├─ Instance 2 (Zone 2)
        │ └─ Instance 3 (Zone 3)
        │ (Each VM routes through Firewall)
        │
        ├──────────────────────────────────────┐
        │                                      │
        ▼ (Authorized traffic)                 ▼ (Blocked)
    SQL DATABASE                          DROPPED (NSG/FW)
    REDIS CACHE
    FILE STORAGE
        │
        ▼
    MONITORING
    - Metrics → Alert → Action Group → Email/Webhook
    - Logs → App Insights → KQL Query → Alert
```

---

## Module Dependency Graph

```
1. FOUNDATION
   └── Resource Group
   └── Tags (for all resources)

2. NETWORKING
   ├── VNet
   ├── Subnets (depends on VNet)
   ├── NSG (depends on RG)
   ├── Route Table (depends on RG)
   └── Firewall (depends on VNet + Subnet)

3. COMPUTE
   ├── Availability Set (depends on RG)
   ├── Load Balancer (depends on RG + Public IP)
   ├── VM (depends on NIC + Availability Set)
   └── VMSS (depends on Subnet + LB)

4. APPLICATION
   ├── App Service (depends on App Service Plan)
   ├── App Gateway (depends on Subnet + Public IP + Backend Pool)
   └── Front Door (depends on Backend Hosts)

5. DNS
   ├── Azure DNS Zone (depends on RG)
   ├── DNS Records (depends on Zone)
   └── Private DNS Zone (depends on VNet Link)

6. MONITORING
   ├── App Insights (depends on RG)
   ├── Action Group (depends on RG)
   ├── Metric Alert (depends on Action Group + Scope)
   └── Log Alert (depends on Action Group + Workspace)
```

---

## Network Communication Flow

### Inbound (Internet to App)
```
1. Frontend receives request at Front Door
2. Front Door routes to App Gateway (based on routing rules)
3. App Gateway terminates TLS, applies WAF rules
4. Load Balancer distributes to VM instances
5. VM processes request (HTTP 200)
6. Response flows back through same path
```

### Outbound (App to Database)
```
1. VM initiates request to DB on 10.2.0.0/16
2. Route Table redirects traffic to Firewall
3. Firewall inspects and allows (based on rules)
4. Firewall forwards to DB subnet
5. NSG allows (based on rules)
6. SQL Database receives connection
7. Response follows reverse path
```

### Internal (VM to VM)
```
1. VM1 on 10.1.0.0/16 sends request to VM2
2. Private DNS resolves hostname (if applicable)
3. Route Table may redirect through Firewall
4. Firewall allows internal traffic
5. NSG allows within subnet
6. Direct communication established
```

---

## Security Layers Visualization

```
┌─────────────────────────────────────────────────────────────┐
│  Layer 1: PERIMETER SECURITY                               │
│  - Front Door (DDoS protection)                             │
│  - WAF Rules (SQL injection, XSS)                           │
│  - Rate limiting & bot protection                          │
└─────────────────────────────────────────────────────────────┘
              │
┌─────────────▼─────────────────────────────────────────────┐
│  Layer 2: NETWORK SECURITY                                │
│  - Azure Firewall (stateful inspection)                   │
│  - Network Security Groups (port filtering)                │
│  - UDRs (forced routing)                                   │
│  - Private Endpoints (no internet exposure)               │
└─────────────┬─────────────────────────────────────────────┘
              │
┌─────────────▼─────────────────────────────────────────────┐
│  Layer 3: HOST SECURITY                                   │
│  - OS Firewall (Windows Defender / UFW)                   │
│  - SSH Key Authentication (no passwords)                  │
│  - Disk Encryption (AES-256)                              │
│  - Antimalware (Microsoft Antimalware)                    │
└─────────────┬─────────────────────────────────────────────┘
              │
┌─────────────▼─────────────────────────────────────────────┐
│  Layer 4: APPLICATION SECURITY                            │
│  - TLS/HTTPS (end-to-end encryption)                      │
│  - Authentication (Azure AD, API keys)                    │
│  - Authorization (RBAC, access policies)                  │
│  - Data Encryption (at-rest, in-transit)                  │
└─────────────────────────────────────────────────────────────┘
```

---

## Availability & Disaster Recovery

### High Availability Setup
```
Region A (Primary)
├── Zone 1 - VM Instance 1
├── Zone 2 - VM Instance 2
└── Zone 3 - VM Instance 3
    └── Spread across zones for fault tolerance
    └── 99.99% availability (99.95% guaranteed)
    └── Auto-healing with VMSS
    └── Automatic failover within zone
```

### Multi-Region DR
```
Region A (Primary)              Region B (Secondary)
- Front Door routes             - Passive replica
- Active traffic                - Standby infrastructure
- Primary database              - Backup database
- Continuous replication        - Failover ready
                │
                ├─ Automatic failover if Region A down
                ├─ Manual failback when recovered
                └─ RTO: <1 hour, RPO: <15 minutes
```

---

## Monitoring Stack

```
DATA COLLECTION
├── Azure Monitor (Metrics)
│   ├── CPU, Memory, Network
│   ├── Request count, latency
│   └── Error rates
│
├── Application Insights (Tracing)
│   ├── Request duration
│   ├── Dependency tracking
│   ├── Exception details
│   └── Custom events
│
└── Log Analytics (Logs)
    ├── Application logs
    ├── System events
    └── Security events
          │
          ▼
    ALERTS
    ├── Metric Alert (CPU > 80%)
    ├── Log Alert (Errors > 100)
    └── Smart Detection (anomalies)
          │
          ▼
    NOTIFICATION
    ├── Email to team
    ├── Webhook to PagerDuty
    ├── SMS (legacy)
    └── Teams/Slack (via webhook)
          │
          ▼
    ACTION
    ├── Page on-call engineer
    ├── Create incident ticket
    ├── Trigger auto-remediation
    └── Escalate if unresolved
```

---

## Cost Allocation Strategy

```
Tags Applied to All Resources:
├── Environment (dev/staging/prod)
├── Project (project-name)
├── CostCenter (engineering, marketing, ops)
├── Owner (team-name)
├── Application (app-name)
└── Backup Policy (none, daily, weekly)

Reports Generated:
├── Cost by Environment
├── Cost by CostCenter
├── Cost by Application
└── Cost Trends (daily, monthly)

Optimization:
├── Shutdown dev at 6 PM (save 40%)
├── Right-size instances (D4 → D2)
├── Use Reserved Instances (save 30-40%)
└── Enable auto-shutdown for idle VMs
```

---

## Deployment Timeline

### Phase 1: Foundation (Day 1)
- Create Resource Group ✓
- Deploy VNet + Subnets ✓
- Setup NSG + Routes ✓
- Deploy Firewall ✓

### Phase 2: Compute (Day 1-2)
- Deploy VMs (dev first) ✓
- Setup Availability Set ✓
- Configure Load Balancer ✓
- Validate connectivity ✓

### Phase 3: Application (Day 2-3)
- Deploy App Gateway ✓
- Setup SSL certificates ✓
- Configure routing rules ✓
- Test failover ✓

### Phase 4: DNS & DNS (Day 3)
- Create DNS zone ✓
- Add A/CNAME records ✓
- Setup private DNS ✓
- Validate resolution ✓

### Phase 5: Monitoring (Day 3-4)
- Deploy App Insights ✓
- Setup Action Groups ✓
- Configure alerts ✓
- Create dashboards ✓

### Phase 6: Production (Day 4-5)
- Scale to production size ✓
- Enable multi-zone ✓
- Backup strategy ✓
- DR testing ✓

---

## Key Metrics to Monitor

### Infrastructure Health
- CPU Utilization (target: 60-75%)
- Memory Usage (target: 70-80%)
- Network In/Out (baseline establish)
- Disk Space (alert at 85%)

### Application Performance
- Response Time (target: <200ms p99)
- Error Rate (target: <0.1%)
- Request Throughput (target: baseline)
- Availability (target: 99.95%)

### Security
- Failed Login Attempts
- NSG Rule Violations
- Firewall Blocks
- SSL Certificate Expiry

### Cost
- Daily Spend Trend
- Cost per Instance
- Reserved vs On-Demand Ratio
- Unused Resources

