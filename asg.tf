resource "aws_autoscaling_group" "flask_asg" {
  name                      = "flask-asg"
  desired_capacity          = 0
  max_size                  = 1
  min_size                  = 0
  vpc_zone_identifier       = [aws_subnet.public.id, aws_subnet.public2.id]
  health_check_type         = "ELB"
  health_check_grace_period = 300
  # target_group_arns         = [aws_lb_target_group.flask_tg.arn]

  launch_template {
    id      = aws_launch_template.flask_lt.id
    version = "$Latest"
  }
}

