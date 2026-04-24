table "al_event" {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    text actor_type?="user" filters=trim|lower
    text actor_id? filters=trim
    text action filters=trim
    text resource_type? filters=trim
    text resource_id? filters=trim
    enum severity?="info" {
      values = ["debug", "info", "warning", "error", "critical"]
    }
    text source? filters=trim
    text ip? filters=trim
    text user_agent?
    json metadata?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
    {type: "btree", field: [{name: "action"}]}
    {type: "btree", field: [{name: "actor_id"}]}
    {type: "btree", field: [{name: "resource_type"}]}
    {type: "btree", field: [{name: "resource_id"}]}
    {type: "btree", field: [{name: "severity"}]}
  ]
  guid = "QTUs611EpdV23LatoB1G9ErkCNQ"
}
