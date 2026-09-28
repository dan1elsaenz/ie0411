# IE0411 — Diseño VLSI

Repositorio para el curso IE0411: Diseño VLSI de la Escuela de Ingeniería Eléctrica, Universidad de Costa Rica.

> - **Estudiante:** Daniel Sáenz Obando
> - **Profesor:** Erick Carvajal Barboza, PhD.
> - **Ciclo:** II–2026

## Descripción

Curso teórico/práctico sobre el flujo de diseño de circuitos integrados digitales: síntesis lógica, análisis estático de temporización (STA), diseño físico (floorplanning, placement, CTS, routing) y verificación, usando herramientas de nivel industrial de Synopsys (Design Compiler, IC Compiler II).

## Estructura del repositorio

| Carpeta    | Contenido                              |
| ---------- | -------------------------------------- |
| [`t0`](t0) | Propuesta de artículo de investigación |
| [`t1`](t1) | Tarea 1 — Exploración de una librería de celdas |
| [`l1`](l1) | Laboratorio 1 — Síntesis lógica        |

## Entregas

### [`t0`](t0) — Propuesta de artículo de investigación

- **Descripción:** Revisión y propuesta de artículo de investigación a partir de tres _papers_ sobre análisis de timing (STA).

### [`t1`](t1) — Tarea 1: Exploración de una librería de celdas

- **Descripción:** Análisis de las celdas `a311o` y `fa` de la librería estándar `sky130_fd_sc_hd` (SkyWater 130nm), a partir de sus archivos LEF, LIB (caracterización eléctrica y CCS Noise), GDS (layout) y techlef.

### [`l1`](l1) — Laboratorio 1: Síntesis lógica

- **Descripción:** Síntesis lógica de una unidad de punto flotante con Synopsys Design Compiler con la librería `saed14rvt_tt0p8v25c`. Incluye análisis de área, timing y potencia antes y después de la compilación.
- **Herramientas:** Synopsys Design Compiler.

## Licencia

[MIT](LICENSE).
