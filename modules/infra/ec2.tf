resource "aws_security_group" "sg" {

  name = "${var.env}-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "server" {

  count = 2

  ami           = "ami-0f1834be8d049e69f"
  instance_type = var.instance_type

  security_groups = [
    aws_security_group.sg.name
  ]

  tags = {
    Name = "${var.env}-server-${count.index}"
  }
}