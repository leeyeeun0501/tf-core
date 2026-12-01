resource "aws_subnet" "this" {
  vpc_id = local.subnet.vpc_id

  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-northeast-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "${local.namespace}-subnet-${local.subnet.name}"
  }
}