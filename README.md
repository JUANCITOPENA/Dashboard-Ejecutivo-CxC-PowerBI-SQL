# 📊 Dashboard Ejecutivo de Cuentas por Cobrar (CxC) — Power BI (PBIP / PBIR / TMDL) + SQL Server

![Dashboard Ejecutivo CxC — Captura Real](Screenshot_1.png)

> **Solución End-to-End de Business Intelligence y Analítica Financiera** para la gestión integral de **Cuentas por Cobrar (CxC)**, construida sobre un **Modelo Estrella (Kimball)** en **SQL Server** y **Excel**, con **Power BI Desktop en formato modular PBIP / PBIR / TMDL**, paneles dinámicos en **HTML Content + SVG**, **4 Tooltips ejecutivos con storytelling** y tema oscuro **WCAG AAA**.

---

## 🎯 1. Contexto, Problema de Negocio y Solución

### 🔍 El Problema
En la gestión financiera tradicional de cuentas por cobrar, las gerencias enfrentan tres puntos críticos:
1. **Falta de visibilidad en tiempo real** sobre qué porcentaje de la cartera está sana (`Corriente`) frente a la cartera en mora crítica (`+90 días`).
2. **Desconexión entre facturación y recaudo**, dificultando detectar brechas mensuales de liquidez, desempeño de vendedores frente a sus metas y concentración de riesgo por cliente o sucursal.
3. **Reportes estáticos o saturados** que no responden a filtros cruzados ni ofrecen contexto accionable inmediato al pasar el cursor sobre un dato.

### ✅ La Solución Implementada
Se diseñó e implementó un **Cockpit Ejecutivo 360° de Cuentas por Cobrar** que unifica:
- **Base de datos relacional en SQL Server (`DB_CuentasPorCobrar_Estrella`)** con **8,500 facturas** distribuidas en **36 meses completos (2024–2026)**, sincronizada al 100% con un libro estructurado de **Excel (`Modelo_Estrella_CxC_8500.xlsx`)**.
- **Arquitectura PBIP / PBIR / TMDL** validada con **0 errores (Zero-Frown Gate)**.
- **Panel KPI 1×5 100% Responsive en HTML Content** con indicadores de variación semafóricos (`▲`/`▼`), polaridad automática y reactividad instantánea ante segmentadores.
- **4 Tooltips personalizados en HTML + SVG dinámico** con micro-gráficas (barras de recuperación, comparativo mensual y anillo/gauge) y recomendaciones ejecutivas.
- **Página dedicada del Autor (`👨‍💻 Autor`)** con foto oficial, borde animado con los colores de la República Dominicana 🇩🇴, stack tecnológico con iconos reales y botones nativos de redes sociales.

---

## 🗄️ 2. Set de Datos (SQL Server + Excel Sincronizado)

El modelo cubre **3 años completos (2024–2026)** con cobertura garantizada en todos los **36 meses**, **5 estatus**, **4 métodos de pago**, **20 vendedores** y **120 clientes**:

| Tabla | Tipo | Filas | Descripción |
| :--- | :---: | :---: | :--- |
| **`Fact_CuentasPorCobrar`** | Hechos | **8,500** | Facturas emitidas (2024–2026), montos facturados, cobrados, saldo pendiente, días de mora y método de pago. |
| **`Dim_Clientes`** | Dimensión | **120** | Catálogo de clientes, sector económico, ciudad/región, límite de crédito y condición de pago. |
| **`Dim_Vendedores`** | Dimensión | **20** | Fuerza de ventas, sucursal asignada, meta mensual de cobro y datos de contacto. |
| **`Dim_Tiempo`** | Dimensión | **1,096** | Calendario completo `2024-01-01` a `2026-12-31` con `Anio`, `Mes_Nombre` (ordenado por `Mes_Numero`), `Trimestre` y `Semestre`. |
| **`Dim_Estatus`** | Dimensión | **5** | Clasificación de cartera: `Corriente` (`Al día`), `1-30 días` (`Por vencer`), `31-60 días` (`Vencido moderado`), `61-90 días` (`Vencido crítico`) y `+90 días` (`Mora severa`). |
| **`_Medidas`** | Auxiliar | **29 medidas** | Contenedor organizado por carpetas (`01. KPIs Principales` a `06. Tooltips HTML`). |

### 📈 Escenario Financiero Realista (2024–2026)
- **2024 (~3.2% impagas):** Cartera histórica casi totalmente liquidada; el saldo residual corresponde mayormente a cuentas incobrables `+90 días`.
- **2025 (~5.5% impagas):** Mora intermedia/legal concentrada en tramos `61-90 días` y `+90 días`.
- **2026 (Ene–May ~3.5% | Jun–Dic ~10.5% impagas + Nov–Dic Corriente vigente):** Refleja operación activa con cartera sana reciente en tramo `Corriente` y morosidad escalonada en el segundo semestre.

### 📂 Archivos de Datos Incluidos
- `Modelo_Estrella_CxC_8500.sql`: Script completo de creación de base de datos, tablas, llaves foráneas e inserción de los 8,500 registros.
- `Actualizacion_2024_2026_CxC.sql`: Script multianual 2024–2026 sin huecos + consulta **Pivote (`ROLLUP`)** por Año y Mes (`Ene`–`Dic`) con totales por fila y Total General.
- `Modelo_Estrella_CxC_8500.xlsx`: Libro de Excel sincronizado directamente desde SQL Server con las 5 tablas estructuradas (`tbl_Dim_*` y `tbl_Fact_*`).

---

## ⭐ 3. Modelo de Datos y Relaciones (Esquema Estrella)

![Modelo Estrella CxC](image_4f484972.jpg)

Todas las relaciones son **activas**, de **uno a varios (`1:*`)** y con **dirección de filtro cruzado única** (desde cada dimensión hacia la tabla de hechos), manteniendo las claves foráneas ocultas en `Fact_CuentasPorCobrar`:

1. `Dim_Clientes[ID_Cliente]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Cliente]`
2. `Dim_Vendedores[ID_Vendedor]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Vendedor]`
3. `Dim_Tiempo[ID_Tiempo]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Tiempo]`
4. `Dim_Estatus[ID_Estatus]` `(1)` ──▶ `(*)` `Fact_CuentasPorCobrar[ID_Estatus]`

---

## 🧮 4. Diccionario de Medidas DAX (`_Medidas`)

### 📌 01. KPIs Principales
- **`Facturado Total`**: `COALESCE(SUM(Fact_CuentasPorCobrar[Monto_Facturado]), 0)` — Suma total facturada en el contexto activo.
- **`Cobrado Total`**: `COALESCE(SUM(Fact_CuentasPorCobrar[Monto_Cobrado]), 0)` — Total efectivamente recaudado.
- **`Cobrado Mes`**: Recaudo acumulado del último mes activo mediante `DATESMTD(Dim_Tiempo[Fecha])`.
- **`Cartera Total`**: `COALESCE(SUM(Fact_CuentasPorCobrar[Saldo_Pendiente]), 0)` — Saldo total pendiente de cobro (corriente + vencido).
- **`Saldo Vencido`**: `CALCULATE([Cartera Total], Dim_Estatus[ID_Estatus] > 1)` — Saldo pendiente fuera de término (`1-30d` a `+90d`).
- **`Riesgo Mas 90 Dias`**: `CALCULATE([Cartera Total], Dim_Estatus[ID_Estatus] = 5)` — Cartera en mora severa (`+90 días`).

### 📊 02. Indicadores, Ratios y Variaciones
- **`DSO Promedio Dias`**: `DIVIDE([Cartera Total] * 365, [Facturado Total], 0)` — Días promedio de cobro (Days Sales Outstanding).
- **`Pct Cartera Corriente`**: Participación porcentual de la cartera sana (`ID_Estatus = 1`) sobre la cartera total.
- **`Mora Promedio Vencida`**: Promedio de días de mora exclusivamente sobre facturas vencidas (`Dias_Mora > 0`).
- **`Var Cartera Vs Ano Ant Pct`**: Variación interanual de cartera usando `SAMEPERIODLASTYEAR`.
- **`Var Cobrado Vs Meta Pct`**: Cumplimiento porcentual de `[Cobrado Mes]` frente a `SUM(Dim_Vendedores[Meta_Cobro_Mes])`.
- **`Var Vencido Vs Mes Ant Pct`**: Variación mensual del saldo vencido mediante `DATEADD(..., -1, MONTH)`.
- **`Var DSO Vs Trim Ant Dias`**: Mejora o incremento en días del DSO respecto al trimestre anterior (`DATEADD(..., -3, MONTH)`).
- **`Var Riesgo 90 Alerta Pct`**: Porcentaje que representa la mora `+90 días` dentro del total vencido.

### 🎨 03. Tarjetas, Tablas y Formato Condicional
- **`Cartera Fila`**: Devuelve `Saldo_Pendiente` solo cuando es `> 0` (formato `"RD$ "#,0`), evitando filas vacías en la tabla principal.
- **`Color Tramo Mora`**: Asigna el color oficial de cada barra (`#1B7A9E`, `#2196C4`, `#F59E0B`, `#EA580C`, `#DC2626`).
- **`Color Texto Estatus`**: Colorea dinámicamente el texto de la columna `Estatus` en **Verde** (`#22C55E` Al día), **Amarillo** (`#FACC15` Por vencer / Moderado) y **Rojo** (`#F87171` Crítico / Mora severa).

---

## ⚡ 5. Componentes HTML Content + SVG y Tooltips Storytelling

Todos los visuales HTML utilizan **`position:fixed;inset:0;width:100%;height:100%`** (Full-Bleed sin márgenes muertos) y coordenadas SVG enteras (`INT(ROUND(..., 0))`) inmunes a la configuración regional decimal:

| Medida DAX | Ubicación / Visual | Qué hace |
| :--- | :--- | :--- |
| **`Panel KPI HTML`** | Franja superior (`1248×98 px`) | Grid responsive `1×5` con emoji, monto principal en `RD$ XX.XM`, variación `%`/días y flecha semafórica (`▲`/`▼`) con polaridad automática. |
| **`Insights Clave HTML`** | Panel inferior derecho | 3 hallazgos ejecutivos dinámicos (salud de cartera, concentración `+90d` y DSO/mora media) que se recalculan al filtrar. |
| **`Ultima Actualizacion HTML`** | Barra de filtros derecha | Muestra `🕒 Última actualización:` + `NOW()` cada vez que se refresca el modelo. |
| **`TT_Resumen_Ejecutivo_HTML`** | Tooltip de la Tabla | Ficha 360° del cliente con badge semafórico, 3 mini-cards, **barra SVG de recuperación** y acción recomendada. |
| **`TT_Antiguedad_Mora_HTML`** | Tooltip de Barras por Tramo | Peso `%` del tramo con **barra SVG del color del tramo**, facturas/clientes afectados y plan de acción. |
| **`TT_Tendencia_Mensual_HTML`** | Tooltip de Facturado vs. Cobrado | **Mini-gráfico comparativo SVG** (Facturado azul vs. Cobrado turquesa), brecha mensual y `%` de recaudo. |
| **`TT_Metodo_Pago_HTML`** | Tooltip de Donut Método Pago | **Anillo/Gauge SVG dinámico** con `%` de participación, ticket promedio y número de transacciones. |
| **`Presentacion_Autor_HTML`** | Página `👨‍💻 Autor` | Perfil oficial con foto completa en Base64, **borde animado tipo olas con colores RD 🇩🇴 (`@keyframes rdWave`)** e iconos reales de tecnologías. |

---

## 📸 6. Galería Real del Proyecto (Dashboard, Tooltips HTML+SVG y Autor)

### Vista Principal — Resumen Ejecutivo
![Resumen Ejecutivo](Screenshot_1.png)

### Tooltips Interactivos en HTML Content + SVG & Detalles
![Tooltip y Vista 2](Screenshot_2.png)
![Tooltip y Vista 3](Screenshot_3.png)
![Tooltip y Vista 4](Screenshot_4.png)
![Tooltip y Vista 5](Screenshot_5.png)

### Presentación del Autor & Créditos
![Presentación del Autor](Screenshot_6.png)

---

## 🛠️ 7. Tecnologías Utilizadas

- **Power BI Desktop (PBIP / PBIR / TMDL)** — Control de versiones nativo en texto plano y JSON modular.
- **SQL Server** — Motor relacional (`DB_CuentasPorCobrar_Estrella`), T-SQL, CTEs recursivas y consultas `ROLLUP`.
- **DAX Avanzado & Power Query (M)** — Inteligencia de tiempo, formato condicional y HTML/SVG dinámico.
- **HTML Content Visual (Daniel Marsh-Patrick)** — Renderizado HTML5/CSS3/SVG reactivo a 60 FPS.
- **Microsoft Excel** — Respaldo estructurado sincronizado con Python (`pyodbc` + `openpyxl`).

---

## 🚀 8. Cómo Ejecutar el Proyecto

1. **Base de Datos:** Ejecuta `Modelo_Estrella_CxC_8500.sql` y luego `Actualizacion_2024_2026_CxC.sql` en tu instancia de SQL Server (o utiliza directamente `Modelo_Estrella_CxC_8500.xlsx`).
2. **Power BI Desktop:** Abre `Dashboard_Ejecutivo_CxC_2026.pbip`, actualiza la cadena de conexión a tu servidor SQL si es distinta a `10.0.0.15` y pulsa **Actualizar**.
3. **Navegación:** Explora `Resumen Ejecutivo` (pasa el cursor sobre la tabla y los 3 gráficos para ver los 4 tooltips HTML+SVG) y la pestaña `👨‍💻 Autor`.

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
