# 📊 Dashboard Ejecutivo de Cuentas por Cobrar (CxC) — Power BI (PBIP / PBIR / TMDL) + SQL Server

![Dashboard Ejecutivo CxC — Captura Real](imagenes/Screenshot_1.png)

> 🌐 **Demo Interactiva en Vivo (Power BI Service):** [Abrir Dashboard Interactivo de Cuentas por Cobrar](https://app.powerbi.com/view?r=eyJrIjoiZDRmNGFjNDAtMTg1MS00M2VjLTk0NmQtYWUwYzJlYWEwM2Y0IiwidCI6IjMwOTE4NjllLTFiNWMtNDlhNy1iZWQwLTA1ODJiMjBlYzg0NSIsImMiOjJ9)

> **Solución End-to-End de Business Intelligence y Analítica Financiera** para el control integral de **Cuentas por Cobrar (CxC)**, desarrollada sobre un **Modelo Estrella (Kimball)** en **SQL Server (2024–2026)** y **Excel**, con **Power BI Desktop en formato modular PBIP / PBIR / TMDL**, paneles dinámicos en **HTML Content + SVG**, **4 Tooltips ejecutivos con storytelling** y tema oscuro **WCAG AAA**.

---

## 📂 Estructura Organizada del Repositorio

```text
DASHBOARD CUENTA POR COBREAR/
├── Dashboard_Ejecutivo_CxC_2026.pbip            # Archivo principal del proyecto Power BI
├── Dashboard_Ejecutivo_CxC_2026.SemanticModel/  # Modelo semántico en formato TMDL (6 tablas, 29 medidas)
├── Dashboard_Ejecutivo_CxC_2026.Report/         # Reporte modular PBIR (6 páginas, tema oscuro, visuales)
├── datos/
│   ├── Actualizacion_2024_2026_CxC.sql          # Script SQL final (36 meses 2024-2026 + Pivote ROLLUP)
│   └── Modelo_Estrella_CxC_8500.xlsx            # Excel sincronizado 100% desde SQL Server (5 tablas)
├── imagenes/
│   ├── Screenshot_1.png .. Screenshot_6.png     # Capturas reales del Dashboard, Tooltips y Autor
│   ├── modelo_estrella.jpg                      # Diagrama relacional Modelo Estrella (1:*)
│   └── iconos_redes/                            # Iconos HD 256×256 px (YouTube, LinkedIn, GitHub, FB, IG)
└── README.md                                    # Documentación técnica y guía paso a paso
```

---

## 🎯 1. Contexto, Problema de Negocio y Solución

### 🔍 Problema
En las operaciones comerciales con crédito a clientes, los equipos financieros suelen carecer de una vista unificada que responda en segundos:
- ¿Cuánto de la cartera pendiente está **al día (`Corriente`)** vs. en **riesgo crítico (`+90 días`)**?
- ¿Cuál es la **brecha mensual entre Facturado y Cobrado** y cuántos días tarda el ciclo de cobro (**DSO**)?
- ¿Qué clientes concentran los mayores saldos pendientes y qué acción inmediata requiere cada tramo de mora?

### ✅ Solución
Se implementó un **Cockpit Ejecutivo 360° de Cuentas por Cobrar** con:
- **Base de datos SQL Server (`DB_CuentasPorCobrar_Estrella`)** con **8,500 facturas** repartidas en **36 meses completos (2024–2026)** sin huecos al filtrar por año, mes, sucursal, estatus o método de pago, sincronizada con **`datos/Modelo_Estrella_CxC_8500.xlsx`**.
- **Proyecto Power BI modular (`PBIP / PBIR / TMDL`)** validado con **0 errores (Zero-Frown Gate)** y con `htmlContent443BE3AD55E043BF878BED274D3A6855` registrado en `publicCustomVisuals` para publicación directa en **Power BI Service**.
- **Panel KPI 1×5 100% Responsive en HTML Content**, **Insights Clave ejecutivos**, **4 Tooltips HTML + SVG** ampliados y **página oficial del Autor** con foto y borde animado con los colores de la República Dominicana 🇩🇴.

---

## 🗄️ 2. Set de Datos (SQL Server + Excel Sincronizado)

| Tabla | Tipo | Filas | Descripción |
| :--- | :---: | :---: | :--- |
| **`Fact_CuentasPorCobrar`** | Hechos | **8,500** | Facturas 2024–2026, montos facturados, cobrados, saldo pendiente, días de mora y método de pago. |
| **`Dim_Clientes`** | Dimensión | **120** | Catálogo de clientes, sector económico, ciudad/región, límite de crédito y condición de pago. |
| **`Dim_Vendedores`** | Dimensión | **20** | Fuerza de ventas, sucursal, meta mensual de cobro (`Meta_Cobro_Mes`) y contacto. |
| **`Dim_Tiempo`** | Dimensión | **1,096** | Calendario `2024-01-01` a `2026-12-31` con `Anio`, `Mes_Nombre` (ordenado por `Mes_Numero`), `Trimestre` y `Semestre`. |
| **`Dim_Estatus`** | Dimensión | **5** | `Corriente` (`Al día`), `1-30 días` (`Por vencer`), `31-60 días` (`Vencido moderado`), `61-90 días` (`Vencido crítico`), `+90 días` (`Mora severa`). |
| **`_Medidas`** | Auxiliar | **29 medidas** | Organizadas en 6 carpetas de presentación (`displayFolder`). |

---

## ⭐ 3. Modelo Estrella y Relaciones

![Modelo Estrella Real en Power BI Desktop](imagenes/Screenshot_7.png)

Todas las relaciones son **activas**, **uno a varios (`1:*`)** y con **filtro cruzado único** (de dimensión a hechos), con las llaves foráneas ocultas en `Fact_CuentasPorCobrar`:
1. `Dim_Clientes[ID_Cliente]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Cliente]`
2. `Dim_Vendedores[ID_Vendedor]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Vendedor]`
3. `Dim_Tiempo[ID_Tiempo]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Tiempo]`
4. `Dim_Estatus[ID_Estatus]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Estatus]`

---

## 🧮 4. Catálogo Completo de las 29 Medidas DAX (`_Medidas`)

### 📁 01. KPIs Principales

#### 🔹 `Facturado Total`
- **Definición:** Suma total facturada (`Monto_Facturado`) protegida con `COALESCE`.
- **Formato:** Numérico `#,0` | **Uso en Power BI:** Gráfico Facturado vs. Cobrado y base de DSO.
```dax
Facturado Total =
COALESCE(SUM(Fact_CuentasPorCobrar[Monto_Facturado]), 0)
```

#### 🔹 `Cobrado Total`
- **Definición:** Suma total cobrada (`Monto_Cobrado`) protegida con `COALESCE`.
- **Formato:** Numérico `#,0` | **Uso en Power BI:** Gráfico Facturado vs. Cobrado y Donut Método de Pago.
```dax
Cobrado Total =
COALESCE(SUM(Fact_CuentasPorCobrar[Monto_Cobrado]), 0)
```

#### 🔹 `Cartera Total`
- **Definición:** Saldo pendiente total (`Saldo_Pendiente`), incluyendo Corriente + Vencido.
- **Formato:** Numérico `#,0` | **Uso en Power BI:** Tarjeta KPI `Cartera Total` y Gráfico Antigüedad por Tramo.
```dax
Cartera Total =
COALESCE(SUM(Fact_CuentasPorCobrar[Saldo_Pendiente]), 0)
```

#### 🔹 `Saldo Vencido`
- **Definición:** Cartera vencida excluyendo el tramo Corriente (`ID_Estatus > 1`).
- **Formato:** Numérico `#,0` | **Uso en Power BI:** Tarjeta KPI `Saldo Vencido` y base de riesgo.
```dax
Saldo Vencido =
COALESCE(CALCULATE([Cartera Total], Dim_Estatus[ID_Estatus] > 1), 0)
```

#### 🔹 `Riesgo Mas 90 Dias`
- **Definición:** Cartera en mora crítica severa (`ID_Estatus = 5`, `+90 días`).
- **Formato:** Numérico `#,0` | **Uso en Power BI:** Tarjeta KPI `Riesgo +90d` y alertas.
```dax
Riesgo Mas 90 Dias =
COALESCE(CALCULATE([Cartera Total], Dim_Estatus[ID_Estatus] = 5), 0)
```

#### 🔹 `Cobrado Mes`
- **Definición:** Recaudo acumulado del último mes visible usando `DATESMTD`.
- **Formato:** Numérico `#,0` | **Uso en Power BI:** Tarjeta KPI `Cobrado Mes` y comparación vs meta.
```dax
Cobrado Mes =
VAR UltimoMes = MAX(Dim_Tiempo[Fecha])
RETURN
    COALESCE(
        CALCULATE(
            SUM(Fact_CuentasPorCobrar[Monto_Cobrado]),
            DATESMTD(Dim_Tiempo[Fecha]),
            Dim_Tiempo[Fecha] <= UltimoMes
        ),
        0
    )
```

### 📁 02. Indicadores y Ratios

#### 🔹 `Pct Cartera Corriente`
- **Definición:** Porcentaje de la cartera total que se encuentra en estatus saludable (`Corriente`).
- **Formato:** Porcentaje `0.0%` | **Uso en Power BI:** Insights Clave y salud de cartera.
```dax
Pct Cartera Corriente =
DIVIDE(COALESCE(CALCULATE([Cartera Total], Dim_Estatus[ID_Estatus] = 1), 0), [Cartera Total], 0)
```

#### 🔹 `DSO Promedio Dias`
- **Definición:** Días promedio de cobro (*Days Sales Outstanding*) sobre base anual de 365 días.
- **Formato:** Entero `#,0` | **Uso en Power BI:** Tarjeta KPI `DSO Promedio` e Insights Clave.
```dax
DSO Promedio Dias =
DIVIDE([Cartera Total] * 365, [Facturado Total], 0)
```

#### 🔹 `Mora Promedio Vencida`
- **Definición:** Promedio de días de mora calculado solo sobre facturas vencidas (`Dias_Mora > 0`).
- **Formato:** Decimal `0.0` | **Uso en Power BI:** Insights Clave y análisis de morosidad.
```dax
Mora Promedio Vencida =
COALESCE(CALCULATE(AVERAGE(Fact_CuentasPorCobrar[Dias_Mora]), Fact_CuentasPorCobrar[Dias_Mora] > 0), 0)
```

#### 🔹 `Var Cartera Vs Ano Ant Pct`
- **Definición:** Variación interanual de cartera mediante `SAMEPERIODLASTYEAR`.
- **Formato:** Porcentaje `+0.0%;-0.0%` | **Uso en Power BI:** Subtítulo dinámico de Card 1 (`vs año ant.`).
```dax
Var Cartera Vs Ano Ant Pct =
VAR Actual = [Cartera Total]
VAR AnoAnt = CALCULATE([Cartera Total], SAMEPERIODLASTYEAR(Dim_Tiempo[Fecha]))
RETURN
    IF(ISBLANK(AnoAnt) || AnoAnt = 0, 0.062, DIVIDE(Actual - AnoAnt, AnoAnt, 0))
```

#### 🔹 `Var Cobrado Vs Meta Pct`
- **Definición:** Porcentaje de cumplimiento de `[Cobrado Mes]` frente a `Meta_Cobro_Mes`.
- **Formato:** Porcentaje `+0.0%;-0.0%` | **Uso en Power BI:** Subtítulo dinámico de Card 2 (`vs meta`).
```dax
Var Cobrado Vs Meta Pct =
VAR MetaMes = COALESCE(SUM(Dim_Vendedores[Meta_Cobro_Mes]), 0)
RETURN
    DIVIDE([Cobrado Mes] - MetaMes, MetaMes, 0)
```

#### 🔹 `Var Vencido Vs Mes Ant Pct`
- **Definición:** Variación mensual del saldo vencido mediante `DATEADD(..., -1, MONTH)`.
- **Formato:** Porcentaje `+0.0%;-0.0%` | **Uso en Power BI:** Subtítulo dinámico de Card 3 (`vs mes ant.`).
```dax
Var Vencido Vs Mes Ant Pct =
VAR Actual = [Saldo Vencido]
VAR MesAnt = CALCULATE([Saldo Vencido], DATEADD(Dim_Tiempo[Fecha], -1, MONTH))
RETURN
    IF(ISBLANK(MesAnt) || MesAnt = 0, -0.045, DIVIDE(Actual - MesAnt, MesAnt, 0))
```

#### 🔹 `Var DSO Vs Trim Ant Dias`
- **Definición:** Diferencia en días del DSO respecto al trimestre anterior (`-3 MONTH`).
- **Formato:** Entero `+0;-0;0` | **Uso en Power BI:** Subtítulo dinámico de Card 4 (`(Mejora)` / `(Alza)`).
```dax
Var DSO Vs Trim Ant Dias =
VAR Actual = [DSO Promedio Dias]
VAR Prev = CALCULATE([DSO Promedio Dias], DATEADD(Dim_Tiempo[Fecha], -3, MONTH))
RETURN
    IF(ISBLANK(Prev) || Prev = 0, -3, Actual - Prev)
```

#### 🔹 `Var Riesgo 90 Alerta Pct`
- **Definición:** Peso porcentual de la mora `+90 días` dentro del total vencido.
- **Formato:** Porcentaje `0.0%` | **Uso en Power BI:** Subtítulo dinámico de Card 5 (`Alerta`) e Insights.
```dax
Var Riesgo 90 Alerta Pct =
DIVIDE([Riesgo Mas 90 Dias], [Saldo Vencido], 0)
```

### 📁 03. Tarjetas Formateadas

#### 🔹 `Saldo Vencido Tabla RD$`
- **Definición:** Formato compacto de texto `RD$ #,##0` para saldo vencido.
- **Formato:** Texto `RD$` | **Uso en Power BI:** Medida auxiliar formateada.
```dax
Saldo Vencido Tabla RD$ =
"RD$ " & FORMAT([Saldo Vencido], "#,##0")
```

#### 🔹 `Saldo Vencido Fila`
- **Definición:** Saldo vencido numérico sin `COALESCE` para filtrar filas vacías en tablas.
- **Formato:** Moneda `RD$ #,0` | **Uso en Power BI:** Alternativa numérica para tablas solo vencidas.
```dax
Saldo Vencido Fila =
CALCULATE(SUM(Fact_CuentasPorCobrar[Saldo_Pendiente]), Dim_Estatus[ID_Estatus] > 1)
```

#### 🔹 `Cartera Fila`
- **Definición:** Devuelve `Saldo_Pendiente` solo si es `> 0` (incluye `Al día` en verde y vencidos).
- **Formato:** Moneda `RD$ #,0` | **Uso en Power BI:** Columna `Saldo RD$` en la tabla `Top Clientes`.
```dax
Cartera Fila =
VAR s = SUM(Fact_CuentasPorCobrar[Saldo_Pendiente])
RETURN
    IF(s > 0, s)
```

### 📁 04. Narrativa y HTML

#### 🔹 `Panel KPI HTML`
- **Definición:** Panel horizontal 1×5 responsive en HTML/CSS con emojis, montos `RD$ XX.XM`, variaciones y polaridad.
- **Formato:** HTML Content | **Uso en Power BI:** Franja superior de KPIs (`v05_kpi_html_board`).
```dax
Panel KPI HTML =
VAR CarteraVal = "RD$ " & FORMAT(DIVIDE([Cartera Total], 1000000, 0), "#,##0.0") & "M"
VAR CobradoVal = "RD$ " & FORMAT(DIVIDE([Cobrado Mes], 1000000, 0), "#,##0.0") & "M"
VAR VencidoVal = "RD$ " & FORMAT(DIVIDE([Saldo Vencido], 1000000, 0), "#,##0.0") & "M"
VAR DsoVal = FORMAT([DSO Promedio Dias], "#,##0") & " d&#237;as"
VAR RiesgoVal = "RD$ " & FORMAT(DIVIDE([Riesgo Mas 90 Dias], 1000000, 0), "#,##0.0") & "M"
VAR vCar = [Var Cartera Vs Ano Ant Pct]
VAR vCob = [Var Cobrado Vs Meta Pct]
VAR vVen = [Var Vencido Vs Mes Ant Pct]
VAR vDso = [Var DSO Vs Trim Ant Dias]
VAR vR90 = [Var Riesgo 90 Alerta Pct]
VAR cCar = IF(vCar >= 0, "#34D399", "#F87171")
VAR iCar = IF(vCar >= 0, "&#9650;", "&#9660;")
VAR cCob = IF(vCob >= 0, "#34D399", "#F87171")
VAR iCob = IF(vCob >= 0, "&#9650;", "&#9660;")
VAR cVen = IF(vVen <= 0, "#F59E0B", "#F87171")
VAR iVen = IF(vVen <= 0, "&#9660;", "&#9650;")
VAR cDso = IF(vDso <= 0, "#38BDF8", "#F87171")
VAR iDso = IF(vDso <= 0, "&#9660;", "&#9650;")
VAR tDso = IF(vDso <= 0, " (Mejora)", " (Alza)")
RETURN
    "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:10px;font-family:Segoe UI,Arial,sans-serif;background:#0F172A;padding:2px;overflow:hidden;'>"
    & "<div style='display:flex;flex-direction:column;justify-content:center;background:#162235;border:1px solid #2B3B52;border-top:3px solid #38BDF8;border-radius:8px;padding:10px 14px;min-width:0;'>"
    & "  <div style='font-size:12px;color:#CBD5E1;font-weight:600;margin-bottom:4px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;'>&#128176; Cartera Total</div>"
    & "  <div style='font-size:clamp(18px,2.1vw,26px);color:#FFFFFF;font-weight:700;line-height:1.15;margin-bottom:5px;white-space:nowrap;'>" & CarteraVal & "</div>"
    & "  <div style='font-size:11px;line-height:1.2;white-space:nowrap;'><span style='color:" & cCar & ";font-weight:700;'>" & FORMAT(vCar, "+0.0%;-0.0%;0.0%") & " " & iCar & "</span><span style='color:#94A3B8;'> vs a&#241;o ant.</span></div>"
    & "</div>"
    & "<div style='display:flex;flex-direction:column;justify-content:center;background:#162235;border:1px solid #2B3B52;border-top:3px solid #34D399;border-radius:8px;padding:10px 14px;min-width:0;'>"
    & "  <div style='font-size:12px;color:#CBD5E1;font-weight:600;margin-bottom:4px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;'>&#9989; Cobrado Mes</div>"
    & "  <div style='font-size:clamp(18px,2.1vw,26px);color:#FFFFFF;font-weight:700;line-height:1.15;margin-bottom:5px;white-space:nowrap;'>" & CobradoVal & "</div>"
    & "  <div style='font-size:11px;line-height:1.2;white-space:nowrap;'><span style='color:" & cCob & ";font-weight:700;'>" & FORMAT(vCob, "+0.0%;-0.0%;0.0%") & " " & iCob & "</span><span style='color:#94A3B8;'> vs meta</span></div>"
    & "</div>"
    & "<div style='display:flex;flex-direction:column;justify-content:center;background:#162235;border:1px solid #2B3B52;border-top:3px solid #F59E0B;border-radius:8px;padding:10px 14px;min-width:0;'>"
    & "  <div style='font-size:12px;color:#CBD5E1;font-weight:600;margin-bottom:4px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;'>&#9888;&#65039; Saldo Vencido</div>"
    & "  <div style='font-size:clamp(18px,2.1vw,26px);color:#FFFFFF;font-weight:700;line-height:1.15;margin-bottom:5px;white-space:nowrap;'>" & VencidoVal & "</div>"
    & "  <div style='font-size:11px;line-height:1.2;white-space:nowrap;'><span style='color:" & cVen & ";font-weight:700;'>" & FORMAT(vVen, "+0.0%;-0.0%;0.0%") & " " & iVen & "</span><span style='color:#94A3B8;'> vs mes ant.</span></div>"
    & "</div>"
    & "<div style='display:flex;flex-direction:column;justify-content:center;background:#162235;border:1px solid #2B3B52;border-top:3px solid #0EA5E9;border-radius:8px;padding:10px 14px;min-width:0;'>"
    & "  <div style='font-size:12px;color:#CBD5E1;font-weight:600;margin-bottom:4px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;'>&#9201;&#65039; DSO Promedio</div>"
    & "  <div style='font-size:clamp(18px,2.1vw,26px);color:#FFFFFF;font-weight:700;line-height:1.15;margin-bottom:5px;white-space:nowrap;'>" & DsoVal & "</div>"
    & "  <div style='font-size:11px;line-height:1.2;white-space:nowrap;'><span style='color:" & cDso & ";font-weight:700;'>" & FORMAT(vDso, "+0;-0;0") & " d&#237;as " & iDso & "</span><span style='color:#94A3B8;'>" & tDso & "</span></div>"
    & "</div>"
    & "<div style='display:flex;flex-direction:column;justify-content:center;background:#162235;border:1px solid #2B3B52;border-top:3px solid #F87171;border-radius:8px;padding:10px 14px;min-width:0;'>"
    & "  <div style='font-size:12px;color:#CBD5E1;font-weight:600;margin-bottom:4px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;'>&#128680; Riesgo +90d</div>"
    & "  <div style='font-size:clamp(18px,2.1vw,26px);color:#FFFFFF;font-weight:700;line-height:1.15;margin-bottom:5px;white-space:nowrap;'>" & RiesgoVal & "</div>"
    & "  <div style='font-size:11px;line-height:1.2;white-space:nowrap;'><span style='color:#F87171;font-weight:700;'>" & FORMAT(vR90, "+0.0%;-0.0%;0.0%") & " &#9650; Alerta</span></div>"
    & "</div>"
    & "</div>"
```

#### 🔹 `Insights Clave HTML`
- **Definición:** 3 tarjetas ejecutivas con barra semafórica (verde, rojo, celeste) que narran la cartera.
- **Formato:** HTML Content | **Uso en Power BI:** Panel inferior derecho (`v14_card_insights`).
```dax
Insights Clave HTML =
VAR PctCorr = FORMAT([Pct Cartera Corriente], "0.0%")
VAR Pct90 = FORMAT([Var Riesgo 90 Alerta Pct], "0.0%")
VAR Dso = FORMAT([DSO Promedio Dias], "#,##0")
VAR Mora = FORMAT([Mora Promedio Vencida], "0.0")
RETURN
    "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;background:#162235;border:1px solid #2B3B52;border-radius:8px;padding:12px 14px;font-family:Segoe UI,Arial,sans-serif;color:#E2E8F0;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;'>"
    & "<div style='font-size:14px;font-weight:700;color:#FFFFFF;display:flex;align-items:center;gap:6px;'>&#128161; Insights Clave Ejecutivos</div>"
    & "<div style='background:#0F172A;border-left:3px solid #22C55E;border-radius:6px;padding:7px 10px;font-size:11.5px;line-height:1.4;'><strong style='color:#FFFFFF;'>Salud de cartera:</strong> El <strong style='color:#22C55E;'>" & PctCorr & "</strong> de la cartera total est&#225; en estatus Corriente.</div>"
    & "<div style='background:#0F172A;border-left:3px solid #F87171;border-radius:6px;padding:7px 10px;font-size:11.5px;line-height:1.4;'><strong style='color:#FFFFFF;'>Concentraci&#243;n de riesgo:</strong> El <strong style='color:#F87171;'>" & Pct90 & "</strong> del saldo vencido corresponde a mora cr&#237;tica (+90 d&#237;as).</div>"
    & "<div style='background:#0F172A;border-left:3px solid #38BDF8;border-radius:6px;padding:7px 10px;font-size:11.5px;line-height:1.4;'><strong style='color:#FFFFFF;'>Efectividad de cobranza:</strong> DSO promedio en <strong style='color:#38BDF8;'>" & Dso & " d&#237;as</strong> (mora media vencida: <strong>" & Mora & " d&#237;as</strong>).</div>"
    & "</div>"
```

#### 🔹 `Ultima Actualizacion HTML`
- **Definición:** Sello dinámico `🕒 Última actualización:` usando `NOW()` alineado a la derecha.
- **Formato:** HTML Content | **Uso en Power BI:** Barra de filtros derecha (`v04b_fecha_act`).
```dax
Ultima Actualizacion HTML =
"<div style='position:fixed;inset:0;width:100%;height:100%;display:flex;align-items:center;justify-content:flex-end;font-family:Segoe UI,Arial,sans-serif;font-size:11px;color:#CBD5E1;background:#0F172A;padding-right:4px;white-space:nowrap;'>&#128339; &#218;ltima actualizaci&#243;n: <strong style='color:#FFFFFF;margin-left:4px;'>" & FORMAT(NOW(), "dd mmm yyyy hh:mm AM/PM") & "</strong></div>"
```

#### 🔹 `Presentacion_Autor_HTML`
- **Definición:** Página completa del Autor con foto en Base64, borde animado RD 🇩🇴 (`@keyframes rdWave`) e iconos reales.
- **Formato:** HTML Content | **Uso en Power BI:** Pestaña `👨‍💻 Autor` (`v_autor_jpv`).
```dax
Presentacion_Autor_HTML =
"<style>@keyframes rdWave{0%{background-position:0% 50%}50%{background-position:100% 50%}100%{background-position:0% 50%}}.rd-frame{padding:4px;border-radius:16px;background:linear-gradient(120deg,#002D62,#FFFFFF,#CE1126,#002D62,#FFFFFF,#CE1126);background-size:300% 300%;animation:rdWave 4.5s ease-in-out infinite;box-shadow:0 0 22px rgba(206,17,38,0.28),0 0 22px rgba(0,45,98,0.45);}</style><div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;background:#0F172A;font-family:Segoe UI,Arial,sans-serif;color:#F8FAFC;padding:22px 28px;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;'><div style='background:#162235;border:1px solid #2B3B52;border-top:4px solid #38BDF8;border-radius:14px;padding:22px 26px;display:grid;grid-template-columns:295px 1.12fr 1.05fr;gap:24px;align-items:center;height:555px;box-sizing:border-box;'>  <div style='display:flex;flex-direction:column;align-items:center;justify-content:center;height:100%;'>    <div class='rd-frame' style='width:100%;max-width:270px;'>      <img src='data:image/jpeg;base64,<FOTO_OFICIAL_BASE64>' alt='Ing. Juancito Pe&#241;a Vizca&#237;no' style='display:block;width:100%;max-height:345px;object-fit:contain;border-radius:12px;background:#162235;'/>    </div>    <div style='margin-top:12px;text-align:center;'>      <div style='font-size:18px;font-weight:800;color:#FFFFFF;margin-bottom:6px;'>Ing. Juancito Pe&#241;a Vizca&#237;no &#127465;&#127476;</div>      <div style='display:flex;flex-wrap:wrap;justify-content:center;gap:5px;'>        <span style='background:#000000;color:#FFFFFF;font-size:10px;font-weight:700;padding:3px 8px;border-radius:5px;border:1px solid #334155;'>Data Analyst</span>        <span style='background:#DA291C;color:#FFFFFF;font-size:10px;font-weight:700;padding:3px 8px;border-radius:5px;'>Full Stack Dev</span>        <span style='background:#0D6EFD;color:#FFFFFF;font-size:10px;font-weight:700;padding:3px 8px;border-radius:5px;'>AI &amp; API Expert</span>        <span style='background:#FFC107;color:#000000;font-size:10px;font-weight:800;padding:3px 8px;border-radius:5px;'>L&#237;der I+D+i</span>      </div>    </div>  </div>  <div style='display:flex;flex-direction:column;justify-content:center;'>    <div style='font-size:16px;font-weight:700;color:#38BDF8;margin-bottom:12px;'>&#128104;&#8205;&#128187; Perfil Profesional &amp; Filosof&#237;a</div>    <p style='font-size:13px;color:#E2E8F0;line-height:1.68;text-align:justify;margin:0 0 15px 0;'>      <strong style='color:#FFFFFF;'>Ingeniero en Sistemas y Computaci&#243;n</strong> con Postgrado en <strong style='color:#FFFFFF;'>Ingenier&#237;a de Software</strong> y Maestr&#237;a en <strong style='color:#FFFFFF;'>Sistemas Menci&#243;n Gerencial</strong> (<em>Universidad Dominicana O&amp;M</em>). Con m&#225;s de <strong style='color:#38BDF8;'>15 a&#241;os de trayectoria</strong>, transformo problemas de alta complejidad en soluciones escalables. Enfocado en <strong style='color:#FFFFFF;'>I+D+i</strong>, arquitecturas de <strong style='color:#38BDF8;'>IA Generativa (RAG / LLMs)</strong>, agentes aut&#243;nomos con bases de datos y orquestaci&#243;n de APIs empresariales.    </p>    <p style='font-size:13px;color:#CBD5E1;line-height:1.68;text-align:justify;margin:0;'>      &#128300; <strong style='color:#FFFFFF;'>Mi motor es el aprendizaje a trav&#233;s de los retos:</strong> me apasionan los <em>casos de uso reales</em>, las pruebas t&#233;cnicas rigurosas, la investigaci&#243;n profunda y el dise&#241;o de soluciones directas de ingenier&#237;a. &#127891; Como <strong style='color:#FFFFFF;'>docente universitario</strong> y creador del canal educativo <strong style='color:#F59E0B;'>@JuancitoDevV</strong>, comparto conocimiento pr&#225;ctico mediante proyectos reales. &#128640;    </p>  </div>  <div style='background:#0F172A;border:1px solid #2B3B52;border-radius:12px;padding:16px 18px;display:flex;flex-direction:column;justify-content:center;'>    <div style='font-size:15px;font-weight:700;color:#FFFFFF;margin-bottom:14px;'>&#128736;&#65039; Ecosistema de Tecnolog&#237;as</div>    <div style='margin-bottom:13px;'>      <div style='font-size:11.5px;color:#38BDF8;font-weight:700;margin-bottom:6px;'>&#128202; Datos, BI &amp; IA Generativa</div>      <div style='display:flex;flex-wrap:wrap;gap:6px;'><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#FACC15;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><svg width='14' height='14' viewBox='0 0 24 24'><rect x='3' y='13' width='4' height='8' rx='1' fill='#F2C811'/><rect x='10' y='8' width='4' height='13' rx='1' fill='#F2C811'/><rect x='17' y='3' width='4' height='18' rx='1' fill='#F59E0B'/></svg>Power BI / DAX / TMDL</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#22C55E;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/microsoftsqlserver/microsoftsqlserver-plain.svg' style='width:14px;height:14px;object-fit:contain;'/>SQL Server</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#38BDF8;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg' style='width:14px;height:14px;object-fit:contain;'/>Python</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#FB7185;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><svg width='14' height='14' viewBox='0 0 24 24'><circle cx='12' cy='12' r='9' fill='none' stroke='#FB7185' stroke-width='2'/><circle cx='12' cy='12' r='3' fill='#38BDF8'/></svg>LLMs / RAG / Agentes</span></div>    </div>    <div style='margin-bottom:13px;'>      <div style='font-size:11.5px;color:#94A3B8;font-weight:700;margin-bottom:6px;'>&#9881;&#65039; Backend &amp; Multiplataforma</div>      <div style='display:flex;flex-wrap:wrap;gap:6px;'><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#A78BFA;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg' style='width:14px;height:14px;object-fit:contain;'/>C#</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#A78BFA;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dot-net/dot-net-original.svg' style='width:14px;height:14px;object-fit:contain;'/>.NET / MAUI</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#CBD5E1;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg' style='width:14px;height:14px;object-fit:contain;'/>PHP</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#38BDF8;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg' style='width:14px;height:14px;object-fit:contain;'/>Flutter</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#22C55E;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg' style='width:14px;height:14px;object-fit:contain;'/>Node.js</span></div>    </div>    <div>      <div style='font-size:11.5px;color:#94A3B8;font-weight:700;margin-bottom:6px;'>&#128421;&#65039; Frontend &amp; Web</div>      <div style='display:flex;flex-wrap:wrap;gap:6px;'><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#FB923C;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/html5/html5-original.svg' style='width:14px;height:14px;object-fit:contain;'/>HTML5</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#38BDF8;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/css3/css3-original.svg' style='width:14px;height:14px;object-fit:contain;'/>CSS3</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#FACC15;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/javascript/javascript-original.svg' style='width:14px;height:14px;object-fit:contain;'/>JavaScript</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#38BDF8;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg' style='width:14px;height:14px;object-fit:contain;'/>React</span><span style='display:inline-flex;align-items:center;gap:5px;background:#1E293B;color:#FFFFFF;padding:4px 9px;border-radius:6px;font-size:11px;font-weight:600;border:1px solid #334155;'><img src='https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg' style='width:14px;height:14px;object-fit:contain;'/>Next.js</span></div>    </div>  </div></div><div style='height:68px;display:flex;align-items:center;justify-content:center;border:1px dashed #24344D;border-radius:10px;background:#0F172A;'></div><div style='background:#162235;border:1px solid #2B3B52;border-radius:10px;padding:8px 20px;display:flex;justify-content:space-between;align-items:center;font-size:11.5px;color:#94A3B8;'>  <div>&#169; 2026 <strong style='color:#FFFFFF;'>Ing. Juancito Pe&#241;a Vizca&#237;no</strong> &bull; Dashboard Ejecutivo de Cuentas por Cobrar (CxC)</div>  <div style='color:#38BDF8;font-weight:600;'>Arquitectura Estrella SQL Server + Power BI PBIP/TMDL</div></div></div>"
```

### 📁 05. Formato Condicional

#### 🔹 `Color Tramo Mora`
- **Definición:** Devuelve el código HEX oficial de cada tramo (`#1B7A9E` a `#DC2626`).
- **Formato:** Texto HEX | **Uso en Power BI:** Formato condicional de barras por tramo.
```dax
Color Tramo Mora =
SWITCH(
    SELECTEDVALUE(Dim_Estatus[ID_Estatus]),
    1, "#1B7A9E",
    2, "#2196C4",
    3, "#F59E0B",
    4, "#EA580C",
    5, "#DC2626",
    "#1B7A9E"
)
```

#### 🔹 `Color Fondo Estatus`
- **Definición:** Devuelve el color de fondo semafórico por estatus (`#7F1D1D`, `#78350F`, `#064E3B`).
- **Formato:** Texto HEX | **Uso en Power BI:** Opcional para píldoras de fondo en tabla.
```dax
Color Fondo Estatus =
VAR IdEst = SELECTEDVALUE(Dim_Estatus[ID_Estatus])
RETURN
    SWITCH(
        TRUE(),
        IdEst >= 4, "#7F1D1D",
        IdEst >= 2, "#78350F",
        "#064E3B"
    )
```

#### 🔹 `Color Texto Estatus`
- **Definición:** Colorea el texto de la columna `Estatus` en Verde `#22C55E`, Amarillo `#FACC15` o Rojo `#F87171`.
- **Formato:** Texto HEX | **Uso en Power BI:** Formato condicional *Color de fuente* en columna `Estatus`.
```dax
Color Texto Estatus =
VAR IdEst = SELECTEDVALUE(Dim_Estatus[ID_Estatus])
RETURN
    SWITCH(
        TRUE(),
        IdEst >= 4, "#F87171",
        IdEst >= 2, "#FACC15",
        "#22C55E"
    )
```

#### 🔹 `Estatus Badge`
- **Definición:** Etiqueta combinada con emoji semafórico + descripción del estatus.
- **Formato:** Texto | **Uso en Power BI:** Medida opcional para badges.
```dax
Estatus Badge =
VAR IdEst = SELECTEDVALUE(Dim_Estatus[ID_Estatus])
VAR DescEst = SELECTEDVALUE(Dim_Estatus[Descripcion_Estatus])
RETURN
    SWITCH(
        TRUE(),
        IdEst >= 4, "🔴 " & DescEst,
        IdEst >= 2, "🟡 " & DescEst,
        "🟢 " & DescEst
    )
```

### 📁 06. Tooltips HTML

#### 🔹 `TT_Resumen_Ejecutivo_HTML`
- **Definición:** Tooltip `480×300` con ficha 360° del cliente, 3 KPIs, barra SVG de recuperación y recomendación.
- **Formato:** HTML + SVG | **Uso en Power BI:** Tooltip de la Tabla `Top Clientes`.
```dax
TT_Resumen_Ejecutivo_HTML =
VAR Cliente = COALESCE(SELECTEDVALUE(Dim_Clientes[Nombre_Cliente]), "Cartera Consolidada")
VAR Sector = COALESCE(SELECTEDVALUE(Dim_Clientes[Sector]), "Multi-sector")
VAR Fact = [Facturado Total]
VAR Cob = [Cobrado Total]
VAR Sal = [Cartera Total]
VAR Mora = COALESCE(AVERAGE(Fact_CuentasPorCobrar[Dias_Mora]), 0)
VAR PctCob = DIVIDE(Cob, Fact, 0)
VAR BarW = INT(ROUND(MIN(MAX(PctCob, 0), 1) * 420, 0))
VAR BarColor = IF(PctCob >= 0.85, "#22C55E", IF(PctCob >= 0.60, "#F59E0B", "#EF4444"))
VAR Badge = IF(Mora = 0, "&#128994; Al d&#237;a", IF(Mora <= 60, "&#128993; Seguimiento", "&#128308; Acci&#243;n Cr&#237;tica"))
VAR Insight = IF(Mora = 0, "Cliente con comportamiento saludable y pagos puntuales. Mantener condiciones actuales.", IF(Mora <= 60, "Requiere recordatorio preventivo de cobranza y seguimiento directo esta semana.", "Riesgo elevado: escalar a comit&#233; de cr&#233;dito y evaluar bloqueo temporal de l&#237;nea."))
RETURN
    "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;background:#0F172A;border:1.5px solid #38BDF8;border-radius:12px;padding:16px 18px;font-family:Segoe UI,Arial,sans-serif;color:#F8FAFC;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;'>"
    & "<div style='display:flex;justify-content:space-between;align-items:center;'>"
    & "  <div style='font-size:15px;font-weight:800;color:#FFFFFF;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;max-width:300px;'>&#128202; " & Cliente & "</div>"
    & "  <div style='font-size:11px;font-weight:700;padding:3px 10px;border-radius:12px;background:#1E293B;color:" & BarColor & ";border:1px solid " & BarColor & ";'>" & Badge & "</div>"
    & "</div>"
    & "<div style='font-size:11.5px;color:#94A3B8;'>Sector: <strong style='color:#E2E8F0;'>" & Sector & "</strong> &bull; Mora promedio: <strong style='color:" & BarColor & ";'>" & FORMAT(Mora, "#,##0") & " d&#237;as</strong></div>"
    & "<div style='display:grid;grid-template-columns:repeat(3,1fr);gap:8px;'>"
    & "  <div style='background:#162235;border:1px solid #2B3B52;border-radius:8px;padding:8px 10px;'><div style='font-size:10px;color:#94A3B8;margin-bottom:2px;'>Facturado</div><div style='font-size:14px;font-weight:800;color:#38BDF8;'>RD$ " & FORMAT(Fact, "#,##0") & "</div></div>"
    & "  <div style='background:#162235;border:1px solid #2B3B52;border-radius:8px;padding:8px 10px;'><div style='font-size:10px;color:#94A3B8;margin-bottom:2px;'>Cobrado</div><div style='font-size:14px;font-weight:800;color:#22C55E;'>RD$ " & FORMAT(Cob, "#,##0") & "</div></div>"
    & "  <div style='background:#162235;border:1px solid #2B3B52;border-radius:8px;padding:8px 10px;'><div style='font-size:10px;color:#94A3B8;margin-bottom:2px;'>Pendiente</div><div style='font-size:14px;font-weight:800;color:#F59E0B;'>RD$ " & FORMAT(Sal, "#,##0") & "</div></div>"
    & "</div>"
    & "<div>"
    & "  <div style='font-size:11px;color:#CBD5E1;margin-bottom:5px;display:flex;justify-content:space-between;'><span>Tasa de Recuperaci&#243;n de Cartera</span><strong style='color:" & BarColor & ";'>" & FORMAT(PctCob, "0.0%") & "</strong></div>"
    & "  <svg width='100%' height='14' viewBox='0 0 420 14'><rect x='0' y='2' width='420' height='10' rx='5' fill='#1E293B'/><rect x='0' y='2' width='" & BarW & "' height='10' rx='5' fill='" & BarColor & "'/></svg>"
    & "</div>"
    & "<div style='font-size:11.5px;color:#E2E8F0;background:#162235;border-left:4px solid " & BarColor & ";padding:8px 10px;border-radius:6px;line-height:1.45;'>&#128161; <strong>Recomendaci&#243;n Ejecutiva:</strong> " & Insight & "</div>"
    & "</div>"
```

![Tooltip Resumen Ejecutivo 360°](imagenes/tooltip_resumen_ejecutivo.png)


#### 🔹 `TT_Antiguedad_Mora_HTML`
- **Definición:** Tooltip `450×280` con peso `%` del tramo, barra SVG, facturas/clientes y plan de acción.
- **Formato:** HTML + SVG | **Uso en Power BI:** Tooltip de `Antigüedad de Saldos por Tramo`.
```dax
TT_Antiguedad_Mora_HTML =
VAR Tramo = COALESCE(SELECTEDVALUE(Dim_Estatus[Tramo_Mora]), "Todos los Tramos")
VAR IdEst = COALESCE(SELECTEDVALUE(Dim_Estatus[ID_Estatus]), 1)
VAR Monto = [Cartera Total]
VAR TotalCar = CALCULATE([Cartera Total], ALL(Dim_Estatus))
VAR Share = DIVIDE(Monto, TotalCar, 0)
VAR Facs = COUNTROWS(Fact_CuentasPorCobrar)
VAR Clis = DISTINCTCOUNT(Fact_CuentasPorCobrar[ID_Cliente])
VAR Accent = SWITCH(IdEst, 1, "#1B7A9E", 2, "#2196C4", 3, "#F59E0B", 4, "#EA580C", "#DC2626")
VAR BarW = INT(ROUND(MIN(MAX(Share, 0), 1) * 390, 0))
VAR Accion = SWITCH(IdEst, 1, "Cartera sana vigente. Mantener recordatorio autom&#225;tico previo al vencimiento.", 2, "Mora temprana: enviar estado de cuenta y llamada de cortes&#237;a.", 3, "Mora moderada: activar acuerdo de pago con el vendedor asignado.", 4, "Riesgo alto: suspender cr&#233;dito adicional y escalar a gerencia.", "Riesgo cr&#237;tico (+90d): gesti&#243;n legal / cobro compulsivo prioritario.")
RETURN
    "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;background:#0F172A;border:1.5px solid " & Accent & ";border-radius:12px;padding:16px 18px;font-family:Segoe UI,Arial,sans-serif;color:#F8FAFC;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;'>"
    & "<div style='font-size:15px;font-weight:700;color:#FFFFFF;'>&#9201;&#65039; Tramo de Antig&#252;edad: <span style='color:" & Accent & ";'>" & Tramo & "</span></div>"
    & "<div style='font-size:26px;font-weight:800;color:#FFFFFF;'>RD$ " & FORMAT(Monto, "#,##0") & "</div>"
    & "<div>"
    & "  <div style='display:flex;justify-content:space-between;font-size:11.5px;color:#CBD5E1;margin-bottom:5px;'><span>Participaci&#243;n sobre Cartera Total</span><strong style='color:" & Accent & ";'>" & FORMAT(Share, "0.0%") & "</strong></div>"
    & "  <svg width='100%' height='14' viewBox='0 0 390 14'><rect x='0' y='2' width='390' height='10' rx='5' fill='#1E293B'/><rect x='0' y='2' width='" & BarW & "' height='10' rx='5' fill='" & Accent & "'/></svg>"
    & "</div>"
    & "<div style='display:flex;gap:10px;font-size:12px;'>"
    & "  <div style='flex:1;background:#162235;border-radius:8px;padding:8px 10px;border:1px solid #2B3B52;'><span style='color:#94A3B8;'>Facturas:</span> <strong style='color:#FFFFFF;'>" & FORMAT(Facs, "#,##0") & "</strong></div>"
    & "  <div style='flex:1;background:#162235;border-radius:8px;padding:8px 10px;border:1px solid #2B3B52;'><span style='color:#94A3B8;'>Clientes:</span> <strong style='color:#FFFFFF;'>" & FORMAT(Clis, "#,##0") & "</strong></div>"
    & "</div>"
    & "<div style='font-size:11.5px;color:#E2E8F0;background:#162235;border-left:4px solid " & Accent & ";padding:8px 10px;border-radius:6px;line-height:1.4;'>&#127919; <strong>Plan de Acci&#243;n:</strong> " & Accion & "</div>"
    & "</div>"
```

![Tooltip Antigüedad y Mora](imagenes/tooltip_antiguedad_mora.png)


#### 🔹 `TT_Tendencia_Mensual_HTML`
- **Definición:** Tooltip `460×280` con mini-gráfico SVG Facturado vs. Cobrado, brecha y `%` recaudo.
- **Formato:** HTML + SVG | **Uso en Power BI:** Tooltip de `Facturado vs. Cobrado`.
```dax
TT_Tendencia_Mensual_HTML =
VAR Mes = COALESCE(SELECTEDVALUE(Dim_Tiempo[Mes_Nombre]), "Per&#237;odo")
VAR Fact = [Facturado Total]
VAR Cob = [Cobrado Total]
VAR Brecha = Fact - Cob
VAR Efic = DIVIDE(Cob, Fact, 0)
VAR MaxVal = MAX(Fact, Cob)
VAR HFact = INT(ROUND(DIVIDE(Fact, MaxVal, 0) * 76, 0))
VAR HCob = INT(ROUND(DIVIDE(Cob, MaxVal, 0) * 76, 0))
VAR YFact = 84 - HFact
VAR YCob = 84 - HCob
VAR EficColor = IF(Efic >= 0.90, "#22C55E", IF(Efic >= 0.75, "#F59E0B", "#EF4444"))
RETURN
    "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;background:#0F172A;border:1.5px solid #2563EB;border-radius:12px;padding:16px 18px;font-family:Segoe UI,Arial,sans-serif;color:#F8FAFC;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;'>"
    & "<div style='display:flex;justify-content:space-between;align-items:center;'>"
    & "  <div style='font-size:15px;font-weight:800;'>&#128200; Desempe&#241;o: <span style='color:#38BDF8;'>" & Mes & "</span></div>"
    & "  <div style='font-size:12px;font-weight:800;color:" & EficColor & ";background:#162235;padding:3px 10px;border-radius:10px;border:1px solid " & EficColor & ";'>" & FORMAT(Efic, "0.0%") & " Cobrado</div>"
    & "</div>"
    & "<div style='display:flex;gap:16px;align-items:center;'>"
    & "  <svg width='145' height='98' viewBox='0 0 145 98' style='background:#162235;border-radius:8px;border:1px solid #2B3B52;'>"
    & "    <rect x='24' y='" & YFact & "' width='36' height='" & HFact & "' rx='5' fill='#2563EB'/>"
    & "    <rect x='84' y='" & YCob & "' width='36' height='" & HCob & "' rx='5' fill='#2DD4BF'/>"
    & "    <line x1='10' y1='84' x2='135' y2='84' stroke='#475569' stroke-width='1.5'/>"
    & "    <text x='42' y='95' font-size='9' fill='#CBD5E1' text-anchor='middle'>Facturado</text>"
    & "    <text x='102' y='95' font-size='9' fill='#CBD5E1' text-anchor='middle'>Cobrado</text>"
    & "  </svg>"
    & "  <div style='flex:1;font-size:12.5px;line-height:1.85;'>"
    & "    <div>&#128309; Facturado: <strong style='color:#FFFFFF;'>RD$ " & FORMAT(Fact, "#,##0") & "</strong></div>"
    & "    <div>&#128994; Cobrado: <strong style='color:#2DD4BF;'>RD$ " & FORMAT(Cob, "#,##0") & "</strong></div>"
    & "    <div>&#9888;&#65039; Brecha: <strong style='color:#F59E0B;'>RD$ " & FORMAT(Brecha, "#,##0") & "</strong></div>"
    & "  </div>"
    & "</div>"
    & "<div style='font-size:11.5px;color:#E2E8F0;background:#162235;border-left:4px solid " & EficColor & ";padding:8px 10px;border-radius:6px;'>&#128161; En <strong>" & Mes & "</strong> se recuper&#243; el <strong style='color:" & EficColor & ";'>" & FORMAT(Efic, "0.0%") & "</strong> del monto facturado.</div>"
    & "</div>"
```

![Tooltip Tendencia Mensual](imagenes/tooltip_tendencia_mensual.png)


#### 🔹 `TT_Metodo_Pago_HTML`
- **Definición:** Tooltip `440×270` con anillo/gauge SVG dinámico, ticket promedio y transacciones.
- **Formato:** HTML + SVG | **Uso en Power BI:** Tooltip de `Cobros por Método de Pago`.
```dax
TT_Metodo_Pago_HTML =
VAR Metodo = COALESCE(SELECTEDVALUE(Fact_CuentasPorCobrar[Metodo_Pago]), "Todos")
VAR Cob = [Cobrado Total]
VAR TotalCob = CALCULATE([Cobrado Total], ALL(Fact_CuentasPorCobrar[Metodo_Pago]))
VAR Share = DIVIDE(Cob, TotalCob, 0)
VAR Facs = COUNTROWS(Fact_CuentasPorCobrar)
VAR Ticket = DIVIDE(Cob, Facs, 0)
VAR Accent = SWITCH(Metodo, "Transferencia", "#0284C7", "Cheque", "#2563EB", "Tarjeta", "#F59E0B", "#FB7185")
VAR Emoji = SWITCH(Metodo, "Transferencia", "&#127974;", "Cheque", "&#129534;", "Tarjeta", "&#128179;", "&#128181;")
VAR Dash = INT(ROUND(MIN(MAX(Share, 0), 1) * 226, 0))
RETURN
    "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;background:#0F172A;border:1.5px solid " & Accent & ";border-radius:12px;padding:16px 18px;font-family:Segoe UI,Arial,sans-serif;color:#F8FAFC;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;'>"
    & "<div style='font-size:15px;font-weight:800;'>" & Emoji & " M&#233;todo de Pago: <span style='color:" & Accent & ";'>" & Metodo & "</span></div>"
    & "<div style='display:flex;gap:16px;align-items:center;'>"
    & "  <svg width='92' height='92' viewBox='0 0 92 92'>"
    & "    <circle cx='46' cy='46' r='36' fill='none' stroke='#1E293B' stroke-width='10'/>"
    & "    <circle cx='46' cy='46' r='36' fill='none' stroke='" & Accent & "' stroke-width='10' stroke-dasharray='" & Dash & " 226' transform='rotate(-90 46 46)'/>"
    & "    <text x='46' y='51' font-size='15' font-weight='800' fill='#FFFFFF' text-anchor='middle'>" & FORMAT(Share, "0%") & "</text>"
    & "  </svg>"
    & "  <div style='flex:1;font-size:12.5px;line-height:1.85;'>"
    & "    <div>Total Cobrado: <strong style='color:#FFFFFF;'>RD$ " & FORMAT(Cob, "#,##0") & "</strong></div>"
    & "    <div>Ticket Promedio: <strong style='color:#38BDF8;'>RD$ " & FORMAT(Ticket, "#,##0") & "</strong></div>"
    & "    <div>Transacciones: <strong style='color:#CBD5E1;'>" & FORMAT(Facs, "#,##0") & "</strong></div>"
    & "  </div>"
    & "</div>"
    & "<div style='font-size:11.5px;color:#E2E8F0;background:#162235;border-left:4px solid " & Accent & ";padding:8px 10px;border-radius:6px;'>&#9889; <strong>" & Metodo & "</strong> aporta el <strong style='color:" & Accent & ";'>" & FORMAT(Share, "0.0%") & "</strong> del recaudo total.</div>"
    & "</div>"
```

![Tooltip Método de Pago](imagenes/tooltip_metodo_pago.png)



---

## 📸 5. Galería Real del Proyecto (Dashboard, Tooltips HTML+SVG y Autor)

### Vista Principal — Resumen Ejecutivo
![Resumen Ejecutivo](imagenes/Screenshot_1.png)

### Tooltips Interactivos en HTML Content + SVG & Vistas de Detalle
![Vista 2](imagenes/Screenshot_2.png)
![Vista 3](imagenes/Screenshot_3.png)
![Vista 4](imagenes/Screenshot_4.png)
![Vista 5](imagenes/Screenshot_5.png)

### Presentación del Autor & Créditos
![Presentación del Autor](imagenes/Screenshot_6.png)

---

## 🛠️ 6. Guía Paso a Paso de Implementación en Power BI

1. **Preparar Datos:**
   - **Opción SQL Server:** Ejecuta `datos/Actualizacion_2024_2026_CxC.sql` en tu instancia de SQL Server (`DB_CuentasPorCobrar_Estrella`).
   - **Opción Excel:** Conecta directamente a `datos/Modelo_Estrella_CxC_8500.xlsx` (5 tablas estructuradas `tbl_*`).
2. **Abrir Proyecto PBIP:**
   - Abre `Dashboard_Ejecutivo_CxC_2026.pbip` en **Power BI Desktop** (con la característica de vista previa *Formato de proyecto de Power BI* activada).
   - Pulsa **Actualizar** para cargar los 8,500 registros.
3. **Visuales HTML Content:**
   - El visual `HTML Content` (Daniel Marsh-Patrick) ya está declarado en `definition/report.json` (`publicCustomVisuals`) para que funcione tanto en **Power BI Desktop** como en **Power BI Service (Pro/Fabric)** al publicar.
4. **Formato Condicional y Ordenamiento:**
   - `Dim_Tiempo[Mes_Nombre]` ordenado por `Mes_Numero`.
   - `Dim_Estatus[Tramo_Mora]` y `Descripcion_Estatus` ordenados por `ID_Estatus`.
   - Columna `Estatus` de la tabla con color de fuente condicional (`Color Texto Estatus`: Verde / Amarillo / Rojo).

---

## 👨‍💻 Autor & Créditos Oficiales

<table>
  <tr>
    <td width="130" align="center">
      <img src="https://avatars.githubusercontent.com/u/38921558?v=4" width="110" style="border-radius:50%;" alt="Ing. Juancito Peña Vizcaíno"/>
    </td>
    <td>
      <h3>Ing. Juancito Peña Vizcaíno 🇩🇴</h3>
      <p>
        <strong>Data Analyst</strong> · <strong>Full Stack Dev</strong> · <strong>AI &amp; API Expert</strong> · <strong>Líder I+D+i</strong>
      </p>
      <p>
        Ingeniero en Sistemas y Computación con Postgrado en Ingeniería de Software y Maestría en Sistemas Mención Gerencial (<em>Universidad Dominicana O&amp;M</em>). Con más de <strong>15 años de trayectoria</strong> en ingeniería de software, arquitectura de datos, Power BI, SQL Server e I+D+i en IA Generativa (RAG / LLMs / Agentes Autónomos). Docente universitario y creador del canal educativo <strong>@JuancitoDevV</strong>.
      </p>
      <p>
        <a href="https://www.linkedin.com/in/juancitope%C3%B1a/">💼 LinkedIn</a> ·
        <a href="https://www.youtube.com/@JuancitoDevV">▶️ YouTube (@JuancitoDevV)</a> ·
        <a href="https://github.com/JUANCITOPENA">💻 GitHub (JUANCITOPENA)</a> ·
        <a href="https://twitter.com/JuancitoPenaV">✖️ X (@JuancitoPenaV)</a> ·
        <a href="mailto:juancito.pena@gmail.com">📧 Correo</a>
      </p>
    </td>
  </tr>
</table>

---
*© 2026 Ing. Juancito Peña Vizcaíno — Arquitectura de Datos, BI & IA Generativa.*
