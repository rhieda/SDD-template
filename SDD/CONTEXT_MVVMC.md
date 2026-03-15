# .claude/CONTEXT.md
# ─────────────────────────────────────────────────────────────────────
# Cole este arquivo no início de toda conversa nova com o Claude.
# Ele substitui a necessidade de re-explicar o projeto a cada sessão.
# ─────────────────────────────────────────────────────────────────────

# Contexto do projeto — MeuApp iOS

## Stack

- Linguagem: Swift 5.9+
- Arquitetura: MVVM-C (Model → ViewModel → View + Coordinator para navegação)
- iOS target: 16.0+
- Testes: XCTest
- Package manager: Swift Package Manager (SPM)
- Sem Storyboard — UIKit programático
- Combine para bindings ViewModel → ViewController (nada de RxSwift)

## Estrutura de uma feature MVVM-C

Cada feature contém exatamente estes arquivos:

```
Features/NomeFeature/
├── NomeFeatureModels.swift        # structs de estado, enums de evento e de resultado
├── NomeFeatureViewModel.swift     # estado, lógica de negócio, bindings via Combine
├── NomeFeatureViewController.swift# subscribe nos publishers | atualiza UI | delega ações à ViewModel
├── NomeFeatureCoordinator.swift   # navegação — único responsável por push/present/dismiss
└── NomeFeatureService.swift       # chamadas de rede / persistência (protocolo + real + mock)
```

Testes em `MeuAppTests/Features/NomeFeature/`:
```
NomeFeatureViewModelTests.swift    # testa lógica de negócio e estados via publishers
NomeFeatureCoordinatorTests.swift  # testa se os eventos de navegação foram disparados
Mocks/NomeFeatureServiceMock.swift # isola a rede nos testes de ViewModel
```

## Convenções obrigatórias

**Models**
- Structs imutáveis para estado da UI: `NomeFeatureState` (enum ou struct com todos os campos)
- Enum de eventos de usuário: `NomeFeatureEvent` (ex: `.emailChanged(String)`, `.submitTapped`)
- Enum de resultado de navegação: `NomeFeatureRoute` (ex: `.goToHome(token: String)`, `.dismiss`)
- Nunca contém lógica — só tipos

**ViewModel**
- `final class` — nunca struct
- Expõe estado via `@Published var state: NomeFeatureState`
- Recebe eventos via `func handle(_ event: NomeFeatureEvent)`
- Nunca importa UIKit
- Nunca navega diretamente — emite `routeSubject: PassthroughSubject<NomeFeatureRoute, Never>`
- Chama o Service para operações de rede/persistência
- Lógica de validação em métodos privados comentados com ID da regra
- Inicia com `init(service: NomeFeatureServiceProtocol)`

**ViewController**
- Nunca tem lógica de negócio
- `viewDidLoad` → chama `bindViewModel()`
- `bindViewModel()` → `.sink` nos `@Published` da ViewModel, atualiza UI
- Ações de UI → `viewModel.handle(.eventoCorrespondente)`
- Nunca navega diretamente — recebe rota via `viewModel.routeSubject` e repassa ao Coordinator
- Armazena `Set<AnyCancellable>` para cancelamentos

**Coordinator**
- `protocol Coordinator { func start() }`
- Cada feature tem seu próprio Coordinator
- O AppCoordinator raiz instancia e gerencia os Coordinators filhos
- Recebe `NomeFeatureRoute` via sink e executa a navegação correspondente
- Único lugar que chama `navigationController.push/present`
- Passa dados entre features via closures ou via init do próximo Coordinator

**Service**
- Sempre tem: `NomeFeatureServiceProtocol` + implementação real + `NomeFeatureServiceMock`
- Mock tem `shouldSucceed: Bool` e campos `stubbed*` para respostas controladas
- Implementação real usa `URLSession` injetável no `init`
- Retorna `AnyPublisher<Resultado, Error>` — nunca usa completion handlers

## Fluxo de dados (obrigatório seguir esta direção)

```
ViewController → handle(event) → ViewModel → Service → AnyPublisher
     ↑                               ↓
  sink UI                    @Published state
     ↑                               ↓
     └──────────── Combine ──────────┘

ViewModel → routeSubject → ViewController → Coordinator → push/present
```

## Convenções de spec

- Specs ficam em `specs/features/*.spec.yaml`
- IDs de regra seguem o padrão de namespace: `LOGIN-VAL001`, `LOGIN-NET001`, etc.
- Prefixos: VAL (validação), NET (rede), UI (display), NAV (navegação), BIZ (negócio)
- Cada ID aparece em 3 lugares: spec YAML + comentário no código + nome do teste
- Testes nomeados: `test_{NAMESPACE-ID}_{descricao_snake_case}`
- Fixtures da spec viram casos de teste automaticamente
- `useCases` da spec mapeiam para métodos `handle(_ event:)` da ViewModel

## Mapeamento spec → MVVM-C

| Elemento da spec    | Onde implementar em MVVM-C              |
|---------------------|-----------------------------------------|
| `trigger`           | Evento de UI → `viewModel.handle(.x)`  |
| `request` (campos)  | `NomeFeatureEvent` associado            |
| `response`          | `NomeFeatureState` atualizado           |
| `rules VAL/BIZ`     | Métodos privados da ViewModel           |
| `rules NET`         | Service (chamada) + ViewModel (orquestra)|
| `displayRules UI`   | ViewController no `bindViewModel()`     |
| `navigation`        | ViewModel emite `NomeFeatureRoute`      |
|                     | Coordinator recebe e navega             |

## Arquivos de referência no repositório

- `SPEC.md` — guia do processo SDD (convenções, ciclo de vida, prompts)
- `specs/features/Login.spec.yaml` — spec aprovada, use como modelo de formato
- `MeuApp/Features/Login/` — implementação de referência completa

## Instruções para geração de código

1. Leia a spec YAML fornecida antes de escrever qualquer código
2. Crie os arquivos nesta ordem:
   Models → ViewModel → Service (protocolo + real + mock) → ViewController → Coordinator
3. Comente cada bloco relevante com o ID da regra: `// LOGIN-VAL001`, `// LOGIN-NET002`
4. Nunca adicione comportamento que não esteja na spec
5. Nunca use force unwrap (`!`) — use `guard let` / `if let`
6. Nunca importe UIKit na ViewModel
7. Nunca navegue diretamente na ViewController — emita uma `NomeFeatureRoute` e deixe o Coordinator agir
8. Nunca use completion handlers no Service — use `AnyPublisher`
9. Toda subscription deve ser armazenada em `cancellables: Set<AnyCancellable>`
10. O Coordinator deve ser o único a instanciar e configurar a ViewController com a ViewModel
