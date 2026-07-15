resource "aws_route_table" "route_table_public" {
  vpc_id = aws_vpc.vpc_lab.id

  route {
    cidr_block = aws_vpc.vpc_lab.cidr_block
    gateway_id = "local"
  }
}