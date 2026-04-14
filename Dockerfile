FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install required tools (added openssh-server, removed socat)
RUN apt-get update && apt-get install -y \
    sudo \
    openssh-server \
    vim \
    nano \
    netcat \
    cron \
    python3 \
    util-linux \
    e2fsprogs \
    && rm -rf /var/lib/apt/lists/*
# -------------------------------
# SSH setup
# -------------------------------
RUN mkdir /var/run/sshd

# Enable password authentication
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Disable root login (important)
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config

# Optional (pro-level): restrict allowed users
RUN echo "AllowUsers bravo alpha delta" >> /etc/ssh/sshd_config

# -------------------------------
# Copy challenge files
# -------------------------------
COPY flags/ /tmp/flags/
COPY bravo/ /home/bravo/
COPY alpha/ /home/alpha/

# -------------------------------
# Copy setup & start scripts securely
# -------------------------------
COPY setup.sh /root/setup.sh
COPY start.sh /root/start.sh

RUN chmod 700 /root/setup.sh /root/start.sh

# -------------------------------
# Run setup and CLEAN sensitive files
# -------------------------------
RUN /root/setup.sh && \
    rm -rf /root/setup.sh /tmp/flags

# Move start script
RUN mv /root/start.sh /start.sh && chmod 700 /start.sh

# -------------------------------
# Expose SSH port
# -------------------------------
EXPOSE 22

# Start SSH server
CMD ["/start.sh"]