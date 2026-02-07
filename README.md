# Multi-Cloud Terraform Infrastructure

This project provisions a hybrid cloud infrastructure spanning **AWS** and **GCP** using Terraform. It leverages modular design to deploy virtual machines, object storage, and NoSQL databases in both environments.

## 🏗 Architecture

The infrastructure is divided into two primary modules:

### ☁️ AWS (Amazon Web Services)
*   **Compute**: EC2 Instance (`t2.micro`, Ubuntu 22.04 LTS).
*   **Storage**: S3 Bucket (for logs/backups).
*   **Database**: DynamoDB Table.
*   **Security**: Security Groups allowing SSH (Port 22).

### ☁️ GCP (Google Cloud Platform)
*   **Compute**: Compute Engine VM (`e2-micro`, Ubuntu 22.04 LTS).
*   **Storage**: Google Cloud Storage Bucket.
*   **Database**: Firestore (Native mode).
*   **Security**: VPC Firewall rules allowing SSH (Port 22).

---

## 📂 Project Structure

```text
.
├── main.tf                 # Root entry point: Calls the generic modules
├── variables.tf            # Root variables (e.g., specific regions, keys)
├── outputs.tf              # root outputs (e.g., aggregate IPs)
├── providers.tf            # Provider configurations (AWS & GCP)
├── aws/                    # [Module] AWS Resource Definitions
│   ├── compute.tf          # EC2 & Security Groups
│   ├── s3.tf               # S3 Buckets
│   ├── dynamodb.tf         # DynamoDB Tables
│   ├── variables.tf        # Module-specific inputs
│   └── outputs.tf          # Module-specific outputs
└── gcp/                    # [Module] GCP Resource Definitions
    ├── compute.tf          # GCE VMs & Firewall Rules
    ├── storage.tf          # GCS Buckets
    ├── firestore.tf        # Firestore resources
    ├── variables.tf        # Module-specific inputs
    └── output.tf           # Module-specific outputs
```

---

## 🚀 Setup & Usage

### 1. Prerequisites
*   **[Terraform](https://developer.hashicorp.com/terraform/downloads)** (v1.0+) installed.
*   **AWS Credentials**: Configured via `aws configure` or environment variables (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`).
*   **GCP Credentials**: A Service Account JSON key file.
*   **SSH Key**: A local public/private key pair (default: `~/.ssh/id_ed25519.pub`).

### 2. Configuration
Create a `terraform.tfvars` file to secure your custom configuration. You can start from the example:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your specific values:
```hcl
env                 = "dev"                 # Environment tag
gcp_project_id      = "my-gcp-project-id"   # Your GCP Project ID
ssh_public_key_path = "~/.ssh/id_rsa.pub"   # Path to your public key
ssh_username        = "admin"               # User to create on VMs
```

### 3. Terraform Workflow

#### Other useful commands:
*   `terraform init`: Initializes the working directory, downloads the AWS and GCP providers, and installs the modules.
*   `terraform plan`: Creates an execution plan. It compares your desired state (code) with the actual state (cloud) and shows what actions will be taken.
*   `terraform apply`: Executes the changes. It will create the VMs, Buckets, and DBs.
*   `terraform destroy`: Destroys all resources managed by this project.

---

## 🧠 core Concepts Explained

### Providers
Providers are plugins that allow Terraform to interact with cloud APIs.
*   **AWS Provider**: Configured in `providers.tf`, it handles authentication and regional endpoints for AWS.
*   **GCP Provider**: Configured to use your `credentials.json` to manage Google Cloud resources.

### Modules
We use **Modules** (`aws/` and `gcp/`) to group related resources.
*   **Encapsulation**: The root `main.tf` doesn't need to know *how* an EC2 instance is built, it just calls the `aws` module.
*   **Reusability**: You could theoretically call the `aws` module multiple times to create different environments (staging, prod).

### Variables (`variables.tf`)
Variables allow you to parametrize your configuration. Instead of hardcoding "us-east-1", we use `var.aws_region` so you can change it easily in `terraform.tfvars` without touching the code.

### Outputs (`outputs.tf`)
Outputs let Terraform return data to you after provisioning.
*   **Root Outputs**: We extract specific values from the modules (like `module.aws.ec2_public_ip`) and display them to the user.
*   **Useful Data**: We provide the exact **SSH command** needed to log in to your new servers immediately.

---

## 🔍 Verification

After `terraform apply`, you will see output similar to this:

```text
aws_ec2_ssh_command = "ssh -i ~/.ssh/id_ed25519.pub ubuntu@3.23.12.11"
gcp_vm_ssh_command = "ssh -i ~/.ssh/id_ed25519.pub ubuntu@34.12.11.10"
```

Copy and paste these commands into your terminal to verify access to your new multi-cloud infrastructure.
