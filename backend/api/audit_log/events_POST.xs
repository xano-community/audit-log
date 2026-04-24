// Record a new audit event. Events are append-only.
query "events" verb=POST {
  api_group = "AuditLog"

  input {
    text action filters=trim
    text actor_id? filters=trim
    text actor_type?="user" filters=trim|lower
    text resource_type? filters=trim
    text resource_id? filters=trim
    text severity?="info" filters=trim|lower
    text source? filters=trim
    json metadata?
  }

  stack {
    function.run "audit_record" {
      input = {
        action        : $input.action,
        actor_id      : $input.actor_id,
        actor_type    : $input.actor_type,
        resource_type : $input.resource_type,
        resource_id   : $input.resource_id,
        severity      : $input.severity,
        source        : $input.source,
        ip            : $env.$remote_ip,
        user_agent    : $env.$http_headers|get:"user-agent",
        metadata      : $input.metadata
      }
    } as $event
  }

  response = $event
  guid = "7gFrI-u45TGnMBd4_uGjfBl6-Xc"
}
