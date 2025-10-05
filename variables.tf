variable "region" {
    type = string
}
variable "cidr_block" {
    type = string
}
variable "vpc_name"{
    type = string
}
variable "cidr_subnet" {
    type = string
}
variable "sg_name" {
    type = string
}
variable "source_ipv4" {
    type = string
}
variable "inbound_port" {
    type = number
}
variable "inbound_protocol" {
    type = string
}
variable "destination_ipv4" {
    type = string
}
variable "outbound_protocol" {
    type = string
}