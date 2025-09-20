data "ovh_me" "my_account" {}

data "ovh_order_cart" "cart" {
  ovh_subsidiary = data.ovh_me.my_account.ovh_subsidiary
}

data "ovh_order_cart_product_plan" "product_plan_vps_1" {
  cart_id        = data.ovh_order_cart.cart.id
  price_capacity = "renew"
  product        = "vps"
  plan_code      = "vps-2025-model1"
}

data "ovh_vps" "vps" {
  service_name = ovh_vps.vps.service_name
}
