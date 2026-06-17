# Project Structure Documentation

## Directory Organization

```
AZ-TF/
│
├── Modules/                          # Reusable Terraform modules
│   │
│   ├── networking/                   # Network infrastructure
│   │   ├── vnet/                     # Virtual Networks (10.0.0.0/16 addressing)
│   │   ├── subnet/                   # Subnets with service endpoints
│   │   ├── nsg/                      # Network Security Groups & rules
│   │   ├── route_table/              # Custom routes & UDRs
│   │   └── firewall/                 # Azure Firewall (hub traffic control)
│   │
│   ├── compute/                      # Compute resources
│   │   ├── virtual_machine/          # Linux/Windows VMs with SSH keys
│   │   ├── availability_set/         # HA with fault/update domains
│   │   ├── load_balancer/            # L4 load balancing (Standard/Basic)
│   │   └── vmss/                     # VM Scale Sets (auto-scaling)
│   │
│   ├── application/                  # Application delivery
│   │   ├── app_service/              # Web Apps (Linux/Windows, Docker)
│   │   ├── app_gateway/              # Layer 7 load balancing + WAF
│   │   └── front_door/               # Global CDN + DDoS protection
│   │
│   ├── dns/                          # DNS services
│   │   ├── azure_dns/                # Public DNS zones & records
│   │   └── private_dns_zone/         # Internal DNS resolution
│   │
│   ├── monitoring/                   # Observability stack
│   │   ├── action_group/             # Alert notification channels
│   │   ├── metric_alert/             # Threshold-based alerts
│   │   ├── log_alert/                # KQL query-based alerts
│   │   └── app_insights/             # APM & distributed tracing
│   │
│   └── shared/                       # Cross-cutting concerns
│       ├── resource_group/           # Container for resources
│       └── tags/                     # Standardized tagging
│
├── environments/                     # Environment-specific values
│   ├── dev/
│   │   └── terraform.tfvars          # Dev configuration
│   ├── staging/
│   │   └── terraform.tfvars          # Staging configuration
│   └── production/
│       └── terraform.tfvars          # Prod configuration (HA, zones)
│
├── versions.tf                       # Provider versions (azurerm 4.2+)
├── variables.tf                      # Root input variables
├── outputs.tf                        # Root outputs
├── main.tf                           # Root module orchestration
├── terraform.tfvars                  # Default values
├── backend.tf                        # State management config
├── .gitignore                        # Git exclusions
├── README.md                         # Overview & quick start
├── EXAMPLE-infrastructure.tf         # Complete hub-spoke example
└── IMPLEMENTATION-GUIDE.md          # Step-by-step deployment
```

---

## Module Architecture

### Networking Modules

#### VNet Module (`networking/vnet/`)
- **Purpose:** Create Azure Virtual Networks
- **Inputs:** CIDR blocks, DNS servers
- **Outputs:** VNet ID, name, address space
- **Use Case:** Hub VNet for central routing

#### Subnet Module (`networking/subnet/`)
- **Purpose:** Create subnets within VNets
- **Inputs:** Address prefixes, service endpoints
- **Outputs:** Subnet ID, address range
- **Service Endpoints:** Storage, SQL, CosmosDB, etc.

#### NSG Module (`networking/nsg/`)
- **Purpose:** Manage firewall rules
- **Rules:** Inbound/Outbound with priority
- **Outputs:** NSG ID for subnet association
- **Default Rules:** HTTP(80), HTTPS(443), SSH(22)

#### Route Table Module (`networking/route_table/`)
- **Purpose:** Custom routing through firewall
- **Next Hop Types:** VirtualAppliance, VirtualNetworkGateway, Internet
- **Use Case:** Force traffic through Azure Firewall

#### Firewall Module (`networking/firewall/`)
- **Purpose:** Hub-spoke traffic filtering
- **SKU:** Standard (sufficient) or Premium
- **Outputs:** Private & public IPs for routing

### Compute Modules

#### Virtual Machine Module (`compute/virtual_machine/`)
- **Image:** Ubuntu 22.04 LTS Gen2
- **Auth:** SSH keys (recommended)
- **Features:** Zones, Availability Sets, tags
- **Outputs:** VM ID, private IP

#### Availability Set Module (`compute/availability_set/`)
- **Purpose:** Distribute VMs across fault domains
- **Fault Domains:** 2-3 (region dependent)
- **Update Domains:** 5
- **SLA:** 99.95% uptime

#### Load Balancer Module (`compute/load_balancer/`)
- **Layer:** 4 (Transport)
- **SKU:** Standard (recommended)
- **Features:** Public/internal frontends
- **Use Case:** Basic load balancing

#### VMSS Module (`compute/vmss/`)
- **Purpose:** Auto-scaling groups
- **Scaling:** CPU, memory, custom metrics
- **Orchestration:** Flexible or Uniform
- **Min/Max instances:** Configurable

### Application Modules

#### App Service Module (`application/app_service/`)
- **Runtimes:** Docker, .NET, Node.js, Python, Java
- **Plans:** B1 (dev), P1V2/P2V2 (prod)
- **Features:** Custom domains, SSL, autoscale
- **Outputs:** Default hostname, connection string

#### App Gateway Module (`application/app_gateway/`)
- **Layer:** 7 (Application)
- **Features:** WAF, SSL termination, path routing
- **SKU:** Standard v2 (minimum recommended)
- **Use Case:** Regional app distribution

#### Front Door Module (`application/front_door/`)
- **Layer:** Global (9)
- **Features:** CDN, DDoS protection, geo-routing
- **SKU:** Standard or Premium
- **Use Case:** Multi-region failover

### DNS Modules

#### Azure DNS Module (`dns/azure_dns/`)
- **Purpose:** Public DNS zone management
- **Records:** A, AAAA, CNAME, MX, TXT, SRV
- **Use Case:** Domain management
- **Outputs:** Name servers for delegation

#### Private DNS Zone Module (`dns/private_dns_zone/`)
- **Purpose:** Internal name resolution
- **Scope:** VNet-linked only
- **Records:** A records primarily
- **Use Case:** Database hostname resolution

### Monitoring Modules

#### Action Group Module (`monitoring/action_group/`)
- **Receivers:** Email, Webhook, SMS (legacy)
- **Integrations:** PagerDuty, Slack, Teams (via webhook)
- **Use Case:** Alert routing

#### Metric Alert Module (`monitoring/metric_alert/`)
- **Query Type:** Metric thresholds
- **Aggregation:** Average, Sum, Max, Min
- **Examples:** CPU > 80%, Memory > 85%
- **Frequency:** 1-minute checks

#### Log Alert Module (`monitoring/log_alert/`)
- **Query Type:** KQL queries
- **Scope:** Log Analytics Workspace
- **Examples:** Error count > 100, response time > 2s
- **Frequency:** 5-60 minute checks

#### App Insights Module (`monitoring/app_insights/`)
- **Type:** Application Performance Monitoring
- **Data:** Traces, metrics, exceptions, requests
- **Integration:** Web apps, functions, services
- **Outputs:** Instrumentation key, connection string

### Shared Modules

#### Resource Group Module (`shared/resource_group/`)
- **Container:** Logical grouping of resources
- **Scope:** All resources must belong
- **Tags:** Inherited by resources
- **Billing:** Unit for cost tracking

#### Tags Module (`shared/tags/`)
- **Purpose:** Consistent tagging strategy
- **Default Tags:** Environment, Project, ManagedBy, CreatedAt
- **Custom Tags:** CostCenter, Owner, Backup, etc.
- **Usage:** Pass to all resources

---

## Environment Strategy

### Development (`environments/dev/`)
- **Compute:** B2s VMs (1 instance)
- **Network:** Single AZ
- **Availability:** Standard RTO/RPO
- **Monitoring:** Basic alerts
- **Networking:** Simple firewall rules
- **Cost Focus:** Minimal resources
- **Refresh:** Multiple times daily OK

### Staging (`environments/staging/`)
- **Compute:** D2s v3 VMs (2 instances)
- **Network:** Single AZ (multi-zone ready)
- **Availability:** 99.9% target
- **Monitoring:** Production-like setup
- **Networking:** Full hub-spoke
- **Cost:** Moderate (~30-40% prod)
- **Refresh:** Daily validation

### Production (`environments/production/`)
- **Compute:** D4s v3 VMs (3+ instances)
- **Network:** Multi-zone (1, 2, 3)
- **Availability:** 99.95% target
- **Monitoring:** Full observability
- **Networking:** Firewall, DDoS, WAF
- **Cost:** Full investment
- **Refresh:** Change control only

---

## Naming Convention

Pattern: `{resource-type}-{project}-{environment}-{instance}`

Examples:
```
rg-myproject-prod-001          # Resource Group
vnet-myproject-prod-hub        # Virtual Network (hub)
subnet-myproject-prod-app      # Subnet
nsg-myproject-prod-app         # Network Security Group
vm-myproject-prod-app-001      # Virtual Machine
lb-myproject-prod-app          # Load Balancer
appgw-myproject-prod           # Application Gateway
ai-myproject-prod              # Application Insights
ag-myproject-prod              # Action Group
```

---

## IP Addressing

### Hub VNet: `10.0.0.0/16`
```
├── 10.0.0.0/26   - AzureFirewallSubnet
├── 10.0.1.0/24   - App Subnet
└── 10.0.2.0/24   - DB Subnet
```

### Spoke 1 (App): `10.1.0.0/16`
```
├── 10.1.0.0/26   - Firewall forward
└── 10.1.1.0/24   - App Servers
```

### Spoke 2 (DB): `10.2.0.0/16`
```
└── 10.2.1.0/24   - Database Servers
```

---

## Dependencies & Flow

```
1. Resource Group (base)
   ↓
2. VNet + Subnets
   ↓
3. NSG + Route Tables
   ↓
4. Firewall + Public IP
   ↓
5. VMs + Load Balancer
   ↓
6. App Gateway / Front Door
   ↓
7. DNS Zones
   ↓
8. App Insights + Alerts
```

---

## Security Architecture

### Layers

**Layer 1: Perimeter**
- Front Door (global DDoS)
- WAF on App Gateway
- Rate limiting

**Layer 2: Network**
- Network Security Groups (stateful)
- Azure Firewall (hub inspection)
- Private DNS for internal services

**Layer 3: Host**
- OS-level firewall
- Antimalware
- Disk encryption

**Layer 4: Application**
- TLS/HTTPS
- Authentication (Azure AD)
- API authorization

---

## Monitoring Strategy

### Metrics (Azure Monitor)
- CPU, Memory, Network
- Request count, response time
- Error rate, availability

### Logs (Log Analytics)
- Application logs
- System events
- Security events (via Azure Defender)

### Alerting
- Metric alerts (simple thresholds)
- Log alerts (complex KQL queries)
- Notification via Action Groups

### Dashboard
- Business KPIs
- Infrastructure health
- Cost trends

---

## Disaster Recovery (Hub-Spoke)

### RTO/RPO Targets
- **Dev:** No SLA
- **Staging:** RTO 4h, RPO 1h
- **Production:** RTO 1h, RPO 15m

### Strategy
1. **Backup:** Daily VM snapshots
2. **Failover:** Route via Front Door to secondary region
3. **Failback:** Automated after primary recovery

---

## Cost Optimization

### Development
- Use B-series (burstable) VMs
- No redundancy
- Basic monitoring

### Staging
- D-series for load testing
- 2x instances (no zones)
- Production monitoring

### Production
- D/E-series across zones
- 3+ instances minimum
- Premium monitoring

---

## Application Landing Zone

Once infrastructure is ready, deploy:

1. **Containerized Apps**
   - Push Docker images to ACR
   - Deploy via App Service or AKS
   - Use private endpoints for databases

2. **Databases**
   - Azure SQL in DB subnet
   - Private DNS resolution
   - Firewall rules for app subnet

3. **Storage**
   - Private endpoints to storage accounts
   - Service endpoints for app tier
   - Encryption at rest & transit

4. **API Management**
   - API Gateway in app subnet
   - Internal VNET integration
   - OAuth via Azure AD

5. **CI/CD**
   - Azure DevOps pipelines
   - Deploy via Terraform modules
   - Automated testing in staging

---

## Troubleshooting Guide

| Issue | Cause | Solution |
|-------|-------|----------|
| VM can't reach internet | Route misconfiguration | Check route table next hop |
| Cannot connect to DB | NSG rules | Allow port 5432/3306 inbound |
| Firewall blocking traffic | Firewall policy | Add allow rule for destination CIDR |
| High latency | Zones/regions | Check Front Door routing |
| Alerts not firing | No action group | Verify action group linked to alert |

---

## References

- [Azure Reference Architecture](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/hybrid-networking/hub-spoke)
- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Well-Architected Framework](https://learn.microsoft.com/en-us/azure/architecture/framework/)

