# Key Pair
resource "aws_key_pair" "deployer" {
    key_name = "deployer-key"
    public_key = file("my-terra-key.pub")
}

# Vpc
resource "aws_default_vpc" "default" {
}

# Security Group
resource "aws_security_group" "my_security_group" {
    name = "my_security_group"
    description = "Allow TLS inbound traffic and all outbound traffic"
    vpc_id = aws_default_vpc.default.id

    //Inbound rules
    ingress {
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    description = "SSH Port"
    }

    ingress {
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    description = "Nginx Port"
    }

    //Outbound rules
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

# Ec2 Instance
resource "aws_instance" "my_instance" {
    key_name = aws_key_pair.deployer.key_name
    security_groups =[aws_security_group.my_security_group.name] 
    ami = var.ami_id
    instance_type = var.ec2_instance_type
    user_data = file("install_nginx.sh")

    root_block_device {
        volume_size = var.ec2_aws_root_storage_size
        volume_type = "gp3"
        delete_on_termination = true
    }

    tags = {
        Name = "TWS-Junoon-Automate"
    }
}

