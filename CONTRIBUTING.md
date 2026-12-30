# How to help improve this prompt

Thank you! You don't need to know how to code to help. / ¡Gracias! No hace falta saber programar para ayudar.

## How a fix gets in / Cómo entra un cambio
Your AI gives you a ready-made link → you open it, sign in with a free GitHub account and tap **Start discussion** → the maintainer reviews it → if it's useful, the prompt is updated and published here for everyone.
Tu IA te da un enlace ya escrito → lo abres, entras con una cuenta gratis de GitHub y tocas **Start discussion** → el responsable lo revisa → si sirve, el prompt se actualiza y queda publicado aquí para todos.
Only your GitHub username is shown. Never include personal data. / Solo se ve tu nombre de usuario de GitHub. Nunca incluyas datos personales.

## Found a problem? / ¿Encontraste un problema?
1. Open the [Issues](../../issues) tab and click **New issue**.
2. Pick **Report a problem**, say what you asked the AI, what it did, and what you expected.
3. Never paste personal data (passport numbers, phone numbers, addresses, bookings).

## Have an idea? / ¿Tienes una idea?
- Open an issue with **Suggest an improvement**, or chat about it in [Discussions](../../discussions).

## Want to change the prompt yourself? / ¿Quieres cambiar el prompt tú mismo?

- Las correcciones se hacen en la rama `develop`, con Conventional Commits como `fix(7.3): ...` y `Closes #N`. / Fixes land on `develop`, using Conventional Commits such as `fix(7.3): ...` and `Closes #N`.
- `main` contiene solo las versiones estables publicadas. / `main` contains only published stable versions.
- Cada lunes, la revisión semanal publica automáticamente esas correcciones en `main` subiendo solo el número menor de la versión (por ejemplo, 3.5 → 3.6 → 3.7), solo si supera todas las comprobaciones de [GUARDRAILS.md](./GUARDRAILS.md); deshace la publicación si falla la verificación posterior. / Every Monday, the weekly check automatically publishes these fixes to `main` as a new minor version only (for example, 3.5 → 3.6 → 3.7), only if all checks in GUARDRAILS.md pass; it reverts the publication if later verification fails.
- Las personas externas siguen enviando un pull request que el propietario debe aprobar. / Outside contributors still go through a pull request approved by the owner.
- Al publicar en `main`, el issue #N se cierra automáticamente, porque las palabras de cierre actúan sobre la rama predeterminada. El enlace público del archivo siempre apunta a `main`. / Publishing to `main` automatically closes issue #N, because closing keywords act on the default branch. The public raw link always points to `main`.

Las correcciones automáticas deben respetar las [reglas fijas](./GUARDRAILS.md). / Automatic fixes must follow the [fixed rules](./GUARDRAILS.md).

El seguimiento de la fiabilidad del proceso automático está en [MATURITY.md](./MATURITY.md). / The reliability of the automated process is tracked in [MATURITY.md](./MATURITY.md).

1. Click the pencil icon on `travel-master-prompt.md` (GitHub makes a copy for you).
2. Make a small, focused change and explain why in one or two sentences.
3. Click **Propose changes**, then **Create pull request** targeting `develop`. The owner reviews every change before it goes live.

## Simple rules / Reglas simples
- Keep it universal: no personal data, no links to one specific app or company.
- Technical names (files, keys) stay in English; text for travellers stays in the traveller's language.
- Be kind and patient. Small, clear suggestions are the easiest to accept.
