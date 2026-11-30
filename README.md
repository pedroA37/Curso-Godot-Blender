# Curso de Godot y Blender · NONA Studio Academy

Repositorio de entregas del curso «Videojuegos desde cero». Las clases se nombran como en la plataforma: `m1-5` es «Módulo 1 - Clase 5».

## Estructura

| Carpeta | Qué guarda |
| --- | --- |
| `ejercicios/<clase>/` | El proyecto o los archivos de cada clase. Si tiene `tests/`, la revisión automática lo corrige en cada push |
| `entregas/<clase>.json` | El archivo que descarga la plataforma al entregar |
| `.github/workflows/revisar.yml` | La revisión automática con Godot 4.7.2 |

Los resultados de la revisión automática y las devoluciones viven en la rama `revision`, que escribe solo la plataforma. Así ningún bot hace commits en `master` y el push nunca choca.

## Clases del formato anterior

Las cuatro clases del formato anterior se convalidaron y se movieron a la estructura actual:

| Antes | Ahora | Clases que cubre |
| --- | --- | --- |
| `clase-01/` | `ejercicios/m1-1/` | Módulo 1 - Clases 1 y 2 |
| `clase-02/` | `ejercicios/m1-3/` | Módulo 1 - Clases 3 y 4 |
| `clase-03/` | `ejercicios/m4-2/` | Módulo 4 - Clase 2 (y la 1, sin archivos) |
| `clase-04/` | `ejercicios/m1-5-dodge-the-creeps/` | Práctica previa a Módulo 1 - Clase 5; no se corrige |

Cada clase convalidada tiene su `entregas/<clase>.json`, que dice de dónde viene y en qué carpeta está.
