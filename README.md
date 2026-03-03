# Akita Dev Method Kit

Skill instalavel para Codex no estilo "programar com IA com rigor de engenharia":
- plano antes do codigo
- implementacao incremental
- validacao obrigatoria
- revisao critica com riscos residuais

## Requisitos

- Codex com pasta de skills em `$CODEX_HOME/skills` (ou `~/.codex/skills`)
- Bash

## Instalar (uso local)

```bash
git clone <SEU_REPO_GITHUB_URL> akita-dev-method-kit
cd akita-dev-method-kit
bash scripts/install.sh
```

## Instalar direto via GitHub (1 linha)

```bash
git clone https://github.com/<owner>/akita-dev-method-kit.git && cd akita-dev-method-kit && bash scripts/install.sh
```

## Atualizar

```bash
cd akita-dev-method-kit
git pull
bash scripts/install.sh
```

## Desinstalar

```bash
bash scripts/uninstall.sh
```

## Estrutura

- `skills/akita-dev-method/SKILL.md`: regras e workflow principal
- `skills/akita-dev-method/references/review-checklist.md`: checklist de review
- `skills/akita-dev-method/agents/openai.yaml`: metadados para UI

## Publicar no GitHub

```bash
cd akita-dev-method-kit
git init
git add .
git commit -m "feat: initial Akita Dev Method skill"
git branch -M main
git remote add origin https://github.com/<owner>/akita-dev-method-kit.git
git push -u origin main
```
