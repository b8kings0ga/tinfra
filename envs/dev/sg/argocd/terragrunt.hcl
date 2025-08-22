// This configuration is for local deployment and does not include the root configuration
// to avoid conflicts with the AWS provider.
remote_state {
  backend = "local"
  config = {
    path = "terraform.tfstate"
  }
}

terraform {
  source = "../../../../modules/argocd"
}

// Use tflocal for local execution against a local k8s cluster
terraform_binary = "tflocal"

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "kubernetes" {
  config_path = "~/.kube/config"
}

provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config"
  }
}
EOF
}
