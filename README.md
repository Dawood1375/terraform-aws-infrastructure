# Terraform AWS Infrastructure

A modular AWS infrastructure project built using Terraform. This project provisions a secure AWS network with public and private subnets, EC2 instances, security groups, routing, and a private PostgreSQL RDS database.

## Architecture

```mermaid
flowchart TB
    Internet((Internet)) --> IGW[Internet Gateway]
    IGW --> PublicRT[Public Route Table]

    subgraph VPC["AWS VPC - 10.0.0.0/16"]
        subgraph Public["Public Subnet - 10.0.1.0/24"]
            Web[Public EC2<br/>Nginx + Bastion Host]
        end

        subgraph Private["Private Subnets"]
            App[Private EC2<br/>10.0.2.242]
            RDS[(PostgreSQL RDS<br/>Private Database)]
        end

        App -->|TCP 5432| RDS
    end

    PublicRT --> Web
    Web -.->|SSH Agent Forwarding| App
```

## AWS Services Used

- **Amazon VPC:** Isolated virtual network.
- **Public and Private Subnets:** Network segmentation across two Availability Zones.
- **Internet Gateway:** Internet connectivity for the public subnet.
- **Route Tables:** Control network traffic routing.
- **Security Groups:** Control inbound and outbound traffic.
- **Amazon EC2:** Public Nginx server and private application server.
- **Amazon RDS:** Private PostgreSQL database.
- **Terraform:** Infrastructure as Code.

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| AWS Region | ap-south-1 (Mumbai) |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet 1 | 10.0.2.0/24 |
| Private Subnet 2 | 10.0.3.0/24 |
| Public EC2 | t3.micro |
| Private EC2 | t3.micro |
| Database | PostgreSQL |
| RDS Instance | db.t3.micro |
| Database Storage | 20 GB gp3 |
| NAT Gateway | Not configured |

## Security Design

- Public EC2 is accessible through SSH from the administrator's IP.
- Private EC2 has no public IP address.
- Private EC2 accepts SSH only from the public EC2 security group.
- RDS accepts PostgreSQL connections only from the private EC2 security group.
- RDS is not publicly accessible.
- SSH Agent Forwarding is used to access the private EC2 through the bastion without copying the private key.
- No NAT Gateway is configured to avoid unnecessary costs.

Private EC2 communicates with RDS through the VPC's private network. NAT Gateway is not required for this communication.

## Project Structure

```text
terraform-aws-infrastructure/
│
├── environments/
│   └── dev/
│       ├── ami.tf
│       ├── main.tf
│       ├── outputs.tf
│       ├── provider.tf
│       ├── variables.tf
│       └── .terraform.lock.hcl
│
└── modules/
    ├── ec2/
    ├── igw/
    ├── private-ec2/
    ├── rds/
    ├── route-tables/
    ├── security-groups/
    ├── subnets/
    └── vpc/
```

Each module has its own resource configuration, input variables, and outputs to encourage reusable infrastructure code.

## Prerequisites

- AWS account
- AWS CLI
- Terraform
- AWS credentials configured locally
- EC2 key pair named `terraform-dev-key` in `ap-south-1`

Never commit AWS credentials, private keys, database passwords, or Terraform state files.

## Deployment

Clone the repository:

```bash
git clone https://github.com/Dawood1375/terraform-aws-infrastructure.git

cd terraform-aws-infrastructure
```

Format the Terraform files:

```bash
terraform fmt -recursive
```

Initialize Terraform:

```bash
cd environments/dev
terraform init
```

Validate the configuration:

```bash
terraform validate
```

### Configure the Database Password

Set the RDS password securely through an environment variable:

```bash
read -s -p "Enter RDS password: " TF_VAR_db_password
echo
export TF_VAR_db_password
```

Use a strong password. AWS does not allow `/`, `@`, `"`, or spaces in this RDS master password.

### Review and Deploy

```bash
terraform plan
terraform apply
```

Review the proposed changes before confirming the deployment.

### View Infrastructure Outputs

```bash
terraform output
```

## Accessing the Private EC2

The private EC2 has no public IP. Access it through the public EC2 bastion using SSH Agent Forwarding.

On your local machine:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/terraform-dev-key.pem

ssh -A -i ~/terraform-dev-key.pem ec2-user@<PUBLIC_EC2_IP>
```

From the public EC2:

```bash
ssh ec2-user@<PRIVATE_EC2_PRIVATE_IP>
```

This avoids copying the private SSH key to the bastion. Only use agent forwarding with a trusted bastion host.

## PostgreSQL Connectivity

The private EC2 connects to PostgreSQL using the private RDS endpoint on port 5432.

Test TCP connectivity:

```bash
timeout 5 bash -c '</dev/tcp/<RDS_ENDPOINT>/5432' \
  && echo "PostgreSQL connection successful" \
  || echo "Connection failed"
```

This verifies network reachability, not database authentication.

## Cleanup

To avoid unnecessary AWS charges, destroy the infrastructure when it is no longer needed.

From the development environment directory:

```bash
terraform destroy
```

Review the destruction plan before confirming.

**Warning:** The current RDS configuration skips the final snapshot and has deletion protection disabled. Destroying it permanently deletes the database and its data. Back up anything important first.

## Important Security Notes

- Terraform state files can contain sensitive information, including database passwords.
- State files and `.tfvars` files are excluded through `.gitignore`.
- `.terraform.lock.hcl` is committed to maintain consistent provider selections.
- The project currently uses local Terraform state.
- A secured remote backend should be configured before collaborative or production use.
- IAM permissions should be tightened using least privilege before production deployment.
- AWS resources may incur charges. Check your account's Free Plan credits and AWS billing before deploying.

## Future Improvements

- Remote Terraform state using an encrypted S3 backend.
- Separate development and production environments.
- Ansible automation for EC2 configuration.
- Optional NAT Gateway module.
- Application deployment with PostgreSQL integration.
- CI pipeline for Terraform formatting, validation, and plan checks.

---

**Author:** Dawood Ashraf

**GitHub:** https://github.com/Dawood1375
