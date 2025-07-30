resource "aws_launch_template" "ec2-template" {
  name          = "${var.asg_name}-launchtemplate"
  image_id      = var.ami_id
  instance_type = var.instance_type-asg
  user_data     = base64encode(var.user_data-path)
  key_name      = var.keypair

  vpc_security_group_ids = var.security_group_ids

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name        = "${var.asg_name}"
      Engineer    = var.engineer
      ProjectCode = var.project_code
    }
  }
}

resource "aws_autoscaling_group" "asg" {
  name                = "${var.asg_name}asg"
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
  target_group_arns   = var.target_group
  vpc_zone_identifier = var.subnet_ids

  launch_template {
    id      = aws_launch_template.ec2-template.id
    version = "$Latest"
  }

  tag {
    key                 = "Engineer"
    value               = var.engineer
    propagate_at_launch = true
  }
  tag {
    key                 = "ProjectCode"
    value               = var.project_code
    propagate_at_launch = true
  }
}

resource "aws_cloudwatch_metric_alarm" "alarm-scale-out" {
  alarm_name          = "${var.asg_name}-scaleout"
  alarm_description   = "Scale out when CPU Util >= ${var.scale_out_threshold}%"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  threshold           = var.scale_out_threshold
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 1
  alarm_actions       = [aws_autoscaling_policy.policy-scale-out.arn]
  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.asg.name
  }
}

resource "aws_cloudwatch_metric_alarm" "alarm-scale-in" {
  alarm_name          = "${var.asg_name}-scalein"
  alarm_description   = "Scale in when CPU Util <= ${var.scale_in_threshold}%"
  comparison_operator = "LessThanOrEqualToThreshold"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  threshold           = var.scale_in_threshold
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 1
  alarm_actions       = [aws_autoscaling_policy.policy-scale-in.arn]
  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.asg.name
  }
}

resource "aws_autoscaling_policy" "policy-scale-out" {
  name                   = "${var.project_name}-asgpol-out"
  scaling_adjustment     = 1
  adjustment_type        = "ChangeInCapacity"
  autoscaling_group_name = aws_autoscaling_group.asg.id
}

resource "aws_autoscaling_policy" "policy-scale-in" {
  name                   = "${var.project_name}-asgpol-in"
  scaling_adjustment     = -1
  adjustment_type        = "ChangeInCapacity"
  autoscaling_group_name = aws_autoscaling_group.asg.id
}

