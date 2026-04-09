output "cluster_name" {
  description = "Name of the Kind cluster"
  value       = kind_cluster.pulseboard.name
}

output "cluster_endpoint" {
  description = "Kubernetes API endpoint"
  value       = kind_cluster.pulseboard.endpoint
}

output "namespaces" {
  description = "Created namespaces"
  value = [
    kubernetes_namespace.app.metadata[0].name,
    kubernetes_namespace.monitoring.metadata[0].name,
    kubernetes_namespace.ingress.metadata[0].name
  ]
}