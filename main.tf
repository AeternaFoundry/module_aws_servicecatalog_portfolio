resource "aws_servicecatalog_portfolio" "servicecatalog_portfolios" {
  for_each = var.servicecatalog_portfolios

  name          = each.value.name
  provider_name = each.value.provider_name
  description   = each.value.description
  region        = each.value.region
  tags          = each.value.tags
  tags_all      = each.value.tags_all

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

