variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "Instance type of EC2"

    validation {
      condition = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
      error_message = "Instance type must be one of t3.micro, t3.samll, t3.medium, t3.large"
    }
  
}

variable "EC2_tags" {
    type = map
    default = {
        name = "roboshop-data-source"
        environment = "Dev"
        project = "roboshop"
        terraform = true

    }
  
}

variable "cidr" {
    type = list 
    default = [ "0.0.0.0/0" ]
  
}


variable "from_port" {
    type = number
    default = 0
  
}
