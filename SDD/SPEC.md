# SPEC.md — Guia de Spec Driven Development

> **O que é este arquivo?**
> Este é o **guia do processo** — explica como o time escreve, organiza e usa specs.
> As specs das features ficam em `specs/features/*.spec.yaml` (arquivos separados).
> Este arquivo fica na raiz do repositório e nunca muda de formato.

---

## Índice

1. [Os dois artefatos](#1-os-dois-artefatos)
2. [Estrutura do repositório](#2-estrutura-do-repositório)
3. [Anatomia de uma spec YAML](#3-anatomia-de-uma-spec-yaml)
4. [Convenções de nomenclatura](#4-convenções-de-nomenclatura)
5. [Ciclo de vida de uma spec](#5-ciclo-de-vida-de-uma-spec)
6. [Integração com o Claude](#6-integração-com-o-claude)
7. [Prompts prontos](#7-prompts-prontos)
8. [Automações](#8-automações)

---

## 1. Os dois artefatos

É importante entender a diferença entre os dois documentos do SDD neste projeto:

```
SPEC.md                          ← VOCÊ ESTÁ AQUI
│  Guia do processo. Explica como
│  escrever specs, convenções,
│  fluxo de trabalho, prompts.
│  Não muda a cada feature.
│
└── specs/features/Login.spec.yaml        ← SPEC DE FEATURE
    specs/features/RecuperacaoSenha.spec.yaml
    specs/features/Perfil.spec.yaml
         Descreve o comportamento de uma
         cena específica. Um arquivo por feature.
         Muda quando o produto muda.
```

**Analogia**: o `SPEC.md` é o manual de como montar um móvel da IKEA.
Os arquivos `.spec.yaml` são os desenhos técnicos de cada móvel específico.

---

## 2. Estrutura do repositório

```
MeuApp/
│
├── SPEC.md                          ← guia do processo (este arquivo)
│
├── specs/
│   ├── features/
│   │   ├── Login.spec.yaml          ← spec da cena de Login
│   │   ├── RecuperacaoSenha.spec.yaml
│   │   └── Perfil.spec.yaml
│   ├── shared/
│   │   ├── ValidationRules.yaml     ← regras reutilizáveis entre cenas
│   │   └── NetworkErrors.yaml       ← erros de rede padronizados
│   └── schemas/
│       └── spec.schema.json         ← valida estrutura dos YAMLs
│
├── .claude/
│   ├── CONTEXT.md                   ← contexto permanente do projeto
│   ├── prompts/
│   │   ├── generate-scene.md
│   │   ├── generate-tests.md
│   │   ├── review-spec.md
│   │   └── update-spec.md
│   └── hooks/
│       └── pre-commit-spec-check.sh
│
├── MeuApp/
│   └── Scenes/
│       └── Login/
│           ├── Login.Models.swift
│           ├── LoginViewController.swift
│           ├── LoginInteractor.swift
│           ├── LoginPresenter.swift
│           ├── LoginWorker.swift
│           ├── LoginRouter.swift
│           └── LoginConfigurator.swift
│
└── MeuAppTests/
    └── Scenes/
        └── Login/
            ├── LoginInteractorTests.swift
            ├── LoginPresenterTests.swift
            └── Spies/
                ├── LoginPresenterSpy.swift
                └── LoginDisplaySpy.swift
```

---

## 3. Anatomia de uma spec YAML

Toda spec de feature tem exatamente estas 5 seções:

### 3.1 Cabeçalho

Identifica a cena e controla o ciclo de aprovação.

```yaml
scene: NomeDaCena          # nome exato da cena Swift (sem espaços)
architecture: CleanSwift   # sempre CleanSwift neste projeto
version: 1.0.0             # semver — bump obrigatório a cada mudança
status: draft              # draft | approved | deprecated
author: nome-do-autor
approved_by: ""            # preenchido pelo tech lead ao aprovar
date: YYYY-MM-DD
description: >
  Uma frase descrevendo o propósito desta cena.
```

### 3.2 useCases

O coração da spec. Cada use case mapeia um evento de UI a um ciclo VIP completo.

```yaml
useCases:
  UC01_NomeDoUseCase:
    trigger: "o evento que dispara (ex: campo perde foco)"
    request:
      campo: Tipo           # o que a ViewController envia ao Interactor
    response:
      campo: Tipo           # o que o Interactor envia ao Presenter
    rules:
      - ID001: "descrição da regra de negócio"
      - ID002: "outra regra"
```

> **Regra de ouro**: o `request` mapeia para `LoginBusinessLogic`,
> o `response` mapeia para `LoginPresentationLogic`,
> e as `rules` viram os métodos privados do Interactor.

### 3.3 displayRules

Regras que o Presenter aplica ao transformar Response em ViewModel.
Tudo aqui é puramente visual — sem lógica de negócio.

```yaml
displayRules:
  - UI001: "campo inválido exibe borda vermelha + mensagem abaixo"
  - UI002: "botão desabilitado tem alpha 0.35"
```

### 3.4 navigation

Para onde a cena navega em cada outcome.

```yaml
navigation:
  onSuccess: HomeScene
  onCancel: CenaAnterior
  dataPassedForward:
    - authToken (via DataStore)
```

### 3.5 fixtures

Dados prontos para testes. Cada entrada vira um caso de teste automaticamente.

```yaml
fixtures:
  valid:
    email: "user@example.com"
    password: "Senha@123"
  invalid_email:
    email: "semArroba"
    password: "Senha@123"
```

---

## 4. Convenções de nomenclatura

### Prefixos de regras

| Prefixo | Uso                        | Exemplos            |
|---------|----------------------------|---------------------|
| `VAL`   | Validação de campos        | `VAL001`, `VAL002`  |
| `NET`   | Comportamento de rede      | `NET001`, `NET002`  |
| `UI`    | Display / apresentação     | `UI001`, `UI002`    |
| `NAV`   | Navegação entre cenas      | `NAV001`, `NAV002`  |
| `BIZ`   | Regra de negócio           | `BIZ001`, `BIZ002`  |
| `AUTH`  | Autenticação / autorização | `AUTH001`           |
| `ERR`   | Tratamento de erro         | `ERR001`, `ERR002`  |

### Mapeamento regra → camada VIP

| Prefixo | Camada responsável                          |
|---------|---------------------------------------------|
| `VAL`   | Interactor (valida no método privado)       |
| `NET`   | Worker (executa) + Interactor (orquestra)   |
| `UI`    | Presenter (transforma Response → ViewModel) |
| `NAV`   | Router (navega)                             |
| `BIZ`   | Interactor (lógica de negócio)              |
| `AUTH`  | Interactor + Worker                         |
| `ERR`   | Presenter (formata mensagem)                |

### Regra de rastreabilidade

Todo ID de regra deve aparecer em **três lugares**:
1. No YAML da spec: `- VAL001: "descrição"`
2. No código Swift: `// VAL001`
3. No nome do teste: `test_VAL001_emailSemArroba`

Se um ID existe na spec mas não aparece no código, a feature está incompleta.

---

## 5. Ciclo de vida de uma spec

```
[produto descreve feature]
         │
         ▼
  status: draft ──────────────────────────────┐
  (você + Claude escrevem o YAML)             │
         │                                    │ produto muda
         ▼                                    │ → bump versão
  tech lead revisa                            │ → volta para draft
         │                                    │
    ┌────┴────┐                               │
  aprovado  recusado                          │
    │          │                              │
    ▼          └──► ajusta e re-submete       │
  status: approved                            │
  (Claude gera o código)                      │
         │                                    │
         ▼                                    │
  código commitado ◄──────────────────────────┘
         │
         ▼
  CI valida (specs + testes)
         │
         ▼
  merge para main
```

**Regras de transição de status:**
- `draft → approved`: apenas tech lead, após checklist de revisão
- `approved → draft`: qualquer mudança de requisito exige novo draft
- `approved → deprecated`: cena removida do app (mantida no histórico)
- Specs em `draft` **bloqueiam** merge para `main` (via git hook)

---

## 6. Integração com o Claude

### 6.1 O arquivo CONTEXT.md

O arquivo `.claude/CONTEXT.md` é a **memória permanente do projeto**.
Cole-o no início de toda conversa nova com o Claude.

Ele contém:
- Stack e versões (Swift, iOS target, frameworks)
- Convenções do projeto (naming, separação de responsabilidades)
- Onde ficam os arquivos de referência no repositório
- Instruções de comportamento para geração de código

Sem o CONTEXT.md, o Claude gera código genérico.
Com ele, o Claude conhece o seu projeto e gera código pronto para uso.

### 6.2 Fluxo de uma conversa típica

```
1. Abra nova conversa no Claude
2. Cole o conteúdo de .claude/CONTEXT.md
3. Cole o conteúdo da spec YAML da feature
4. Cole o prompt adequado de .claude/prompts/
5. Revise o código gerado
6. Repita colando contexto acumulado se necessário
```

### 6.3 Checklist de qualidade do código gerado

Antes de commitar código gerado pelo Claude, verifique:

- [ ] Cada `guard`/`case`/`func` tem comentário com ID da regra
- [ ] Interactor não importa UIKit
- [ ] Presenter não tem lógica de negócio (só formata mensagens)
- [ ] ViewController não toma decisões — só dispara requests e exibe ViewModels
- [ ] Worker tem protocolo + implementação real + Mock com `shouldSucceed`
- [ ] Configurator faz o wiring completo (vc ↔ interactor ↔ presenter ↔ router)
- [ ] Todos os fixtures da spec têm um teste correspondente

---

## 7. Prompts prontos

Os prompts ficam em `.claude/prompts/`. Abaixo, a referência rápida de quando usar cada um.

| Arquivo                  | Quando usar                                          |
|--------------------------|------------------------------------------------------|
| `generate-scene.md`      | Spec aprovada → gerar os 7 arquivos Swift da cena    |
| `generate-tests.md`      | Código gerado → gerar InteractorTests + PresenterTests + Spies |
| `review-spec.md`         | Antes da aprovação → detectar gaps na spec           |
| `update-spec.md`         | Produto muda requisito → atualizar spec existente    |
| `review-pr.md`           | Code review → verificar aderência do código à spec   |

Cada prompt espera três entradas: `[CONTEXT.md]` + `[spec YAML]` + instruções específicas.

---

## 8. Automações

### Git hook (pré-commit)

```bash
# Instalar
cp .claude/hooks/pre-commit-spec-check.sh .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

Bloqueia commit de specs em `draft` para as branches `main` e `master`.

### GitHub Actions

```bash
# Roda automaticamente em todo PR que toca specs/
# Ver: .github/workflows/spec-validation.yml
```

Valida estrutura YAML e bloqueia draft na main.

### Makefile

```bash
make spec-new       # cria nova spec a partir do template
make spec-validate  # valida todos os YAMLs
make spec-list      # lista todas as specs com status
```
