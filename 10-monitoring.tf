resource "azurerm_monitor_data_collection_rule" "data_collection_rule" {
  name                = var.data_collection_rule_name
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location
  destinations {
    azure_monitor_metrics {
      name = "data_collection_rule-destination-metrics"
    }
  }
  data_flow {
    streams      = ["Microsoft-InsightsMetrics"]
    destinations = ["data_collection_rule-destination-metrics"]
  }
}