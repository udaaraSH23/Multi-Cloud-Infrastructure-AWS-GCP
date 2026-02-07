# Multi-Cloud Terraform Infrastructure

This Terraform project deploys a multi-cloud infrastructure on **AWS** and **GCP**.

## Architecture

*   **AWS**:
    *   EC2 Instance (Ubuntu 22.04)
    *   S3 Bucket
    *   DynamoDB Table
*   **GCP**:
    *   Compute Engine VM (Ubuntu 22.04)
    *   Cloud Storage Bucket
    *   Firestore Database

## Prerequisites

1.  [Terraform installed](https://developer.hashicorp.com/terraform/downloads) (v1.0+)
2.  AWS Credentials configured (e.g., `~/.aws/credentials` or environment variables).
3.  GCP Credentials (Service Account JSON key).
4.  SSH Key pair (default expects `~/.ssh/id_ed25519.pub`).

## Setup

1.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd helloapp
    ```

2.  **Configure Variables**:
    Copy the example variables file to `terraform.tfvars`:
    ```bash
    cp terraform.tfvars.example terraform.tfvars
    ```
    Edit `terraform.tfvars` and set your `gcp_project_id` and other preferred settings.

3.  **GCP Credentials**:
    Place your GCP Service Account key in the project root as `gcp-key.json` (or update `gcp_credentials_file` variable).
    *Note: `gcp-key.json` is ignored by git.*

4.  **Initialize Terraform**:
    ```bash
    terraform init
    ```

5.  **Plan and Apply**:
    ```bash
    terraform plan
    terraform apply
    ```

## Outputs

After a successful apply, Terraform will output:
*   Public IP of the AWS EC2 instance.
*   Public IP of the GCP VM instance.
*   SSH commands to connect to both.
