variable "aws_region" {
  description = "The AWS region to create resources in."
  type        = string
}

variable "env" {
  description = "The environment name."
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "A list of CIDR blocks for the public subnets."
  type        = list(string)
}