# Plano de Desenvolvimento Individual (PDI) — Versão 3

## 🎯 Objetivos Macro
* **Mobile iOS:** Consolidar domínio de `SwiftUI`, `Swift Concurrency` e Performance de forma autônoma via projeto pessoal criado do zero.
* **Full-Stack Web:** Ganhar capacidade de contribuir em projetos web com foco em renderização moderna (`SSG`, `SSR` e `App Router`), mantendo o core mobile.
* **Liderança & Soft Skills:** Desenvolver comportamentos de referência técnica no time e articular raciocínio técnico com clareza para diferentes stakeholders.

---

## 📅 Cronograma Geral
* **Período:** *A Definir*

---

## 🚀 Pilares de Desenvolvimento

### Pilar 1: Excelência Técnica iOS (Core)

#### 1. Dominar Swift Concurrency
* **Detalhe:** Usar `async/await`, `actors` e *structured concurrency* para todos os fluxos assíncronos do app pessoal. Banir o uso de `DispatchQueue` e *completion handlers*.
* **Como:** Refatoração profunda dentro do projeto pessoal.
* **Entregável:** Codebase sem dispatch/callbacks + nota técnica documentando as decisões de concorrência no `README`.

#### 2. Profiling e Performance com Instruments
* **Detalhe:** Rodar sessões de *Time Profiler*, *Allocations* e *Hangs Instrument* no app pessoal. Identificar, corrigir e documentar ao menos um gargalo real de performance (uma habilidade rara e altamente valorizada).
* **Como:** Uso do Instruments + refatoração do projeto pessoal.
* **Entregável:** Artigo curto (Blog, Notion ou Gist) com a análise e o antes/depois (com screenshots).

#### 3. Maturidade Arquitetural (ADRs)
* **Detalhe:** Documentar 3 decisões estruturais do projeto no formato **ADR** (*Architecture Decision Records*), detalhando o contexto, alternativas consideradas, decisão e consequências.
* **Como:** Documentação técnica do projeto pessoal.
* **Entregável:** Pasta `/docs/adr` criada no repositório contendo as 3 ADRs autorais.

---

### Pilar 2: Expansão Full-Stack (Web Moderno)

#### 4. Base React: Componentes, Hooks e Estado
* **Detalhe:** Construir uma SPA (ex: dashboard de finanças ou tracker de estudos) para fixar `useState`, `useEffect`, `Context` e *custom hooks*. Mapear os conceitos análogos ao UIKit/SwiftUI para acessar o aprendizado.
* **Como:** Criação de um projeto pessoal web do zero.
* **Entregável:** Mini-projeto React publicado (Vercel ou GitHub Pages).

#### 5. Next.js e Estratégias de Renderização
* **Detalhe:** Dominar os conceitos de **SSG** (Static Site Generation), **SSR** (Server-Side Rendering) e **ISR** (Incremental Static Regeneration). Compreender a divisão de *Server vs Client Components* dentro do *App Router*.
* **Como:** Evolução e migração da SPA React para Next.js.
* **Entregável:** Projeto funcional com pelo menos duas estratégias de renderização distintas implementadas e documentadas.

#### 6. TypeScript no Contexto Web
* **Detalhe:** Aprofundar em tipos utilitários, *generics* e boas práticas de TS para React. Aproveitar o background de Swift (fortemente tipado) para mapear conceitos: `protocols` → `interfaces`, `enums` → `union types`, e `optionals` → `nullish coalescing`.
* **Como:** Refatoração do projeto React/Next.js aplicando modo estrito (`strict: true`).
* **Entregável:** Codebase web 100% tipada sem uso de `any`.

---

### Pilar 3: Influência, Comunicação e Liderança

#### 7. Comunicação de Tradeoffs (Linguagem Acessível)
* **Detalhe:** Praticar a tradução de decisões técnicas para stakeholders não-técnicos (PMs, design, liderança), utilizando frameworks de comunicação clara como o *Pyramid Principle*.
* **Como:** Escrita contínua aplicada a qualquer decisão relevante, seguindo o template:
  > "Se fizermos X, ganhamos Y, mas abrimos mão de Z. Recomendo X porque..."
* **Entregável:** 3 decisões de arquitetura ou produto documentadas de forma extremamente acessível.

#### 8. Protagonismo em Cerimônias Ágeis
* **Detalhe:** Adotar postura de referência técnica em refinamentos e plannings: levantar riscos com clareza, estimar com contexto e entender as dores de negócio antes de propor a solução.
* **Como:** Atuação ativa nas cerimônias do squad no dia a dia profissional.
* **Entregável:** Feedback formal de um PM ou líder sobre a qualidade e impacto das contribuições.

---

## 📚 Sugestões de Aprofundamento para o Próximo Ciclo
* Como estruturar um ADR para um projeto iOS pessoal.
* Instruments: guia prático de por onde começar.
* Diferenças práticas e cenários de uso: SSG vs SSR vs ISR no Next.js.
* Guia de transição: Como desenvolvedores iOS aprendem React mais rápido.
* O framework *Pyramid Principle* aplicado à escrita técnica.
* Traduzindo o "iOS": Como escrever sobre engenharia mobile para não-desenvolvedores.