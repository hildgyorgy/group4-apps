# Use the IPv4 interface the host would use for local multicast.
export APP_GROUP4_GERBERA_LAN_IP
APP_GROUP4_GERBERA_LAN_IP=$(ip -4 route get 224.0.0.1 2>/dev/null | awk '
  { for (i = 1; i < NF; i++) if ($i == "src") { print $(i + 1); exit } }
')
APP_GROUP4_GERBERA_LAN_IP=${APP_GROUP4_GERBERA_LAN_IP:-127.0.0.1}
