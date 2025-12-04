# 🏗️ PsiRizerio - Infraestrutura AWS com Terraform

[![Terraform](https://img.shields.io/badge/terraform-%3E%3D%201.0-blueviolet)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/aws-provider%20~%3E%205.0-orange)](https://registry.terraform.io/providers/hashicorp/aws/latest)
[![Status](https://img.shields.io/badge/status-production%20ready-brightgreen)]()
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

Infraestrutura AWS completa e modular para o projeto **PsiRizerio**, implementada com Terraform. Inclui rede isolada, segurança aplicada e instâncias EC2 pré-configuradas.

---

## 📋 Índice

- [Visão Geral](#-visão-geral)
- [Arquitetura](#-arquitetura)
- [Pré-requisitos](#-pré-requisitos)
- [Instalação](#-instalação)
- [Uso](#-uso)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Configuração](#-configuração)
- [Outputs](#-outputs)
- [Troubleshooting](#-troubleshooting)
- [Boas Práticas](#-boas-práticas)
- [Referências](#-referências)

---

## 🎯 Visão Geral

Este projeto Terraform cria uma infraestrutura AWS segura e escalável contendo:

- **VPC Isolada** com subnets públicas e privadas
- **Internet Gateway** e **NAT Gateway** para conectividade
- **Security Groups** com regras restritivas
- **4 EC2 Instances** (Nginx, Backend, Frontend x2)
- **Docker Compose** pré-instalado nas instâncias
- **Load Balancing** via Nginx reverse proxy

### ✨ Características

✅ **Modular** - Separação de concerns em 3 módulos
✅ **Seguro** - Subnets isoladas, SGs restritivos
✅ **Automatizado** - Scripts de deploy para Windows/Linux
✅ **Escalável** - Fácil adicionar/remover recursos
✅ **Documentado** - 8 guias de referência
✅ **Production Ready** - Pronto para produção

---

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────┐
│              Internet (0.0.0.0/0)           │
└────────────────┬────────────────────────────┘
                 │ HTTP :80, :81
         ┌───────▼──────────┐
         │  Internet        │
         │  Gateway         │
         └───────┬──────────┘
                 │
    ┌────────────▼─────────────────────┐
    │  VPC: 10.0.0.0/16                │
    │                                  │
    │  ┌──────────────────────────┐   │
    │  │ Public Subnet            │   │
    │  │ 10.0.0.0/25              │   │
    │  │                          │   │
    │  │ ┌──────────────────────┐ │   │
    │  │ │ Nginx (t3.micro)     │ │   │
    │  │ │ Load Balancer        │ │   │
    │  │ │ :22, :80, :81        │ │   │
    │  │ └──────────────────────┘ │   │
    │  └──────────────────────────┘   │
    │           ↓                      │
    │  ┌──────────────────────────┐   │
    │  │ Private Subnet           │   │
    │  │ 10.0.0.128/25            │   │
    │  │                          │   │
    │  │ ┌──────────────────────┐ │   │
    │  │ │ Backend (t3.medium)  │ │   │
    │  │ │ Docker Compose       │ │   │
    │  │ │ MySQL, RabbitMQ      │ │   │
    │  │ └──────────────────────┘ │   │
    │  │                          │   │
    │  │ ┌──────────────────────┐ │   │
    │  │ │ Frontend 1/2         │ │   │
    │  │ │ (t3.micro x2)        │ │   │
    │  │ │ React/Next.js        │ │   │
    │  │ └──────────────────────┘ │   │
    │  └──────────────────────────┘   │
    │           ↓                      │
    │  ┌──────────────────────────┐   │
    │  │ NAT Gateway              │   │
    │  │ (Outbound Internet)      │   │
    │  └──────────────────────────┘   │
    └──────────────────────────────────┘
```

### Componentes

| Recurso | Quantidade | Descrição |
|---------|-----------|-----------|
| VPC | 1 | 10.0.0.0/16 |
| Subnets | 2 | 1 pública + 1 privada |
| Gateways | 2 | IGW + NAT |
| Route Tables | 2 | Pública e Privada |
| Security Groups | 2 | Público (Nginx) + Privado |
| EC2 Instances | 4 | Nginx, Backend, Frontend x2 |
| Volumes EBS | 4 | 20-30GB gp3 |

---

## 📋 Pré-requisitos

### Obrigatório

- [Terraform](https://www.terraform.io/downloads) >= 1.0
- [AWS CLI](https://aws.amazon.com/cli/) >= 2.0
- Conta AWS com credenciais configuradas
- SSH client (para acessar instâncias)

### Verificar Instalação

```bash
# Terraform
terraform version

# AWS CLI
aws --version

# Credenciais AWS
aws sts get-caller-identity
```

### Configurar Credenciais AWS

Se ainda não tem credenciais configuradas:

```bash
# Interativo
aws configure

# Ou adicionar variáveis de ambiente
export AWS_ACCESS_KEY_ID="seu-access-key"
export AWS_SECRET_ACCESS_KEY="sua-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```

---

## 🚀 Instalação

### 1. Clone o Repositório

```bash
git clone https://github.com/CodeSensor-PI/terraform-infra.git
cd terraform-infra
```

### 2. Inicialize Terraform

```bash
terraform init
```

Este comando:
- Baixa o provider AWS
- Cria diretório `.terraform/`
- Inicializa o backend local

### 3. Valide a Configuração

```bash
terraform validate
```

---

## 💻 Uso

### Planejar Infraestrutura

```bash
terraform plan
```

Mostra:
- ✅ Recursos que serão criados
- 📝 Mudanças planejadas
- ⚠️ Avisos de segurança

### Aplicar Mudanças

```bash
terraform apply
```

Irá:
- Executar o plano
- Pedir confirmação (digite `yes`)
- Criar recursos na AWS
- Exibir outputs (IPs, IDs)

### Ver Outputs

Após `apply`, visualize os IPs e IDs:

```bash
# Todos os outputs
terraform output

# Apenas IP do Nginx
terraform output nginx_public_ip

# Formato JSON
terraform output -json
```

### Atualizar Infraestrutura

Para fazer mudanças:

```bash
# 1. Editar terraform.tfvars
nano terraform.tfvars

# 2. Visualizar mudanças
terraform plan

# 3. Aplicar
terraform apply
```

### Destruir Infraestrutura

Para remover tudo:

```bash
terraform destroy

# Confirmar com 'yes'
```

---

## 📁 Estrutura do Projeto

```
terraform-infra/
├── main.tf                      # Arquivo principal
├── variables.tf                 # Variáveis globais
├── outputs.tf                   # Outputs
├── terraform.tfvars             # Configuração customizada
├── terraform.tfvars.example     # Exemplo
├── .gitignore
│
├── modules/
│   ├── network/                 # Módulo de rede
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── security/                # Módulo de segurança
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/                 # Módulo de compute
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── user_data_nginx.sh
│       ├── user_data_backend.sh
│       └── user_data_frontend.sh
│
├── deploy.sh                    # Script para Linux/Mac
├── deploy.bat                   # Script para Windows
```

### Módulos

#### 🌐 Module: Network

Cria infraestrutura de rede:
- VPC
- Subnets (pública e privada)
- Internet Gateway
- NAT Gateway
- Route Tables

**Arquivo**: `modules/network/`

#### 🔐 Module: Security

Cria security groups:
- SG Público (Nginx)
- SG Privado (Backend/Frontend)

**Arquivo**: `modules/security/`

#### 💻 Module: Compute

Cria instâncias EC2:
- Nginx (pública)
- Backend (privada)
- Frontend 1 (privada)
- Frontend 2 (privada)

**Arquivo**: `modules/compute/`

---

## ⚙️ Configuração

### terraform.tfvars

Arquivo principal de configuração. Customize:

```hcl
# Exemplo completo
aws_region           = "us-east-1"       # Região AWS
project_name         = "psirizerio"      # Nome do projeto
environment          = "dev"             # dev/staging/prod

# VPC
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidr   = "10.0.0.0/25"
private_subnet_cidr  = "10.0.0.128/25"
availability_zone    = "us-east-1a"

# Tipos de instância
instance_type_nginx    = "t3.micro"      # 1 vCPU, 1GB RAM
instance_type_backend  = "t3.medium"     # 2 vCPU, 4GB RAM
instance_type_frontend = "t3.micro"     # 1 vCPU, 1GB RAM

# AMI (Ubuntu 22.04)
ami_id = "ami-0261755bbcb8c4a45"

# SSH (opcional)
key_name = ""  # Deixe vazio se não quiser SSH
```

### Variáveis de Ambiente

Alternativa: usar variáveis de ambiente

```bash
export TF_VAR_aws_region="us-west-2"
export TF_VAR_project_name="meu-projeto"
```

---

## 📤 Outputs

Após `terraform apply`, você obtém:

```bash
$ terraform output

backend_instance_id = "i-0123456789abcdef0"
backend_private_ip = "10.0.0.130"
frontend_1_instance_id = "i-fedcba9876543210a"
frontend_1_private_ip = "10.0.0.131"
frontend_2_instance_id = "i-abcdef0123456789f"
frontend_2_private_ip = "10.0.0.132"
infrastructure_summary = {
  "environment" = "dev"
  "nginx_access_url" = "http://54.123.45.67"
  "project" = "psirizerio"
  "region" = "us-east-1"
  "vpc_cidr" = "10.0.0.0/16"
}
internet_gateway_id = "igw-0123456789abcdef0"
nat_gateway_id = "nat-0123456789abcdef0"
nginx_instance_id = "i-0fedcba9876543210"
nginx_private_ip = "10.0.0.1"
nginx_public_ip = "54.123.45.67"
private_route_table_id = "rtb-0123456789abcdef0"
private_security_group_id = "sg-0123456789abcdef0"
public_route_table_id = "rtb-fedcba9876543210"
public_subnet_id = "subnet-0123456789abcdef0"
vpc_cidr = "10.0.0.0/16"
vpc_id = "vpc-0123456789abcdef0"
```

Use esses valores para:
- Conectar via SSH
- Configurar DNS
- Monitorar recursos
- Integrar com outras ferramentas

---

## 🌐 Acessar Serviços

### URL do Nginx

```
http://<nginx_public_ip>
```

### Rotas de Tráfego (via Nginx)

```
/              → Frontend Agendfy (porta 3000)
/psi           → Frontend Psi (porta 3001)
/api           → Backend Core (porta 8080)
/relatorios    → Backend Relatórios (porta 8081)
/email         → Backend Email (porta 8082)
/rabbit        → RabbitMQ Dashboard (porta 15672)
```

**Nota**: Configure `/etc/nginx/sites-available/psirizerio` conforme `NGINX_CONFIG.md`

---

## 🔑 Acesso SSH

### Conectar ao Nginx (EC2 pública)

```bash
ssh -i seu-keypair.pem ubuntu@<nginx_public_ip>
```

### Conectar ao Backend/Frontend (EC2 privadas)

Via jump host:

```bash
ssh -i seu-keypair.pem \
    -J ubuntu@<nginx_public_ip> \
    ubuntu@<backend_private_ip>
```

---

## 🐛 Troubleshooting

### Erro: Credenciais não configuradas

```bash
aws configure
# Insira: Access Key ID, Secret Access Key, Region
```

### Erro: Terraform init falha

```bash
# Limpar cache
rm -rf .terraform
rm terraform.lock.hcl

# Tentar novamente
terraform init
```

### Erro: InvalidKeyPair.NotFound

```hcl
# Edite terraform.tfvars
key_name = ""  # Deixe vazio
```

### Erro: InsufficientInstanceCapacity

```hcl
# Tente outra zona de disponibilidade
availability_zone = "us-east-1b"
```

Para mais problemas, veja **TROUBLESHOOTING.md**.

---

## ✅ Boas Práticas

### ✅ Sempre fazer plan antes de apply

```bash
terraform plan  # Sempre revisar antes
terraform apply
```

### ✅ Versioná seu terraform.tfvars (sem secrets!)

```bash
git add terraform.tfvars.example
git add main.tf, variables.tf, outputs.tf
git add modules/
# NÃO versione terraform.tfvars se tiver secrets
```

### ✅ Fazer backups do estado

```bash
cp terraform.tfstate terraform.tfstate.backup
```

### ✅ Usar workspaces para múltiplos ambientes

```bash
# Criar workspace
terraform workspace new dev
terraform workspace new prod

# Listar
terraform workspace list

# Selecionar
terraform workspace select prod
```

### ✅ Manter estado remoto (em produção)

```hcl
# backend.tf
terraform {
  backend "s3" {
    bucket = "seu-bucket"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
```

### ✅ Usar variables.tf para flexibilidade

Não modifique valores hard-coded, use variáveis.

---

## 📚 Documentação Completa

| Arquivo | Descrição |
|---------|-----------|
| **QUICKSTART.md** | Início em 5 minutos |
| **ARCHITECTURE.md** | Diagrama e componentes |
| **NGINX_CONFIG.md** | Configuração web server |
| **TROUBLESHOOTING.md** | Problemas comuns e soluções |
| **INDEX.md** | Índice completo do projeto |

---

## 🔗 Referências Úteis

- [Terraform Documentation](https://www.terraform.io/language)
- [AWS Provider Reference](https://registry.terraform.io/providers/hashicorp/aws/latest)
- [AWS VPC Guide](https://docs.aws.amazon.com/vpc/)
- [EC2 Documentation](https://docs.aws.amazon.com/ec2/)

---

## 📊 Estimativa de Custos

**Sem free tier:**
| Recurso | Tipo | Custo/mês |
|---------|------|-----------|
| Nginx | t3.micro | $7 |
| Backend | t3.medium | $30 |
| Frontend 1 | t3.medium | $30 |
| Frontend 2 | t3.medium | $30 |
| NAT Gateway | - | $35 |
| Dados | - | $5 |
| **Total** | | **~$137** |

**Com free tier (1º ano):**
- 750h t3.micro = grátis (cobre Nginx)
- Total com NAT: **~$40/mês**

*Use [Infracost](https://www.infracost.io/) para estimativas precisas.*

---

## 📝 Licença

Este projeto é licenciado sob MIT License - veja o arquivo LICENSE para detalhes.

---

## 👥 Contribuições

Melhorias são bem-vindas! Por favor:

1. Faça um fork do repositório
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

---

## 🆘 Suporte

Dúvidas? Verifique:

1. **QUICKSTART.md** - Início rápido
2. **TROUBLESHOOTING.md** - Problemas comuns
3. **ARCHITECTURE.md** - Entender a infraestrutura
4. Issues do repositório

---

## 🎉 Comece Agora!

```bash
# 1. Clone
git clone https://github.com/CodeSensor-PI/terraform-infra.git

# 2. Configure
cp terraform.tfvars.example terraform.tfvars
# Edite terraform.tfvars

# 3. Deploy
terraform init
terraform plan
terraform apply

# 4. Pronto!
terraform output nginx_public_ip
```

---

**Versão**: 1.0.0  
**Status**: ✅ Production Ready  
**Última atualização**: Dezembro 2025

Feliz deployment! 🚀
