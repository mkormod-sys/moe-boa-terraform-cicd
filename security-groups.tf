resource "aws_security_group" "moe_sec-group" {
  name        = "moe_allow_rules"
  description = "Firewall inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.moe-existing-vpc.id

  tags = {
    Name = "moe_firewall_rules"
  }
}

# allow all outgoing ports for ipv4

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.moe_sec-group.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# allow port 22 and 80 from anywhere

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4_ssh" {
  security_group_id = aws_security_group.moe_sec-group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4_hhtp" {
  security_group_id = aws_security_group.moe_sec-group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}
