# Task 3 - Infrastructure as Code with Terraform

## Project Overview
This project demonstrates Infrastructure as Code (IaC) using Terraform and Docker.

Terraform provisions an Nginx Docker container locally.

## Technologies
- Terraform v1.16.4
- Docker Engine v29.8.2
- Docker Provider v4.7.0
- Nginx Alpine
- RHEL 9.8

## Infrastructure
- Container: terraform-day3-nginx
- Docker image: nginx:alpine
- Container port: 80
- Host port: 8085
- Application URL: http://localhost:8085

## Implementation

1. Initialize Terraform: `terraform init`
2. Validate configuration: `terraform validate`
3. Review infrastructure plan: `terraform plan`
4. Create resources: `terraform apply`
5. Verify container: `docker ps`
6. Test Nginx: `curl -I http://localhost:8085`
7. Inspect state: `terraform state list`
8. Remove resources: `terraform destroy`

## Results

- Terraform successfully initialized the Docker provider.
- Configuration validation passed.
- Terraform created the Nginx image and container.
- Nginx returned HTTP 200 OK.
- Terraform state was inspected successfully.
- Both Terraform-managed resources were destroyed successfully.
- The Nginx image was retained locally using keep_locally = true.
- Existing Docker containers remained running.

## Project Files

- main.tf - Terraform configuration.
- .gitignore - Excludes temporary files and Terraform state.
- .terraform.lock.hcl - Locks provider version and checksums.
- execution-logs/ - Contains terminal verification logs.

## Conclusion

Successfully completed the Terraform infrastructure lifecycle:
Initialization, validation, planning, provisioning, verification, state inspection, and destruction.
