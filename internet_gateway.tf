resource "aws_internet_gateway" "ptron_IGW" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "ptron_IGW"
  }
}