FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install prerequisites
RUN apt-get update && \
    apt-get install -y curl ca-certificates gnupg lsb-release && \
    rm -rf /var/lib/apt/lists/*

# Download installer script
RUN curl -Os https://downloads.thousandeyes.com/agent/install_thousandeyes.sh && \
    chmod +x install_thousandeyes.sh

# Copy entrypoint script that runs installer if agent is missing
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
