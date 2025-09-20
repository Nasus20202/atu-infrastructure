resource "ovh_vps" "vps" {
  display_name = "${var.prefix}-vps"

  ovh_subsidiary = data.ovh_order_cart.cart.ovh_subsidiary
  plan = [
    {
      duration     = "P1M"
      plan_code    = data.ovh_order_cart_product_plan.product_plan_vps_1.plan_code
      pricing_mode = "default"

      configuration = [
        {
          label = "vps_datacenter"
          value = "WAW"
        },
        {
          label = "vps_os"
          value = "Ubuntu 24.04"
        }
      ]
    }
  ]

  public_ssh_key = tls_private_key.ssh_key.public_key_openssh
}
