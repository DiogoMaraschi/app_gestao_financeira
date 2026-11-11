# Gestão Financeira Flutter

Aplicativo MVP de gestão de despesas conectado diretamente ao Oracle APEX. Os dados financeiros são consultados e cadastrados online; o app não usa SQLite nem mantém cópia offline.

## Funcionalidades

- Consultar despesas, categorias, competências e tipos de pagamento no APEX.
- Cadastrar despesas e categorias.
- Associar categoria, competência e tipo de pagamento por seus IDs do APEX.
- Obter OAuth client-credentials antes das chamadas protegidas e reutilizar o token até perto do vencimento.

O MVP permite consultar e cadastrar dados. Receitas ficam fora desta versão, pois não há tabela/endpoint confirmado para elas.

## Configuração

Para facilitar a execução deste MVP, `apex_config.dart` inclui valores padrão para o OAuth APEX; assim, após clonar o repositório, basta abrir o projeto no Android Studio e executar o app. `APEX_USERNAME` usa `danyel_pinheiro` por padrão. Valores passados por `--dart-define` substituem os padrões.

Essas credenciais são de desenvolvimento e ficam visíveis no código-fonte e no aplicativo compilado. Não reutilize essas chaves em produção; para uma publicação real, a autenticação deve passar por um serviço de backend que mantenha o segredo fora do app.

## Endpoints usados

- OAuth: `POST /ords/projeto_integrador/oauth/token` com Basic Auth e `grant_type=client_credentials`.
- Consultas e inclusões: `/financeiro/payment_item`, `/financeiro/category`, `/financeiro/period` e `/financeiro/payment_type`.
- Atualizações (PUT): `/financeiro/payment_item/:payment_item_id`, `/financeiro/category/:category_id` e `/financeiro/payment_type/:payment_type_id`. O app oferece edição de despesas, categorias e tipos de pagamento; períodos continuam gerenciados automaticamente.
- Exclusões lógicas (DELETE): `/financeiro/payment_item/:payment_item_id`, `/financeiro/category/:category_id` e `/financeiro/payment_type/:payment_type_id`. A API marca `STATUS = 'I'`; o app não apaga fisicamente os registros.
- Períodos são criados e gerenciados automaticamente pelo app; a rota DELETE de `/financeiro/period/:period_id` não é exposta na interface.

## Estrutura

- `lib/data/datasources/apex_api_client.dart`: autenticação OAuth e requisições HTTP.
- `lib/data/datasources/apex_finance_datasource.dart`: mapeamento das tabelas APEX para as entidades do app.
- `lib/presentation`: telas e estado da interface Flutter.

Preferências visuais são mantidas apenas em memória durante a execução; autenticação de perfil e sincronização offline não fazem parte deste MVP.
