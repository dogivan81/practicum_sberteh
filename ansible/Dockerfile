FROM debian:12 AS first

RUN apt-get update && apt-get install -y ansible openssh-client sshpass

WORKDIR /ansible
CMD ["sleep", "infinity"]

FROM debian:12 AS second

RUN apt-get update && apt-get install -y openssh-server python3

RUN mkdir -p /run/sshd && \
    echo "root:ansible" | chpasswd && \
    echo "PermitRootLogin yes" >> /etc/ssh/sshd_config

CMD ["/usr/sbin/sshd", "-D"]
