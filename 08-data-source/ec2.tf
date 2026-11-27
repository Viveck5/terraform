resource "aws_instance" "data_source" {

    instance_type = var.instance_type
    ami = data.aws_ami.join_devops.id
    vpc_security_group_ids = [ aws_security_group.data_source.id ]
    
    tags = var.EC2_tags
  
}

resource "aws_security_group" "data_source" {

    name = "datasource"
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
      name = "roboshop-data-source-demo"
    }
}