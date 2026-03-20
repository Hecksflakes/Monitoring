data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "../lambda_function/lambda_function.py"
  output_path = "lambda_function.zip"
}

resource "aws_lambda_function" "reboot_lambda" {
  function_name = "platform-monitoring-reboot"
  runtime       = "python3.12"
  handler       = "lambda_function.lambda_handler"

  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  role = aws_iam_role.lambda_role.arn 

    depends_on = [
    aws_iam_role_policy.lambda_ec2_sns_policy
  ]

  environment {
    variables = {
      EC2_INSTANCE_ID = aws_instance.demo_ec2.id
      SNS_TOPIC_ARN   = aws_sns_topic.alerts.arn
    }
  }
}