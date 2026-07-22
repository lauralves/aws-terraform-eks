resource "helm_release" "nginx" {
  name             = "nginx"
  chart            = "${path.module}/helm"

  namespace        = "nginx"
  create_namespace = true

  depends_on = [
    aws_eks_node_group.node_group
  ]
}