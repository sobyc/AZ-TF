# Optional Variables Configuration Guide

This guide documents all optional variables across the Terraform modules. Administrators can selectively enable/disable features and customize configurations without modifying core module code.

---

## Network Modules

### VNet Module (`Modules/networking/vnet`)

Optional configuration parameters for Virtual Networks:

```hcl
# Additional DNS servers (custom DNS resolution)
dns_servers = ["8.8.8.8", "8.8.4.4"]

# BGP community for advanced routing scenarios
bgp_community = "65001:100"

# Edge zone deployment (for edge locations)
edge_zone = "microsoftedge"

# Flow timeout for TCP/UDP connections (4-30 minutes)
flow_timeout_in_minutes = 10
```

**Use Cases:**
- Custom DNS for on-premises integration
- Multi-region BGP routing
- Edge computing deployments

---

### Subnet Module (`Modules/networking/subnet`)

Optional network policies for subnets:

```hcl
# Enable/disable private endpoint network policies
private_endpoint_network_policies_enabled = true

# Enable/disable private link service network policies
private_link_service_network_policies_enabled = true

# Enable default outbound access (true for legacy compatibility)
default_outbound_access_enabled = true
```

**Use Cases:**
- Private endpoint isolation
- Private link service restrictions
- Legacy network compatibility

---

### Network Security Group (`Modules/networking/nsg`)

Optional NSG features:

```hcl
# Enable network flow logs for traffic analysis
enable_flow_logs = true

# Flow log retention period (30 days default)
flow_log_retention_days = 90

# Bypass rules for specific traffic (default no bypass)
bypass_rules = ["AllowInternetOutbound"]
```

**Use Cases:**
- Traffic auditing and compliance
- Network troubleshooting
- Security monitoring

---

### Route Table Module (`Modules/networking/route_table`)

Optional BGP and routing configuration:

```hcl
# Enable BGP route propagation (true = enabled)
bgp_route_propagation_enabled = true
```

**Use Cases:**
- ExpressRoute or VPN Gateway integration
- Dynamic routing scenarios

---

### Firewall Module (`Modules/networking/firewall`)

Comprehensive firewall configuration options:

```hcl
# Firewall SKU tier (Standard or Premium)
firewall_sku = "Standard"

firewall_tier = "Standard"

# Enable DNS proxy for DNS filtering
enable_dns_proxy = false

# Custom DNS servers for firewall queries
dns_servers = ["1.1.1.1", "1.0.0.1"]

# Enable threat intelligence mode
enable_threat_intel_mode = false

# Private IP ranges for Source NAT (SNAT)
private_ip_ranges = ["10.0.0.0/8", "172.16.0.0/12"]

# Enable diagnostic settings collection
enable_diagnostics = false

# Firewall policy reference (optional)
firewall_policy_id = "/subscriptions/.../firewall-policy-id"
```

**Premium vs Standard:**
- **Standard:** Basic threat intelligence, HTTP/HTTPS/MSSQL filtering
- **Premium:** Advanced threat protection, URL filtering, certificate inspection

---

## Compute Modules

### Virtual Machine (`Modules/compute/virtual_machine`)

Advanced VM configuration options:

```hcl
# Enable encryption at host (bitlocker-like encryption)
encryption_at_host_enabled = false

# Dedicated host for VM placement (for compliance/licensing)
dedicated_host_id = "/subscriptions/.../dedicatedHosts/myhost"

# Computer hostname (different from resource name)
computer_name = "app-server-01"

# Base64 encoded user data script for provisioning
user_data = base64encode(file("${path.module}/userdata.sh"))

# Patch management mode
patch_mode = "ImageDefault"  # Options: ImageDefault, AutomaticByPlatform, Manual

# Patch assessment schedule
patch_assessment_mode = "ImageDefault"

# VM scale set assignment (for autoscaling groups)
virtual_machine_scale_set_id = "/subscriptions/.../scaleSets/myss"

# VM priority for cost optimization
vm_priority = "Spot"  # Options: Regular, Spot

# Eviction policy for Spot VMs (auto-shutdown vs delete)
eviction_policy = "Deallocate"  # Options: Deallocate, Delete

# OS disk encryption set (customer-managed keys)
os_disk_encryption_set_id = "/subscriptions/.../encryptionSets/mykeys"
```

**Cost Optimization Scenarios:**
```hcl
# Use Spot VMs for dev/test (70% cost savings)
vm_priority              = "Spot"
eviction_policy          = "Deallocate"
vm_size                  = "Standard_D2s_v3"  # Flexible sizing
patch_mode               = "ImageDefault"
```

**Security Scenarios:**
```hcl
# Enable host-level encryption + dedicated host + managed keys
encryption_at_host_enabled   = true
dedicated_host_id            = var.compliance_host_id
os_disk_encryption_set_id    = var.customer_managed_keys_id
```

**Automated Patching:**
```hcl
# Let Azure patch VMs automatically
patch_mode           = "AutomaticByPlatform"
patch_assessment_mode = "AutomaticByPlatform"
```

---

### Load Balancer (`Modules/compute/load_balancer`)

Optional load balancing features:

```hcl
# Enable floating IP for high availability scenarios
enable_floating_ip = false

# Enable TCP reset on connection idle timeout
enable_tcp_reset = false

# Connection idle timeout (4-30 minutes)
idle_timeout_in_minutes = 4

# Enable outbound SNAT rules
enable_outbound_snat = true
```

**High Availability Setup:**
```hcl
enable_floating_ip  = true
enable_tcp_reset    = true
idle_timeout_in_minutes = 15
```

---

## Application Modules

### App Service (`Modules/application/app_service`)

Comprehensive App Service configuration:

```hcl
# Connection strings (database, cache, etc.)
connection_strings = [
  {
    name  = "DefaultConnection"
    value = "Server=myserver.com;Database=mydb;..."
    type  = "SQLServer"
  }
]

# Enforce HTTPS only (disable HTTP)
https_only = true

# Minimum TLS version (1.0, 1.1, 1.2, 1.3)
minimum_tls_version = "1.2"

# FTPS access control
ftps_state = "Disabled"  # Options: Disabled, FtpsOnly, AllAllowed

# Keep app always running (required for web jobs)
always_on = true

# Number of workers (null = auto-scale based on plan)
number_of_workers = 3

# Enable managed identity for Azure service authentication
enable_managed_identity = true

# Docker container configurations
docker_registry_username = "myregistry"
docker_registry_password = var.docker_password  # Use tfvars or secrets
docker_image_name        = "myapp:latest"
startup_command          = "dotnet myapp.dll"
```

**Docker App Service Configuration:**
```hcl
os_type                  = "Linux"
sku_name                 = "P1V2"
enable_managed_identity  = true
docker_image_name        = "myapp:1.0"
docker_registry_url      = "myregistry.azurecr.io"
docker_registry_username = "myregistry"
docker_registry_password = var.acr_password
startup_command          = "python app.py"
https_only               = true
minimum_tls_version      = "1.2"
```

**Database Connection:**
```hcl
connection_strings = [
  {
    name  = "DefaultConnection"
    value = "Server=tcp:myserver.database.windows.net,1433;Initial Catalog=mydb;..."
    type  = "SQLServer"
  }
]

app_settings = {
  "CONNECTIONSTRINGS__CACHE" = var.redis_connection_string
  "LOGGING_LEVEL"            = "Information"
}
```

---

### Application Gateway (`Modules/application/app_gateway`)

WAF and advanced L7 routing:

```hcl
# Enable HTTP/2 protocol support
enable_http2 = true

# Enable Web Application Firewall
enable_waf = true

# WAF mode: Detection (log only) or Prevention (block)
waf_mode = "Prevention"

# Auto-scaling configuration
enable_autoscaling = true
autoscale_min_capacity = 1
autoscale_max_capacity = 10

# Custom SSL/TLS policy
enable_ssl_policy = true
ssl_min_version   = "TLSv1_2"

# Request routing rules
enable_request_routing_rules = true
```

**Production WAF Configuration:**
```hcl
enable_waf           = true
waf_mode             = "Prevention"
ssl_min_version      = "TLSv1_2"
enable_autoscaling   = true
autoscale_min_capacity = 2
autoscale_max_capacity = 20
```

---

### Front Door (`Modules/application/front_door`)

Global load balancing and CDN options:

```hcl
# Certificate validation for origin hosts
certificate_name_check_enabled = true

# HTTP/HTTPS port configuration
http_port  = 80
https_port = 443

# Health probe enablement
health_probes_enabled = true

# Session affinity (sticky sessions)
session_affinity_enabled = false

# Load balancing latency thresholds
additional_latency_milliseconds = 0

# Sample size for load balancing decisions
sample_size = 4

# Successful samples required
successful_samples_required = 3
```

**Sticky Session Configuration:**
```hcl
session_affinity_enabled = true
additional_latency_milliseconds = 100
sample_size = 8
successful_samples_required = 4
```

---

## Monitoring Modules

### Application Insights (`Modules/monitoring/app_insights`)

APM and diagnostics configuration:

```hcl
# Data retention (30-730 days)
retention_days = 90

# Daily data cap to control costs
daily_data_cap_in_gb = 100

# Disable IP address masking for security
disable_ip_masking = false

# Sampling percentage (0-100, reduces ingestion cost)
sampling_percentage = 100

# Enable connected services
enable_connected_services = true

# Disable local authentication
local_authentication_disabled = false

# Internet ingestion endpoint
internet_ingestion_enabled = true

# Internet query endpoint
internet_query_enabled = true

# Force customer storage for profiler data
force_customer_storage_for_profiler = false
```

**Cost Optimization:**
```hcl
retention_days             = 30
daily_data_cap_in_gb       = 50
sampling_percentage        = 50  # Sample 50% of requests
disable_ip_masking         = true
local_authentication_disabled = true  # Force Azure AD auth
```

**Enterprise Security:**
```hcl
disable_ip_masking         = false
internet_ingestion_enabled = false  # Use private endpoints only
internet_query_enabled     = false
local_authentication_disabled = true
```

---

### Metric Alert (`Modules/monitoring/metric_alert`)

Threshold-based alerting:

```hcl
# Alert severity (0=Critical, 1=Error, 2=Warning, 3=Informational, 4=Verbose)
severity = 2

# Auto-mitigation of resolved alerts
auto_mitigate_enabled = false

# Alert enabled/disabled toggle
enabled = true

# Number of evaluation periods before firing alert
evaluation_periods = 1

# Failure threshold (how many periods must breach)
failure_threshold = 1

# Treat missing data (notSpecified, missingData, notBreaching)
treat_missing_data = "notSpecified"
```

**Critical Alert Configuration:**
```hcl
severity              = 0  # Critical
auto_mitigate_enabled = false
evaluation_periods    = 1
failure_threshold     = 1
treat_missing_data    = "notBreaching"
```

---

### Log Alert (`Modules/monitoring/log_alert`)

KQL query-based alerting:

```hcl
# Alert enabled/disabled
alert_enabled = true

# Evaluation frequency (PT1M, PT5M, PT15M, etc.)
evaluation_frequency = "PT1M"

# Time aggregation method (Count, Average, Total, Minimum, Maximum)
time_aggregation_method = "Count"

# Failing periods before alert
failing_periods = 1

# Number of evaluation periods
number_of_evaluation_periods = 1
```

**Custom Application Error Monitoring:**
```hcl
query = "AppTraces | where SeverityLevel >= 3 | summarize FailureCount = count() by bin(timestamp, 5m)"
operator           = "GreaterThan"
threshold          = 100
evaluation_frequency = "PT1M"
severity           = 2
```

---

## Usage Examples

### Example 1: Development Environment (Cost-Optimized)

```hcl
# Minimal features, maximum cost savings
module "dev_subnet" {
  source = "./Modules/networking/subnet"
  # Optional variables use defaults
}

module "dev_vm" {
  source = "./Modules/compute/virtual_machine"
  
  # Use Spot instances for dev (70% savings)
  vm_priority     = "Spot"
  eviction_policy = "Deallocate"
  
  # Auto-patching for maintenance
  patch_mode = "AutomaticByPlatform"
}

module "dev_app_insights" {
  source = "./Modules/monitoring/app_insights"
  
  # Limited retention to save costs
  retention_days      = 30
  daily_data_cap_in_gb = 10
  sampling_percentage = 50
}
```

### Example 2: Production Environment (High Security & HA)

```hcl
module "prod_firewall" {
  source = "./Modules/networking/firewall"
  
  firewall_sku              = "Premium"
  firewall_tier             = "Premium"
  enable_dns_proxy          = true
  enable_threat_intel_mode  = true
  enable_diagnostics        = true
}

module "prod_vm" {
  source = "./Modules/compute/virtual_machine"
  
  # Security hardening
  encryption_at_host_enabled = true
  os_disk_encryption_set_id  = var.cmk_key_id
  
  # Auto-patching
  patch_mode = "AutomaticByPlatform"
}

module "prod_app_gateway" {
  source = "./Modules/application/app_gateway"
  
  # WAF enabled
  enable_waf     = true
  waf_mode       = "Prevention"
  enable_http2   = true
  
  # Auto-scaling
  enable_autoscaling     = true
  autoscale_min_capacity = 3
  autoscale_max_capacity = 20
}

module "prod_app_insights" {
  source = "./Modules/monitoring/app_insights"
  
  # Full retention for compliance
  retention_days = 730
  disable_ip_masking = true
  internet_ingestion_enabled = false
  internet_query_enabled = false
}
```

### Example 3: Regulated Compliance Environment

```hcl
module "compliant_nsg" {
  source = "./Modules/networking/nsg"
  
  # Flow logs for audit trail
  enable_flow_logs        = true
  flow_log_retention_days = 365
}

module "compliant_firewall" {
  source = "./Modules/networking/firewall"
  
  firewall_tier            = "Premium"
  enable_diagnostics       = true
  enable_threat_intel_mode = true
}

module "compliant_app_insights" {
  source = "./Modules/monitoring/app_insights"
  
  # Maximum retention
  retention_days = 730
  
  # No sampling
  sampling_percentage = 100
  
  # Security hardening
  disable_ip_masking     = true
  local_authentication_disabled = true
}
```

---

## Quick Reference Table

| Module | Key Optional Variables | Default | Production Value |
|--------|------------------------|---------|------------------|
| **VNet** | `flow_timeout_in_minutes` | 4 | 10-20 |
| **Subnet** | `private_endpoint_network_policies_enabled` | true | true |
| **NSG** | `enable_flow_logs` | false | true |
| **Firewall** | `firewall_sku`, `enable_dns_proxy` | Standard, false | Premium, true |
| **VM** | `encryption_at_host_enabled`, `patch_mode` | false, ImageDefault | true, AutomaticByPlatform |
| **LB** | `enable_floating_ip`, `enable_tcp_reset` | false, false | true, true |
| **App Service** | `https_only`, `always_on` | true, true | true, true |
| **App Gateway** | `enable_waf`, `enable_autoscaling` | false, false | true, true |
| **Front Door** | `certificate_name_check_enabled` | true | true |
| **App Insights** | `retention_days`, `sampling_percentage` | 90, 100 | 180-730, 100 |
| **Metric Alert** | `severity`, `auto_mitigate_enabled` | 2, false | 2, false |
| **Log Alert** | `evaluation_frequency`, `time_aggregation_method` | PT1M, Count | PT1M-PT5M, Count |

---

## Implementation Checklist

When deploying with optional variables:

- [ ] Review environment requirements (dev/staging/prod)
- [ ] Identify security mandates (encryption, authentication, etc.)
- [ ] Assess cost constraints (Spot VMs, data sampling, etc.)
- [ ] Plan monitoring strategy (retention, sampling, alerts)
- [ ] Configure patch management (auto, manual, or hybrid)
- [ ] Set up network security (NSG rules, firewall, WAF)
- [ ] Enable compliance features (flow logs, audit trails)
- [ ] Test failover scenarios (high availability)
- [ ] Document custom configurations for team

---

## Best Practices

1. **Start with Defaults:** Use default optional variables for dev environments
2. **Gradual Enhancement:** Enable features progressively as moving to production
3. **Cost Monitoring:** Use App Insights sampling and data caps to control costs
4. **Security Layering:** Enable multiple security features (WAF + NSG + Firewall)
5. **Patch Strategy:** Use `AutomaticByPlatform` for production VMs
6. **Alert Tuning:** Start with broader thresholds, refine based on baselines
7. **Documentation:** Document custom configurations in team wiki

---

## Support & Troubleshooting

**Common Issues:**

1. **"Unexpected attribute" errors:** Module doesn't support that attribute in current Azure provider version
   - Solution: Check provider version requirements in `versions.tf`

2. **Premium features not available:** Firewall Premium SKU requires Premium tier
   - Solution: Ensure region supports Premium tier before enabling

3. **Cost spikes:** App Insights sampling disabled + long retention
   - Solution: Enable `sampling_percentage` and set `daily_data_cap_in_gb`

4. **Patch failures:** Custom patch mode conflicts with scale sets
   - Solution: Use `ImageDefault` for VMs in VMSS

For additional help, refer to [IMPLEMENTATION-GUIDE.md](IMPLEMENTATION-GUIDE.md) and Azure resource documentation.
