resource "brightbox_cloudip" "lb" {
  target = brightbox_load_balancer.lb.id
}

resource "brightbox_cloudip" "server1" {
  target = brightbox_server.server1.interface
}

resource "brightbox_cloudip" "server2" {
  target = brightbox_server.server2.interface
}

resource "brightbox_cloudip" "database" {
  target = brightbox_database_server.database.id
}

resource "brightbox_load_balancer" "lb" {
  name = "Terraform weblayer example"

  listener {
    protocol = "https"
    in       = 443
    out      = 8080
  }

  listener {
    protocol = "http"
    in       = 80
    out      = 8080
    timeout  = 10000
  }

  healthcheck {
    type = "http"
    port = 8080
  }

  nodes = [
    brightbox_server.server2.id,
    brightbox_server.server1.id,
  ]

  certificate_pem = <<EOF
-----BEGIN CERTIFICATE-----
MIIDMTCCAhmgAwIBAgIUMuRimOu6m/5gv5JVJGMV0cPLHD8wDQYJKoZIhvcNAQEL
BQAwGjEYMBYGA1UEAwwPd3d3LmV4YW1wbGUuY29tMB4XDTI2MTIxNDE2NDc1MVoX
DTM2MTIxMTE2NDc1MVowGjEYMBYGA1UEAwwPd3d3LmV4YW1wbGUuY29tMIIBIjAN
BgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAyS0F2GVh9j+JsodVPw3xH2SfzMwj
k7F2qLYCw7JfEtyU8ERX3pe2fArngP0BJq22a3QgkhpHlE3uxK7zw59iF9F0MzW9
XCT4NVMNd+5jyGkKnPHBAUx4UhOBj0RfWoGl1sZQzF3f5ZfbdA+LzzYJknaLiHrf
D29bLjgpaGuvTDmbZVP2M+MjfFs844xehmv5WwVSx0Fa9iyH+DcFiwJdM8ElqjqI
yAk7JTivZHQ84ZetjGHEECdK1om63G+JPofLeTs9kjxoa1OUSv3IPUKHwTnapwWO
Ojzt/8v9mYyrH9aI6w6cIHAYyHbAh4Zt4oZxUU7bzKWXvWf6imORE8gAvQIDAQAB
o28wbTAdBgNVHQ4EFgQUVtB3tjNGokl9lRoBLn7KSsGcle8wHwYDVR0jBBgwFoAU
VtB3tjNGokl9lRoBLn7KSsGcle8wDwYDVR0TAQH/BAUwAwEB/zAaBgNVHREEEzAR
gg93d3cuZXhhbXBsZS5jb20wDQYJKoZIhvcNAQELBQADggEBABZ/KDIVzRB4t4li
XtKOdX3mEGBX9RtyULbYOqxchkHLD/bTMWn4qZ8zrvh4nmy/FYGPFVbsT1R6ChgX
upDgWNvL61x0PQdPTJCEHRbtWgHBGoK+B6WRl0gL1vyJQ+zeJeKgtwQmSd5fIsbz
nUTBe/0lTCmO0eaH4oHNGSkK2upLU1SdDlc/rN4VpGlH88yc+x91Xe5luZEds6v8
y0VFuhrYgHLiGmnXmOTuO3f67wB24/uLAWktGpjfnuvFgRP09uDTY9h+K/OSrD2g
XjHy/MrJDUyhxn3SGdttct0ZA6ruqk3LnOT4nDK5fGiU5H647Xdx7minYDJle5LF
tG4C/yU=
-----END CERTIFICATE-----
EOF

  certificate_private_key = <<EOF
-----BEGIN RSA PRIVATE KEY-----
MIIEowIBAAKCAQEAyS0F2GVh9j+JsodVPw3xH2SfzMwjk7F2qLYCw7JfEtyU8ERX
3pe2fArngP0BJq22a3QgkhpHlE3uxK7zw59iF9F0MzW9XCT4NVMNd+5jyGkKnPHB
AUx4UhOBj0RfWoGl1sZQzF3f5ZfbdA+LzzYJknaLiHrfD29bLjgpaGuvTDmbZVP2
M+MjfFs844xehmv5WwVSx0Fa9iyH+DcFiwJdM8ElqjqIyAk7JTivZHQ84ZetjGHE
ECdK1om63G+JPofLeTs9kjxoa1OUSv3IPUKHwTnapwWOOjzt/8v9mYyrH9aI6w6c
IHAYyHbAh4Zt4oZxUU7bzKWXvWf6imORE8gAvQIDAQABAoIBACR0I5iEOn2YItf2
XPSZjqVNIwXFwfab1DAbFyIl+sNctCJbh/6eSCNvCGcfsWs0VBdhihtfZrQRcSAz
wZkjku9U9XToGoGNc2qaO5kNWghxPEqXJg2ZsT3SKgpvbcXlM0tZUT/PDOi6HTqJ
LKDmHlLrZzpaZXwTBhc4dwxkYvXxMflCaXM1d+EvBoOyKXl+IvNehQaCOxLIvfzA
dsivKxda1s15l9+4wzx5s37Sa6txvE6+pVLu+ZAjAZ4PH+1ueS9EorERkudxTQJg
kXo7hWKPg8+rDNBApqbymMjgRLdGnn8deHispS1Ou8t5wGTpUnK2O9Y/Q9lAAV1x
qAkTRfECgYEA8SlI8P+C5objTRNslQekN5D6k7wQO4ZKtzZkimCrn/B1SwRQcYDP
x7jIudHLJsNaD53ima9ybr64UIpOAfJdIMqSSBd3PIS4HY8PRsBgct4exJ0EDu0J
Bx4UmQH2aJHkh1n+wfaJjMAiDnWQMtU2xTnX2zjoNb8sCmCUBO4l7TUCgYEA1Y3l
u6ZI6VuK+mSHiYWDs+rMZ93c4FbkB6x11BLwkyaa/0cF1okqD2Ic5pyh5bb+2+4R
DQw6nvR8ENNZX0aYqKPSGe2TtaZMYg6fYk9YEjvebXAdDushR1jbQj3dmdDysKiB
f6+VbmdKkoccvrq2AZuE34UW8HD8MQ/NQIfnnmkCgYEAgz01bbmPMgb8EcjdUWj8
LCUgyF8S8mHNrVDTfB7Jp1uDaVSqtmokKQtdaQpLpQewrkj8tSgufSgbQ/FQLG0J
0zuKSeNDR1Luo19kL9unYTuRwOu19q12OUJccTwJLbUfia0nH8Ub69XvcrD1zUQM
713gI3Qfoogr3mXah6hWSXUCgYA/sB7YdMH/3k43WK3XRJs/mAG35EHQIfnFlBhb
0/4tVHEbOrox/hwuFEucNxBNauLdAkXRh1kgOLebaPyZXnt+p8Sr+N95aAwVnljI
P/N7FKHEL5Bq95KoLYbOXZbuHZOTPd3JD7tX/rQNuP/InfRTzGa3JoDt2jRMCXNk
EGPyKQKBgBHQRforoG8WvraDofesupNhIulmFqj/+FycnmfEUxZRPygmL41BW+rX
IUvHBXvjXgHh31YxbztxVkoB50wNRd0BdX4XJwKMGlwIqs71BbgHhmanLsMtniLX
p6a1Vc9OCLgj0jrYHbKMtoLMJjQCLRwbcCr5t9LvyI3xspftVEYR
-----END RSA PRIVATE KEY-----
EOF
}

resource "brightbox_orbit_container" "backups" {
  name = "terraform_backups"
}

resource "brightbox_database_server" "database" {
  name                = "Terraform weblayer example database"
  database_engine     = "mysql"
  database_version    = "8.0"
  database_type       = data.brightbox_database_type.four_gb.id
  maintenance_weekday = 6
  maintenance_hour    = 6
  allow_access        = [brightbox_server_group.weblayer.id]
}

resource "brightbox_server_group" "weblayer" {
  name = "Used by the terraform"
}

resource "brightbox_firewall_policy" "weblayer" {
  name         = "Used by terraform"
  server_group = brightbox_server_group.weblayer.id
}

resource "brightbox_firewall_rule" "weblayer_ssh" {
  destination_port = 22
  protocol         = "tcp"
  source           = "any"
  description      = "SSH access from anywhere"
  firewall_policy  = brightbox_firewall_policy.weblayer.id
}

resource "brightbox_firewall_rule" "weblayer_http" {
  destination_port = 80
  protocol         = "tcp"
  source           = "any"
  description      = "HTTP access from anywhere"
  firewall_policy  = brightbox_firewall_policy.weblayer.id
}

resource "brightbox_firewall_rule" "weblayer_https" {
  destination_port = 443
  protocol         = "tcp"
  source           = "any"
  description      = "HTTPs access from anywhere"
  firewall_policy  = brightbox_firewall_policy.weblayer.id
}

resource "brightbox_firewall_rule" "weblayer_outbound" {
  destination     = "any"
  description     = "Outbound internet access"
  firewall_policy = brightbox_firewall_policy.weblayer.id
}

resource "brightbox_firewall_rule" "weblayer_icmp" {
  protocol        = "icmp"
  source          = "any"
  icmp_type_name  = "any"
  firewall_policy = brightbox_firewall_policy.weblayer.id
}

resource "brightbox_server" "server1" {
  depends_on = [brightbox_firewall_policy.weblayer]

  name  = "Terraform web server example 1"
  image = data.brightbox_image.ubuntu_lts.id
  type  = var.web_type

  # Our Security group to allow HTTP and SSH access
  server_groups = [brightbox_server_group.weblayer.id]
}

resource "brightbox_server" "server2" {
  depends_on = [brightbox_firewall_policy.weblayer]

  name  = "Terraform web server example 2"
  image = data.brightbox_image.ubuntu_lts.id
  type  = var.web_type

  # Our Security group to allow HTTP and SSH access
  server_groups = [brightbox_server_group.weblayer.id]
}

data "brightbox_image" "ubuntu_lts" {
  name        = var.web_image
  arch        = "x86_64"
  official    = true
  most_recent = true
}

data "brightbox_database_type" "four_gb" {
  name = var.database_type
}
