variable "namespace" {
  description = "The namespace to deploy ArgoCD into."
  type        = string
  default     = "argocd"
}

variable "chart_version" {
  description = "The version of the ArgoCD Helm chart to use."
  type        = string
  default     = "8.3.0"
}
variable "kubeconfig" {
  description = "The kubeconfig file to use to connect to the cluster."
  type        = string
  default     = null
}