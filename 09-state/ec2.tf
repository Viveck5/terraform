resource "aws_instance" "state_demo" {

    instance_type = var.instance_type
    ami = data.aws_ami.joindevops.id
    vpc_security_group_ids = [ aws_security_group.state.id ]

    tags = var.EC2_tags

}

resource "aws_security_group" "state" {

    name = "state_demo"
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
        name = "roboshop-state-demo"
    }

    lifecycle {
      create_before_destroy = true
    }
}