// Summary stats: total events, last-hour, last-day, and a breakdown by severity.
query "stats" verb=GET {
  api_group = "AuditLog"

  input {}

  stack {
    db.query "al_event" {
      return = {type: "count"}
    } as $total

    var $hour_ago { value = now|transform_timestamp:"-1 hour" }
    var $day_ago  { value = now|transform_timestamp:"-1 day" }

    db.query "al_event" {
      where = $db.al_event.created_at >= $hour_ago
      return = {type: "count"}
    } as $last_hour

    db.query "al_event" {
      where = $db.al_event.created_at >= $day_ago
      return = {type: "count"}
    } as $last_day

    var $by_severity { value = {} }
    var $severities { value = ["debug", "info", "warning", "error", "critical"] }

    foreach ($severities) {
      each as $sev {
        db.query "al_event" {
          where = $db.al_event.severity == $sev
          return = {type: "count"}
        } as $sev_count

        var.update $by_severity {
          value = $by_severity|set:$sev:$sev_count
        }
      }
    }
  }

  response = {
    total      : $total,
    last_hour  : $last_hour,
    last_day   : $last_day,
    by_severity: $by_severity
  }
  guid = "jGeiZEOIekvZqO2-ZPMWM7fhaJs"
}
