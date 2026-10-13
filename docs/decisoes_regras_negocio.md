# Regras do MVP conectado ao APEX

- Oracle APEX é a única fonte de dados financeiros. O app exige internet e não oferece armazenamento offline ou sincronização posterior.
- O MVP cobre despesas, categorias, competências e tipos de pagamento.
- Receitas ficam fora da versão atual porque não há tabela/endpoint confirmado para esse fluxo.
- O usuário enviado nas inclusões é `danyel_pinheiro` por padrão; autenticação/perfil será feita em uma etapa futura.
- O MVP oferece apenas consulta e inclusão de dados.
- A competência é localizada pela data escolhida; se ainda não existir, o app tenta incluí-la pela rota de competência antes de incluir a despesa.
- Categoria, competência e tipo de pagamento são associados às despesas usando IDs do APEX. O app carrega cada cadastro e faz a associação em memória.
- Preferências visuais (tema, moeda e notificações) ficam somente em memória e voltam ao padrão ao reiniciar o app.
- Credenciais OAuth devem ser fornecidas ao Flutter pelo ambiente de execução/build. O ambiente do Postman não é compartilhado com o app.
