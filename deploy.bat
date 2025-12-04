@echo off
REM Script de deployment para Windows
REM Infraestrutura PsiRizerio com Terraform

setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

cls
echo.
echo ====================================
echo   PsiRizerio Infrastructure
echo ====================================
echo.

:check_terraform
echo Verificando Terraform...
terraform version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Terraform nao encontrado. Instale em https://www.terraform.io/downloads
    pause
    exit /b 1
)
echo [OK] Terraform encontrado
echo.

:check_aws
echo Verificando AWS CLI...
aws --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] AWS CLI nao encontrado. Instale em https://aws.amazon.com/cli/
    pause
    exit /b 1
)
echo [OK] AWS CLI encontrado
echo.

:check_credentials
echo Verificando credenciais AWS...
aws sts get-caller-identity >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Credenciais AWS nao configuradas. Execute: aws configure
    pause
    exit /b 1
)
echo [OK] Credenciais AWS validadas
echo.

:check_tfvars
if not exist terraform.tfvars (
    if exist terraform.tfvars.example (
        echo [INFO] Criando terraform.tfvars a partir do exemplo...
        copy terraform.tfvars.example terraform.tfvars >nul
        echo [OK] terraform.tfvars criado (edite com suas configuracoes)
        echo.
    ) else (
        echo [ERROR] terraform.tfvars.example nao encontrado
        pause
        exit /b 1
    )
)

:menu
cls
echo.
echo ====================================
echo   Menu de Operacoes
echo ====================================
echo 1. Inicializar Terraform (init)
echo 2. Validar configuracao (validate)
echo 3. Planejar infraestrutura (plan)
echo 4. Aplicar infraestrutura (apply)
echo 5. Mostrar outputs
echo 6. Destruir infraestrutura (destroy)
echo 7. Deploy completo (init + plan + apply)
echo 8. Sair
echo ====================================
echo.

set /p choice="Escolha uma opcao: "

if "%choice%"=="1" goto init
if "%choice%"=="2" goto validate
if "%choice%"=="3" goto plan
if "%choice%"=="4" goto apply
if "%choice%"=="5" goto outputs
if "%choice%"=="6" goto destroy
if "%choice%"=="7" goto deploy_complete
if "%choice%"=="8" goto exit_script

echo [ERROR] Opcao invalida
pause
goto menu

:init
echo.
echo [INFO] Inicializando Terraform...
terraform init
echo.
pause
goto menu

:validate
echo.
echo [INFO] Validando configuracao...
terraform validate
echo.
pause
goto menu

:plan
echo.
echo [INFO] Planejando infraestrutura...
terraform plan -out=tfplan
echo.
pause
goto menu

:apply
echo.
echo [INFO] Aplicando infraestrutura (isso pode levar alguns minutos)...
terraform apply tfplan
echo.
pause
goto menu

:outputs
echo.
echo [INFO] Outputs da infraestrutura:
echo.
terraform output
echo.
pause
goto menu

:destroy
echo.
echo [WARNING] Voce esta prestes a destruir a infraestrutura!
set /p confirm="Digite 'sim' para confirmar: "
if "%confirm%"=="sim" (
    echo [INFO] Destruindo infraestrutura...
    terraform destroy
    echo.
)
pause
goto menu

:deploy_complete
echo.
echo [INFO] Inicializando Terraform...
terraform init
echo.
echo [INFO] Validando configuracao...
terraform validate
echo.
echo [INFO] Planejando infraestrutura...
terraform plan -out=tfplan
echo.
set /p apply_confirm="Deseja aplicar as mudancas? (s/n): "
if "%apply_confirm%"=="s" (
    echo [INFO] Aplicando infraestrutura...
    terraform apply tfplan
    echo.
    echo [INFO] Outputs:
    echo.
    terraform output
) else (
    echo [INFO] Aplicacao cancelada. Execute 'terraform apply tfplan' para aplicar depois.
)
echo.
pause
goto menu

:exit_script
echo Saindo...
exit /b 0
