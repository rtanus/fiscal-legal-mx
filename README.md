# fiscal-mx + legal-mx — agentes de Claude Code

Dos **subagentes para [Claude Code](https://claude.com/claude-code)** que asesoran sobre fiscal y legal **de México**, anclados en el **texto vigente de la ley**: no responden de memoria, **buscan y citan el artículo real** (CFF, LISR, LIVA, RMF, LFT, LFPIORPI, LFPDPPP, etc.) que viene incluido como corpus en este repo.

- **`fiscal-mx`** — IVA / ISR / CFDI, regímenes de personas físicas (asimilados, plataformas digitales, RESICO, honorarios), retenciones, donativos, CFDI global vs individual, qué se reporta al SAT y cuándo.
- **`legal-mx`** — PLD (antilavado), Ley Fintech, laboral vs colaborador independiente, datos personales (LFPDPPP), consumidor (PROFECO), donativos, evidencia de aceptación electrónica y conservación.

> ⚠️ **No sustituyen a un profesional.** Cada respuesta cierra con *"No certifica; lo vinculante lo firma un contador / abogado con cédula."* Son una herramienta de apoyo, no asesoría vinculante.

---

## Instalación (1 minuto)

Necesitas tener [Claude Code](https://docs.claude.com/en/docs/claude-code) instalado.

**Opción A — un solo comando:**

```bash
git clone https://github.com/rtanus/fiscal-legal-mx.git ~/.fiscal-legal-mx && bash ~/.fiscal-legal-mx/install.sh
```

**Opción B — a mano (3 pasos):**

```bash
git clone https://github.com/rtanus/fiscal-legal-mx.git ~/.fiscal-legal-mx
mkdir -p ~/.claude/agents
cp ~/.fiscal-legal-mx/agents/*.md ~/.claude/agents/
```

> **Importante:** clónalo exactamente en `~/.fiscal-legal-mx` (esa ruta está dentro de los agentes para encontrar las leyes). Si lo pones en otro lado, edita la ruta del corpus en `~/.claude/agents/fiscal-mx.md` y `legal-mx.md`.

Reinicia Claude Code después de instalar.

---

## Cómo usarlos

En cualquier sesión de Claude Code, los agentes se invocan solos cuando preguntas algo fiscal/legal, o puedes pedirlos por nombre:

```
Pregúntale a fiscal-mx: ¿la comisión que cobro a mis clientes causa IVA y necesito CFDI?
Despacha legal-mx: ¿mi negocio es sujeto obligado de la Ley Antilavado?
```

Responden citando el artículo textual (ej. `LIVA art. 1o-B` + la frase + el archivo:línea del corpus) y marcando lo que debe confirmar un profesional con cédula.

---

## Qué incluye el corpus

Leyes y guías oficiales mexicanas en `.txt` (texto público), para que los agentes citen verbatim:

- **Fiscal:** CFF, LISR (+ RLISR), LIVA (+ RLIVA), RCFF, Ley de Ingresos 2026, RMF 2026, Anexos 14 y 20, guías y catálogos del CFDI.
- **Legal:** LFPIORPI (+ reforma 2025 + reglamento), Ley Fintech, LFT, LSS (+ reglas IMSS), LFPDPPP (+ reglamento), LFPC, LFFAOSC (+ reglamento), Código Civil Federal, Código de Comercio.

Las leyes cambian. Para actualizar un archivo, baja el PDF oficial de [diputados.gob.mx](https://www.diputados.gob.mx/LeyesBiblio/) o del SAT y regenera el `.txt`:

```bash
pdftotext -enc UTF-8 -nopgbrk archivo.pdf ~/.fiscal-legal-mx/corpus/<fiscal|legal>/archivo.txt
```

---

## Aviso

Herramienta de apoyo, hecha con [Claude Code](https://claude.com/claude-code). El texto de las leyes es de dominio público (publicado en el DOF). Los agentes **no dan asesoría profesional vinculante** — valida siempre con un contador o abogado con cédula. Sin garantía.
