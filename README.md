<div align="center">

# Azure Hub-and-Spoke Landing Zone

**Modular, Zero-Trust Cloud Foundation provisioned with Terraform & Azure DevOps**

[[![Terraform CI Validation](../../actions/workflows/terraform-ci.yml/badge.svg)](../../actions/workflows/terraform-ci.yml)

</div>

---

> [!IMPORTANT]
> **Security & Data Sovereignty by Design:** Deployed in `germanywestcentral` (Frankfurt) for DSGVO / GDPR compliance with public PaaS access disabled.

## Architecture Overview

![Azure Hub-and-Spoke Architecture](docs/architecture-overview.png)

## Infrastructure Specifications

* **Topology:** Dual-VNet Hub-and-Spoke (`10.0.0.0/16` Hub / `10.1.0.0/16` Spoke) with bidirectional VNet peering.
* **Perimeter Security:** Stateful Network Security Group (`DenyInternetInbound`) enforced at `set-workload` and `snet-workload`.
* **Data & Secret Protection:** Hardened Azure Key Vault (`public_network_access_enabled = false`) exposed exclusively via Private Endpoint (`10.1.2.4`).
* **DNS & Identity:** Linked `privatelink.vaultcore.azure.net` Private DNS Zone + User-Assigned Managed Identity (`Key Vault Secrets User` RBAC).
* **Quality Assurance:** Automated ci pipelines on **GitHub Actions** (`fmt`, `validate`, `terraform test`) and **Azure DevOps**

## Repository Structure

| Path | Description |
| :--- | :--- |
| `.github/workflows/terraform-ci.yml` | Automated CI pipeline running `fmt`, `init`, `validate`, and `terraform test` |
| `.azure-pipelines/deploy-infra.yml` | Enterprise Azure DevOps YAML validation pipeline |
| `docs/architecture-overview.png` | Systems reference architecture diagram |
| `terraform/main.tf` | Root orchestration connecting Resource Group, Network, and Security modules |
| `terraform/modules/network/` | Reusable module for VNets, Subnets, Peering, NSGs, and Private DNS |
| `terraform/modules/security/` | Reusable module for hardened Key Vault, Private Endpoint, and RBAC |
| `terraform/tests/landing_zone.tftest.hcl` | Native Terraform unit tests verifying DSGVO region and naming |

<details>
<summary><b>Quick Start: Local Validation & Unit Testing</b></summary>

```bash
cd terraform
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
terraform test
```

</details>
