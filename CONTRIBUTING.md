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

- Las correcciones se hacen en la rama `develop`, con Conventional Commits como `fix(7.3): ...` y `Closes #N`. / Fixes happen on `develop`, using Conventional Commits like `fix(7.3): ...` and `Closes #N`.
- `main` contiene solo las versiones estables publicadas. / `main` contains only published stable versions.
- Cuando una versión está lista, `develop` se fusiona en `main` mediante un pull request aprobado por el propietario. / When a version is ready, merge `develop` into `main` through a pull request approved by the owner.
- Al fusionar, el issue #N se cierra automáticamente, porque las palabras de cierre actúan sobre la rama predeterminada (`main`). / On merge, issue #N closes automatically, because closing keywords act on the default branch (`main`).
- El enlace público del archivo siempre apunta a `main`. / The public raw link always points to `main`.

Las correcciones automáticas deben respetar las [reglas fijas](./GUARDRAILS.md). / Automatic fixes must follow the [fixed rules](./GUARDRAILS.md).

1. Click the pencil icon on `travel-master-prompt.md` (GitHub makes a copy for you).
2. Make a small, focused change and explain why in one or two sentences.
3. Click **Propose changes**, then **Create pull request** targeting `develop`. The owner reviews every change before it goes live.

## Simple rules / Reglas simples
- Keep it universal: no personal data, no links to one specific app or company.
- Technical names (files, keys) stay in English; text for travellers stays in the traveller's language.
- Be kind and patient. Small, clear suggestions are the easiest to accept.
