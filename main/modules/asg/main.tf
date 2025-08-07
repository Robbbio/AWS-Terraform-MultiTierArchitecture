resource "aws_launch_template" "ec2-template" {
  name          = "${var.asg_name}-launchtemplate"
  image_id      = var.ami_id
  instance_type = var.instance_type-asg
  user_data     = base64encode(var.user_data-path)
  key_name      = var.keypair

  vpc_security_group_ids = var.security_group_ids

  tag_specifications {
    resource_type = var.launchtemplate-type
    tags = {
      Name        = "${var.asg_name}"
      Engineer    = var.engineer
      ProjectCode = var.project_code
    }
  }
}

resource "aws_autoscaling_group" "asg" {
  name                      = "${var.asg_name}asg"
  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  target_group_arns         = var.target_group
  vpc_zone_identifier       = var.subnet_ids
  health_check_type         = var.health-check-type
  health_check_grace_period = var.health-check-graceperiod

  launch_template {
    id      = aws_launch_template.ec2-template.id
    version = "$Latest"
  }
  lifecycle {
    ignore_changes = [ 
      desired_capacity
     ]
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
  comparison_operator = var.comparator-scaleout
  metric_name         = var.metric-name
  namespace           = var.cloudwatch-namespace
  threshold           = var.scale_out_threshold
  statistic           = var.cloudwatch-statistic
  period              = var.cloudwatch-period
  evaluation_periods  = var.cloudwatch-evalperiod
  alarm_actions       = [aws_autoscaling_policy.policy-scale-out.arn]
  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.asg.name
  }
  tags = {
    Name        = "${var.project_name}-scaleout"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  } 
}

resource "aws_cloudwatch_metric_alarm" "alarm-scale-in" {
  alarm_name          = "${var.asg_name}-scalein"
  alarm_description   = "Scale in when CPU Util <= ${var.scale_in_threshold}%"
  comparison_operator = var.comparator-scalein
  metric_name         = var.metric-name
  namespace           = var.cloudwatch-namespace
  threshold           = var.scale_in_threshold
  statistic           = var.cloudwatch-statistic
  period              = var.cloudwatch-period
  evaluation_periods  = var.cloudwatch-evalperiod
  alarm_actions       = [aws_autoscaling_policy.policy-scale-in.arn]
  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.asg.name
  }
  tags = {
    Name        = "${var.project_name}-scalein"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  } 
}

resource "aws_autoscaling_policy" "policy-scale-out" {
  name                   = "${var.project_name}-asgpol-out"
  scaling_adjustment     = var.adjustment-scaleout
  adjustment_type        = var.adjustment-type
  cooldown               = var.cooldown
  autoscaling_group_name = aws_autoscaling_group.asg.id
}

resource "aws_autoscaling_policy" "policy-scale-in" {
  name                   = "${var.project_name}-asgpol-in"
  scaling_adjustment     = var.adjustment-scalein
  adjustment_type        = var.adjustment-type
  cooldown               = var.cooldown
  autoscaling_group_name = aws_autoscaling_group.asg.id
}

