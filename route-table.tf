resource "aws_route_table" "rt_public" {
  vpc_id = aws_vpc.vpc_lab.id

  route {
    cidr_block = aws_vpc.vpc_lab.cidr_block
    gateway_id = "local"
  }
}

resource "aws_route_table_association" "rt-association" {
  count          = length(aws_subnet.subnet_public)
  subnet_id      = aws_subnet.subnet_public[count.index].id
  route_table_id = aws_route_table.rt_public.id
}