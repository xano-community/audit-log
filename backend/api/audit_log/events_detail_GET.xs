// Get a single audit event by id.
query "events/{event_id}" verb=GET {
  api_group = "AuditLog"

  input {
    int event_id
  }

  stack {
    db.get "al_event" {
      field_name = "id"
      field_value = $input.event_id
    } as $event

    precondition ($event != null) {
      error_type = "notfound"
      error = "Audit event not found"
    }
  }

  response = $event
  guid = "LRrfM_M7wDSVor3kbeOI6_PtJCo"
}
