# 🚀 AWS Infrastructure Automation Using Terraform & Jenkins CI/CD

## 📌 Project Overview

This project demonstrates AWS infrastructure automation using Terraform (Infrastructure as Code) and Jenkins CI/CD.

The infrastructure is provisioned on AWS using reusable Terraform modules. Jenkins automates the Terraform workflow, including initialization, planning, manual approval, and infrastructure deployment.

## 🏗️ Project Architecture

```text
       Developer
           |
           v
        GitHub
           |
           v
     GitHub Webhook
           |
           v
         Jenkins
           |
           v
    Terraform Init
           |
           v
   Terraform Validate
           |
           v
     Terraform Plan
           |
           v
    Manual Approval
           |
           v
    Terraform Apply
           |
           v
      AWS Cloud
           |
     +-----+-----+
     |     |     |
     v     v     v
    EC2   VPC    S3
```

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud Infrastructure |
| Terraform | Infrastructure as Code |
| Jenkins | CI/CD Automation |
| Git | Version Control |
| GitHub | Source Code Management |
| Linux | Execution Environment |

## ☁️ AWS Services

| AWS Service | Purpose |
|---|---|
| Amazon EC2 | Virtual Server Provisioning |
| Amazon VPC | Network Infrastructure |
| Amazon S3 | Cloud Storage |

## ⚙️ Project Workflow

1. Developer creates Terraform configuration files.
2. Code is pushed to the GitHub repository.
3. GitHub Webhook triggers Jenkins automatically.
4. Jenkins checks out the latest source code.
5. Terraform Init initializes the working directory.
6. Terraform Validate checks the configuration syntax.
7. Terraform Plan generates the infrastructure execution plan.
8. Manual approval is required before deployment.
9. Terraform Apply provisions the AWS infrastructure.
10. AWS resources are created based on the Terraform configuration.

## 📂 Project Structure

```text
terraform-aws-infrastructure-automation/
│
├── environment/
│   │
│   ├── dev/
│   │   ├── backend.tf
│   │   ├── main.tf
│   │   └── variables.tf
│   │
│   ├── qa/
│   │   ├── backend.tf
│   │   ├── main.tf
│   │   └── variables.tf
│   │
│   └── production/
│
├── module/
│   │
│   ├── ec2/
│   ├── s3/
│   └── vpc/
│
├── Jenkinsfile
├── .gitignore
└── README.md
```

## 🔄 Jenkins CI/CD Integration

- Integrated Terraform with Jenkins.
- Configured Jenkins pipeline using Jenkinsfile.
- Automated Terraform initialization.
- Generated Terraform execution plans.
- Implemented manual approval before applying changes.
- Automated AWS infrastructure provisioning.

## 🌍 Multi-Environment Configuration

Configured separate Terraform environments:

- **Development:** Infrastructure configuration for Dev.
- **QA:** Infrastructure configuration for testing.
- **Production:** Dedicated environment structure for production deployment.

## 🧩 Terraform Modules

Created reusable Terraform modules to organize infrastructure:

- **EC2 Module:** Automates virtual server provisioning.
- **VPC Module:** Manages AWS networking infrastructure.
- **S3 Module:** Automates AWS storage resource provisioning.

## 🎯 Key Learnings

- Infrastructure as Code (IaC).
- Terraform configuration and workflow.
- Terraform Modules and Variables.
- AWS Infrastructure Provisioning.
- Jenkins Pipeline Automation.
- Terraform Init, Validate, Plan and Apply.
- Manual Approval in CI/CD pipelines.
- Multi-Environment Infrastructure Management.
- Git and GitHub Integration.

## 👨‍💻 Author

**Abdul Saboor**

Aspiring AWS DevOps Engineer

**Skills:** AWS | Terraform | Jenkins | Linux | Git | GitHub | EC2 | VPC | S3

## ⚠️ Disclaimer

This project is developed for learning and practical DevOps experience. Review AWS resources and costs before deploying.