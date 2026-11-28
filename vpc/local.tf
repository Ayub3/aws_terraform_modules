locals {
  vpc_interface_endpoints = {
    ecs                = "com.amazonaws.${var.region}.ecs",
    ec2messages        = "com.amazonaws.${var.region}.ec2messages",
    ssmmessages        = "com.amazonaws.${var.region}.ssmmessages",
    ssm                = "com.amazonaws.${var.region}.ssm",
    ecr                = "com.amazonaws.${var.region}.ecr.api",
    ecr_dkr            = "com.amazonaws.${var.region}.ecr.dkr",
    secretsmanager     = "com.amazonaws.${var.region}.secretsmanager",
    cloudwatch         = "com.amazonaws.${var.region}.logs",
    cloudwatch_events  = "com.amazonaws.${var.region}.events",
    cloudwatch_metrics = "com.amazonaws.${var.region}.monitoring",
    cloudwatch_traces  = "com.amazonaws.${var.region}.xray",
    sqs                = "com.amazonaws.${var.region}.sqs",
    sns                = "com.amazonaws.${var.region}.sns",
  }
  for_each = var.create_endpoints ? local.vpc_interface_endpoints : {}
}