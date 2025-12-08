# =============================================
# VPC & Environment
# =============================================
variable "vpc_cidrblock" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "192.168.0.0/16"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "staging"
}

variable "create_subnet" {
  description = "Flag to create a subnet"
  type        = bool
  default     = true
}

variable "countsub" {
  description = "Number of subnets to create"
  type        = number
  default     = 2
}

variable "create_elastic_ip" {
  description = "Flag to create Elastic IPs"
  type        = bool
  default     = true
}

# =============================================
# EKS Node Group
# =============================================
variable "desired_size" {
  description = "Desired size of the EKS node group"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum size of the EKS node group"
  type        = number
  default     = 6
}

variable "min_size" {
  description = "Minimum size of the EKS node group"
  type        = number
  default     = 2
}

variable "instance_types" {
  type        = list(string)
  default     = ["t3.small"]
}

variable "capacity_type" {
  type    = string
  default = "ON_DEMAND"
}

variable "eks_version" {
  type    = string
  default = "1.32"
}

variable "ami_type" {
  type    = string
  default = "AL2_x86_64"
}

variable "label_one" {
  type    = string
  default = "system"
}

# =============================================
# DNS & Domain (Cloudflare + Route 53 Delegation)
# =============================================
variable "domain-name" {
  description = "Your main domain managed in Cloudflare (e.g. digitalwitchbank.com)"
  type        = string
  default     = "saintdecade.cloud"
}


variable "cloudflare_api_token" {
  description = "Cloudflare API token with Zone:DNS:Edit permission on the root domain"
  type        = string
  default     = "ndLTMYbkrTJwdAKtY3krZqukIUKLsJvV6qmVDKYF"
  sensitive   = true
}

# =============================================
# RDS Database
# =============================================
variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "db_allocated_storage" {
  type    = number
  default = 20
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_name" {
  type    = string
  default = "bankdb"
}

# =============================================
# EKS & ECR
# =============================================
variable "cluster_name" {
  type    = string
  default = "digitalwitch-eks"
}

variable "repository_name" {
  type    = string
  default = "bank-app"
}

variable "email" {
  description = "Email for ACM certs and alerts"
  type        = string
  default     = "@"
}

# =============================================
# Remove old unused variables (clean up)
# =============================================
# We don't need these anymore — fully replaced by Cloudflare + Route53 delegation
# zone_name & domain-name variables are deleted