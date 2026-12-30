# ⚙️ Configuração GitHub Pages

## 🔴 Problema Encontrado

O erro `Cannot find any run with github.run_id` ocorre quando o GitHub Pages não está configurado corretamente no repositório.

## ✅ Solução - Configurar GitHub Pages

### Passo 1: Acessar Configurações
1. Vá para: **https://github.com/DenilsonPaco98/portfolio-paco.github.io/settings/pages**
2. Ou no repositório → ⚙️ **Settings** → **Pages** (menu esquerdo)

### Passo 2: Configurar Source (Fonte)
No painel "GitHub Pages", procure por **"Build and deployment"**:

**Opção A - Deploy from a branch (Recomendado)**
- **Source**: Selecione `Deploy from a branch`
- **Branch**: Selecione `main` (ou `develop`)
- **Folder**: Selecione `/ (root)`
- Clique em **Save**

**Opção B - GitHub Actions (Alternativa)**
- **Source**: Selecione `GitHub Actions`
- Isso permitirá que o workflow automático funcione

### Passo 3: Verificar Permissões do Workflow

Vá para: **Settings** → **Actions** → **General**

Certifique-se que:
- ✅ **Workflow permissions**: "Read and write permissions"
- ✅ **Allow GitHub Actions to create and approve pull requests**: Habilitado

### Passo 4: Trigger Manual do Deploy

Depois de configurar, force uma execução do workflow:

```bash
# Faça um commit simples
git commit --allow-empty -m "trigger: Force GitHub Pages deploy"
git push origin main
```

Ou manualmente:
1. Vá para: **Actions** → **Deploy Portfolio**
2. Clique em **Run workflow**
3. Selecione a branch `main`
4. Clique em **Run workflow**

### Passo 5: Verificar Status

- Vá para **Actions** → veja se o workflow executou com ✅
- Vá para **Settings** → **Pages** → procure por "Your site is live at..."
- Acesse a URL fornecida

---

## 🔧 Alternativa - Deploy Manual via Git Pages Branch

Se o GitHub Actions continuar falhando, use deploy manual:

```bash
# 1. Clone em uma pasta temporária para gh-pages
git clone https://github.com/DenilsonPaco98/portfolio-paco.github.io.git gh-pages-temp
cd gh-pages-temp

# 2. Crie a branch gh-pages
git checkout --orphan gh-pages

# 3. Remova histórico
git reset --hard

# 4. Adicione todos os arquivos do projeto
git checkout main -- .

# 5. Commit e push
git add -A
git commit -m "Deploy to gh-pages"
git push origin gh-pages

# 6. Volte para main
git checkout main
```

Depois configure Pages para usar a branch `gh-pages`.

---

## 📋 Checklist Final

- [ ] GitHub Pages está habilitado em Settings → Pages
- [ ] Source está configurado como "Deploy from a branch"
- [ ] Branch selecionada é `main` ou `develop`
- [ ] Folder selecionado é `/ (root)`
- [ ] Workflow permissions estão em "Read and write"
- [ ] Workflow executou com sucesso (✅ em Actions)
- [ ] Site está acessível em `https://DenilsonPaco98.github.io`

---

## 🆘 Se Ainda Não Funcionar

Execute estes comandos para diagnóstico:

```bash
# 1. Verificar remotes
git remote -v

# 2. Verificar branches
git branch -a

# 3. Verificar status do último commit
git log --oneline -3

# 4. Validar que push foi bem-sucedido
git status
```

Se o problema persistir, tente:

```bash
# Reautenticar com GitHub
git remote set-url origin https://github.com/DenilsonPaco98/portfolio-paco.github.io.git

# Fazer push forçado (cuidado!)
git push -u origin main --force
```

---

## 📚 Links Úteis

- [GitHub Pages Official Docs](https://pages.github.com/)
- [GitHub Actions Troubleshooting](https://docs.github.com/en/actions/learn-github-actions/understanding-github-actions)
- [Deploy Pages Action](https://github.com/actions/deploy-pages)

---

**Precisa de ajuda?** Execute os comandos acima e compare o resultado esperado.
