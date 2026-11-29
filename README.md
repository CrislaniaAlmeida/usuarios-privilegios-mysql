# Usuários e privilégios no MySQL

**Faculdade:** INBEC  
**Curso:** Engenharia de Software  
**Disciplina:** Administração em Banco de Dados: Otimização e Segurança  
**Professor:** Niltemberg Carvalho  
**Turno:** Noite

## Sobre a atividade

Neste repositório organizei a atividade prática sobre gerenciamento de usuários e permissões no MySQL. Trabalhei com os comandos `CREATE USER`, `GRANT`, `REVOKE`, `SHOW GRANTS` e Views, sempre tentando liberar somente o acesso necessário para cada perfil.

A ideia é entender como controlar o que cada pessoa pode consultar ou alterar no banco `escola_curso), sem deixar todo mundo com acesso total.

## Arquivos

- `usuarios_privilegios.sql`: comandos SQL organizados por etapa, com comentários.
- `respostas.md`: explicações das questões teóricas e matriz de permissões esperadas.
- `plano_testes.md`: roteiro para testar cada usuário em conexões separadas e registrar as evidências.

## Como executar

1. Abra o MySQL Workbench e conecte com uma conta administradora do banco de laboratório.
2. Confira se o banco existe com `SHOW DATABASES;` e selecione-o com `USE escola_curso;`.
3. Confira as tabelas e colunas reais usando `SHOW TABLES;` e `DESCRIBE nome_da_tabela;`.
4. Leia o arquivo SQL e execute os blocos na ordem. Alguns comandos de teste devem ser executados depois de abrir uma conexão com o usuário correspondente.
5. Ajuste os nomes das tabelas e colunas da parte de Views conforme a estrutura real do banco.
6. Guarde prints reais do Workbench mostrando os comandos executados, os resultados e as mensagens de acesso negado.

## Atenção

As senhas do arquivo SQL são apenas exemplos para um ambiente acadêmico. Troque-as antes de executar e nunca use essas senhas em um sistema real. Os comandos de teste que alteram dados devem ser feitos somente no banco de laboratório. O script não substitui a conferência da estrutura do banco: nomes de tabelas e colunas podem variar.

As evidências de execução precisam ser geradas no próprio MySQL Workbench. Este repositório contém o roteiro e os comandos, não prints simulados de execução.
