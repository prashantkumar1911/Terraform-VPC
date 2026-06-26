resource "aws_subnet" "ptron_private_subnet_01" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "172.20.10.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "ptron_private_subnet_01"
  }
}