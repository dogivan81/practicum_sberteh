FROM jenkins/jenkins:lts-jdk21

USER root

RUN apt-get update && apt-get install -y \
    python3 python3-venv curl ansible openssh-client sshpass libatomic1

USER jenkins