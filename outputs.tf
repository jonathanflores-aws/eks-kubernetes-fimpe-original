output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks_cluster.cluster_name
}

output "cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = module.eks_cluster.cluster_endpoint
}

output "cluster_certificate_authority" {
  description = "EKS cluster certificate authority data"
  value       = module.eks_cluster.cluster_certificate_authority
  sensitive   = true
}

output "node_group_name" {
  description = "Name of the managed node group"
  value       = module.eks_cluster.node_group_name
}

output "alb_controller_role_arn" {
  description = "IAM role ARN for the AWS Load Balancer Controller"
  value       = module.eks_addons.alb_controller_role_arn
}
