output "cluster_name" {
  description = "The name of the EKS cluster."
  value       = module.eks.cluster_id
}

output "kubeconfig" {
  description = "The kubeconfig file to connect to the EKS cluster."
  value       = module.eks.kubeconfig
  sensitive   = true
}