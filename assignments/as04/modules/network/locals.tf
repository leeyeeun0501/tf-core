locals {
  namespace = var.namespace

  vpc = {
    name                 = "main"
    cidr_block           = "10.0.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
  }

  subnet = {
    public_a = {
      name                    = "public-a"
      cidr_block              = "10.0.1.0/24"
      availability_zone       = "ap-northeast-2a"
      map_public_ip_on_launch = true
    }
    public_b = {
      name                    = "public-b"
      cidr_block              = "10.0.2.0/24"
      availability_zone       = "ap-northeast-2c"
      map_public_ip_on_launch = true
    }
    private_a = {
      name                    = "private-a"
      cidr_block              = "10.0.11.0/24"
      availability_zone       = "ap-northeast-2a"
      map_public_ip_on_launch = false
    }
    private_b = {
      name                    = "private-b"
      cidr_block              = "10.0.12.0/24"
      availability_zone       = "ap-northeast-2c"
      map_public_ip_on_launch = false
    }
  }
}