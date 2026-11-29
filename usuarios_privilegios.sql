-- ============================================================
-- ATIVIDADE: USUÁRIOS E PRIVILÉGIOS NO MYSQL
-- Banco de laboratório: escola_curso
-- Curso: Engenharia de Software | Disciplina: Administração em
-- Banco de Dados: Otimização e Segurança
--
-- IMPORTANTE:
-- 1. Execute a parte administrativa com uma conta DBA.
-- 2. Troque as senhas de exemplo antes de executar.
-- 3. Confira os nomes reais das tabelas/colunas com SHOW TABLES
--    e DESCRIBE. A estrutura pode variar entre bases.
-- 4. Faça os testes de cada perfil em uma conexão separada.
-- ============================================================

USE escola_curso;

-- Conferindo a estrutura antes de começar
SHOW TABLES;
-- Exemplo:
-- DESCRIBE aluno;
-- DESCRIBE mensalidade;
-- DESCRIBE turma;
-- DESCRIBE matricula;

-- ------------------------------------------------------------
-- 1 e 2. Criando os usuários para cada perfil
-- ------------------------------------------------------------
CREATE USER IF NOT EXISTS 'secretaria'@'localhost' IDENTIFIED BY 'Troque_Senha_Secretaria_123!';
CREATE USER IF NOT EXISTS 'financeiro'@'localhost' IDENTIFIED BY 'Troque_Senha_Financeiro_123!';
CREATE USER IF NOT EXISTS 'professor'@'localhost' IDENTIFIED BY 'Troque_Senha_Professor_123!';
CREATE USER IF NOT EXISTS 'auditoria'@'localhost' IDENTIFIED BY 'Troque_Senha_Auditoria_123!';

SHOW GRANTS FOR 'secretaria'@'localhost';
SHOW GRANTS FOR 'financeiro'@'localhost';
SHOW GRANTS FOR 'professor'@'localhost';
SHOW GRANTS FOR 'auditoria'@'localhost';

-- ------------------------------------------------------------
-- 3. Secretaria: consultar alunos
-- ------------------------------------------------------------
GRANT SELECT ON escola_curso.aluno TO 'secretaria'@'localhost';

-- Testar conectado como secretaria:
-- SELECT * FROM escola_curso.aluno;

-- ------------------------------------------------------------
-- 4 e 5. Secretaria não deve consultar mensalidade nem atualizar
-- aluno neste primeiro momento.
-- Testar conectado como secretaria:
-- SELECT * FROM escola_curso.mensalidade;
-- UPDATE escola_curso.aluno SET nome = nome WHERE id_aluno = 1;
-- Os comandos acima devem ser negados se os nomes estiverem certos
-- e a conta não tiver outros privilégios herdados.

-- ------------------------------------------------------------
-- 6. Liberando UPDATE em aluno para testar a permissão
-- ------------------------------------------------------------
GRANT UPDATE ON escola_curso.aluno TO 'secretaria'@'localhost';

-- Testar conectado como secretaria, usando um registro de laboratório:
-- UPDATE escola_curso.aluno SET nome = nome WHERE id_aluno = 1;

-- ------------------------------------------------------------
-- 7. Outras permissões da secretaria
-- ------------------------------------------------------------
GRANT SELECT ON escola_curso.turma TO 'secretaria'@'localhost';
GRANT SELECT, INSERT ON escola_curso.matricula TO 'secretaria'@'localhost';

-- ------------------------------------------------------------
-- 8. Financeiro: consultar/atualizar mensalidades e consultar alunos
-- ------------------------------------------------------------
GRANT SELECT, UPDATE ON escola_curso.mensalidade TO 'financeiro'@'localhost';
GRANT SELECT ON escola_curso.aluno TO 'financeiro'@'localhost';

-- Não conceder DELETE ao financeiro.
-- Testes conectada como financeiro:
-- SELECT * FROM escola_curso.mensalidade;
-- UPDATE escola_curso.mensalidade SET valor = valor WHERE id_mensalidade = 1;
-- DELETE FROM escola_curso.mensalidade WHERE id_mensalidade = 1;
-- O DELETE deve ser negado.

-- ------------------------------------------------------------
-- 10. Auditoria: leitura em todas as tabelas do banco
-- ------------------------------------------------------------
GRANT SELECT ON escola_curso.* TO 'auditoria'@'localhost';

-- Testar conectado como auditoria:
-- SELECT * FROM escola_curso.aluno;
-- UPDATE escola_curso.aluno SET nome = nome WHERE id_aluno = 1;
-- DELETE FROM escola_curso.aluno WHERE id_aluno = 1;
-- UPDATE e DELETE devem ser negados.
--
-- Observação: SELECT em escola_curso.* também permite ler mensalidades
-- e demais tabelas do banco. Se a auditoria não puder ver dados
-- financeiros, conceda SELECT somente nas tabelas/Views autorizadas.

-- ------------------------------------------------------------
-- 12. Retirando UPDATE da secretaria
-- ------------------------------------------------------------
REVOKE UPDATE ON escola_curso.aluno FROM 'secretaria'@'localhost';
SHOW GRANTS FOR 'secretaria'@'localhost';

-- ------------------------------------------------------------
-- 14. Professor: leitura acadêmica e lançamento de notas
-- Confira antes os nomes exatos das tabelas.
-- ------------------------------------------------------------
GRANT SELECT ON escola_curso.aluno TO 'professor'@'localhost';
GRANT SELECT ON escola_curso.turma TO 'professor'@'localhost';
-- Ajuste os nomes abaixo se sua base usar outra nomenclatura:
GRANT SELECT ON escola_curso.disciplina TO 'professor'@'localhost';
GRANT SELECT ON escola_curso.avaliacao TO 'professor'@'localhost';
GRANT SELECT, INSERT, UPDATE ON escola_curso.nota TO 'professor'@'localhost';

-- Não conceder DELETE, acesso a mensalidade ou privilégios globais.

-- ------------------------------------------------------------
-- 18. View para consulta somente de alunos
-- ATENÇÃO: ajuste nomes de colunas após DESCRIBE aluno.
-- ------------------------------------------------------------
-- Exemplo de estrutura. Edite os nomes id_aluno, nome e status
-- conforme a tabela real antes de executar.
-- CREATE OR REPLACE VIEW escola_curso.vw_alunos_consulta AS
-- SELECT id_aluno, nome, status
-- FROM escola_curso.aluno;

-- Criando usuário de consulta e liberando somente a View:
CREATE USER IF NOT EXISTS 'consulta'@'localhost' IDENTIFIED BY 'Troque_Senha_Consulta_123!';
-- Execute o GRANT abaixo somente depois de criar a View:
-- GRANT SELECT ON escola_curso.vw_alunos_consulta TO 'consulta'@'localhost';

-- Testes conectado como consulta:
-- SELECT * FROM escola_curso.vw_alunos_consulta;
-- SELECT * FROM escola_curso.aluno; -- deve ser negado

-- ------------------------------------------------------------
-- 19. Atendimento: acesso mínimo por Views
-- Monte as Views usando as colunas reais da sua base.
-- A View deve expor apenas nome/status do aluno, curso e turma.
-- Não conceda acesso direto às tabelas nem a mensalidades.
-- Exemplo (ajustar tabelas, colunas e relacionamentos):
--
-- CREATE OR REPLACE VIEW escola_curso.vw_atendimento AS
-- SELECT a.nome AS aluno, a.status AS status_aluno,
--        c.nome AS curso, t.nome AS turma
-- FROM escola_curso.aluno a
-- JOIN escola_curso.matricula m ON m.id_aluno = a.id_aluno
-- JOIN escola_curso.turma t ON t.id_turma = m.id_turma
-- JOIN escola_curso.curso c ON c.id_curso = t.id_curso;
--
-- CREATE USER IF NOT EXISTS 'atendimento'@'localhost'
-- IDENTIFIED BY 'Troque_Senha_Atendimento_123!';
-- GRANT SELECT ON escola_curso.vw_atendimento TO 'atendimento'@'localhost';

-- ------------------------------------------------------------
-- 20. Transferência ou desligamento de funcionário
-- ------------------------------------------------------------
-- Conferir primeiro:
-- SHOW GRANTS FOR 'financeiro'@'localhost';
--
-- Para retirar somente um privilégio:
-- REVOKE UPDATE ON escola_curso.mensalidade FROM 'financeiro'@'localhost';
--
-- Para encerrar o acesso da conta:
-- DROP USER 'financeiro'@'localhost';
--
-- DROP USER remove a conta e seus privilégios, não apaga os dados
-- das tabelas do banco.

-- ------------------------------------------------------------
-- Conferência final dos privilégios
-- ------------------------------------------------------------
SHOW GRANTS FOR 'secretaria'@'localhost';
SHOW GRANTS FOR 'financeiro'@'localhost';
SHOW GRANTS FOR 'professor'@'localhost';
SHOW GRANTS FOR 'auditoria'@'localhost';
SHOW GRANTS FOR 'consulta'@'localhost';

-- Fim. Registre os testes reais no arquivo plano_testes.md.
