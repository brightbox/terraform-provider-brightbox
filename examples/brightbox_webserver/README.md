# Web Server Example

This example launches a web server, installs nginx, and maps a Cloud IP
to it. It also creates a server group and firewall policy allowing SSH,
HTTP and HTTPS access.

## Running the example

Run `terraform apply`.

Give it a couple of minutes for the user data to install nginx, then
open the DNS name from the outputs in your browser to see the nginx
welcome page.
