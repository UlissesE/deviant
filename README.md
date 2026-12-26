# Deviant

> Encurtador de links. Simples, básico, prático.

`dvnt.ly/hy8GU9`

![status](https://img.shields.io/badge/status-em%20desenvolvimento-orange)

---

## Sobre

URLs longas quebram em chats, estouram limites de caracteres, ficam feias em material impresso e não cabem em um QR code legível. O **Deviant** troca uma URL longa por um código curto que redireciona para o destino original.

Já existem soluções maduras para isso. O Deviant é, antes de tudo, um **projeto técnico de estudo**: o foco está na engenharia por trás de um encurtador, não em competir como produto. Cada decisão importante é registrada e explicada neste repositório.

## O que ele faz

- Transforma uma URL longa em um link curto.
- Redireciona o link curto para o destino original.
- Garante que uma mesma URL sempre gere o mesmo código.
- Rejeita destinos suspeitos ou proibidos.
- Responde de forma apropriada para links inexistentes, expirados ou desativados.
- Foi pensado para suportar muito mais leituras do que escritas.

## O que ele não faz

- Não permite alterar o destino de um link já criado.
- Não oferece analytics profundo.
- Não implementa infraestrutura multi-região (ela aparece apenas na arquitetura-alvo).

## Princípios de projeto

- **O link é um contrato.** Um código publicado nunca muda nem quebra.
- **Leitura é o caminho crítico.** O redirecionamento precisa ser rápido; o sistema é desenhado em torno disso.
- **Disponibilidade acima de precisão.** Se um componente auxiliar falhar (como o cache), o redirecionamento continua funcionando.
- **Segurança em camadas.** Um encurtador público atrai phishing e spam, então validação, política de destino, limites de uso e derrubada de links fazem parte do desenho desde o início.
- **Decidir, medir, registrar.** Escolhas técnicas viram ADRs curtos, e ganhos de desempenho são medidos antes e depois.

## Arquitetura

**Arquitetura-alvo:**

```
Cliente -> DNS -> Load Balancer -> API Spring Boot -> Redis (cache) / PostgreSQL -> HTTP redirect
```

**O que este repositório implementa:** API Spring Boot, PostgreSQL e Redis orquestrados com Docker Compose, mais uma interface web em Angular. DNS, balanceador e réplicas fazem parte apenas da visão de produção.

O diagrama completo será adicionado aqui.

## Stack

| Camada | Tecnologia |
|---|---|
| Linguagem | Java |
| Framework | Spring Boot |
| Build | Maven |
| Banco de dados | PostgreSQL + Flyway |
| Cache | Redis |
| Segurança | Spring Security + JWT |
| Front-end | Angular |
| Containers | Docker Compose |
| CI | GitHub Actions |
| Testes | JUnit 5, Mockito, Testcontainers |
| Documentação da API | OpenAPI (springdoc) |

## Premissas de escala

Números usados para dimensionar o desenho. São **premissas**, não metas de implementação.

| Item | Valor |
|---|---|
| Links criados por dia | 10 milhões |
| Proporção leitura : escrita | 100 : 1 |
| Escritas por segundo (média / pico) | ≈ 115 / ≈ 1.150 |
| Leituras por segundo (média) | ≈ 11.500 |
| Capacidade com códigos de 6 caracteres | ≈ 56,8 bilhões (≈ 15 anos nesse ritmo) |

## Decisões de arquitetura

As decisões ficam registradas em [`docs/adr`](docs/adr). Até agora:

- [ADR 001 — Geração do código curto](docs/adr/001-geracao-do-codigo.md)

Próximos temas planejados: normalização e deduplicação de URLs, respostas para links indisponíveis, redirecionamento 301 vs 302, estratégia de cache e limites de tamanho.

## Roadmap

- [ ] **Fase 1 — Núcleo:** criação de links, redirecionamento, validação, erros padronizados, ambiente com Docker Compose
- [ ] **Fase 2 — Qualidade:** testes unitários e de integração, documentação da API, integração contínua
- [ ] **Fase 3 — Expiração e alias:** expiração de links e aliases customizados
- [ ] **Fase 4 — Performance e segurança:** cache, limite de requisições, bloqueio de destinos perigosos, medição antes e depois
- [ ] **Fase 5 — Usuários e interface:** autenticação, gerenciamento de links, interface web, deploy
- [ ] **Fase 6 — Acabamento:** documentação final, diagramas, prints

## Documentação

- [Visão do projeto](docs/visao.md)
- [Contexto e decisões](docs/decisoes-e-contexto.md)

## Como rodar

Em breve.

## Demonstração

Em breve (prints e link do deploy).

## Autor

Feito por **Eduardo** ([@UlissesE](https://github.com/UlissesE)), estudante de Engenharia de Software, como projeto de portfólio para estágio em desenvolvimento backend.
