module "appautoscaling" {
  source = "./module"

  for_each = var.appautoscaling_map

  target            = lookup(each.value, "target", null)
  policies          = lookup(each.value, "policies", null)
  scheduled_actions = lookup(each.value, "scheduled_actions", null)
}
