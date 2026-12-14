# Azure Enterprise Landing Zone (Terraform & Bicep)

[![IaC](https://img.shields.io/badge/IaC-Terraform%20%7C%20Bicep-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://developer.hashicorp.com/terraform)
[![Cloud](https://img.shields.io/badge/Azure-Landing%20Zone-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/)
[![Network](https://img.shields.io/badge/Topology-Hub--Spoke-00D2FF?style=for-the-badge)](#architecture-diagram)
[![Governance](https://img.shields.io/badge/Governance-Azure%20Policy%20%26%20RBAC-A78BFA?style=for-the-badge)](#governance--security-controls)

Production-grade, modular **Azure Enterprise Landing Zone** implementation using **Terraform** and **Bicep**, supporting isolated **Dev**, **UAT**, and **Production** environments with Hub-Spoke networking, Azure Key Vault, Managed Identity, RBAC, Azure Policy tagging enforcement, and remote state management.

---

## Architecture Diagram

```mermaid
graph TD
    MG[Azure Management Group Hierarchy] --> POL[Azure Policy & Tag Enforcement]
    MG --> RBAC[Azure RBAC Role Assignments]

    subgraph HUB["Hub Network (Platform Connectivity)"]
        HVNET[Hub VNet 10.0.0.0/16]
        FW[AzureFirewallSubnet 10.0.1.0/26]
        BAS[AzureBastionSubnet 10.0.2.0/26]
        GW[GatewaySubnet 10.0.3.0/27]
        HVNET --> FW
        HVNET --> BAS
        HVNET --> GW
    end

    subgraph SPOKE["Spoke Environments (Dev / UAT / Prod)"]
        SVNET[Spoke VNet 10.x.0.0/16]
        APP[App Subnet + NSG]
        DATA[Data Subnet + NSG]
        KV[Azure Key Vault RBAC]
        MI[User-Assigned Managed Identity]
        SVNET --> APP
        SVNET --> DATA
        APP --> MI
        MI --> KV
    end

    subgraph STATE["Remote Terraform State"]
        SA[Azure Storage Account TLS 1.2]
        BLOB[Blob Container tfstate]
        SA --> BLOB
    end

    HVNET <-->|VNet Peering| SVNET
    POL --> SPOKE
    RBAC --> KV
```

---

## Repository Structure

```text
azure-enterprise-landing-zone/
├── bootstrap/
│   └── backend-state/
│       ├── main.tf                  # Remote state Storage Account, versioning & lock
│       ├── variables.tf
│       └── outputs.tf
├── terraform/
│   ├── modules/
│   │   ├── network-hub-spoke/       # Hub-Spoke VNets, Subnets, NSGs & VNet Peering
│   │   ├── security-identity/       # Key Vault (RBAC + Purge Protection) & Managed Identity
│   │   └── governance-policy/       # Azure Policy tag enforcement & RBAC automation
│   └── environments/
│       ├── dev/                     # Dev environment root module + backend.tf
│       ├── uat/                     # UAT environment root module + backend.tf
│       └── prod/                    # Prod environment root module + backend.tf
├── bicep/
│   ├── main.bicep                   # Subscription/RG Bicep orchestrator
│   ├── modules/
│   │   ├── network.bicep
│   │   ├── keyvault.bicep
│   │   └── policy-tags.bicep
│   └── parameters/
│       ├── dev.bicepparam
│       ├── uat.bicepparam
│       └── prod.bicepparam
├── scripts/
│   └── validate-iac.ps1             # Automated fmt, validate & bicep build verification
└── docs/
    └── architecture.md              # Enterprise Landing Zone design documentation
```

---

## Governance & Security Controls

| Domain | Implementation Standard |
| :--- | :--- |
| **Network Topology** | Hub-Spoke VNet peering with dedicated `AzureFirewallSubnet`, `AzureBastionSubnet`, `GatewaySubnet`, and workload NSGs |
| **Secrets & Identity** | Azure Key Vault with `enable_rbac_authorization = true`, soft delete, purge protection, and User-Assigned Managed Identity |
| **Remote State** | Azure Storage Account with TLS 1.2, blob versioning, soft delete, and environment-isolated state keys (`dev.tfstate`, `uat.tfstate`, `prod.tfstate`) |
| **RBAC & Access** | Least-privilege role assignments scoped to Resource Groups and Key Vault via `azurerm_role_assignment` |
| **Policy & Tagging** | Enforced mandatory tags (`Environment`, `Owner`, `CostCenter`, `ManagedBy`) and region allow-lists via Azure Policy |

---

## Quick Start

### 1. Bootstrap Remote State Backend
```bash
cd bootstrap/backend-state
terraform init
terraform plan -out=bootstrap.tfplan
terraform apply bootstrap.tfplan
```

### 2. Provision an Environment (Terraform)
```bash
cd terraform/environments/dev
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -var-file="terraform.tfvars" -out=dev.tfplan
terraform apply dev.tfplan
```

### 3. Deploy Using Bicep
```bash
az deployment group what-if \
  --resource-group rg-lz-dev-core \
  --template-file bicep/main.bicep \
  --parameters bicep/parameters/dev.bicepparam

az deployment group create \
  --resource-group rg-lz-dev-core \
  --template-file bicep/main.bicep \
  --parameters bicep/parameters/dev.bicepparam
```

### 4. Run Automated IaC Validation
```powershell
pwsh ./scripts/validate-iac.ps1
```
