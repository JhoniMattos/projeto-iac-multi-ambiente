resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true

  tags = { 
    Name = "vpc-${var.environment}" 
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "igw-${var.environment}"
  }
}

data "aws_availability_zones" "available" {}

resource "aws_subnet" "public" {
  for_each = toset(var.public_cidrs)
  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value  
  availability_zone = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true
  
  tags = {
    Name = "private-${each.key}-${var.environment}"
  }
}

resource "aws_subnet" "private" {
  for_each = toset(var.private_cidrs)
  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value
  availability_zone = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true
  
  tags = {
    Name = "private-${each.key}-${var.environment}"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id
  route { 
    cidr_block = "0.0.0.0/0" 
    gateway_id = aws_internet_gateway.this.id 
  }
  tags = { Name = "public-rt-${var.environment}" }
}

resource "aws_route_table_association" "public_assoc" {
  for_each = aws_subnet.public
  subnet_id = each.value.id
  route_table_id = aws_route_table.public.id
}