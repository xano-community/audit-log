function "audit_record" {
  description = "Record an audit event. Call this from any business logic to capture actor, action, and resource context."

  input {
    text action filters=trim
    text actor_id? filters=trim
    text actor_type?="user" filters=trim|lower
    text resource_type? filters=trim
    text resource_id? filters=trim
    text severity?="info" filters=trim|lower
    text source? filters=trim
    text ip? filters=trim
    text user_agent?
    json metadata?
  }

  stack {
    precondition ($input.action != "" && $input.action != null) {
      error_type = "inputerror"
      error = "audit_record requires a non-empty action"
    }

    db.add "al_event" {
      data = {
        action        : $input.action,
        actor_id      : $input.actor_id,
        actor_type    : $input.actor_type,
        resource_type : $input.resource_type,
        resource_id   : $input.resource_id,
        severity      : $input.severity,
        source        : $input.source,
        ip            : $input.ip,
        user_agent    : $input.user_agent,
        metadata      : $input.metadata
      }
    } as $event
  }

  response = $event
  guid = "Ux4x-2fx2l4kNTeAenfUjCyy5X8"
}
