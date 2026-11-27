resource "aws_instance" "locals_demo" {

    instance_type = var.instance_type
    ami = var.ami_id
    vpc_security_group_ids = [ aws_security_group.locals_demo.id ]

    tags = local.EC2_tags
  
}

resource "aws_security_group" "locals_demo" {

    name = "locals_demo"
    description = "Allow TLS inbound traffic and all outbound traffic"

    ingress {

        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }

    egress {

        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }

    tags = {
      name = "local-demo-sg"
    }
  
}