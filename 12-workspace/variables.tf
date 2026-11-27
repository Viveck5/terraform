variable "instance_type" {
  type = map 
  default = {
    default = "t3.micro"
    dev = "t3.micro"
    uat = "t3.small"
    prod = "t3.medium"
  }
}

variable "ec2-tags" {
    type = map 
    default = {

        Name = "roboshop-workspace-demo"
        Environment = "dev"
        terraform = true
        project = "roboshop"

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