# Bingo en familia · versión internet

Servidor del bingo listo para un hosting con WebSockets y HTTPS. Es el mismo juego que la
versión de casa (bombo en la pantalla grande, cartón en cada móvil, locutora grabada,
comprobación de línea y bingo en el servidor), pero accesible desde cualquier sitio con
datos móviles: no hace falta compartir la Wi-Fi.

## Variables de entorno

| Variable | Para qué sirve |
| --- | --- |
| `PORT` | Puerto de escucha. Render la inyecta sola; Hugging Face Spaces usa 7860 (ya es el valor por defecto de la imagen). |
| `BINGO_PUBLIC_URL` | Dirección pública completa, por ejemplo `https://bingo-en-familia.onrender.com`. Con ella el QR y los enlaces de los cartones apuntan a internet y se usa HTTPS/WSS. |
| `BINGO_HOST_PIN` | Código de 6 cifras del bombo. Si no se pone, se genera uno nuevo al arrancar y sale en el registro del servicio. |
| `BINGO_LAN_ONLY` | `1` restringe el acceso a la red local (comportamiento de casa). Se pone sola a `0` cuando hay `BINGO_PUBLIC_URL`. |

## Desplegar en Render (plan gratuito)

1. Crea una cuenta en https://render.com (con GitHub o con correo).
2. Sube esta carpeta (`app.py`, `requirements.txt`, `Dockerfile`, `render.yaml`) a un repositorio de GitHub.
3. En Render: **New → Blueprint**, elige el repositorio y aplica `render.yaml`.
4. En el servicio, define `BINGO_HOST_PIN` con el código que quieras y comprueba que
   `BINGO_PUBLIC_URL` coincide con la dirección que te da Render.
5. Cuando termine el despliegue, abre `https://<tu-servicio>.onrender.com/bombo`.

## Desplegar en Hugging Face Spaces (sin repositorio, subiendo archivos)

1. Crea una cuenta en https://huggingface.co.
2. **New Space → Docker → Blank**, plan gratuito (CPU basic).
3. Sube `app.py`, `requirements.txt` y `Dockerfile` (Add file → Upload files).
4. En *Settings → Variables and secrets*, añade `BINGO_PUBLIC_URL` con la dirección del Space
   (`https://<usuario>-<nombre>.hf.space`) y `BINGO_HOST_PIN` con tu código.
5. Abre `https://<usuario>-<nombre>.hf.space/bombo`.

## Notas de funcionamiento

- **El plan gratuito duerme el servicio** cuando pasa un rato sin visitas. La primera visita
  después tarda entre 30 y 60 segundos en responder; el cartón muestra «el servidor puede
  tardar hasta un minuto en despertar». Abre el enlace un minuto antes de empezar a jugar.
- El bombo sigue protegido por el código de 6 cifras; los jugadores solo escriben su nombre.
- El micrófono para grabar los nombres funciona porque la dirección es HTTPS.
- Una partida por servicio: todos los que entren comparten el mismo bombo.
