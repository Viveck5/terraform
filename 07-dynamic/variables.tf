variable "ingress_rules" {

    default = {

        ssh = {
            port_no = 22
            cidr_blocks = [ "0.0.0.0/0" ]
            description = "Opening port 22 from IP for ssh access"

        }
        mysql = {

            port_no = "3306"
            cidr_blocks = [ "0.0.0.0/0" ]
            description = "Opening port 3306 from all IP for database access"

        }
        http = {

            port_no = "80"
            cidr_blocks = [ "0.0.0.0/0" ]
            description = "Opening port 80 from all IP for web access"

        }
        tcp = {

            port_no = "8080"
            cidr_blocks = [ "0.0.0.0/0" ]
            description = "Opening port 8080 from all IP for custom protocol access"

        }
    }
  
}