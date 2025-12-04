#!/bin/bash
# Script de deployment automático para a infraestrutura PsiRizerio

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funções auxiliares
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Verificar pré-requisitos
check_prerequisites() {
    log_info "Verificando pré-requisitos..."
    
    if ! command -v terraform &> /dev/null; then
        log_error "Terraform não encontrado. Instale em https://www.terraform.io/downloads"
        exit 1
    fi
    
    if ! command -v aws &> /dev/null; then
        log_error "AWS CLI não encontrado. Instale em https://aws.amazon.com/cli/"
        exit 1
    fi
    
    log_success "Terraform $(terraform version -json | grep terraform_version | cut -d'"' -f4)"
    log_success "AWS CLI $(aws --version)"
    
    # Verificar credenciais AWS
    if ! aws sts get-caller-identity &> /dev/null; then
        log_error "Credenciais AWS não configuradas. Execute: aws configure"
        exit 1
    fi
    
    log_success "Credenciais AWS validadas"
}

# Verificar arquivo de variáveis
check_tfvars() {
    if [ ! -f "terraform.tfvars" ]; then
        log_warning "terraform.tfvars não encontrado"
        if [ -f "terraform.tfvars.example" ]; then
            log_info "Criando terraform.tfvars a partir do exemplo..."
            cp terraform.tfvars.example terraform.tfvars
            log_success "terraform.tfvars criado (edite com suas configurações)"
        else
            log_error "terraform.tfvars.example não encontrado"
            exit 1
        fi
    fi
}

# Inicializar Terraform
init_terraform() {
    log_info "Inicializando Terraform..."
    terraform init
    log_success "Terraform inicializado"
}

# Validar configuração
validate_terraform() {
    log_info "Validando configuração Terraform..."
    terraform validate
    log_success "Configuração válida"
}

# Planejar infraestrutura
plan_terraform() {
    log_info "Planejando infraestrutura..."
    terraform plan -out=tfplan
    log_success "Plano criado (tfplan)"
}

# Aplicar infraestrutura
apply_terraform() {
    log_info "Aplicando infraestrutura (isso pode levar alguns minutos)..."
    terraform apply tfplan
    log_success "Infraestrutura aplicada com sucesso!"
}

# Mostrar outputs
show_outputs() {
    log_info "Outputs da infraestrutura:"
    echo ""
    terraform output -json | jq '.' || terraform output
    echo ""
}

# Menu principal
show_menu() {
    echo ""
    echo "==================================="
    echo "   PsiRizerio Infrastructure"
    echo "==================================="
    echo "1. Validar pré-requisitos"
    echo "2. Inicializar Terraform"
    echo "3. Validar configuração"
    echo "4. Planejar infraestrutura (terraform plan)"
    echo "5. Aplicar infraestrutura (terraform apply)"
    echo "6. Mostrar outputs"
    echo "7. Destruir infraestrutura (terraform destroy)"
    echo "8. Deploy completo (init + validate + plan + apply)"
    echo "9. Sair"
    echo "==================================="
    echo ""
}

# Destruir infraestrutura
destroy_terraform() {
    log_warning "Você está prestes a destruir a infraestrutura!"
    read -p "Digite 'sim' para confirmar: " confirm
    if [ "$confirm" == "sim" ]; then
        log_info "Destruindo infraestrutura..."
        terraform destroy
        log_success "Infraestrutura destruída"
    else
        log_info "Operação cancelada"
    fi
}

# Deploy completo
deploy_complete() {
    check_prerequisites
    check_tfvars
    init_terraform
    validate_terraform
    plan_terraform
    
    read -p "Deseja aplicar as mudanças? (s/n): " confirm
    if [ "$confirm" == "s" ] || [ "$confirm" == "sim" ]; then
        apply_terraform
        show_outputs
    else
        log_info "Aplicação cancelada. Execute 'terraform apply tfplan' para aplicar depois."
    fi
}

# Loop principal
main() {
    # Se passou argumento, executar modo não-interativo
    if [ $# -gt 0 ]; then
        case "$1" in
            check)
                check_prerequisites
                ;;
            init)
                check_tfvars
                init_terraform
                ;;
            validate)
                validate_terraform
                ;;
            plan)
                plan_terraform
                ;;
            apply)
                apply_terraform
                ;;
            outputs)
                show_outputs
                ;;
            destroy)
                destroy_terraform
                ;;
            deploy)
                deploy_complete
                ;;
            *)
                log_error "Comando desconhecido: $1"
                echo "Uso: ./deploy.sh [check|init|validate|plan|apply|outputs|destroy|deploy]"
                exit 1
                ;;
        esac
        exit 0
    fi
    
    # Modo interativo
    while true; do
        show_menu
        read -p "Escolha uma opção: " choice
        
        case $choice in
            1)
                check_prerequisites
                ;;
            2)
                check_tfvars
                init_terraform
                ;;
            3)
                validate_terraform
                ;;
            4)
                plan_terraform
                ;;
            5)
                apply_terraform
                show_outputs
                ;;
            6)
                show_outputs
                ;;
            7)
                destroy_terraform
                ;;
            8)
                deploy_complete
                ;;
            9)
                log_info "Saindo..."
                exit 0
                ;;
            *)
                log_error "Opção inválida"
                ;;
        esac
    done
}

main "$@"
