variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "project_name" {
  type    = string
  default = "terraform-eks-production-basics"
}

variable "cluster_name" {
  type    = string
  default = "eks-prod-basic"
}

variable "cluster_version" {
  type    = string
  default = "1.34"
}

variable "vpc_cidr" {
  type    = string
  default = "10.80.0.0/16"
}

variable "azs" {
  type    = list(string)
  default = ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnets" {
  type    = list(string)
  default = ["10.80.1.0/24", "10.80.2.0/24"]
}

variable "private_subnets" {
  type    = list(string)
  default = ["10.80.11.0/24", "10.80.12.0/24"]
}

variable "instance_types" {
  type    = list(string)
  default = ["t3.small"]
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 2
}

variable "desired_size" {
  type    = number
  default = 1
}