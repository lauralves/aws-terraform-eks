resource "aws_security_group" "sg" {
  name = "secgroup-${var.project_name}"
  description = "Used to expose services on internet"
  vpc_id = aws_vpc.vpc_lab.id

  ingress {
    description = "HTTP"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "All"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}