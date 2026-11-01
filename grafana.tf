# The Grafana "Tatara" folder that holds the dashboards (see dashboards.tf). Tatara is
# retired, so this repo no longer manages any alert rules.

resource "grafana_folder" "tatara" {
  title = "Tatara"
}
