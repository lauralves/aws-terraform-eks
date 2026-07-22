resource "terraform_data" "apply_namespace" {
  depends_on = [
    aws_eks_node_group.node_group
  ]

  provisioner "local-exec" {
    command = "kubectl apply -f k8s/namespace.yaml"
  }
}

resource "terraform_data" "apply_nginx" {
  depends_on = [
    terraform_data.apply_namespace
  ]

  provisioner "local-exec" {
    command = <<EOT
      kubectl apply -f k8s/deployment.yaml
      kubectl apply -f k8s/service.yaml
    EOT
  }
}