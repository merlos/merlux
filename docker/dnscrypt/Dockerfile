# Debian slim
FROM debian:stable-slim

# Get the architecture
RUN dpkg --print-architecture

# Install dnscrypt-proxy
RUN apt-get update && apt-get install -y wget procps dnsutils net-tools dnscrypt-proxy && apt-get clean

## ADD dnscrypt user
RUN useradd -m dnscrypt

# Create required runtime dirs and give them to the dnscrypt user
RUN mkdir -p /var/log/dnscrypt-proxy /var/cache/dnscrypt-proxy \
    && chown -R dnscrypt:dnscrypt /var/log/dnscrypt-proxy /var/cache/dnscrypt-proxy

# change user
USER dnscrypt

# Expose DNS port (inside the container; map it to a host port with -p)
EXPOSE 53/udp 53/tcp

# Set entrypoint
ENTRYPOINT ["/usr/sbin/dnscrypt-proxy"]

# Default command (uses config in /etc/dnscrypt-proxy)
CMD ["-config", "/etc/dnscrypt-proxy/dnscrypt-proxy.toml"]
