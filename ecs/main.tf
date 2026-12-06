resource "aws_ecs_cluster" "cluster" {
  name = var.cluster_name


  dynamic "settings" {
    for_each = local.create_settings_block ? [1] : []
    content {
      settings {
        name  = var.settings_name
        value = var.settings_value
      }
    }
  }
}