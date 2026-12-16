Parte 1: Git, Docker e CI/CD (1,5 pontos)

- [] Reorganizar o histórico com Gitflow: mínimo de 5 features, 2 releases com tag, 1 hotfix, branch protection e 3 PRs.
- [] Limpar o histórico: Conventional Commits, remoção de pastas e arquivos que não deveriam estar lá, vendor, logs, bancos locais e credenciais, sugestão git-filter
- [x] Docker: multi-stage, usuário não-root, healthcheck, compose com o banco, imagem publicada no Docker Hub.
- [x] Pipeline no GitHub Actions com 5 ou mais testes unitários, SonarQube/SonarCloud, SAST (Semgrep, Gitleaks, Trivy), deploy em homologação, DAST (OWASP ZAP) e deploy em produção com aprovação manual.

Parte 2: Kubernetes, Terraform e Ansible (1,5 pontos)

- [x] Kubernetes (minikube/kind/k3d): Deployment com probes e 2 ou mais réplicas, Service, Ingress, ConfigMap/Secret, banco como StatefulSet, HPA, ResourceQuota e LimitRange. Mostrar rolling update, rollback e o HPA escalando.
- [x] Terraform com o Floci ou localstack, organizado em módulos (compute, network, database). O state fica fora do Git.
- [] Ansible implantando o sistema na máquina criada pelo Terraform, com inventário gerado dos outputs, segredos no Vault e playbook idempotente.
- Extras: +0,5 se fizer o Kubernetes em cloud e +0,5 se fizer o Terraform em cloud com o sistema acessível.
