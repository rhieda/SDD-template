# .claude/CONTEXT.md
# ─────────────────────────────────────────────────────────────────────
# Cole este arquivo no início de toda conversa nova com o Claude.
# Ele substitui a necessidade de re-explicar o projeto a cada sessão.
# ─────────────────────────────────────────────────────────────────────

# Contexto do projeto — MeuApp iOS

## Stack

- Linguagem: Swift 5.9+
- Arquitetura: Clean Swift (VIP — ViewController → Interactor → Presenter)
- iOS target: 16.0+
- Testes: XCTest
- Package manager: Swift Package Manager (SPM)
- Sem Storyboard — UIKit programático

## Estrutura de uma cena Clean Swift

Cada cena contém exatamente estes arquivos:

```
NomeCena/
├── NomeCena.Models.swift         # Request / Response / ViewModel (enums por UC)
├── NomeCenaViewController.swift  # eventos UI → request | viewModel → UI
├── NomeCenaInteractor.swift      # regras de negócio + orquestração
├── NomeCenaPresenter.swift       # Response → ViewModel (lógica de display)
├── NomeCenaWorker.swift          # chamadas de rede / persistência
├── NomeCenaRouter.swift          # navegação entre cenas
└── NomeCenaConfigurator.swift    # wiring do ciclo VIP
```

Testes em `MeuAppTests/Scenes/NomeCena/`:
```
NomeCenaInteractorTests.swift
NomeCenaPresenterTests.swift
Spies/NomeCenaPresenterSpy.swift
Spies/NomeCenaDisplaySpy.swift
```

## Convenções obrigatórias

**ViewController**
- Nunca tem lógica de negócio
- Só faz: evento de UI → chamar interactor | receber viewModel → atualizar UI
- Implementa o protocolo NomeCenaDisplayLogic
- Referencia o interactor via NomeCenaBusinessLogic (protocolo)

**Interactor**
- Nunca importa UIKit
- Implementa NomeCenaBusinessLogic e NomeCenaDataStore
- Lógica de validação em métodos privados comentados com ID da regra
- Chama worker para operações de rede/persistência
- Passa resultado ao presenter via NomeCenaPresentationLogic

**Presenter**
- Nunca tem lógica de negócio
- Transforma Response → ViewModel (única camada que decide textos de erro, cores de borda)
- UIColor fica em extensions separadas no mesmo arquivo
- Referencia viewController como weak var via DisplayLogic

**Worker**
- Sempre tem: protocolo + implementação real + Mock
- Mock tem `shouldSucceed: Bool` e `stubbedToken: String`
- Implementação real usa URLSession injetável no init

**Router**
- Implementa RoutingLogic + DataPassing
- Único responsável pela navegação (ViewController nunca navega diretamente)
- Passa dados entre cenas via DataStore → DataStore

**Configurator**
- Enum com método estático `configure(_ vc: NomeCenaViewController)`
- Único lugar onde as dependências são instanciadas e conectadas

## Convenções de spec

- Specs ficam em `specs/features/*.spec.yaml`
- IDs de regra: VAL (validação), NET (rede), UI (display), NAV (navegação), BIZ (negócio)
- Cada ID aparece em 3 lugares: spec YAML + comentário no código + nome do teste
- Testes nomeados: `test_{ID}_{descricao_snake_case}`
- Fixtures da spec viram casos de teste automaticamente

## Arquivos de referência no repositório

- `SPEC.md` — guia do processo SDD (convenções, ciclo de vida, prompts)
- `specs/features/Login.spec.yaml` — spec aprovada, use como modelo de formato
- `MeuApp/Scenes/Login/` — implementação de referência completa

## Instruções para geração de código

1. Leia a spec YAML fornecida antes de escrever qualquer código
2. Crie os arquivos nesta ordem: Models → Interactor → Presenter → ViewController → Worker → Router → Configurator
3. Comente cada bloco relevante com o ID da regra: `// VAL001`, `// NET002`
4. Nunca adicione comportamento que não esteja na spec
5. Nunca use force unwrap (`!`) — use guard let / if let
6. Nunca navegue diretamente na ViewController — use o Router
7. Nunca importe UIKit no Interactor
