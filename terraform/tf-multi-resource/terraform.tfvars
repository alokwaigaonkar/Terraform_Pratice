# ec2_config = [ {
#   ami = "ami-0960c2f9139091f16"
#   instance_type = "t3.micro"
# } ,{
#     ami = "ami-0f65bf021ed19be40"
#     instance_type = "t3.micro"
# }
# ]

ec2_config = {
  "amazon-linux" = {
    ami = "ami-0960c2f9139091f16"
    instance_type = "t3.micro"
  }
  "ubuntu" = {
    ami = "ami-0f65bf021ed19be40"
    instance_type = "t3.micro"
  }
}