resource "aws_key_pair" "deployer" {
  key_name   = "jenkins-server-key"
  public_key = file("terra-key.pub")
}

resource "aws_default_vpc" "default" {

}


resource "aws_instance" "jenkins_server" {
  for_each = var.instance_config
  ami = each.value.ami
  instance_type   = each.value.instance_type
  key_name        = aws_key_pair.deployer.key_name
  security_groups = [each.value.sg_name]
  # jenkins installation
  # user_data     = file("${path.root}/../shell-scripts/ec2-pre-installation.sh")

  tags= each.value.tags
  root_block_device {
    volume_size = 30 
    volume_type = "gp3"
  }
  connection {
    type = "ssh"
    user = "ubuntu"
    host = self.public_ip
    private_key = file("terra-key")
  }
   provisioner "file" {
    source      = "${path.root}/../shell-scripts/${each.value.file_name}" # Path to the file on your local machine
    destination = "/home/ubuntu/installer.sh" # Destination path on the EC2 instance
  }
}
