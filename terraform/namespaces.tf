resource "kubernetes_namespace" "app" {
  metadata {
    name = "pulseboard"
    labels = {
      environment = var.environment
      managed-by  = "terraform"
    }
  }

  depends_on = [kind_cluster.pulseboard]
}

resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = "monitoring"
    labels = {
      environment = var.environment
      managed-by  = "terraform"
    }
  }

  depends_on = [kind_cluster.pulseboard]
}

resource "kubernetes_namespace" "ingress" {
  metadata {
    name = "ingress-nginx"
    labels = {
      environment = var.environment
      managed-by  = "terraform"
    }
  }

  depends_on = [kind_cluster.pulseboard]
}