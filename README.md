# Gestão Financeira Flutter

Aplicativo MVP de gestão de despesas conectado diretamente ao Oracle APEX. Os dados financeiros são consultados e cadastrados online; o app não usa SQLite nem mantém cópia offline.

## Funcionalidades

- Consultar despesas, categorias, competências e tipos de pagamento no APEX.
- Cadastrar despesas e categorias.
- Associar categoria, competência e tipo de pagamento por seus IDs do APEX.
- Obter OAuth client-credentials antes das chamadas protegidas e reutilizar o token até perto do vencimento.

O MVP permite consultar e cadastrar dados. Receitas ficam fora desta versão, pois não há tabela/endpoint confirmado para elas.

## Configuração

O aplicativo lê `APEX_CLIENT_ID` e `APEX_CLIENT_SECRET` por `--dart-define` e usa `APEX_USERNAME` para preencher o usuário das inclusões (padrão `danyel_pinheiro`). Configure as três variáveis na configuração de execução/build do Flutter; variáveis salvas no Postman não são compartilhadas automaticamente com o aplicativo. Não grave credenciais no código-fonte.

## Endpoints usados

- OAuth: `POST /ords/projeto_integrador/oauth/token` com Basic Auth e `grant_type=client_credentials`.
- Consultas e inclusões: `/financeiro/itempagamento`, `/financeiro/categoria`, `/financeiro/competencia` e `/financeiro/tipopag`.

## Estrutura

- `lib/data/datasources/apex_api_client.dart`: autenticação OAuth e requisições HTTP.
- `lib/data/datasources/apex_finance_datasource.dart`: mapeamento das tabelas APEX para as entidades do app.
- `lib/presentation`: telas e estado da interface Flutter.

Preferências visuais são mantidas apenas em memória durante a execução; autenticação de perfil e sincronização offline não fazem parte deste MVP.
