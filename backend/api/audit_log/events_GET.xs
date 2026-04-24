// List audit events with filters. Newest first.
query "events" verb=GET {
  api_group = "AuditLog"

  input {
    text actor_id? filters=trim
    text action? filters=trim
    text resource_type? filters=trim
    text resource_id? filters=trim
    text severity? filters=trim|lower
    text source? filters=trim
    timestamp from?
    timestamp to?
    int page?=1 filters=min:1
    int per_page?=25 filters=min:1|max:200
  }

  stack {
    db.query "al_event" {
      where = $db.al_event.actor_id ==? $input.actor_id && $db.al_event.action ==? $input.action && $db.al_event.resource_type ==? $input.resource_type && $db.al_event.resource_id ==? $input.resource_id && $db.al_event.severity ==? $input.severity && $db.al_event.source ==? $input.source && $db.al_event.created_at >=? $input.from && $db.al_event.created_at <=? $input.to
      sort = {created_at: "desc"}
      return = {
        type: "list",
        paging: {page: $input.page, per_page: $input.per_page, totals: true}
      }
    } as $events
  }

  response = $events
  guid = "aNhvxttxvBJpVs0WXTq8kyN6RJw"
}
