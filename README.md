# Akita Dev Method Kit

Skill instalavel para Codex no estilo "programar com IA com rigor de engenharia".

## Instalar local (clonado)

```bash
git clone https://github.com/baraodarkdim/akita-dev-method-kit.git
cd akita-dev-method-kit
bash scripts/install.sh
```

## Instalar global (1 linha)

```bash
tmpdir="$(mktemp -d)" && git clone https://github.com/baraodarkdim/akita-dev-method-kit.git "$tmpdir/akita-dev-method-kit" && bash "$tmpdir/akita-dev-method-kit/scripts/install.sh" && rm -rf "$tmpdir"
```
