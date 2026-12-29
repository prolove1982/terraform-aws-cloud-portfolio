resource "aws_security_group" "web_sg" {
  name        = "Web-Security-Group"
  description = "Security group for Web Server"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "Web-SG"
  }

  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.cidr_block_allowed]

  }


  #ingress {
  #  description     = "Allow HTTP traffic"
  #  from_port       = 5000
  #  to_port         = 5000
  #  protocol        = "tcp"
  #  security_groups = [aws_security_group.alb_sg.id]

  #}


  ingress {
    description = "Allow SSH traffic"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.cidr_block_allowed]

  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.cidr_block_allowed]
  }

}
