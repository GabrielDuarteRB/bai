#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

INSTANCE_ID=$(terraform -chdir=../infra output -raw instance_id)
DB_HOST=$(terraform -chdir=../infra output -raw db_address)
DB_PORT=$(terraform -chdir=../infra output -raw db_port)
DB_NAME=$(terraform -chdir=../infra output -raw db_name)
DB_USER=$(terraform -chdir=../infra output -raw db_username)

SSH_PORT=$(docker port "floci-aws-ec2-$INSTANCE_ID" 22/tcp | head -1 | cut -d: -f2)

mkdir -p inventory
cat > inventory/hosts.yml <<YML
all:
  hosts:
    $INSTANCE_ID:
      ansible_host: localhost
      ansible_port: $SSH_PORT
      ansible_user: root
      ansible_ssh_private_key_file: ~/.ssh/bai_ansible
      db_host: $DB_HOST
      db_port: $DB_PORT
      db_name: $DB_NAME
      db_user: $DB_USER
YML

echo "Inventario gerado em inventory/hosts.yml"
