resource "aws_instance" "roboshop" {

    for_each = var.instances
    ami = var.ami_id
    instance_type = "${each.value.instance_type}"

    vpc_security_group_ids = [
        aws_security_group.common.id, 
        aws_security_group.roboshop[each.key].id

    ]

    tags = {

        name = "${var.project}-${var.environment}-${each.key}"

    }
}

resource "aws_security_group" "common" {

    name = "${var.project}-${var.environment}-common-sg"
    description = "A common security group for all instances of roboshop"

    egress {

        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]

    }

    tags = {

        name = "${var.project}-${var.environment}-frontend-sg"
      
    }

}

resource "aws_security_group" "roboshop" {

    for_each = var.instances
    name = "${var.project}-${var.environment}-${each.key}-sg"
    description = "A component security group for all instances"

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
      name = "${var.project}-${var.environment}-${each.key}-sg"
    }
  
}