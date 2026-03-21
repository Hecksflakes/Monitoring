resource "aws_sns_topic" "alerts" {
  name = "platform-monitoring-alerts"
}

resource "aws_sns_topic_subscription" "email_alerts" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = "sholaystar4me@gmail.com"
}