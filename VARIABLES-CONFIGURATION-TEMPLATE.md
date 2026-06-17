# Terraform Variables Configuration Template

Use this template to configure optional variables for your environment. Copy relevant sections to your `terraform.tfvars` or environment-specific files.

---

## 1. Network Configuration

### Virtual Network

```hcl
# VNet - Optional Features
vnet_config = {
  dns_servers              = ["8.8.8.8", "8.8.4.4"]        # Custom DNS
  bgp_community            = "65001:100"                     # Advanced routing
  flow_timeout_in_minutes  = 10                              # Connection timeout
  edge_zone                = null                            # Edge location (null for standard)
}
```

### Subnet

```hcl
# Subnet - Network Policies
subnet_config = {
  private_endpoint_network_policies_enabled     = true       # Enable/disable endpoint policies
  private_link_service_network_policies_enabled = true       # Enable/disable link service
  default_outbound_access_enabled               = true       # Legacy compatibility
}
```

### NSG

```hcl
# Network Security Group - Flow Logging
nsg_config = {
  enable_flow_logs        = false                            # Enable traffic logging
  flow_log_retention_days = 30                               # Log retention
  bypass_rules            = []                               # Bypass specific rules
}
```

### Route Table

```hcl
# Route Table - BGP
route_table_config = {
  bgp_route_propagation_enabled = true                       # Enable BGP propagation
}
```

### Firewall

```hcl
# Azure Firewall - Advanced Configuration
firewall_config = {
  firewall_sku                  = "Standard"                 # Standard or Premium
  firewall_tier                 = "Standard"                 # Standard or Premium
  enable_dns_proxy              = false                      # DNS filtering
  dns_servers                   = []                         # Custom DNS servers
  enable_threat_intel_mode      = false                      # Threat intelligence
  private_ip_ranges             = []                         # SNAT ranges
  enable_diagnostics            = false                      # Diagnostic logs
  firewall_policy_id            = null                       # Policy reference
}

# Premium Firewall (Production)
firewall_config_premium = {
  firewall_sku             = "Premium"
  firewall_tier            = "Premium"
  enable_dns_proxy         = true
  enable_threat_intel_mode = true
  enable_diagnostics       = true
}
```

---

## 2. Compute Configuration

### Virtual Machine

```hcl
# Virtual Machine - Advanced Features
vm_config = {
  # Security & Compliance
  encryption_at_host_enabled   = false                       # Host-level encryption
  os_disk_encryption_set_id    = null                        # Customer-managed keys
  dedicated_host_id            = null                        # Dedicated host placement
  
  # Patching & Updates
  patch_mode                   = "ImageDefault"              # ImageDefault, AutomaticByPlatform, Manual
  patch_assessment_mode        = "ImageDefault"              # Assessment schedule
  
  # Configuration & Control
  computer_name                = null                        # Hostname
  user_data                    = null                        # Base64 provisioning script
  
  # Cost Optimization
  vm_priority                  = "Regular"                   # Regular or Spot
  eviction_policy              = null                        # Deallocate or Delete (for Spot)
  virtual_machine_scale_set_id = null                        # VMSS assignment
}

# Cost-Optimized VM (Spot)
vm_config_spot = {
  vm_priority     = "Spot"
  eviction_policy = "Deallocate"
  patch_mode      = "ImageDefault"
}

# Patched Production VM
vm_config_production = {
  encryption_at_host_enabled = true
  patch_mode                 = "AutomaticByPlatform"
  patch_assessment_mode      = "AutomaticByPlatform"
}
```

### Load Balancer

```hcl
# Load Balancer - Connection Settings
load_balancer_config = {
  enable_floating_ip           = false                       # HA scenarios
  enable_tcp_reset             = false                       # TCP reset on timeout
  idle_timeout_in_minutes      = 4                           # Connection timeout (4-30)
  enable_outbound_snat         = true                        # Outbound rules
}

# High Availability LB
load_balancer_config_ha = {
  enable_floating_ip  = true
  enable_tcp_reset    = true
  idle_timeout_in_minutes = 15
}
```

---

## 3. Application Configuration

### App Service

```hcl
# App Service - Full Configuration
app_service_config = {
  # Security
  https_only              = true                             # Enforce HTTPS
  minimum_tls_version     = "1.2"                            # TLS version
  ftps_state              = "Disabled"                       # FTPS access
  
  # Performance
  always_on               = true                             # Keep alive
  number_of_workers       = null                             # Auto-scale (null)
  
  # Authentication
  enable_managed_identity = true                             # Azure AD integration
  
  # Docker Configuration
  docker_image_name       = ""                               # Container image
  docker_registry_url     = ""                               # Registry URL
  docker_registry_username = ""                              # Registry credentials
  docker_registry_password = ""                              # Use var.secret
  startup_command         = ""                               # Entry command
  
  # Connection Strings
  connection_strings = [
    # Example:
    # {
    #   name  = "DefaultConnection"
    #   value = "Server=tcp:myserver.database.windows.net,1433;..."
    #   type  = "SQLServer"
    # }
  ]
  
  # Application Settings
  app_settings = {
    # Add custom app settings here
    # Example: "LOGGING_LEVEL" = "Information"
  }
}

# Docker App (Linux)
app_service_config_docker = {
  os_type                  = "Linux"
  sku_name                 = "P1V2"
  enable_managed_identity  = true
  docker_image_name        = "myapp:latest"
  docker_registry_url      = "myregistry.azurecr.io"
  https_only               = true
  always_on                = true
}
```

### Application Gateway

```hcl
# Application Gateway - WAF & Routing
app_gateway_config = {
  # Protocol Support
  enable_http2            = true                             # HTTP/2 support
  
  # WAF Configuration
  enable_waf              = false                            # Enable WAF
  waf_mode                = "Detection"                      # Detection or Prevention
  
  # Autoscaling
  enable_autoscaling      = false                            # Auto-scale
  autoscale_min_capacity  = 1                                # Min instances
  autoscale_max_capacity  = 10                               # Max instances
  
  # SSL/TLS
  enable_ssl_policy       = false                            # Custom SSL policy
  ssl_min_version         = "TLSv1_2"                        # Minimum TLS
}

# Production WAF Setup
app_gateway_config_waf = {
  enable_waf              = true
  waf_mode                = "Prevention"
  enable_http2            = true
  enable_autoscaling      = true
  autoscale_min_capacity  = 2
  autoscale_max_capacity  = 20
  ssl_min_version         = "TLSv1_2"
}
```

### Front Door

```hcl
# Front Door - Global Load Balancing
front_door_config = {
  # Certificate Validation
  certificate_name_check_enabled = true                      # Verify origin cert
  
  # Port Configuration
  http_port                      = 80                        # HTTP port
  https_port                     = 443                       # HTTPS port
  
  # Health Probes
  health_probes_enabled          = true                      # Health checks
  
  # Session Affinity
  session_affinity_enabled       = false                     # Sticky sessions
  
  # Load Balancing
  additional_latency_milliseconds = 0                        # Latency threshold
  sample_size                    = 4                         # Sample count
  successful_samples_required    = 3                         # Success threshold
}

# Sticky Session Setup
front_door_config_sticky = {
  session_affinity_enabled       = true
  additional_latency_milliseconds = 100
  sample_size                    = 8
  successful_samples_required    = 4
}
```

---

## 4. Monitoring Configuration

### Application Insights

```hcl
# Application Insights - APM & Analytics
app_insights_config = {
  # Data Retention
  retention_days              = 90                            # 30-730 days
  daily_data_cap_in_gb        = 0                            # 0 = unlimited
  
  # Data Collection
  disable_ip_masking          = false                        # IP masking
  sampling_percentage         = 100                          # Sampling (0-100)
  
  # Access Control
  local_authentication_disabled = false                       # Require AAD
  internet_ingestion_enabled  = true                         # Public endpoint
  internet_query_enabled      = true                         # Public queries
  
  # Connected Services
  enable_connected_services   = true                         # Service integration
  
  # Advanced
  force_customer_storage_for_profiler = false                # Custom storage
}

# Cost-Optimized (Dev/Test)
app_insights_config_cost = {
  retention_days              = 30
  daily_data_cap_in_gb        = 10
  sampling_percentage         = 50
  disable_ip_masking          = true
}

# Enterprise (Production)
app_insights_config_enterprise = {
  retention_days              = 365
  daily_data_cap_in_gb        = 0
  sampling_percentage         = 100
  disable_ip_masking          = false
  local_authentication_disabled = true
  internet_ingestion_enabled  = false
  internet_query_enabled      = false
}
```

### Metric Alert

```hcl
# Metric Alert - Threshold-Based
metric_alert_config = {
  severity              = 2                                  # 0-4, 0=Critical
  auto_mitigate_enabled = false                              # Auto-resolve
  enabled               = true                               # Alert active
  evaluation_periods    = 1                                  # Eval count
  failure_threshold     = 1                                  # Breach count
  treat_missing_data    = "notSpecified"                     # Missing data handling
}

# Critical Alert
metric_alert_config_critical = {
  severity              = 0
  enabled               = true
  evaluation_periods    = 1
  failure_threshold     = 1
}

# Warning Alert
metric_alert_config_warning = {
  severity              = 2
  enabled               = true
  evaluation_periods    = 2
  failure_threshold     = 2
}
```

### Log Alert

```hcl
# Log Alert - KQL Query-Based
log_alert_config = {
  alert_enabled            = true                            # Enable alert
  evaluation_frequency     = "PT1M"                          # Frequency
  time_aggregation_method  = "Count"                         # Aggregation
  failing_periods          = 1                               # Failing count
  number_of_evaluation_periods = 1                           # Eval periods
}

# CPU Alert Example
log_alert_cpu = {
  query       = "Perf | where ObjectName == 'Processor' and CounterName == '% Processor Time' | summarize avg(CounterValue) by bin(TimeGenerated, 5m)"
  operator    = "GreaterThan"
  threshold   = 80
  severity    = 2
}

# Error Rate Alert Example
log_alert_errors = {
  query       = "AppTraces | where SeverityLevel >= 3 | summarize FailureCount = count() by bin(TimeGenerated, 1m)"
  operator    = "GreaterThan"
  threshold   = 50
  severity    = 1
}
```

---

## 5. Complete Environment Templates

### Development Environment

```hcl
# environments/dev/terraform.tfvars
environment = "dev"
project_name = "myapp"
location = "eastus"

# Cost-optimized
vm_config = {
  vm_priority     = "Spot"
  eviction_policy = "Deallocate"
  patch_mode      = "ImageDefault"
}

app_insights_config = {
  retention_days      = 30
  daily_data_cap_in_gb = 10
  sampling_percentage = 50
}

firewall_config = {
  firewall_sku = "Standard"
}

app_gateway_config = {
  enable_waf = false
}
```

### Staging Environment

```hcl
# environments/staging/terraform.tfvars
environment = "staging"
project_name = "myapp"
location = "eastus"

# Balanced configuration
vm_config = {
  patch_mode = "AutomaticByPlatform"
}

app_insights_config = {
  retention_days      = 90
  sampling_percentage = 100
}

firewall_config = {
  firewall_sku           = "Standard"
  enable_dns_proxy       = true
  enable_diagnostics     = true
}

app_gateway_config = {
  enable_waf        = true
  waf_mode          = "Detection"
  enable_autoscaling = true
}
```

### Production Environment

```hcl
# environments/production/terraform.tfvars
environment = "production"
project_name = "myapp"
location = "eastus"

# Full security & HA
vm_config = {
  encryption_at_host_enabled = true
  patch_mode                 = "AutomaticByPlatform"
  patch_assessment_mode      = "AutomaticByPlatform"
}

app_insights_config = {
  retention_days              = 365
  sampling_percentage         = 100
  disable_ip_masking          = false
  local_authentication_disabled = true
}

firewall_config = {
  firewall_sku                = "Premium"
  firewall_tier               = "Premium"
  enable_dns_proxy            = true
  enable_threat_intel_mode    = true
  enable_diagnostics          = true
}

app_gateway_config = {
  enable_waf              = true
  waf_mode                = "Prevention"
  enable_autoscaling      = true
  autoscale_min_capacity  = 3
  autoscale_max_capacity  = 20
}
```

---

## 6. Deployment Commands

```bash
# Validate configuration with optional variables
terraform validate

# Plan dev environment
terraform plan -var-file="environments/dev/terraform.tfvars"

# Plan with overrides
terraform plan -var-file="environments/prod/terraform.tfvars" -var="firewall_config.enable_threat_intel_mode=true"

# Apply configuration
terraform apply -var-file="environments/prod/terraform.tfvars"

# View computed values
terraform output

# Destroy (careful!)
terraform destroy -var-file="environments/dev/terraform.tfvars" -auto-approve
```

---

## 7. Tips & Best Practices

1. **Use Environment-Specific Files:**
   - Keep separate tfvars for dev, staging, production
   - Avoid hard-coding sensitive values

2. **Version Control:**
   - Commit terraform.tfvars to git (use `.gitignore` for secrets)
   - Use git to track configuration changes

3. **Testing:**
   - Always run `terraform plan` before `terraform apply`
   - Test optional variables in dev first

4. **Security:**
   - Use Azure Key Vault for sensitive values
   - Use `sensitive = true` in variables.tf

5. **Documentation:**
   - Document custom configurations
   - Comment reasoning for non-default values

---

For detailed information, see:
- [OPTIONAL-VARIABLES-GUIDE.md](OPTIONAL-VARIABLES-GUIDE.md) - Detailed variable documentation
- [IMPLEMENTATION-GUIDE.md](IMPLEMENTATION-GUIDE.md) - Deployment steps
- [PROJECT-STRUCTURE.md](PROJECT-STRUCTURE.md) - Project organization
