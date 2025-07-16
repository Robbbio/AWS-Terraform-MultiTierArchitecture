resource "aws_launch_template" "ec2-template" {
    image_id = var.ami_id
    instance_type = var.instance_type-asg
    user_data = filebase64(var.user_data-path)
    
    vpc_security_group_ids = var.security_group_ids

    tag_specifications {
        resource_type = "instance"
        tags = {
        Name = "${var.project_name}-launchtemplate"
        Engineer = var.engineer
        ProjectCode = var.project_code
        }
    }
}

resource "aws_autoscaling_group" "asg" {
  name = "${var.project_name}-asg"
  min_size = var.min_size
  max_size = var.max_size
  desired_capacity = var.desired_capacity
  target_group_arns = var.target_group

  tag {
    key = Name
    value = "${var.project_name}-asg"
    propagate_at_launch = true
  }
  tag {
    key = Engineer
    value = var.engineer
    propagate_at_launch = true
  }
  tag {
    key = ProjectCode
    value = var.project_code
    propagate_at_launch = true
  }
}

resource "aws_cloudwatch_metric_alarm" "alarm-scale-out" {
  alarm_name = "ASG-Scale-Out-Alarm"
  alarm_description = "Scale out when CPU Util >= ${var.scale_out_threshold}%"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  metric_name = "CPUUtilization"
  namespace = "AWS/EC2"
  threshold = var.scale_out_threshold
  period = 60
  evaluation_periods = 1
  alarm_actions = [aws_autoscaling_policy.policy-scale-out.arn]
}

resource "aws_autoscaling_policy" "policy-scale-out" {
  name = "ASG-Scale-Out-Policy"
  scaling_adjustment = 1
  adjustment_type = "ChangeInCapacity"
  autoscaling_group_name = aws_autoscaling_group.asg
}

resource "aws_cloudwatch_metric_alarm" "alarm-scale-in" {
  alarm_name = "ASG-Scale-In-Alarm"
  alarm_description = "Scale out when CPU Util <= ${var.scale_in_threshold}%"
  comparison_operator = "LesserThanOrEqualToThreshold"
  metric_name = "CPUUtilization"
  namespace = "AWS/EC2"
  threshold = var.scale_in_threshold
  period = 60
  evaluation_periods = 1
  alarm_actions = [aws_autoscaling_policy.policy-scale-in.arn]
}

resource "aws_autoscaling_policy" "policy-scale-in" {
  name = "ASG-Scale-In-Policy"
  scaling_adjustment = -1
  adjustment_type = "ChangeInCapacity"
  autoscaling_group_name = aws_autoscaling_group.asg
}

