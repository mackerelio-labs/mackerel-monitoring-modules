variable "iam_role_name" {
  description = "The name of the Lambda function's execution role."
  type        = string
  default     = "mackerel-cloudwatch-logs-aggregator-lambda"
}

variable "function_name" {
  description = "The name of the Lambda function."
  type        = string
  default     = "mackerel-cloudwatch-logs-aggregator"
}

variable "memory_size_in_mb" {
  description = "The memory size of the Lambda function, in megabytes."
  type        = number
  default     = 128
}

variable "timeout_in_seconds" {
  description = "The maximum execution time of the Lambda function, in seconds."
  type        = number
  default     = 60
}

variable "log_retention_in_days" {
  description = "The retention of the Lambda function's log group, in days."
  type        = number
  default     = 0
}

variable "tags" {
  description = "Tags of the Lambda function"
  type        = map(any)
  default     = {}
}

variable "lambda_function_log_group_tags" {
  description = "Tags of the Lambda function's log group"
  type        = map(any)
  default     = {}
}

variable "ssm_parameter_arns" {
  description = "The ARNs of SSM parameters that the Lambda function is allowed to read via ssm:GetParameter."
  type        = list(string)
  default     = ["*"]
}

variable "cloudwatch_log_group_arns" {
  description = "The ARNs of CloudWatch log groups that the Lambda function is allowed to run Logs Insights queries against (logs:StartQuery, logs:StopQuery, logs:GetQueryResults)."
  type        = list(string)
  default     = ["*"]
}
