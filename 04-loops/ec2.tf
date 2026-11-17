resource "aws_instance" "roboshop" {

    count = length(var.instances)
    instance_type = var.instance_type
    ami = var.ami
    vpc_security_group_ids = [ 
        aws_security_group.common.id, 
        aws_security_group.roboshop[count.index].id 
        ]

    tags = {
        name = "${var.project}-${var.environment}-${var.instances[count.index]}"
    }
  
}

resource "aws_security_group" "common" {

    name = "${var.project}-${var.environment}-common"
    description = "Common SG for all instances"

    egress  {
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      name = "${var.project}-${var.environment}-common"
    }
  
}

resource "aws_security_group" "roboshop" {

    count = length(var.instances)
    name = "${var.project}-${var.environment}-${var.instances[count.index]}-security_group"
    description = "A component SG for instance of roboshop"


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
      name = "${var.project}-${var.environment}-${var.instances[count.index]}-security_group"
   }

  
}