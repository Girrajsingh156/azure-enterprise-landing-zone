# Enterprise Azure Landing Zone Architecture

## 1. Design Principles
- **Multi-Environment Isolation:** Dedicated Terraform root configurations and isolated remote state keys for `dev`, `uat`, and `prod`.
- **Hub-Spoke Connectivity:** Centralized shared services (Azure Firewall, Bastion, VPN/ExpressRoute Gateway) in the Hub VNet peered to environment Spokes.
- **Zero-Secret Identity:** Workloads authenticate using User-Assigned Managed Identities (`Microsoft.ManagedIdentity/userAssignedIdentities`) and retrieve secrets via Azure Key Vault RBAC.
- **Policy-Driven Governance:** Tagging compliance (`Environment`, `Owner`, `CostCenter`, `ManagedBy`) and allowed Azure regions enforced at Resource Group/Subscription scope.

## 2. IP Addressing Plan

| Environment | VNet CIDR | App Subnet | Data Subnet | Hub Peering |
| :--- | :--- | :--- | :--- | :--- |
| **Hub** | `10.0.0.0/16` | Firewall `10.0.1.0/26` | Bastion `10.0.2.0/26` | Core Hub |
| **Dev Spoke** | `10.10.0.0/16` | `10.10.1.0/24` | `10.10.2.0/24` | Peered to Hub |
| **UAT Spoke** | `10.20.0.0/16` | `10.20.1.0/24` | `10.20.2.0/24` | Peered to Hub |
| **Prod Spoke** | `10.30.0.0/16` | `10.30.1.0/24` | `10.30.2.0/24` | Peered to Hub |

## 3. Security Baseline
1. **NSG Deny-by-Default Posture:** Explicit allow rules for HTTPS (`443`) and internal Hub traffic; internet ingress blocked on Data subnets.
2. **Key Vault Hardening:** `soft_delete_retention_days = 90`, `purge_protection_enabled = true`, RBAC authorization model.
3. **Remote State Hardening:** Storage Account enforces `min_tls_version = "TLS1_2"`, blob versioning, and 30-day container/blob soft delete.
