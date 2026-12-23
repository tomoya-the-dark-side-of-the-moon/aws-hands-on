packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.8"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

source "amazon-ebs" "wordpress" {
  ami_name      = "wordpress"
  instance_type = "t2.micro"
  region        = "ap-northeast-1"
  source_ami    = "ami-03d38e0633fbe463f"
  ssh_username = "ec2-user"
}

build {
  name    = "wordpress"
  sources = [
    "source.amazon-ebs.wordpress"
  ]
  provisioner "ansible" {
    playbook_file = "../ansible/site.yml"
    extra_arguments = [
      "-e", "ansible_python_interpreter=/usr/bin/python3"
    ]
  }
}