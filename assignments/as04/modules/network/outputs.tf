output "vpc" {
  value = {
    main = {
      id         = aws_vpc.this.id
      cidr_block = aws_vpc.this.cidr_block
    }
  }
}

output "subnet" {
  value = {
    "public-a" = {
      id         = aws_subnet.public_a.id
      cidr_block = aws_subnet.public_a.cidr_block
    }
    "public-b" = {
      id         = aws_subnet.public_b.id
      cidr_block = aws_subnet.public_b.cidr_block
    }
    "private-a" = {
      id         = aws_subnet.private_a.id
      cidr_block = aws_subnet.private_a.cidr_block
    }
    "private-b" = {
      id         = aws_subnet.private_b.id
      cidr_block = aws_subnet.private_b.cidr_block
    }
  }
}