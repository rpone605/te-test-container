FROM thousandeyes/enterprise-agent:latest

# (Optional) Install extra tools
RUN apt-get update && apt-get install -y \
    curl vim net-tools iputils-ping && \
    apt-get clean

# Set environment variable for your agent token
ENV TEAGENT_ACCOUNT_TOKEN=<account-group-token>

CMD ["/sbin/my_init"]
