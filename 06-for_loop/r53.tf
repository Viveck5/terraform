resource "aws_route53_record" "roboshop" {

    for_each = aws_instance.roboshop
    zone_id =  "Z032798415YE8JIKXGQ38"
    name = "${each.key}.${var.domain_name}"
    records = [ "${aws_instance.roboshop[each.key].private_ip}" ]
    type = "A"
    ttl = "1"
    allow_overwrite = true
  
}

resource "aws_route53_record" "frontend" {
    count = contains(keys(var.instances), "frontend") ? 1 : 0
    zone_id = "Z032798415YE8JIKXGQ38"
    name =  "${var.domain_name}"
    records = [ lookup(aws_instance.roboshop, "frontend").public_ip ]
    type = "A"
    ttl = "1"
    allow_overwrite = true
}