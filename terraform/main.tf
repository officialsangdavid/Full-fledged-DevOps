provider "kind" {}

provider "kubernetes" {
  host = kind_cluster.pulseboard.endpoint
  client_certificate     = kind_cluster.pulseboard.client_certificate
  client_key             = kind_cluster.pulseboard.client_key
  cluster_ca_certificate = kind_cluster.pulseboard.cluster_ca_certificate
}
