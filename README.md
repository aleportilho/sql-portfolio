# SQL Portfolio — Alexandre Portilho

🇧🇷 [Português](#português) · 🇺🇸 [English](#english)

## Português

Portfólio de estudo e prática de **SQL Server (T-SQL)**, com foco no dia a dia de suporte de aplicações (N2/N3) e desenvolvimento SQL: consultas de diagnóstico, investigação de incidentes, correção segura de dados e otimização de consultas.

### O que tem aqui
| Pasta | Conteúdo |
|---|---|
| `banco/` | Scripts que criam o banco de prática **SuporteHQ**: um sistema de chamados com clientes, usuários, analistas, sistemas, chamados, interações, deploys e logs de erro (dados fictícios). `SuporteHQ_massa_grande.sql` cria uma tabela de 2 milhões de acessos para treinar desempenho. |
| `curso/` | Minhas soluções das 11 aulas: SELECT, WHERE, funções, GROUP BY, JOINs, CTEs, funções de janela, transações, views e procedures, índices e plano de execução, investigação de incidentes. |
| `consultas-suporte/` | Kit de diagnóstico para SQL Server: sessões, bloqueios, consultas mais pesadas, espaço em disco, backups. |
| `investigacoes/` | Relatório de um incidente investigado com SQL (linha do tempo, evidências, causa raiz). |
| `performance/` | Antes e depois de uma otimização, com logical reads e plano de execução. |
| `entrevistas/` | Treino de exercícios clássicos de entrevista (duplicados, segundo maior, top-N por grupo, NULL). |

### Como rodar
1. SQL Server 2025 (edição Developer, gratuita) e SSMS.
2. Abra `banco/SuporteHQ_tabelas.sql` no SSMS e aperte F5.
3. Abra qualquer arquivo de `curso/` e rode.

### Habilidades
T-SQL · JOINs · CTE · window functions · transações (BEGIN TRAN / ROLLBACK) · stored procedures · views · índices clustered e nonclustered · plano de execução · DMVs (sys.dm_exec_requests) · análise de bloqueios · investigação de incidentes

---

## English

Study and practice portfolio for **SQL Server (T-SQL)**, focused on day-to-day application support (L2/L3) and SQL development: diagnostic queries, incident investigation, safe data fixes and query tuning.

### What's inside
| Folder | Contents |
|---|---|
| `banco/` | Scripts that build the **SuporteHQ** practice database: a ticketing system with customers, users, analysts, systems, tickets, interactions, deploys and error logs (fictional data). `SuporteHQ_massa_grande.sql` adds a 2-million-row access log for performance tuning. |
| `curso/` | My solutions to 11 lessons: SELECT, WHERE, functions, GROUP BY, JOINs, CTEs, window functions, transactions, views and procedures, indexes and execution plans, incident investigation. |
| `consultas-suporte/` | SQL Server diagnostic kit: sessions, blocking, top resource-consuming queries, file sizes, backups. |
| `investigacoes/` | Write-up of an incident investigated with SQL (timeline, evidence, root cause). |
| `performance/` | Before and after of a query tuning, with logical reads and execution plans. |
| `entrevistas/` | Classic interview exercises (duplicates, second highest, top-N per group, NULL traps). |

### How to run
1. SQL Server 2025 (free Developer edition) and SSMS.
2. Open `banco/SuporteHQ_tabelas.sql` in SSMS and press F5.
3. Open any file in `curso/` and run it.

### Skills
T-SQL · JOINs · CTEs · window functions · transactions · stored procedures · views · clustered and nonclustered indexes · execution plans · DMVs · blocking analysis · incident investigation

*Contato / Contact:* <seu LinkedIn>
