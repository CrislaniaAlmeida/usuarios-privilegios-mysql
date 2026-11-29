# Respostas e conceitos

## GRANT e REVOKE

O comando `GRANT` serve para liberar permissões para um usuário. Já o `REVOKE` serve para retirar permissões que foram concedidas. Um exemplo é liberar SELECT para a secretaria consultar alunos e depois retirar UPDATE quando essa alteração não for mais necessária.

## Por que não usar ALL PRIVILEGES para todo mundo?

Porque cada usuário teria acesso muito maior do que precisa. Isso aumenta o risco de alterações erradas, exclusão de dados e acesso a informações que deveriam ser restritas. Se uma conta for usada por alguém sem autorização, o estrago também pode ser maior.

## Princípio do menor privilégio

Cada pessoa deve receber somente as permissões necessárias para realizar seu trabalho. Por exemplo, o financeiro pode consultar e atualizar mensalidades, mas não precisa apagar registros nem alterar dados acadêmicos. O professor pode consultar informações acadêmicas e lançar notas, mas não precisa acessar dados financeiros.

## Views como camada de segurança

Uma View permite mostrar somente as colunas e registros necessários. Assim, um usuário pode consultar uma visão limitada dos dados sem receber acesso direto à tabela completa. Para isso funcionar, não se deve conceder também SELECT na tabela original.

## DROP USER e REVOKE

`REVOKE` retira uma ou mais permissões e mantém a conta criada. `DROP USER` remove a conta do MySQL e os privilégios associados a ela. Em caso de desligamento definitivo, remover a conta costuma ser mais adequado; em uma mudança de função, pode ser suficiente revisar e retirar permissões antigas.

## Segurança por padrão

Segurança por padrão significa começar sem liberar acessos desnecessários e conceder permissões conforme a função de cada pessoa. É melhor liberar pouco e ampliar quando houver necessidade comprovada do que deixar tudo aberto e tentar corrigir depois.

## Observação importante sobre auditoria

A permissão `GRANT SELECT ON escola_curso.*` permite leitura de todas as tabelas do banco, inclusive mensalidades, notas e outras informações que estejam nele. Portanto, se a regra for impedir acesso financeiro, a auditoria deve receber SELECT apenas nas tabelas ou Views autorizadas, e não no banco inteiro.

## Matriz de permissões esperadas

A tabela abaixo representa o objetivo das permissões após as etapas finais da atividade. O resultado real deve ser confirmado com `SHOW GRANTS` e testes feitos em conexões separadas.

| Perfil | Consultar | Inserir | Atualizar | Excluir |
|---|---|---|---|---|
| Secretaria | Aluno, turma e matrícula | Matrícula | Nenhuma após o REVOKE final | Não |
| Financeiro | Mensalidade e aluno | Não | Mensalidade | Não |
| Professor | Aluno, turma, disciplina, avaliação e nota | Nota | Nota | Não |
| Auditoria | Todas as tabelas, conforme o GRANT amplo | Não | Não | Não |
| Consulta | Somente a View autorizada | Não | Não | Não |
| Atendimento | Somente a View com dados de atendimento | Não | Não | Não |

**Atenção:** a matriz depende dos GRANTs realmente executados. A auditoria com SELECT em `escola_curso.*` consegue ler também dados financeiros. A secretaria, depois do REVOKE de UPDATE em aluno, continua com SELECT, SELECT em turma e SELECT/INSERT em matrícula.
