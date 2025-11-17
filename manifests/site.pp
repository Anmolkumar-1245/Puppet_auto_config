node default {
  include common
}

node 'web1.example.com', 'web2.example.com' {
  include apache
}

node 'lb.example.com' {
  include haproxy
}
