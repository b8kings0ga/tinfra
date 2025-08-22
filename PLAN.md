# Infrastructure Plan for `tinfra`

This document outlines the infrastructure plan for the `tinfra` repository, which uses Terraform and Terragrunt to manage an EKS cluster on LocalStack.

## 1. AWS Resources

The following AWS resources will be provisioned to support the EKS cluster:

*   **VPC:** A dedicated Virtual Private Cloud (VPC) to isolate the network resources.
*   **Subnets:** Public and private subnets across multiple Availability Zones for high availability.
*   **Internet Gateway:** To provide internet access to the public subnets.
*   **NAT Gateway:** To allow resources in private subnets to access the internet.
*   **EKS Cluster:** The managed Kubernetes cluster.
*   **EKS Node Group:** A group of EC2 instances that will serve as worker nodes for the cluster.
*   **IAM Roles:**
    *   An IAM role for the EKS cluster itself.
    *   An IAM role for the EKS worker nodes.

## 2. Terraform and Terragrunt Structure

The repository will be structured to promote reusability and maintainability.

### Terraform Modules

We will create the following Terraform modules under the `modules/` directory:

*   `modules/vpc`: To create the VPC, subnets, and related networking resources.
*   `modules/eks`: To create the EKS cluster and its node groups.

### Terragrunt Configuration

Terragrunt will be used to orchestrate the deployment of the Terraform modules. The configuration will be structured as follows:

```
├── terragrunt.hcl
└── envs
    └── local
        ├── vpc
        │   └── terragrunt.hcl
        └── eks
            └── terragrunt.hcl
```

*   `terragrunt.hcl` (root): Contains common configurations for the LocalStack provider and backend.
*   `envs/local/vpc/terragrunt.hcl`: Defines the inputs for the `vpc` module for the local environment.
*   `envs/local/eks/terragrunt.hcl`: Defines the inputs for the `eks` module for the local environment and declares a dependency on the `vpc` module.

## 3. Provisioning Steps

To provision the infrastructure, follow these steps:

1.  **Initialize Terragrunt:**
    ```bash
    terragrunt run-all init
    ```

2.  **Apply the configuration:**
    ```bash
    terragrunt run-all apply
    ```

    Terragrunt will automatically resolve the dependency graph and provision the VPC before the EKS cluster.

3.  **Verify the deployment:**
    *   Check the created resources in the LocalStack dashboard.
    *   Configure `kubectl` to connect to the new EKS cluster.