terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name      = "terraform"
  user_data_replace_on_change = true
  # user_data = <<-EOF
  #             #!/bin/bash
  #             cd /home/ubuntu
  #             echo "<h1>Test AWS Terraform</h1>" > index.html
  #             nohup busybox httpd -f -p 8080 &
  #           EOF
  credit_specification {
    cpu_credits = "standard"
  }

  tags = {
    Name = "Terraform Ansible Python"
  }
}
