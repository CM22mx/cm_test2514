connection: "thelook"

include: "/views/*.view.lkml"                # include all views in the views/ folder in this include: "/views/**/*.view.lkml"

datagroup: cm_test2514_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}

persist_with: cm_test2514_default_datagroup

explore: billion_orders_good {
  from: billion_orders
  join: orders {
    type: left_outer
    sql_on: ${billion_orders_good.order_id} = ${orders.id} ;;
    relationship: many_to_one
  }

  join: users {
    type: left_outer
    sql_on: ${orders.user_id} = ${users.id} ;;
    relationship: many_to_one
  }
}
