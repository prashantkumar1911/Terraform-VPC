resource "aws_instance" "bastion_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.ptron_pubsub_01.id
  vpc_security_group_ids = [
    aws_security_group.bastion_sg.id
  ]
  key_name = aws_key_pair.terraform_key.key_name
  associate_public_ip_address = true
  tags = {
    Name = "bastion-server"
  }
}

resource "aws_instance" "private_server" {
  ami = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  subnet_id = aws_subnet.ptron_private_subnet_01.id

  vpc_security_group_ids = [
    aws_security_group.private_ec2_sg.id
  ]
  key_name = aws_key_pair.terraform_key.key_name
  associate_public_ip_address = false

  tags = {
    Name = "private-server"
  }
}

data "aws_ami" "ubuntu" {

  most_recent = true

  owners = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}