output "zone_dns_settings_flatten_all_cnames" {
  description = "Map of flatten_all_cnames values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no flatten_all_cnames are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.flatten_all_cnames if v.flatten_all_cnames != null }
}
output "zone_dns_settings_foundation_dns" {
  description = "Map of foundation_dns values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no foundation_dns are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.foundation_dns if v.foundation_dns != null }
}
output "zone_dns_settings_internal_dns" {
  description = "Map of internal_dns values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no internal_dns are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.internal_dns if v.internal_dns != null && length(v.internal_dns) > 0 }
}
output "zone_dns_settings_multi_provider" {
  description = "Map of multi_provider values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no multi_provider are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.multi_provider if v.multi_provider != null }
}
output "zone_dns_settings_nameservers" {
  description = "Map of nameservers values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no nameservers are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.nameservers if v.nameservers != null && length(v.nameservers) > 0 }
}
output "zone_dns_settings_ns_ttl" {
  description = "Map of ns_ttl values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no ns_ttl are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.ns_ttl if v.ns_ttl != null }
}
output "zone_dns_settings_secondary_overrides" {
  description = "Map of secondary_overrides values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no secondary_overrides are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.secondary_overrides if v.secondary_overrides != null }
}
output "zone_dns_settings_soa" {
  description = "Map of soa values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no soa are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.soa if v.soa != null && length(v.soa) > 0 }
}
output "zone_dns_settings_zone_id" {
  description = "Map of zone_id values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no zone_id are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.zone_id if v.zone_id != null && length(v.zone_id) > 0 }
}
output "zone_dns_settings_zone_mode" {
  description = "Map of zone_mode values across all zone_dns_settings, keyed the same as var.zone_dns_settings except keys with no zone_mode are omitted"
  value       = { for k, v in cloudflare_zone_dns_settings.zone_dns_settings : k => v.zone_mode if v.zone_mode != null && length(v.zone_mode) > 0 }
}

