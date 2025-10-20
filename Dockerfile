FROM workstation-ee:latest

# Run as root so we can read /root/.ssh (mounted from host) and write ~/.ansible
USER root

# Your project lives here
WORKDIR /project
COPY . /project

# Make Ansible's local temp and persistent control path dirs writable
ENV HOME=/root \
    ANSIBLE_LOCAL_TEMP=/tmp/ansible-local \
    ANSIBLE_REMOTE_TMP=/tmp/ansible-remote \
    ANSIBLE_PERSISTENT_CONTROL_PATH_DIR=/tmp/ansible-pcp \
    ANSIBLE_CONFIG=/project/ansible.cfg

RUN mkdir -p /tmp/ansible-local /tmp/ansible-remote /tmp/ansible-pcp

# Auto-run your playbook
ENTRYPOINT ["ansible-playbook", "-i", "inventories/localhost.yml", "playbooks/site.yml"]

