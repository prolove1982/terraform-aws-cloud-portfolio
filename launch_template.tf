resource "aws_launch_template" "flask_lt" {
  name_prefix   = "flask-launch-template-"
  image_id      = "ami-060c22fd7425450fb"
  instance_type = var.instance_type
  key_name      = var.key_name

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.web_sg.id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("${path.module}/userdata.sh")
}
