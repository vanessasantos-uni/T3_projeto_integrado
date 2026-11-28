# T3_projeto_integrado
Análise de Dados do SIASUS para Apoio à Gestão Municipal de Saúde

# Análise de Dados do SIASUS para Apoio à Gestão Municipal de Saúde (Ijuí/RS)

Trabalho T3 da disciplina Programação para Ciência de Dados. O projeto organiza a produção ambulatorial do SIASUS/DATASUS em um banco MySQL, analisa os dados com Pandas e apresenta os resultados em gráficos, para apoiar o planejamento da Secretaria Municipal de Saúde de Ijuí.

**Integrantes: Julia Rambo e Vanessa da Rosa dos Santos **

## Fontes e período analisado

- **Fonte:** SIASUS, Sistema de Informações Ambulatoriais do SUS, disponibilizado pelo DATASUS (https://datasus.saude.gov.br/transferencia-de-arquivos/).
- **Produção ambulatorial (PARS):** arquivo `PARS2606a` (RS, junho de 2026).
- **Tabelas auxiliares:** `CADGERRS`, `CBO`, `S_CID`, `TB_SIGTAW` (procedimentos), base territorial (`tb_municip`, `rl_municip_micibge`, `tb_micibge`).
- **Conversão dos arquivos:** TABWIN (DATASUS), de `.dbc` para `.dbf` e `.csv`.
- **Período analisado:** junho de 2026 (`pa_mvm = 202606`). _(atualizar se outros meses forem carregados)_
- **Recorte:** estabelecimentos de Ijuí (`pa_ufmun = '431020'`).

Os arquivos de dados (`.dbc`, `.dbf`, `.csv`) não estão no repositório por causa do tamanho. Devem ser baixados do DATASUS.

## Estrutura do repositório

```
├── sql/
│   ├── 01_criacao_tabelas.sql   # CREATE TABLE das tabelas
│   ├── 02_carga.sql             # LOAD DATA INFILE / inserts
│   ├── 03_dimtempo.sql          # dimensão temporal (04-gera-dimtempo-mysql.sql)
│   ├── 04_indices.sql           # índices em pars
│   └── 05_view_pa_ijui.sql      # VIEW pa_ijui
├── notebooks/
│   └── analise_siasus.ipynb     # exploração,
