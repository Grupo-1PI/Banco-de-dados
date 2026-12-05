-- ─────────────────────────────────────────────────────────────────────
-- ATUALIZACAO: permissao GERENCIAR_BACKUP (BackupController)
--
-- Bancos NOVOS nao precisam deste arquivo: os seeds
-- `inserts.sql` / `script_completo.sql` ja criam a permissao (id 6) e a
-- vinculam ao cargo Administrador (1).
--
-- Execute este script apenas em bancos JA EXISTENTES, para que o usuario
-- Administrador consiga usar os endpoints:
--   GET  /api/backup
--   POST /api/backup/completo
--   POST /api/backup/agendamentos
--   POST /api/backup/agendamentos/limpeza
--   POST /api/backup/rotina
--
-- O script e idempotente: pode ser executado mais de uma vez.
-- ─────────────────────────────────────────────────────────────────────

INSERT INTO permissoes (id, nome, descricao)
SELECT 6, 'GERENCIAR_BACKUP', 'Executar backups do banco e limpeza de agendamentos antigos'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM permissoes WHERE nome = 'GERENCIAR_BACKUP'
);

-- Vincula a permissao ao cargo Administrador (fkCargo = 1)
INSERT INTO permissoes_cargo (fkPermissoes, fkCargo)
SELECT p.id, 1
FROM permissoes p
WHERE p.nome = 'GERENCIAR_BACKUP'
  AND NOT EXISTS (
      SELECT 1 FROM permissoes_cargo pc
      WHERE pc.fkPermissoes = p.id AND pc.fkCargo = 1
  );
