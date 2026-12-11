# making key pair -->
resource "aws_key_pair" "my_key" {
  key_name = "tetris"
  public_key = file("${path.module}/tetris.pub")
}

# making vpc // choosing default for now -->
resource "aws_default_vpc" "default" {}

# making security group // networking -->
resource "aws_security_group" "my_security_grp" {
  name = "gameon-sg"
  description = "this is the security group for the tetris game i have made on ec2 instance"
  vpc_id = aws_default_vpc.default.id

  # inbound rules , only http for public access -->
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # outbound rules -->
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# making ec2 instance -->
resource "aws_instance" "my_instance" {
  key_name = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.my_security_grp.id]
  ami = var.ami
  instance_type = "t3.micro"
  user_data = file("${path.module}/install_nginx.sh")

  # Root Volume
  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }

  # tags -->
  tags = {
    Name = "GAME-ON"
  }
}

# Generate Ansible inventory automatically

resource "local_file" "ansible_inventory" {
  filename        = "${path.module}/../ansible/playbooks/inventory.ini"
  file_permission = "0600"

  content = templatefile("${path.module}/../ansible/templates/inventory.tftpl", {
    public_ip    = aws_instance.my_instance.public_ip

    # Use path.module (which is the terraform folder) + the path to the playbooks folder
    ssh_key_path = "${path.module}/tetris"
  })
}
