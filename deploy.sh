#!/bin/bash
# Script para deploy do portfólio em GitHub Pages

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Portfólio Deploy Script ===${NC}\n"

# Verificar se git está instalado
if ! command -v git &> /dev/null; then
    echo -e "${RED}✗ Git não está instalado${NC}"
    exit 1
fi

# Verificar se estamos em um repositório git
if [ ! -d .git ]; then
    echo -e "${RED}✗ Não é um repositório Git${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Git encontrado${NC}"
echo -e "${GREEN}✓ Repositório Git válido${NC}\n"

# Obter informações do repositório
BRANCH=$(git rev-parse --abbrev-ref HEAD)
REMOTE=$(git config --get remote.origin.url)

echo -e "${YELLOW}Informações do Repositório:${NC}"
echo "Branch atual: $BRANCH"
echo "Remote: $REMOTE"
echo ""

# Validar conteúdo
echo -e "${YELLOW}Validando arquivos...${NC}"

FILES_TO_CHECK=(
    "index.html"
    "package.json"
    "README.md"
    "assets/css/style.css"
    "assets/js/script.js"
    "pages/about.html"
    "pages/academic.html"
    "pages/certificates.html"
    "pages/projects.html"
    "pages/contact.html"
)

MISSING=0
for file in "${FILES_TO_CHECK[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $file"
    else
        echo -e "${RED}✗${NC} $file (FALTANDO)"
        MISSING=$((MISSING + 1))
    fi
done

if [ $MISSING -gt 0 ]; then
    echo -e "\n${RED}✗ $MISSING arquivo(s) faltando${NC}"
    exit 1
fi

echo -e "\n${GREEN}✓ Todos os arquivos validados${NC}\n"

# Executar testes básicos
echo -e "${YELLOW}Testando HTML...${NC}"
if command -v html-validate &> /dev/null; then
    if html-validate index.html > /dev/null 2>&1; then
        echo -e "${GREEN}✓ HTML válido${NC}"
    else
        echo -e "${YELLOW}⚠ HTML contém avisos (não é bloqueante)${NC}"
    fi
else
    echo -e "${YELLOW}⚠ html-validate não instalado (pulando validação)${NC}"
fi

echo -e "\n${YELLOW}Status do Git:${NC}"
git status --short

echo ""
echo -e "${YELLOW}Opções de Deploy:${NC}"
echo "1. Fazer commit e push (GitHub Pages deployment automático)"
echo "2. Apenas verificar status"
echo "3. Cancelar"
echo ""

read -p "Escolha uma opção (1-3): " choice

case $choice in
    1)
        echo -e "\n${YELLOW}Preparando commit...${NC}"
        
        # Adicionar todas as mudanças
        git add -A
        
        # Criar commit com mensagem de deploy
        TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
        git commit -m "chore: Deploy automático - $TIMESTAMP"
        
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✓ Commit criado${NC}"
            
            echo -e "${YELLOW}Enviando para GitHub...${NC}"
            git push origin $BRANCH
            
            if [ $? -eq 0 ]; then
                echo -e "\n${GREEN}✓✓✓ Deploy bem-sucedido! ✓✓✓${NC}"
                echo -e "\nSeu portfólio será publicado em:"
                echo -e "${GREEN}https://denilsonpaco98.github.io${NC}\n"
                echo "Aguarde alguns minutos para as mudanças serem refletidas."
            else
                echo -e "${RED}✗ Erro ao fazer push${NC}"
                exit 1
            fi
        else
            echo -e "${YELLOW}⚠ Nenhuma mudança para fazer commit${NC}"
        fi
        ;;
    2)
        echo -e "\n${YELLOW}Status atual:${NC}"
        git status
        ;;
    3)
        echo -e "\n${YELLOW}Deploy cancelado${NC}"
        exit 0
        ;;
    *)
        echo -e "${RED}✗ Opção inválida${NC}"
        exit 1
        ;;
esac

echo -e "\n${GREEN}Pronto!${NC}\n"
