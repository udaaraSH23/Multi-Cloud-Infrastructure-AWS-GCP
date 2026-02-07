# Find the latest Ubuntu 22.04 LTS AMI in the specified region
data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  owners = ["099720109477"] # Canonical's owner ID
}

# 1. SSH Key Pair (using a file for the public key)
resource "aws_key_pair" "ec2_key" {
  key_name   = "multi-cloud-key"
  public_key = file(var.ssh_public_key_path)
}

# 2. Security Group to allow SSH (port 22)
resource "aws_security_group" "allow_ssh" {
  name        = "ssh_access_sg"
  description = "Allow SSH inbound traffic"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_ssh"
  }
}

# 3. Launch EC2 (Ubuntu 22.04)
resource "aws_instance" "server_1_ec2" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  key_name      = aws_key_pair.ec2_key.key_name
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  
  tags = {
    Name = "Server-1-EC2-Ubuntu"
  }
}
