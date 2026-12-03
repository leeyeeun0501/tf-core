resource "aws_eip" "nat_a" {
  domain = "vpc"

  tags = {
    Name = "${local.namespace}-eip-nat-a"
  }
}

resource "aws_nat_gateway" "public_a" {
  allocation_id = aws_eip.nat_a.id
  subnet_id     = aws_subnet.public_a.id

  depends_on = [aws_internet_gateway.this]

  tags = {
    Name = "${local.namespace}-natgw-public-a"
  }
}