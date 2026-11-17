variable "environment" {

  type = string
  default = "dev"
}

variable "project" {

    type = string
    default = "roboshop"
  
}

variable "ami" {

    type = string
    default = "ami-0055977a6e828a4f4"
    description = "AMI id of the instance"
  
}

variable "instance_type" {

    type = string
    default = "t3.micro"
    description = "Instance type of ec2"

    validation {
      
      condition = contains([ "t3.micro", "t3.small", "t3.large", "t3.medium" ], var.instance_type)
      error_message = "Instance type must be one of t3.small, t3.micro, t3.medium or t3.large."

     }

}

variable "instances" {

    type = list 
    default = [ "mongodb", "redis", "rabbitmq", "mysql", "frontend" ]
  
}

variable "zone_id" {

    type = string
    default = "Z032798415YE8JIKXGQ38"
   
}

variable "domain_name" {

    type = string
    default = "viveck.online"
  
}

