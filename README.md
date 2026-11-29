\# StartTech Infrastructure – Enterprise DevOps Assessment



\## 1. Project Overview



This repository contains the Terraform infrastructure configuration for the StartTech Enterprise DevOps Assessment.



The project provisions the AWS infrastructure required to support a containerised full-stack task management application built with React and Go.



The infrastructure is designed around Amazon Web Services (AWS), Amazon Elastic Kubernetes Service (EKS), Amazon Elastic Container Registry (ECR), Amazon S3 and Amazon ElastiCache for Redis.



Infrastructure provisioning is managed using Terraform, while GitHub Actions provides automated infrastructure validation.



\## 2. Infrastructure Architecture



The planned architecture includes:



| Component | AWS Service / Technology |

|---|---|

| Cloud Provider | Amazon Web Services |

| Infrastructure as Code | Terraform |

| Region | eu-north-1 |

| Networking | Amazon VPC |

| Container Orchestration | Amazon EKS |

| Container Registry | Amazon ECR |

| Frontend Hosting | Amazon S3 |

| Content Delivery | Amazon CloudFront |

| Caching | Amazon ElastiCache for Redis |

| Database Integration | MongoDB Atlas |

| Load Balancing | Application Load Balancer |

| CI/CD | GitHub Actions |

| Kubernetes Package Management | Helm |



\## 3. Planned AWS Resources



The Terraform configuration defines the infrastructure required for the application.



Major resources include:



\- VPC and public/private subnets.

\- Internet Gateway and NAT Gateway.

\- Security groups and networking components.

\- Amazon EKS cluster named `starttech-cluster`.

\- Managed node group named `starttech-node-group`.

\- Amazon ECR repository named `starttech-backend-api`.

\- Amazon S3 frontend hosting bucket.

\- Amazon ElastiCache Redis cluster named `starttech-redis`.

\- IAM roles and policies for EKS and the AWS Load Balancer Controller.



The CloudFront module is also included in the repository for content delivery configuration. Its integration with the root Terraform deployment requires the Application Load Balancer endpoint to be available.



\## 4. Repository Structure



The infrastructure repository contains Terraform modules, configuration files, deployment workflows and supporting resources.



Main directories include:



```text

starttech-infra/

│

├── .github/

│   └── workflows/

│       └── infrastructure-deploy.yml

│

├── terraform/

│   ├── main.tf

│   ├── variables.tf

│   ├── outputs.tf

│   ├── terraform.tfvars.example

│   │

│   └── modules/

│       ├── networking/

│       ├── eks/

│       ├── storage/

│       ├── database/

│       ├── ecr/

│       └── cdn/

│

├── helm/

│

├── iam/

│

└── README.md

```



\## 5. Terraform Configuration



Terraform is used to define and manage the AWS infrastructure.



The configuration separates infrastructure components into reusable modules to improve organisation, maintainability and scalability.



The main Terraform files are:



\- `main.tf`: Defines the infrastructure modules and their relationships.

\- `variables.tf`: Defines configurable infrastructure variables.

\- `outputs.tf`: Defines Terraform output values.

\- `terraform.tfvars.example`: Provides an example of variable configuration.



The AWS deployment region is configured as `eu-north-1`.



\## 6. Prerequisites



Before working with this infrastructure, install:



1\. AWS CLI.

2\. Terraform.

3\. Git.

4\. Helm.

5\. kubectl.



An AWS account and appropriately configured IAM credentials are required for actual infrastructure provisioning.



\## 7. Infrastructure Validation



Navigate to the Terraform directory:



```powershell

cd terraform

```



Initialize Terraform:



```powershell

terraform init

```



Format Terraform files:



```powershell

terraform fmt -check -recursive

```



Validate the configuration:



```powershell

terraform validate

```



Generate an infrastructure execution plan:



```powershell

terraform plan

```



The plan allows users to review proposed infrastructure changes before provisioning.



\## 8. Infrastructure Deployment



After reviewing the Terraform plan, infrastructure can be provisioned with:



```powershell

terraform apply

```



Review the proposed changes and confirm only when deployment is authorised.



\*\*Important:\*\* AWS resources such as EKS clusters, managed worker nodes, NAT Gateways and Redis instances may incur charges. Review estimated costs before deployment.



To remove Terraform-managed resources when they are no longer required:



```powershell

terraform destroy

```



Only run this command when you intend to delete the resources managed by the Terraform configuration.



\## 9. Kubernetes and Helm



Amazon EKS provides the planned Kubernetes environment for running the backend application.



The AWS Load Balancer Controller is configured through Helm.



The Kubernetes deployment configuration is maintained in the separate application repository.



The intended backend deployment uses:



\- Two application replicas.

\- Rolling updates.

\- Container health checks.

\- Kubernetes service discovery.

\- Application Load Balancer ingress integration.



\## 10. Infrastructure CI Workflow



GitHub Actions is configured to automate infrastructure validation.



The Infrastructure CI workflow is located at:



`.github/workflows/infrastructure-deploy.yml`



The workflow performs Terraform formatting and validation checks.



The workflow has successfully completed on GitHub Actions.



\## 11. Security Considerations



The infrastructure follows important security practices:



\- IAM roles and policies are used for AWS permissions.

\- Private networking is used for internal infrastructure components.

\- S3 public access is blocked.

\- Security groups restrict network access.

\- Sensitive credentials must not be committed to GitHub.

\- Terraform state and plan files should not be committed to the repository.

\- Production application secrets should be supplied securely.



\## 12. Deployment Status



The infrastructure configuration has undergone the following checks:



| Task | Status |

|---|---|

| Terraform initialization | Completed |

| Terraform formatting | Passed |

| Terraform validation | Passed |

| Terraform planning | Passed |

| GitHub Actions Infrastructure CI | Successful |

| Actual AWS provisioning | Not performed |

| Live EKS deployment | Not performed |



The Terraform plan previously reported 36 resources to add.



Actual AWS provisioning has not been performed as part of the current repository validation stage.



\## 13. Related Repository



The application source code, Docker configuration, Kubernetes manifests and application CI workflows are maintained separately:



https://github.com/AZIEGBO-CHINEDU-CASMIR/starttech-application



Infrastructure repository:



https://github.com/AZIEGBO-CHINEDU-CASMIR/starttech-infra



\## 14. Conclusion



This repository demonstrates the use of Terraform to design and validate cloud infrastructure for a modern application deployment.



It provides the infrastructure foundation for the StartTech Enterprise DevOps Assessment, with AWS networking, container orchestration, storage, caching and container registry components organised into reusable Terraform modules.

