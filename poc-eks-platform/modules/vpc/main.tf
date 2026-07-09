locals {
  name_prefix  = "${var.project_name}-${var.environment}"
  cluster_name = "${local.name_prefix}-eks"

  common_tags = {
    "Project"     = var.project_name
    "Environment" = var.environment
    "ManagedBy"   = "terraform"
    "state"       = "lab"
  }
  public_subnet_tags = merge(
    local.common_tags,
    {
      "kubernetes.io/cluster/${local.cluster_name}" = "shared"
      "kubernetes.io/role/elb"                      = "1"
      "karpenter.sh/discovery"                      = local.cluster_name
    }
  )
  private_subnet_tags = merge(
    local.common_tags,
    {
      "kubernetes.io/cluster/${local.cluster_name}" = "shared"
      "kubernetes.io/role/internal-elb"             = "1"
      "karpenter.sh/discovery"                      = local.cluster_name
    }
  )

  public_subnets = zipmap(var.availability_zones, var.public_subnet_cidrs)

  private_subnets = zipmap(var.availability_zones, var.private_subnet_cidrs)

}


resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr

  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-vpc"
    }
  )
}

resource "aws_subnet" "public" {
  for_each                = local.public_subnets
  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value
  availability_zone       = each.key
  map_public_ip_on_launch = true
  tags                    = merge(local.public_subnet_tags, { "Name" = "${local.name_prefix}-public-${each.key}" })
}

resource "aws_subnet" "private" {
  for_each                = local.private_subnets
  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value
  availability_zone       = each.key
  map_public_ip_on_launch = false
  tags                    = merge(local.private_subnet_tags, { "Name" = "${local.name_prefix}-private-${each.key}" })
}

resource "aws_internet_gateway" "internet" {
  vpc_id = aws_vpc.this.id

  tags = merge(
    local.common_tags,
    {
      "Name" = "${local.name_prefix}-internet-gw"
    }
  )
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.internet.id
  }

  tags = merge(local.common_tags, { "Name" = "${local.name_prefix}-public-route-table" })
}

resource "aws_route_table_association" "rt_association_public" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.public_route_table.id
}

resource "aws_eip" "nat" {
  domain   = "vpc"
  tags = merge(local.common_tags, { "Name" = "${local.name_prefix}-nat-eip" })
}





resource "aws_nat_gateway" "this" {
  depends_on = [aws_internet_gateway.internet]
  subnet_id         = values(aws_subnet.public)[0].id
  allocation_id =  aws_eip.nat.id

  tags = merge(local.common_tags, { "Name" = "${local.name_prefix}-nat-gw" })
}



resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.this.id
  }

  tags = merge(local.common_tags, { "Name" = "${local.name_prefix}-private-route-table" })
}

resource "aws_route_table_association" "rt_association_private" {
  for_each       = aws_subnet.private
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private_route_table.id
}
