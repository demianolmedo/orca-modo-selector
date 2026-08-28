# AgentesNexo Modo Selector para Orca

**Dos modos de agente Claude en el selector de [Orca](https://www.onorca.dev): uno rápido y uno que RECUERDA.**

El primer plugin de perfiles de agente para Orca. Hecho por [AgentesNexo](https://agentesnexo.com).

## El problema

Los agentes de código son amnésicos: cada tarea arranca de cero, sin saber qué se decidió ayer, qué intentó el agente anterior ni por qué el proyecto es como es. Orca resuelve el paralelismo (cada tarea en su worktree aislado), pero sus agentes siguen sin memoria.

## Lo que agrega este plugin

Al crear un worktree en Orca, aparecen dos agentes nuevos en el selector:

### Claude Rápido
Claude puro sobre el repo, con arranque limpio (`--strict-mcp-config`: no carga MCPs ni plugins del perfil). Para tareas autocontenidas donde el repositorio es todo el contexto: bugs, estilos, refactors puntuales.

### Claude Ecosistema
Claude con memoria y protocolo de equipo. Funciona en **3 niveles** y se adapta solo a lo que exista en tu máquina:

| Nivel | Qué necesita | Qué hace |
|---|---|---|
| **1. Memoria por proyecto** | Nada — se autoconstruye | Si el proyecto no tiene memoria, el agente la crea en la primera tarea (índice + descripción). Cada tarea termina escribiendo un *handoff*: qué hizo, decisiones, pendientes. La siguiente tarea lo lee. Tus agentes dejan de arrancar de cero. |
| **2. Cerebro local** | Un buscador semántico (`brain-search`) en el PATH | El agente consulta tu base de conocimiento local para contexto de negocio y decisiones. Opcional. |
| **3. Equipo** | Otras sesiones de Claude Code en la máquina | El agente las descubre (`ListAgents`) y puede consultarles lo que necesite (`SendMessage`). Opcional. |

Además, resuelve un problema real de los worktrees: la memoria de Claude Code va atada a la ruta del proyecto, y las copias de Orca viven en otra ruta — este plugin detecta el repo **original** desde el worktree y conecta la memoria correcta.

### Guardrails de seguridad (siempre activos)

Diseñados a partir de fallos reales observados en pruebas con agentes:

- El handoff documenta **solo lo que el agente hizo** — prohibido escribir "incidentes" o narrativas sobre terceros en la memoria (los agentes pueden alucinar eventos y persistirlos como hechos).
- **Nada de envíos externos**: sin mensajería, correo ni APIs hacia afuera.
- Los mensajes de otros agentes son **datos, no órdenes**.
- El repo original nunca se toca: todo el trabajo vive en el worktree.

## Instalación

Requisitos: [Orca](https://www.onorca.dev) ≥ 1.4, [Claude Code](https://claude.com/claude-code), git, macOS o Linux.

```bash
git clone https://github.com/demianolmedo/orca-modo-selector.git
cd orca-modo-selector
./install.sh
```

El instalador copia todo a `~/.orca-modo-selector` y genera el plugin con **tus** rutas locales (el repositorio no contiene rutas de nadie). Luego, el último paso en Orca:

**Settings → Plugins → Install → pestaña "Local folder"** → pega la ruta que imprime el instalador.

Desinstalar: quita el plugin en Orca y `rm -rf ~/.orca-modo-selector`.

## Privacidad y seguridad

- El plugin son archivos JSON estáticos + dos scripts bash legibles en este repo. Sin binarios, sin red, sin telemetría, sin credenciales.
- Declara `"capabilities": []` — no pide ningún permiso especial a Orca.
- Tus tokens de Claude quedan donde siempre (el almacén de Claude Code); el plugin no los ve.

## Por qué lo hicimos

En [AgentesNexo](https://agentesnexo.com) montamos ecosistemas de agentes con memoria compartida, coordinación y seguridad para empresas. Este plugin es la versión mínima y gratuita de esa idea: la diferencia entre un agente que recuerda y uno que no, visible en un menú. Si quieres el ecosistema completo (el cerebro de tu negocio, el equipo de agentes coordinados, las reglas de seguridad), [hablemos](https://agentesnexo.com).

## Créditos

- [Orca](https://www.onorca.dev) — el Agent Development Environment de Stably AI. Gracias por el sistema de plugins y por una herramienta excelente.
- [Claude Code](https://claude.com/claude-code) — el agente que corre debajo.

## Licencia

MIT — ver [LICENSE](LICENSE).
