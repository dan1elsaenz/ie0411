# IE0411 — Diseño VLSI

Repositorio para el curso IE0411: Diseño VLSI de la Escuela de Ingeniería
Eléctrica, Universidad de Costa Rica.

> - **Estudiante:** Daniel Sáenz Obando
> - **Profesor:** Erick Carvajal Barboza, PhD.
> - **Ciclo:** II–2026

> [!NOTE]
> Curso teórico/práctico sobre el flujo de diseño de circuitos integrados
> digitales: síntesis lógica, análisis estático de temporización (STA) y diseño
> físico (floorplanning, placement, CTS, routing), usando herramientas de nivel
> industrial de Synopsys (Design Compiler, IC Compiler II).

## Entregas

### [`t0`](tareas/t0) — Propuesta de artículo de investigación

- **Descripción:** Revisión y propuesta de artículo de investigación a partir
  de tres _papers_ sobre análisis de timing (STA).

### [`t1`](tareas/t1) — Tarea 1: Exploración de una librería de celdas

- **Descripción:** Análisis de las celdas `a311o` y `fa` de la librería
  estándar `sky130_fd_sc_hd` (SkyWater 130nm), a partir de sus archivos LEF,
  LIB (caracterización eléctrica y CCS Noise), GDS (layout) y techlef.

### [`t2`](tareas/t2) — Tarea 2: Algoritmo de Quine-McCluskey

- **Descripción:** Programa en Python que implementa el algoritmo de
  Quine-McCluskey para simplificar una función booleana (N < 6) a forma suma de
  productos (SOP), a partir de la lista de mintérminos y de condiciones no
  importa leídas desde un archivo de texto.
- **Uso:**

```bash
python3 tareas/t2/Quine_McCluskey_C37099.py <archivo_entrada>
```

### [`l1`](labs/l1) — Laboratorio 1: Síntesis lógica

- **Descripción:** Síntesis lógica de una unidad de punto flotante con Synopsys
  Design Compiler con la librería `saed14rvt_tt0p8v25c`. Incluye análisis de
  área, timing y potencia antes y después de la compilación.
- **Herramientas:** Synopsys Design Compiler.

### [`l2`](labs/l2) — Laboratorio 2: Diseño físico

- **Descripción:** Diseño físico de la unidad de punto flotante (floorplan,
  power plan, placement, CTS y routing), a partir del netlist sintetizado en el
  laboratorio 1. Se realizó un análisis de temporización, congestión, reloj y
  IR Drop.
- **Herramientas:** Synopsys IC Compiler II.

### [`avances-eda`](avances-eda) — Avances en EDA

- **Descripción:** Presentación sobre el artículo _GPU-accelerated Path-based
  Timing Analysis_ (Guo, Huang, Lin y Wong, DAC 2021), que acelera en GPU el
  análisis de timing basado en caminos (PBA).

### [`asic`](https://github.com/dan1elsaenz/ie0411-asic) — Proyecto: Implementación física de un ASIC

- **Descripción:** Síntesis lógica e implementación física de un sistema con
  dos procesadores ARM Cortex-M0 y ocho macros SRAM, con una biblioteca SAED de
  5 nm. Se optimizó el período de reloj y, como segundo criterio, el área,
  cumpliendo con los requisitos de temporización, potencia, IR Drop,
  utilización y enrutamiento.
- **Herramientas:** Synopsys Design Compiler y Synopsys IC Compiler II.

### [`fpga-placement`](https://github.com/dan1elsaenz/ie0411-fpga-placement) — Proyecto: Placement en una FPGA

- **Descripción:** Programa en C++ que coloca las celdas de un circuito en los
  sitios de una FPGA con _simulated annealing_ al estilo de VPR, minimizando el
  HPWL (_half-perimeter wirelength_) y manteniendo el placement legal en todo
  momento.
- **Herramientas:** C++11, CMake y Docker (para el evaluador).
