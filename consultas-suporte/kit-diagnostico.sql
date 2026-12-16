/* ============================================================
   Kit de diagnóstico rápido para SQL Server
   Consultas que um analista de suporte N3 roda quando "o sistema
   está lento" ou "travou". Todas são só leitura.
   ============================================================ */

-- 1. Versão e edição do servidor
SELECT @@SERVERNAME AS Servidor, @@VERSION AS Versao;

-- 2. O que está rodando agora, e quem está bloqueando quem
SELECT r.session_id, r.status, r.blocking_session_id, r.wait_type,
       r.wait_time / 1000.0 AS espera_seg, r.cpu_time, r.logical_reads,
       DB_NAME(r.database_id) AS banco, s.login_name, s.host_name, s.program_name,
       t.text AS comando
FROM sys.dm_exec_requests AS r
JOIN sys.dm_exec_sessions AS s ON s.session_id = r.session_id
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) AS t
WHERE r.session_id <> @@SPID
ORDER BY r.blocking_session_id DESC, r.wait_time DESC;

-- 3. Quem está na ponta da cadeia de bloqueio (bloqueia e não está bloqueado)
SELECT DISTINCT r.blocking_session_id AS sessao_que_bloqueia
FROM sys.dm_exec_requests AS r
WHERE r.blocking_session_id <> 0
  AND r.blocking_session_id NOT IN (
      SELECT session_id FROM sys.dm_exec_requests WHERE blocking_session_id <> 0);

-- 4. Sessões abertas por usuário e programa
SELECT login_name, program_name, COUNT(*) AS sessoes
FROM sys.dm_exec_sessions
WHERE is_user_process = 1
GROUP BY login_name, program_name
ORDER BY sessoes DESC;

-- 5. Consultas que mais consumiram CPU desde o último restart
SELECT TOP (10)
       qs.total_worker_time / 1000 AS cpu_total_ms,
       qs.execution_count,
       qs.total_logical_reads,
       SUBSTRING(t.text, 1, 200) AS trecho
FROM sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS t
ORDER BY qs.total_worker_time DESC;

-- 6. Espaço dos arquivos de dados e log de cada banco
SELECT DB_NAME(database_id) AS banco, type_desc, name AS arquivo,
       size * 8 / 1024 AS tamanho_mb, physical_name
FROM sys.master_files
ORDER BY banco, type_desc;

-- 7. Último backup de cada banco
SELECT d.name AS banco, d.recovery_model_desc,
       MAX(CASE WHEN b.type = 'D' THEN b.backup_finish_date END) AS ultimo_full,
       MAX(CASE WHEN b.type = 'L' THEN b.backup_finish_date END) AS ultimo_log
FROM sys.databases AS d
LEFT JOIN msdb.dbo.backupset AS b ON b.database_name = d.name
GROUP BY d.name, d.recovery_model_desc
ORDER BY d.name;

-- 8. Para encerrar uma sessão travada (só com autorização!):
-- KILL <session_id>;
