# Verificación email + LinkedIn — paginas_amarillas_aytodonbenito (v1.1.0, 2026-12-13)

Actualización masiva de la serie `paginas_amarillas_*`: búsqueda por correo y LinkedIn, verificación de correos e importación desde `sc_env_can (open)/enviados.json`.

- LinkedIn corporativo asignado: `https://www.linkedin.com/company/ayuntamiento-de-don-benito`
- Filas con LinkedIn tras la actualización: 93
- Correos con MX correcto en esta pasada: 1
- Correos importados desde enviados.json: 0

## Corréos con sintaxis válida pero SIN registro MX (revisar)

- `aisotos@aytodon.org`
- `alcaldia@aytodon.org`
- `aretolaza@aytodon.org`
- `asanchezs@aytodon.org`
- `asistenciavictima@aytodon.org`
- `bfernandezs@aytodon.org`
- `bvirto@aytodon.org`
- `c.asociaciones@aytodon.org`
- `casamujer@aytodon.org`
- `ccapdevila@aytodon.org`
- `cecervantes@aytodon.org`
- `centrodearte@aytodon.org`
- `centrodeformacion@aytodon.org`
- `cggaitan@aytodon.org`
- `cmartinezc@aytodon.org`
- `compras@aytodon.org`
- `comunicacion@aytodon.org`
- `concejaliaeconomia@aytodon.org`
- `concejaliaeducacion@aytodon.org`
- `consultasconsumo@aytodon.org`
- `contratacion@aytodon.org`
- `cooperacion@aytodon.org`
- `crodrigom@aytodon.org`
- `cultura@aytodon.org`
- `cvillalon@aytodon.org`
- `departamentodeurbanismo@aytodon.org`
- `deportes@aytodon.org`
- `desarrolloeconomico@aytodon.org`
- `distritocentro@aytodon.org`
- `earranz@aytodon.org`
- `educacion@aytodon.org`
- `emusicaydanza@aytodon.org`
- `fcasanova@aytodon.org`
- `fmartinez@aytodon.org`
- `fmontenegro@aytodon.org`
- `infancia@aytodon.org`
- `info@aytodon.org`
- `informatica@aytodon.org`
- `innovaciontecnologica@aytodon.org`
- `japolo@aytodon.org`
- `jefaturapolicia@aytodon.org`
- `jmontero@aytodon.org`
- `jrodriguezb@aytodon.org`
- `juventud@aytodon.org`
- `ludoteca.pjc@aytodon.org`
- `m.ambiente@aytodon.org`
- `mayores@aytodon.org`
- `mcarcas@aytodon.org`
- `mespin@aytodon.org`
- `mgarciaa@aytodon.org`
- `mguadalfajara@aytodon.org`
- `mjortiz@aytodon.org`
- `mmartin@aytodon.org`
- `mmorales@aytodon.org`
- `movilidadytransportes@aytodon.org`
- `mrodriguez@aytodon.org`
- `oculebradas@aytodon.org`
- `oij@imagina.aytodon.org`
- `padron@aytodon.org`
- `participacion@aytodon.org`
- `piv@aytodon.org`
- `proteccioncivil@aytodon.org`
- `psico@aytodon.org`
- `puntopae@aytodon.org`
- `rentas@aytodon.org`
- `rgarciaa@aytodon.org`
- `sac@aytodon.org`
- `salud@aytodon.org`
- `seguridadciudadana@aytodon.org`
- `tesoreria@aytodon.org`
- `trafico@aytodon.org`
- `uac.sciudadana@aytodon.org`
- `urbanismoylicencias@aytodon.org`

## Correos con sintaxis inválida (revisar)

- `+34 91 659 76 00`
- `+34 924 00 00 00`
- `28100`
- `Don Benito`
- `https://www.aytodon.org/es/ayuntamiento/gobierno-y-administracion/concejalias`

## Ficheros de datos

- CSV `data/contacts.csv`: 81 filas, 67 con LinkedIn
- CSV `data/people.csv`: 27 filas, 26 con LinkedIn

## Avisos

- CRITICO: plantilla clonada de Alcobendas; la persona de referencia (Rocio Garcia) y el dominio @aytodon.org no corresponden a Don Benito. Rehacer con datos reales (donbenito.es).

## Idiomas de documentación

- es: `README.md`
- en: `docs/README.en.md`
- eu: `docs/README.eu.md`
- ast: `docs/README.ast.md`

## Búsqueda por correo / LinkedIn

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```


Nota: `email_verificacion` = `ok_mx` (sintaxis + MX), `sintaxis_ok_sin_mx`, `sintaxis_invalida` o `sin_correo_publicado`. La titularidad de los correos importados desde enviados.json se infiere del localpart/dominio y debe confirmarse en la fuente oficial. No se han añadido perfiles personales de LinkedIn sin verificación concluyente.
