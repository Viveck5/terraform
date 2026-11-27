locals {
  
  instance_type = "t3.micro"
  name = "${var.project}-${var.environment}"

  common_tags = {

    environment = var.environment
    project = var.project
    terraform = true

  }

  EC2_tags = merge(
        local.common_tags,
        {
            name = "${local.name}-locals-demo"
        }

    )
  


}