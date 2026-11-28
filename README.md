# T3_projeto_integrado
Análise de Dados do SIASUS para Apoio à Gestão Municipal de Saúde

# Análise de Dados do SIASUS para Apoio à Gestão Municipal de Saúde (Ijuí/RS)

Trabalho T3 da disciplina Programação para Ciência de Dados. O projeto organiza a produção ambulatorial do SIASUS/DATASUS em um banco MySQL, analisa os dados com Pandas e apresenta os resultados em gráficos, para apoiar o planejamento da Secretaria Municipal de Saúde de Ijuí.

**Integrantes: Cássia Plleto, Júlia Rambo, Luisa Ferrari e Vanessa da Rosa dos Santos**

## Fontes e período analisado

- **Fonte:** SIASUS, Sistema de Informações Ambulatoriais do SUS, disponibilizado pelo DATASUS.
- **Portal:** https://datasus.saude.gov.br/transferencia-de-arquivos/
- **Produção ambulatorial (PARS):** arquivo `PARS2606a` (RS, junho de 2026).
- **Tabelas auxiliares:** `CADGERRS`, `CBO`, `S_CID`, `TB_SIGTAW` (procedimentos), base territorial (`tb_municip`, `rl_municip_micibge`, `tb_micibge`).
- **Conversão dos arquivos:** TABWIN (DATASUS), de `.dbc` para `.dbf` e `.csv`.
- **Período analisado:** junho de 2026 (`pa_mvm = 202606`).
- **Recorte geográfico:** estabelecimentos de Ijuí (`pa_ufmun = '431020'`).

Os arquivos de dados originais (`.dbc`, `.dbf`, `.csv`) não estão armazenados no repositório devido ao tamanho. Devem ser baixados do portal DATASUS.

## Estrutura do repositório

```text
T3_projeto_integrado/
│
├── notebooks/
│   ├── .vscode/
│   └── analise_siasus.ipynb
│
├── sql/
│   ├── CADGERRS.sql
│   ├── CBO.sql
│   ├── S_CID.sql
│   ├── TB_SIGTAW.sql
│   ├── dimtempo.sql
│   ├── pars.sql
│   ├── pa_ijui.sql
│   ├── rl_municip_micibge.sql
│   ├── tb_micibge.sql
│   └── tb_municip.sql
│
├── .gitignore
├── README.md
└── ipynb
```

## Scripts SQL

Os arquivos da pasta `sql/` estão organizados conforme suas finalidades:

- `pars.sql`: criação da tabela principal de produção ambulatorial.
- `dimtempo.sql`: criação e preenchimento da dimensão temporal, com informações de mês, ano, bimestre, trimestre e semestre.
- `pa_ijui.sql`: criação da VIEW `pa_ijui`, que reúne informações da produção ambulatorial dos estabelecimentos de Ijuí.
- `CADGERRS.sql`: dados auxiliares dos estabelecimentos de saúde.
- `CBO.sql`: cadastro de ocupações profissionais.
- `S_CID.sql`: códigos e descrições de diagnósticos.
- `TB_SIGTAW.sql`: cadastro de procedimentos ambulatoriais.
- `tb_municip.sql`: cadastro de municípios.
- `tb_micibge.sql`: cadastro de microrregiões.
- `rl_municip_micibge.sql`: relacionamento entre municípios e microrregiões.

**Observação:** o script `pars.sql` cria a estrutura da tabela principal, mas não realiza a importação dos registros da produção ambulatorial. O processo de carga dos dados é uma etapa separada.

## Banco de Dados

O projeto utiliza o MySQL 8, com o banco de dados `dbsia2`.

A VIEW `pa_ijui` reúne informações de diferentes tabelas por meio de relacionamentos (`JOIN`), permitindo consultar dados como:

- Estabelecimentos de saúde;
- Procedimentos ambulatoriais;
- Ocupações profissionais;
- Diagnósticos;
- Municípios de estabelecimento e de residência dos pacientes;
- Informações temporais;
- Quantidades e valores da produção ambulatorial.

O recorte utilizado considera os estabelecimentos localizados em Ijuí/RS, identificados pelo código municipal `431020`.

## Análise dos Dados

As análises são desenvolvidas em Python, utilizando principalmente a biblioteca Pandas para manipulação e exploração dos dados, além de bibliotecas de visualização para a construção de gráficos.

O notebook `analise_siasus.ipynb`, disponível na pasta `notebooks/`, reúne as etapas de exploração e análise dos dados.