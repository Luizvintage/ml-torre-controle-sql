# Torre de Controle – SQL (PostgreSQL)

Projeto de portfólio focado em **torre de controle logística** usando SQL.

## Estrutura
- `schema.sql`: modelagem do banco (dimensões e fatos)
- `seed.sql`: dados de exemplo
- `kpis.sql`: consultas de indicadores operacionais

## KPIs
- OTIF (entregas no prazo)
- Backlog de pedidos
- Pedidos atrasados
- SLA médio por transportadora
- Exceções operacionais

## Tecnologias
- PostgreSQL
- SQL
- VS Code

## Execução
Executar os arquivos SQL em um banco PostgreSQL local, na ordem:
1. schema.sql
2. seed.sql
3. kpis.sql