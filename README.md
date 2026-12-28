# terraform-aws (VQAiX)

A Terraform + AWS infrastructure lab that provisions a VPC, subnet, security group, and availability zone configuration, with AWS CodeBuild pipelines for `terraform plan` and `terraform apply`.

## What's inside

- `main.tf` — AWS infrastructure (VPC, subnet, security group, AZ)
- `variables.tf` — configurable AWS parameters
- `outputs.tf` — outputs for VPC, subnet, security group, AZ
- `backend.tf` — remote state backend configuration
- `buildspec-plan.yml` / `buildspec-apply.yml` — CodeBuild specs for plan/apply automation

## Purpose

Personal lab for learning and demonstrating Terraform + AWS IaC workflows, including CI/CD-driven plan/apply via CodeBuild. Intended as a minimal, readable reference for others learning AWS IaC.
