variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}


variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "AMI id of the instance"
  
}

variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "Instance type of ec2"

    validation {
        condition = contains([ "t3.micro", "t3.small", "t3.medium", "t3.large" ], var.instance_type)
        error_message = "Instance type must be one of t3.micro, t3.small, t3.medium or t3.large"
    }
  
}

variable "instances" {
    type = map 
    default = {
       mongodb = {
            instance_type = "t3.micro"
            port_no = 27017
        }
        mysql = {
            instance_type = "t3.micro"
            port_no = 3306
        }
        reddis = {
            instance_type = "t3.micro"
            port_no = 6379
        }
        rabbitmq = {
            instance_type = "t3.micro"
            port_no = 5672
        }
        catalogue = {
            instance_type = "t3.micro"
            port_no = 8080
        }
        cart = {
            instance_type = "t3.micro"
            port_no = 8080
        }
        shipping = {
            instance_type = "t3.micro"
            port_no = 8080
        }
        user = {
            instance_type = "t3.micro"
            port_no = 8080
        }
        payment = {
            instance_type = "t3.micro"
            port_no = 8080
        }
        frontend = {
            instance_type = "t3.micro"
            port_no = 80
        }
    }
  
}

variable "zone_id" {
    type = string
    default = "Z032798415YE8JIKXGQ38"
  
}

variable "domain_name" {
    type = string
    default = "viveck.online"
}

