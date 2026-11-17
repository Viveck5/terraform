resource "aws_instance" "roboshop-mongodb" {

  instance_type = var.instance_type
  ami = var.ami_id
  vpc_security_group_ids = [aws_security_group.mongodb.id]
  tags = var.ec2_tags

}

resource "aws_security_group" "mongodb" {

    name = "mongodb"
    description = "Allow TLS inbound traffic and outbound traffic"

    ingress{

        from_port = var.from_port
        to_port = 0
        protocol = "-1"
        cidr_blocks = var.cidr

    }

    egress{

        from_port = var.from_port
        to_port = 0
        protocol = "-1"
        cidr_blocks = var.cidr
    }

    tags = {
        name = "mongodb"
    }
  
}