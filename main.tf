terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

resource "aws_vpc" "dev-vpc" {
  cidr_block       = "${var.cidr_block}"
  instance_tenancy = "default"

  tags = {
    Name = "${var.vpc_name}"
  }
}

resource "aws_subnet" "dev-subnet"{
  vpc_id     = aws_vpc.dev-vpc.id
  cidr_block = "${var.cidr_subnet}"

  tags = {
    Name = "${var.vpc_name}"
  }
}

resource "aws_internet_gateway" "dev-gw" {
  vpc_id = aws_vpc.dev-vpc.id

  tags = {
    Name = "${var.vpc_name}"
  }
}

resource "aws_security_group" "dev-sg" {
  name        = "${var.sg_name}"
  vpc_id      = aws_vpc.dev-vpc.id

  tags = {
    Name = "${var.vpc_name}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.dev-sg.id
  cidr_ipv4         = "${var.source_ipv4}"
  from_port         = var.inbound_port
  ip_protocol       = "${var.inbound_protocol}"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.dev-sg.id
  cidr_ipv4         = "${var.destination_ipv4}"
  ip_protocol       = "${var.outbound_protocol}"
}

resource "aws_route_table" "dev-rt" {
  vpc_id = aws_vpc.dev-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev-gw.id
  }
}
resource "aws_route_table_association" "rt-assc" {
  subnet_id      = aws_subnet.dev-subnet.id
  route_table_id = aws_route_table.dev-rt.id
}
