variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "instance type of EC2"

    validation {
      
        condition = contains(["t3.micro", "t3.small", "t3.meduim", "t3.large"], var.instance_type)
        error_message = "Instance must of type one of t3.micro, t3.small, t3.medium, t3.large"

    }
  
}

variable "EC2_tags" {

    type = map 
    default = {

        name = "state-demo"
        environment = "Dev"
        terraform = true
        project = "roboshop"
    }
  
}

variable "cidr_blocks" {

    type = list 
    default = [ "0.0.0.0/0" ]
  
}

variable "from_port" {

    type = number
    default = 0
  
}