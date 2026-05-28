# PDI - Todas as Trilhas (Versão 3)

## 1. Arquitetura iOS & Profundidade Técnica
**Objetivo:** Consolidar domínio de SwiftUI, Swift Concurrency e Performance de forma autônoma — via projeto pessoal criado do zero, sem dependência de contexto profissional.

> **Nota:** Todos os entregáveis são independentes de emprego atual. O projeto pessoal serve de fio condutor para todos os objetivos da trilha.

### Cronograma
- **M1–M2:** SwiftUI + projeto pessoal
- **M3–M4:** Concurrency + performance
- **M5–M6:** ADRs e documentação técnica

### Objetivos
1. **Criar um projeto pessoal novo do zero em SwiftUI**
   - **Detalhe:** Escolher um app simples mas completo (ex: tracker de hábitos, leitor de RSS, app de finanças pessoais) e construí-lo inteiramente em SwiftUI. Forçar o aprendizado de NavigationStack, ciclo de vida, bindings e composition de views em um contexto real, não em tutoriais isolados.
   - **Entregável:** Repositório público com README e screenshots.
   - **Como:** Projeto pessoal novo.

2. **Dominar Swift Concurrency no projeto pessoal**
   - **Detalhe:** Usar async/await, actors e structured concurrency para todos os fluxos assíncronos do app. Evitar DispatchQueue e completion handlers. Documentar no README as decisões de concorrência e o raciocínio por trás delas.
   - **Entregável:** Codebase sem Dispatch/callbacks + nota técnica no README.
   - **Como:** Refatoração dentro do projeto pessoal.

3. **Sessão de profiling com Instruments no projeto pessoal**
   - **Detalhe:** Usar Time Profiler, Allocations e Hangs Instrument no próprio app. Identificar ao menos um problema real de performance, corrigir e documentar o antes/depois com screenshots. Habilidade rara entre sêniores iOS e muito valorizada em processos seletivos para referência técnica.
   - **Entregável:** Artigo curto (blog, Notion ou gist) com análise e fix.
   - **Como:** Instruments + projeto pessoal.

4. **Produzir Architecture Decision Records (ADRs) do próprio projeto**
   - **Detalhe:** Documentar 3 decisões arquiteturais no formato ADR — contexto, alternativas consideradas, decisão e consequências. ADRs autorais demonstram maturidade técnica mesmo fora de um ambiente corporativo e compõem um portfólio técnico sólido.
   - **Entregável:** Pasta `/docs/adr` no repositório com 3 ADRs.
   - **Como:** Documentação do projeto pessoal.

#### Sugestões de Aprofundamento
- Ideias de app pessoal para praticar SwiftUI e Swift Concurrency
- Como estruturar um ADR para um projeto iOS pessoal
- Instruments: por onde começar

---

## 2. React & Next.js — Web Full-Stack
**Objetivo:** Ganhar capacidade de contribuir em projetos full-stack com foco em renderização moderna — SSG, SSR e App Router — sem abandonar o core mobile.

> **Nota:** Meta realista para 6 meses: não virar especialista, mas ficar contribuível. Seu background com Swift fortemente tipado é um atalho direto para TypeScript.

### Cronograma
- **M1–M2:** Fundamentos React + TypeScript
- **M3–M4:** Next.js SSG, SSR e App Router
- **M5–M6:** Projeto real ou contribuição interna

### Objetivos
1. **Base React: componentes, hooks e estado**
   - **Detalhe:** Construir uma pequena SPA (ex: dashboard de finanças pessoais, tracker de estudos) para fixar `useState`, `useEffect`, `Context` e custom hooks. Os padrões são análogos ao UIKit/SwiftUI — mapear os conceitos acelera o aprendizado.
   - **Entregável:** Mini-projeto React publicado (Vercel ou GitHub Pages).
   - **Como:** Projeto pessoal.

2. **Next.js: SSG, SSR, ISR e App Router**
   - **Detalhe:** Entender as estratégias de renderização — Static Site Generation (SSG) para páginas pré-geradas no build, Server-Side Rendering (SSR) para dados dinâmicos em tempo real, e Incremental Static Regeneration (ISR) para o meio-termo. Compreender quando cada estratégia faz sentido e como o App Router organiza Server vs Client Components em torno dessas escolhas.
   - **Entregável:** Projeto com ao menos duas estratégias de renderização distintas implementadas e documentadas.
   - **Como:** Evolução do projeto React.

3. **TypeScript no contexto web**
   - **Detalhe:** Aprofundar em tipos utilitários, generics e boas práticas TS para React. A experiência com Swift fortemente tipado ajuda diretamente — mapear os conceitos análogos (protocolos → interfaces, enums → union types, optionals → nullish coalescing).
   - **Entregável:** Codebase React/Next totalmente tipada com TS strict.
   - **Como:** Refatoração do projeto existente.

4. **Contribuição em projeto web no contexto profissional**
   - **Detalhe:** Identificar oportunidade de contribuir com front-end web no Itaú — ferramenta interna, portal, design system web. Mesmo uma contribuição pequena gera visibilidade e valida a trilha junto à liderança.
   - **Entregável:** PR mergeado em projeto web profissional.
   - **Como:** Iniciativa interna no Itaú.

#### Sugestões de Aprofundamento
- Qual a diferença prática entre SSG, SSR e ISR no Next.js e quando usar cada um?
- Como desenvolvedores iOS costumam aprender React mais rápido?

---

## 3. Liderança Técnica & Influência no Time
**Objetivo:** Desenvolver comportamentos de referência técnica no time — o reconhecimento segue o comportamento consistente, não o contrário.

> **Nota:** Os objetivos desta trilha se aplicam ao contexto profissional atual, mas também podem ser praticados em comunidades open source ou grupos de estudo.

### Cronograma
- **M1–M2:** Mentoria e code review
- **M3–M4:** Ownership de iniciativa técnica
- **M5–M6:** Referência reconhecida no squad

### Objetivos
1. **Elevar a qualidade dos code reviews**
   - **Detalhe:** Passar de revisor que aponta erros para revisor que ensina. Comentários com contexto ("por que" além do "o quê"), sugestões construtivas e reconhecimento de boas decisões. Definir para si mesmo um padrão de review e mantê-lo consistente.
   - **Entregável:** Feedback positivo de pelo menos 2 colegas sobre reviews.
   - **Como:** Prática contínua no dia a dia.

2. **Mentoriar um desenvolvedor júnior ou pleno**
   - **Detalhe:** Estabelecer 1:1 quinzenal informal com alguém do squad ou comunidade. Não exige estrutura formal — consistência e intenção já diferenciam. Desenvolve liderança, escuta ativa e comunicação técnica simultaneamente.
   - **Entregável:** 6 encontros realizados com evolução mapeada.
   - **Como:** Squad ou comunidade iOS.

3. **Liderar uma iniciativa técnica do início ao fim**
   - **Detalhe:** Propor, desenhar e conduzir uma melhoria técnica real — refatoração, padronização, nova ferramenta ou processo. Incluir levantamento, proposta escrita, implementação e retrospectiva com impacto documentado.
   - **Entregável:** Iniciativa documentada entregue com impacto mensurável.
   - **Como:** Squad ou projeto open source.

4. **Fazer ao menos uma apresentação técnica para um grupo**
   - **Detalhe:** Tech talk interna, apresentação em meetup iOS ou gravação de vídeo/post técnico — qualquer formato que coloque o conhecimento em público. Visibilidade e prática de comunicação técnica num ambiente real, não só em exercícios privados.
   - **Entregável:** Tech talk realizada ou conteúdo publicado.
   - **Como:** Squad, meetup ou comunidade online.

#### Sugestões de Aprofundamento
- Como estruturar um tech talk de 20 minutos sobre um tema de iOS?
- Como dar feedback de code review de forma construtiva e eficaz?

---

## 4. Comunicação de Decisões Técnicas
**Objetivo:** Desenvolver a capacidade de articular raciocínio técnico com clareza — para pares, líderes e stakeholders não-técnicos — consolidando a imagem de referência técnica.

> **Nota:** O foco aqui não é liderança de pessoas, mas sim a capacidade de influenciar decisões técnicas por meio da qualidade da comunicação e da argumentação.

### Cronograma
- **M1–M2:** Frameworks de comunicação
- **M3–M4:** Prática em contextos reais
- **M5–M6:** Escrita técnica pública

### Objetivos
1. **Aprender a comunicar tradeoffs em linguagem acessível**
   - **Detalhe:** Para cada decisão técnica relevante, praticar o template: "Se fizermos X, ganhamos Y, mas abrimos mão de Z. Recomendo X porque...". O objetivo não é simplificar demais, mas tornar o raciocínio técnico legível para quem não compartilha o mesmo contexto — pares de outras áreas, PMs ou gestores.
   - **Entregável:** 3 decisões documentadas de forma acessível.
   - **Como:** Escrita contínua, qualquer contexto.

2. **Participar ativamente de refinamentos e plannings com voz técnica**
   - **Detalhe:** Praticar em tempo real: levantar riscos técnicos com clareza, estimar com contexto e perguntar o "por quê" do negócio antes de estimar. Postura de quem pensa junto na solução, não apenas executa o que foi definido — marca de uma referência técnica reconhecida.
   - **Entregável:** Feedback de PM ou líder sobre qualidade das contribuições.
   - **Como:** Cerimônias ágeis do squad.

3. **Produzir um documento técnico acessível (one-pager)**
   - **Detalhe:** Escrever uma proposta técnica de 1 página para um público misto — técnico e não-técnico. Praticar clareza, síntese e argumentação. Pode ser baseado em uma decisão do projeto pessoal ou em uma iniciativa profissional — o que importa é o exercício de tornar o raciocínio legível.
   - **Entregável:** One-pager revisado por alguém fora da área técnica.
   - **Como:** Documentação de iniciativa real ou pessoal.

4. **Publicar conteúdo técnico acessível ao público**
   - **Detalhe:** Escrever ao menos um artigo, post ou thread técnica sobre um tema que domina — arquitetura iOS, Swift Concurrency, decisões de projeto. O ato de escrever para um público externo é o exercício mais eficaz de clareza técnica, além de construir reputação como referência na área.
   - **Entregável:** Conteúdo publicado (blog, Medium, LinkedIn, dev.to).
   - **Como:** Publicação pública.

#### Sugestões de Aprofundamento
- Me explique o Pyramid Principle aplicado à escrita técnica
- Como escrever um artigo técnico sobre iOS que seja acessível para não-desenvolvedores?
