# Web Server with Volumes Example

This example launches a web server, installs nginx, and maps a Cloud IP
to it. It also creates a server group and firewall policy allowing SSH,
HTTP and HTTPS access.

This version boots the server from a volume created from an image, and
attaches a second, xfs-formatted data volume to the server.

## Running the example

Run `terraform apply`.

Give it a couple of minutes for the user data to install nginx, then
open the DNS name from the outputs in your browser to see the nginx
welcome page.
