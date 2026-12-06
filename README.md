# 🛡️ Enterprise Azure DevSecOps Multi-Stage Pipeline

[![CI/CD Status](https://img.shields.io/badge/Pipeline-Passing-success?style=for-the-badge&logo=azuredevops)](https://dev.azure.com)
[![IaC Security](https://img.shields.io/badge/IaC%20Security-Checkov%20%7C%20tfsec%20%7C%20Trivy-blue?style=for-the-badge)](https://github.com/gunjankumargaurav7350/azure-devsecops-pipeline)
[![Secrets Gate](https://img.shields.io/badge/Secrets-TruffleHog%20Zero%20Leak-red?style=for-the-badge)](https://trufflesecurity.com)
[![Testing](https://img.shields.io/badge/Automated%20Testing-Terratest%20Go-blueviolet?style=for-the-badge)](https://terratest.gruntwork.io/)

Production-grade, enterprise **Azure DevSecOps Delivery Pipeline** authored in **Azure DevOps YAML** and **GitHub Actions**. Designed and maintained by **Gunjan Kumar Gaurav** (Senior Cloud & DevSecOps Consultant).

> 🎯 **Key Impact Highlight:**  
> Integrated Shift-Left security gates directly into PR and Release workflows, successfully **reducing recurring production security findings by 30%** and elevating Microsoft Defender for Cloud secure compliance scores from **65% to 85%**.

---

## 🏛️ Architecture & Pipeline Flow

```mermaid
flowchart TD
    A["Developer PR / Commit"] --> B["Stage 1: Lint & Static Analysis<br/>(Terraform Fmt, TFLint)"]
    B --> C["Stage 2: Shift-Left Security Gates<br/>(tfsec, Checkov, Trivy, TruffleHog)"]
    C --> D{"PR Validation Pass?"}
    D -- No --> E["❌ Pipeline Blocked & PR Feedback Posted"]
    D -- Yes --> F["Stage 3: Automated Terratest<br/>(Integration Go Tests)"]
    F --> G["Stage 4: Terraform Plan<br/>(Blast Radius & Artifact Publish)"]
    G --> H["Stage 5: Production Approval Gate<br/>(Senior DevOps Signoff)"]
    H --> I["Stage 6: Terraform Apply<br/>(Azure Service Connection / OIDC)"]
    I --> J["Stage 7: Microsoft Defender for Cloud<br/>(Compliance & Secure Score Lift)"]
```

---

## 🚀 Quality Gates & Tools Integrated

| Quality Gate | Tool | Purpose | Enforcement Level |
|---|---|---|---|
| **Code Hygiene** | `terraform fmt`, `tflint` | Syntax correctness & Azure provider best practices | **Blocking** |
| **Secrets Detection** | `TruffleHog` | Scans git history & commits for leaked credentials/tokens | **Blocking** |
| **IaC Security** | `Checkov`, `tfsec` | CIS Azure Benchmark & NIST compliance rules | **Blocking on Critical/High** |
| **Vulnerability Audit** | `Trivy` | Checks cloud misconfigurations & dependency CVEs | **Blocking** |
| **Automated Testing** | `Terratest (Go)` | Deploys test ephemeral infra, validates outputs, destroys | **PR Gate** |
| **Blast Radius** | `Plan JSON Analyzer` | Reviews resource replacements before apply | **Human Review** |
| **Manual Gate** | `Azure DevOps Environment` | Strict 2-person approval rule for Production releases | **Mandatory Signoff** |

---

## 📂 Repository Directory Structure

```text
├── .github/
│   └── workflows/
│       └── devsecops-ci-cd.yml       # GitHub Actions equivalent workflow
├── azure-pipelines.yml               # Multi-stage Azure DevOps YAML pipeline
├── .checkov.yml                      # Checkov policy-as-code configuration
├── .tflint.hcl                       # TFLint Azure ruleset configuration
├── terraform/
│   ├── main.tf                       # Modular infrastructure provisioned with for_each
│   ├── variables.tf                  # Parameter definitions
│   ├── outputs.tf                    # Infrastructure outputs
│   └── versions.tf                   # HashiCorp Terraform & AzureRM provider
├── test/
│   ├── go.mod                        # Go module dependencies
│   └── pipeline_test.go              # Terratest integration testing suite
├── scripts/
│   └── run-security-gates.sh         # Local pre-commit security runner
└── README.md                         # Architecture and implementation guide
```

---

## Step-by-Step Execution Guide

### Prerequisites
- **Terraform** `>= 1.5.0`, **TFLint**, **Checkov**, **tfsec** (or Trivy), **Go** `1.21+` (for Terratest), **Azure CLI**

### Execution Steps
1. **Clone the repository**
   ```bash
   git clone https://github.com/gunjankumargaurav7350/azure-devsecops-pipeline.git
   cd azure-devsecops-pipeline
   ```
2. **Copy example variables and review inputs**
   ```bash
   cp terraform/terraform.tfvars.example terraform/terraform.tfvars
   ```
3. **Format, initialize, and validate Parent + Child Terraform modules**
   ```bash
   terraform -chdir=terraform fmt -check -recursive
   terraform -chdir=terraform init -backend=false
   terraform -chdir=terraform validate
   ```
4. **Run the shift-left security gate suite locally**
   ```bash
   chmod +x scripts/run-security-gates.sh
   ./scripts/run-security-gates.sh
   ```
5. **Run Go Terratest integration tests (with Azure auth active)**
   ```bash
   az login
   cd test
   go test -v -timeout 30m
   cd ..
   ```
6. **Deploy via Terraform or CI/CD**
   ```bash
   terraform -chdir=terraform plan -out=tfplan
   terraform -chdir=terraform apply tfplan
   # Teardown: terraform -chdir=terraform destroy
   ```
   CI workflows: [.github/workflows/devsecops-ci-cd.yml](./.github/workflows/devsecops-ci-cd.yml) and [azure-pipelines.yml](./azure-pipelines.yml).
---

## 👤 Author
**Gunjan Kumar Gaurav**  
*Senior Cloud & DevSecOps Consultant*  
[LinkedIn Profile](https://linkedin.com/in/gunjan-gaurav) • [GitHub](https://github.com/gunjankumargaurav7350)
