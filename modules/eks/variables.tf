variable "aws_region" {
  description = "The AWS region to create resources in."
  type        = string
}

variable "env" {
  description = "The environment name."
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC to deploy the EKS cluster into."
  type        = string
}

variable "subnet_ids" {
  description = "A list of subnet IDs to deploy the EKS cluster into."
  type        = list(string)
}