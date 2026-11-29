# Plano de testes e evidências

Os testes precisam ser feitos no MySQL Workbench com conexões separadas. Não basta executar tudo conectado como administrador, porque assim não dá para comprovar as permissões individuais.

## Antes dos testes

- [ ] Conferir se o banco `escola_curso` existe.
- [ ] Executar `SHOW TABLES;`.
- [ ] Conferir as colunas com `DESCRIBE` nas tabelas usadas.
- [ ] Criar os usuários e conceder as permissões na ordem do arquivo SQL.
- [ ] Trocar as senhas de exemplo.

## Testes por perfil

### Secretaria
- [ ] Consultar `aluno`: deve permitir.
- [ ] Consultar `mensalidade`: deve negar.
- [ ] Testar UPDATE em `aluno` antes do REVOKE: deve permitir depois do GRANT.
- [ ] Consultar `turma`: deve permitir.
- [ ] Consultar e inserir em `matricula`: deve permitir.
- [ ] Depois do REVOKE, testar UPDATE em `aluno` novamente: deve negar.

### Financeiro
- [ ] Consultar `mensalidade`: deve permitir.
- [ ] Atualizar um registro de teste em `mensalidade`: deve permitir.
- [ ] Consultar `aluno`: deve permitir.
- [ ] Excluir mensalidade: deve negar.

### Auditoria
- [ ] Consultar tabelas do banco: deve permitir conforme o GRANT amplo.
- [ ] Tentar UPDATE: deve negar.
- [ ] Tentar DELETE: deve negar.
- [ ] Confirmar que o SELECT amplo inclui também dados financeiros.

### Professor
- [ ] Consultar as tabelas acadêmicas autorizadas.
- [ ] Inserir e atualizar nota: deve permitir.
- [ ] Tentar DELETE em nota: deve negar.
- [ ] Tentar consultar mensalidade: deve negar.

### Consulta e atendimento
- [ ] Consultar a View autorizada: deve permitir.
- [ ] Consultar diretamente a tabela base: deve negar.
- [ ] Tentar INSERT, UPDATE e DELETE: deve negar.
- [ ] Conferir que as Views não exibem dados financeiros.

## Evidências para anexar

- [ ] Prints dos comandos CREATE USER e GRANT executados.
- [ ] Prints de SHOW GRANTS para cada perfil.
- [ ] Prints de consultas permitidas.
- [ ] Prints das mensagens de acesso negado.
- [ ] Print do REVOKE e do teste posterior.
- [ ] Prints da View e da tentativa de acesso direto à tabela.

**Importante:** tire os prints da sua própria execução no Workbench. Não use imagens simuladas como comprovação de que os comandos foram executados.
