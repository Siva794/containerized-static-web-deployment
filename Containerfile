# Containerfile (Podman/Buildah compatible)
# Base: Red Hat UBI 9 minimal
FROM registry.access.redhat.com/ubi9/ubi-minimal

# Install NGINX then clean cache to keep the image small
RUN microdnf install -y nginx && microdnf clean all

# Remove any default web content and prepare our web root
RUN rm -rf /usr/share/nginx/html/* /var/www/html/* || true && mkdir -p /var/www/html

# Copy our NGINX config (serves from /var/www/html)
COPY nginx.conf /etc/nginx/nginx.conf

# Copy the static site files into the container
COPY . /var/www/html

# Expose port 80 inside the container
EXPOSE 80

# Run NGINX in the foreground
CMD [ "nginx", "-g", "daemon off;" ]
