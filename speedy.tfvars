region = "ap-southeast-1"
#*************VPC**********
cidr_block = "10.5.0.0/16"
vpc_name = "speedy-vpc"
#*************subnet**********
cidr_subnet = "10.5.5.0/24"
#*************security group**********
sg_name = "speedy-sg"
#ingress
source_ipv4 = "0.0.0.0/0"
inbound_port = 22
inbound_protocol = "tcp"
#egress
destination_ipv4 = "0.0.0.0/0"
outbound_protocol = "-1"
