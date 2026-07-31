# Terraform OCI Infrastructure

Landing Zone em Oracle Cloud Infrastructure (OCI) desenvolvida com Terraform, utilizando uma arquitetura modular e reutilizável.

O projeto nasceu a partir de um desafio interno da Vivo, onde a proposta era criar uma Landing Zone manualmente pelo Console da OCI e utilizando a OCI CLI. Como forma de aprofundar meus estudos em Infrastructure as Code (IaC), decidi desenvolver toda a infraestrutura utilizando Terraform.

O objetivo é construir uma base sólida, organizada e preparada para evoluções futuras, mantendo um histórico de desenvolvimento por sprints.

---

# Objetivo

Provisionar uma Landing Zone básica na OCI utilizando Terraform, seguindo boas práticas de Infrastructure as Code.

Nesta primeira versão o foco é criar um ambiente de desenvolvimento simples, contendo apenas os recursos necessários para atender ao desafio proposto, mas com uma arquitetura preparada para crescer conforme novas funcionalidades forem sendo implementadas.

---

# Arquitetura Atual

Atualmente o projeto provisiona um único ambiente (**DEV**) contendo:

- Compartment
- IAM (Grupos e Policies)
- Virtual Cloud Network (VCN)
- Subnet
- Máquina Virtual Linux
- Bucket OCI Object Storage

Toda a infraestrutura é criada através de módulos Terraform reutilizáveis e seguindo uma convenção de nomenclatura padronizada.

---

# Arquitetura Prevista

A estrutura foi planejada para evoluir gradualmente, permitindo adicionar novos recursos sem necessidade de grandes alterações na arquitetura.

Evoluções previstas:

- Ambiente TEST
- Ambiente PROD
- Network Security Groups (NSG)
- Object Storage
- OCI Vault
- Bastion
- OCI Container Instances
- Load Balancer
- Monitoramento
- CI/CD
- Remote State

---

# Estrutura do Projeto

```text
terraform-oci-infrastructure/

├── docs/
|   └── architecture.png
│
│
├── environments/
│   └── dev.tfvars
│
├── modules/
│   ├── compartment/
│   ├── compute/
│   ├── iam/
│   ├── network/
│   └── storage/
│
├── locals.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── terraform.tfvars.example
├── variables.tf
├── versions.tf
├── README.md
├── LICENSE
└── .gitignore

```

---

# Convenção de Nomenclatura

Todos os recursos seguem o padrão:

```text
recurso-ambiente
```

Exemplos:

```text
compartment-dev
vcn-dev
subnet-dev
vm-dev-01
```

---

# Tecnologias

- Oracle Cloud Infrastructure (OCI)
- Terraform
- Git
- Visual Studio Code

---

# Roadmap

## Sprint 1 — Bootstrap

- Estrutura inicial do projeto
- Configuração do Provider OCI
- Organização em módulos
- Versionamento Git
- Configuração do ambiente Terraform

**Status:** ✅ Concluído

---

## Sprint 2 — Compartments

- Criação do Compartment DEV
- Módulo reutilizável para Compartments
- Outputs do ambiente

**Status:** ✅ Concluído

---

## Sprint 3 — IAM

Objetivo: aplicar o princípio de **Least Privilege**, permitindo que cada grupo tenha acesso apenas aos recursos necessários.

Escopo:

- Grupo `developers`
- Policies para o ambiente DEV
- Associação de usuários aos grupos

**Status:** ✅ Concluído

---

## Sprint 4 — Network

- VCN
- Internet Gateway
- Route Table
- Security List
- Subnet

**Status:** ✅ Concluído

---

## Sprint 5 — Compute

- Máquina Virtual Linux
- SSH Key
- Outputs (IP Público e Privado)

**Status:** ✅ Concluído


---

## Sprint 6 — Object Storage

- Bucket Standard
- Upload de arquivo para o Bucket
- Outputs (Bucket Name, Namespace e Object Name)

**Status:** ✅ Concluído

---

# Como executar

Inicializar o projeto:

```bash
terraform init
```

Validar a configuração:

```bash
terraform validate
```

Gerar o plano de execução:

```bash
terraform plan -var-file="environments/dev.tfvars"
```

Provisionar a infraestrutura:

```bash
terraform apply -var-file="environments/dev.tfvars"
```

---

# Próximos Passos

A primeira versão da Landing Zone foi concluída com sucesso.

As próximas evoluções previstas incluem:

- Segurança de Rede (NSG)
- Gateways (Internet, NAT e Service Gateway)
- OCI Bastion
- Logging e Monitoring
- Remote State em Object Storage
- Ambientes TEST e PROD
- Integração CI/CD

---

# Autor

**Bruna Martins**

Cloud Engineer | Terraform | Oracle Cloud Infrastructure | Azure

# Arquitetura

![Arquitetura da Landing Zone](docs/architecture.png)

**Versão Atual:** **v1.0.0**

Primeira versão funcional da Landing Zone OCI contendo:

- Compartments
- IAM
- Networking
- Compute
- Object Storage