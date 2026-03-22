# terraform-aws-webserver-cluster

## What does this module do?
This Terraform module deploys an AWS web server cluster with an Application Load Balancer (ALB), Auto Scaling Group, and Security Group. It is designed for easy reuse in different environments.

## Input Variables
| Name           | Type           | Description                        | Default         |
|----------------|----------------|------------------------------------|-----------------|
| cluster_name   | string         | Name prefix for resources          | n/a (required)  |
| instance_type  | string         | EC2 instance type                  | n/a (required)  |
| min_size       | number         | Minimum number of instances        | n/a (required)  |
| max_size       | number         | Maximum number of instances        | n/a (required)  |
| server_port    | number         | Port for web server                | n/a (required)  |
| egress_cidr    | list(string)   | Allowed egress CIDR blocks         | ["0.0.0.0/0"]  |
| vpc_id         | string         | VPC ID                             | n/a (required)  |
| subnet_ids     | list(string)   | List of subnet IDs                 | n/a (required)  |
| ami_id         | string         | AMI ID for EC2 instances           | n/a (required)  |

## Outputs
| Name           | Description                        |
|----------------|------------------------------------|
| alb_dns_name   | DNS name of the Application Load Balancer |

## Usage Example
```hcl
module "webserver_cluster" {
  source        = "github.com/MerkeyDiav/terraform-aws-webserver-cluster?ref=v0.0.1"
  cluster_name  = "webservers-dev"
  instance_type = "t2.micro"
  min_size      = 2
  max_size      = 4
  server_port   = 80
  egress_cidr   = ["0.0.0.0/0"]
  vpc_id        = "vpc-xxxx"
  subnet_ids    = ["subnet-xxxx", "subnet-yyyy"]
  ami_id        = "ami-xxxx"
}
```

## Known Limitations / Gotchas
- Do not mix inline and separate security group rules.
- Always use the correct AMI for your region.
- Make sure subnets are in the same VPC as vpc_id.

---
For more details, see the module source files.