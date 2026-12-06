resource "aws_vpc" "this" {
  cidr_block = var.cidr_block
  tags       = { Name = var.name }
}

resource "aws_subnet" "this" {
  for_each = var.subnet_specs

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = each.value.type == "public" ? true : false

  tags = {
    Name = "${var.name}-${each.key}"
    Type = each.value.type
  }
}

resource "aws_route_table" "this" {
  for_each = var.subnet_specs

  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.name}-${each.key}-rt"
    Type = each.value.type
  }
}

resource "aws_route_table_association" "this" {
  for_each = var.subnet_specs

  subnet_id      = aws_subnet.this[each.key].id
  route_table_id = aws_route_table.this[each.key].id
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.this.id
  tags   = { Name = "${var.name}-igw" }
}

resource "aws_eip" "nat" {
  for_each = {
    for s in var.subnet_specs :
    s.name => s
    if s.name == "public"
  }
  domain = "vpc"
}