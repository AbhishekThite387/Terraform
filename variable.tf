variable "ec2_instance_type" {
    default = "t2.micro"
    type = string
}

variable "ami_id" {
    default = "ami-0e5497a77ef21b5ac"
    type = string
}

variable "ec2_aws_root_storage_size" {
    default = 20
    type = number
}