/* =====================================================================
   SuporteHQ - massa grande para a Aula 10 (performance)
   Cria a tabela dbo.Acessos com 2 milhões de linhas de log de acesso.
   Rode DEPOIS do SuporteHQ_tabelas.sql. Leva de alguns segundos a
   poucos minutos, conforme o PC. Ocupa por volta de 100 MB.
   Os dados são fixos (sem sorteio): toda vez sai igual.
   ===================================================================== */
SET NOCOUNT ON;
GO
USE SuporteHQ;
GO
DROP TABLE IF EXISTS dbo.Acessos;
GO
CREATE TABLE dbo.Acessos (
    AcessoID    BIGINT       NOT NULL IDENTITY(1,1) PRIMARY KEY,  -- índice clusterizado
    UsuarioID   INT          NOT NULL,
    SistemaID   INT          NOT NULL,
    DataHora    DATETIME2(0) NOT NULL,
    Endpoint    VARCHAR(60)  NOT NULL,
    DuracaoMs   INT          NOT NULL,
    CodigoHttp  SMALLINT     NOT NULL
);
GO
WITH Numeros AS (
    SELECT TOP (2000000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects AS a
    CROSS JOIN sys.all_objects AS b
    CROSS JOIN sys.all_objects AS c
)
INSERT INTO dbo.Acessos (UsuarioID, SistemaID, DataHora, Endpoint, DuracaoMs, CodigoHttp)
SELECT
    1 + (n * 13) % 64,
    1 + (n * 7) % 8,
    DATEADD(SECOND, CAST((n * 8513) % 17020800 AS INT), CAST('2026-06-01T00:00:00' AS DATETIME2(0))),
    CASE n % 6
        WHEN 0 THEN '/login'
        WHEN 1 THEN '/pedidos'
        WHEN 2 THEN '/pagamentos/confirmar'
        WHEN 3 THEN '/relatorios/mensal'
        WHEN 4 THEN '/clientes/buscar'
        ELSE '/notas/emitir'
    END,
    50 + (n * 37) % 3000 + CASE WHEN n % 97 = 0 THEN 15000 ELSE 0 END,
    CASE WHEN n % 53 = 0 THEN 500 WHEN n % 17 = 0 THEN 404 ELSE 200 END
FROM Numeros;
GO
SELECT COUNT(*) AS LinhasEmAcessos FROM dbo.Acessos;   -- deve mostrar 2000000
GO
