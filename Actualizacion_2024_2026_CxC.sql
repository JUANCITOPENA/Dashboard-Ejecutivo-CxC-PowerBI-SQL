/* ==========================================================================
   ACTUALIZACION MULTIANUAL REALISTA SIN HUECOS (2024 - 2026)
   - 36 meses completos (Ene 2024 - Dic 2026) con ~236 facturas/mes
   - Todos los 5 estatus, 4 metodos de pago y todas las sucursales con datos
   - 2024: ~3% vencidas (mayoria +90d incobrables + casos en todos los tramos)
   - 2025: ~5.5% vencidas (mayoria 61-90d/+90d + casos en todos los tramos)
   - 2026: Ene-May ~3% vencidas | Jun-Dic ~10% vencidas + Nov-Dic Corriente vigente
   ========================================================================== */

USE DB_CuentasPorCobrar_Estrella;
GO
SET NOCOUNT ON;
BEGIN TRANSACTION;

-- 1. Redistribuir con cobertura garantizada en todos los meses, estatus y metodos de pago
;WITH Base AS (
    SELECT
        ID_CxC,
        Monto_Facturado,
        (ID_CxC - 1) % 36 AS MesIdx,
        1 + (ABS(CHECKSUM(ID_CxC * 19 + 5)) % 28) AS DiaMes,
        ABS(CHECKSUM(ID_CxC * 97 + 13)) % 1000 AS Rnd1000,
        ABS(CHECKSUM(ID_CxC * 41 + 7)) % 100 AS Rnd100
    FROM dbo.Fact_CuentasPorCobrar
),
Fechadas AS (
    SELECT
        ID_CxC,
        Monto_Facturado,
        DATEADD(DAY, DiaMes - 1, DATEADD(MONTH, MesIdx, CAST('2024-01-01' AS DATE))) AS NuevaFecha,
        Rnd1000,
        Rnd100
    FROM Base
),
Calc AS (
    SELECT
        ID_CxC,
        NuevaFecha,
        YEAR(NuevaFecha) AS Anio,
        MONTH(NuevaFecha) AS Mes,
        DATEADD(DAY, 30, NuevaFecha) AS NuevoVenc,
        Monto_Facturado,
        CASE
            -- 2024: ~3.2% impagas (Rnd1000 < 32)
            WHEN YEAR(NuevaFecha) = 2024 AND Rnd1000 < 32 THEN 1
            -- 2025: ~5.5% impagas (Rnd1000 < 55)
            WHEN YEAR(NuevaFecha) = 2025 AND Rnd1000 < 55 THEN 1
            -- 2026 Ene-May: ~3.5% impagas para que nunca queden vacios al filtrar por estatus
            WHEN YEAR(NuevaFecha) = 2026 AND MONTH(NuevaFecha) < 6 AND Rnd1000 < 35 THEN 1
            -- 2026 Jun-Dic: ~10.5% impagas
            WHEN YEAR(NuevaFecha) = 2026 AND MONTH(NuevaFecha) >= 6 AND Rnd1000 < 105 THEN 1
            ELSE 0
        END AS EsImpaga,
        CASE
            WHEN YEAR(NuevaFecha) = 2026 AND MONTH(NuevaFecha) >= 11 THEN 1
            ELSE 0
        END AS EsCorrienteVigente,
        Rnd100
    FROM Fechadas
)
UPDATE f
SET
    f.Fecha_Emision = c.NuevaFecha,
    f.Fecha_Vencimiento = c.NuevoVenc,
    f.ID_Tiempo = YEAR(c.NuevaFecha) * 10000 + MONTH(c.NuevaFecha) * 100 + DAY(c.NuevaFecha),
    f.Numero_Factura = N'FC-' + CAST(c.Anio AS NVARCHAR(4)) + N'-' + RIGHT(N'00000' + CAST(c.ID_CxC AS NVARCHAR(5)), 5),
    f.Monto_Cobrado = CASE
        WHEN c.EsImpaga = 0 AND c.EsCorrienteVigente = 0 THEN c.Monto_Facturado
        WHEN c.EsImpaga = 0 AND c.EsCorrienteVigente = 1 THEN ROUND(c.Monto_Facturado * 0.25, 2)
        WHEN c.Anio = 2024 THEN ROUND(c.Monto_Facturado * (CASE WHEN c.Rnd100 < 50 THEN 0.10 ELSE 0.25 END), 2)
        WHEN c.Anio = 2025 THEN ROUND(c.Monto_Facturado * (CASE WHEN c.Rnd100 < 40 THEN 0.15 ELSE 0.35 END), 2)
        ELSE ROUND(c.Monto_Facturado * (CASE WHEN c.Rnd100 < 30 THEN 0.15 WHEN c.Rnd100 < 65 THEN 0.35 ELSE 0.55 END), 2)
    END,
    f.Saldo_Pendiente = c.Monto_Facturado - CASE
        WHEN c.EsImpaga = 0 AND c.EsCorrienteVigente = 0 THEN c.Monto_Facturado
        WHEN c.EsImpaga = 0 AND c.EsCorrienteVigente = 1 THEN ROUND(c.Monto_Facturado * 0.25, 2)
        WHEN c.Anio = 2024 THEN ROUND(c.Monto_Facturado * (CASE WHEN c.Rnd100 < 50 THEN 0.10 ELSE 0.25 END), 2)
        WHEN c.Anio = 2025 THEN ROUND(c.Monto_Facturado * (CASE WHEN c.Rnd100 < 40 THEN 0.15 ELSE 0.35 END), 2)
        ELSE ROUND(c.Monto_Facturado * (CASE WHEN c.Rnd100 < 30 THEN 0.15 WHEN c.Rnd100 < 65 THEN 0.35 ELSE 0.55 END), 2)
    END,
    f.ID_Estatus = CASE
        WHEN c.EsImpaga = 0 THEN 1
        WHEN c.Anio = 2024 THEN CASE
            WHEN c.Rnd100 < 10 THEN 2
            WHEN c.Rnd100 < 20 THEN 3
            WHEN c.Rnd100 < 35 THEN 4
            ELSE 5
        END
        WHEN c.Anio = 2025 THEN CASE
            WHEN c.Rnd100 < 15 THEN 2
            WHEN c.Rnd100 < 30 THEN 3
            WHEN c.Rnd100 < 55 THEN 4
            ELSE 5
        END
        ELSE CASE
            WHEN c.Rnd100 < 30 THEN 2
            WHEN c.Rnd100 < 55 THEN 3
            WHEN c.Rnd100 < 80 THEN 4
            ELSE 5
        END
    END,
    f.Dias_Mora = CASE
        WHEN c.EsImpaga = 0 THEN 0
        WHEN c.Rnd100 < 30 THEN 10 + (c.Rnd100 % 20)
        WHEN c.Rnd100 < 55 THEN 35 + (c.Rnd100 % 25)
        WHEN c.Rnd100 < 80 THEN 65 + (c.Rnd100 % 25)
        ELSE 95 + (c.Rnd100 % 180)
    END
FROM dbo.Fact_CuentasPorCobrar f
INNER JOIN Calc c ON f.ID_CxC = c.ID_CxC;

COMMIT TRANSACTION;
GO

-- Validacion: cobertura por Ano x Estatus (cero huecos)
SELECT t.Anio, e.ID_Estatus, e.Tramo_Mora, COUNT(*) AS Facturas, SUM(f.Saldo_Pendiente) AS Cartera
FROM dbo.Fact_CuentasPorCobrar f
JOIN dbo.Dim_Tiempo t ON f.ID_Tiempo = t.ID_Tiempo
JOIN dbo.Dim_Estatus e ON f.ID_Estatus = e.ID_Estatus
GROUP BY t.Anio, e.ID_Estatus, e.Tramo_Mora
ORDER BY t.Anio, e.ID_Estatus;
GO
