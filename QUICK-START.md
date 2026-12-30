# ⚡ Guia Rápido de Início

## 🎯 Objetivo
Seu portfólio de Machine Learning Engineer pronto para publicação em GitHub Pages.

## 🚀 Começar Agora

### 1️⃣ Executar Localmente
```bash
# Clone o repositório (se ainda não fez)
git clone https://github.com/DenilsonPaco98/portfolio-paco.github.io.git
cd portfolio-paco.github.io

# Inicie um servidor local
python -m http.server 8000

# Acesse: http://localhost:8000
```

### 2️⃣ Personalizar Conteúdo
Edite as informações em cada página:
- **index.html** - Sua apresentação principal
- **pages/about.html** - Sobre você e experiência
- **pages/academic.html** - Formação e skills
- **pages/certificates.html** - Links para diplomas em PDF
- **pages/projects.html** - Seus projetos
- **pages/contact.html** - Suas redes sociais e email

### 3️⃣ Adicionar Diplomas
1. Coloque os PDFs em `/diplomas/`
2. Atualize links em `pages/certificates.html`

### 4️⃣ Publicar no GitHub Pages
```bash
# Verifique mudanças
git status

# Faça commit
git add -A
git commit -m "chore: Personalizar portfólio"

# Envie para GitHub
git push origin main

# Aguarde 1-5 minutos
# Seu site estará em: https://SEU_USERNAME.github.io
```

---

## 🎨 Personalizações Rápidas

### Alterar Cores
Edite `assets/css/style.css` (procure por `:root`):
```css
--color-primary: #1e3c72;        /* Cor principal */
--color-secondary: #2a5298;      /* Cor secundária */
--color-accent: #00d4ff;         /* Cor de destaque */
```

### Adicionar Redes Sociais
Procure por "social-links" em qualquer página e adicione:
```html
<a href="https://seu-link.com" target="_blank">🔗 Plataforma</a>
```

### Alterar Foto de Perfil
Adicione em `pages/about.html`:
```html
<img src="../assets/images/seu-foto.jpg" class="profile-image" alt="Sua foto">
```

---

## ✨ Funcionalidades Incluídas

✅ Tema claro/escuro automático
✅ Menu responsivo para mobile
✅ Galeria de diplomas com lightbox
✅ Formulário de contato
✅ Animações suaves ao scroll
✅ 100% sem dependências externas
✅ Pronto para GitHub Pages

---

## 📱 Testar Responsividade

```bash
# Abra no navegador e use F12 (DevTools)
# Clique no ícone mobile (Ctrl+Shift+M)
# Teste em diferentes tamanhos de tela
```

---

## 🆘 Troubleshooting

### Servidor não inicia
```bash
# Verifique se Python está instalado
python --version

# Tente outra porta se 8000 está ocupada
python -m http.server 8001
```

### CSS/JS não carregam
- Limpe cache: Ctrl+Shift+Delete
- Ou abra em navegação privada

### Git erro ao fazer push
```bash
# Configure seu git
git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"

# Tente novamente
git push origin main
```

---

## 📚 Recursos Úteis

- **MDN Web Docs**: https://developer.mozilla.org
- **CSS Reference**: https://developer.mozilla.org/en-US/docs/Web/CSS
- **GitHub Pages Docs**: https://pages.github.com
- **HTML Validator**: https://validator.w3.org

---

## 💡 Dicas

1. **Mantenha URLs consistentes** - Atualize links ao renomear pastas
2. **Teste em multiple browsers** - Chrome, Firefox, Safari, Edge
3. **Use imagens otimizadas** - Comprima fotos antes de adicionar
4. **Backup de diplomas** - Guarde originals fora do repositório
5. **Commits frequentes** - Faça pequenos commits regularmente

---

## 🎓 Próximos Passos

- [ ] Personalizar todas as páginas com suas informações
- [ ] Adicionar fotos e imagens
- [ ] Configurar domínio customizado (opcional)
- [ ] Adicionar Google Analytics (opcional)
- [ ] Configurar email de contato (Formspree, etc)

---

**Dúvidas?** Consulte o README.md para documentação completa.

Boa sorte com seu portfólio! 🚀
