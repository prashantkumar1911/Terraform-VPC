### Create Public Subnet ptron_pubsub_01
resource "aws_subnet" "ptron_pubsub_01" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "172.20.0.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "ptron_pubsub_01"
  }
}

### Attach to Route Table - public_route_table
resource "aws_route_table_association" "public_association1" {
  subnet_id      = aws_subnet.ptron_pubsub_01.id
  route_table_id = aws_route_table.public_route_table.id
}