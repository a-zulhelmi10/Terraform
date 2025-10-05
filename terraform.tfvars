region = "ap-southeast-1"
#*************VPC**********
cidr_block = "10.1.0.0/16"
vpc_name = "bizlink-vpc"
#*************subnet**********
cidr_subnet = "10.1.1.0/24"
#*************security group**********
sg_name = "buzlink-sg"
#ingress
source_ipv4 = "0.0.0.0/0"
inbound_port = 22
inbound_protocol = "tcp"
#egress
destination_ipv4 = "0.0.0.0/0"
outbound_protocol = "-1"
