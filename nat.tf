### Creating Elastic IP
resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name = "nat-eip"
  }
}

### Creating NAT Gateway

resource "aws_nat_gateway" "nat_gateway" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id = aws_subnet.ptron_pubsub_01.id

  tags = {
    Name = "ptron-nat-gateway"
  }

  depends_on = [ 
    aws_internet_gateway.ptron_IGW
   ]
}