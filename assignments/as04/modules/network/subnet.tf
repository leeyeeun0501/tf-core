resource "aws_subnet" "public_a" {
  vpc_id = aws_vpc.this.id

  cidr_block              = local.subnet.public_a.cidr_block
  availability_zone       = local.subnet.public_a.availability_zone
  map_public_ip_on_launch = local.subnet.public_a.map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-${local.subnet.public_a.name}"
  }
}

resource "aws_subnet" "public_b" {
  vpc_id = aws_vpc.this.id

  cidr_block              = local.subnet.public_b.cidr_block
  availability_zone       = local.subnet.public_b.availability_zone
  map_public_ip_on_launch = local.subnet.public_b.map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-${local.subnet.public_b.name}"
  }
}

resource "aws_subnet" "private_a" {
  vpc_id = aws_vpc.this.id

  cidr_block              = local.subnet.private_a.cidr_block
  availability_zone       = local.subnet.private_a.availability_zone
  map_public_ip_on_launch = local.subnet.private_a.map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-${local.subnet.private_a.name}"
  }
}

resource "aws_subnet" "private_b" {
  vpc_id = aws_vpc.this.id

  cidr_block              = local.subnet.private_b.cidr_block
  availability_zone       = local.subnet.private_b.availability_zone
  map_public_ip_on_launch = local.subnet.private_b.map_public_ip_on_launch

  tags = {
    Name = "${local.namespace}-subnet-${local.subnet.private_b.name}"
  }
}