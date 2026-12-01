# Curso de Godot y Blender · NONA Studio Academy

Repositorio de entregas del curso «Videojuegos desde cero». Las clases se nombran como en la plataforma: `m1-5` es «Módulo 1 - Clase 5».

## Estructura

| Carpeta | Qué guarda |
| --- | --- |
| `ejercicios/<clase>/` | El proyecto o los archivos de cada clase. Si tiene `tests/`, la revisión automática lo corrige en cada push |
| `entregas/<clase>.json` | El archivo que descarga la plataforma al entregar |
| `.github/workflows/revisar.yml` | La revisión automática con Godot 4.7.2 |

Los resultados de la revisión automática y las devoluciones viven en la rama `revision`, que escribe solo la plataforma. Así ningún bot hace commits en `master` y el push nunca choca.

## Formato anterior

El curso se rehízo desde cero el 1/12/2026 y todas las clases se cursan de nuevo. Lo hecho en el formato anterior quedó en `archivo/formato-anterior/` (`clase-01` a `clase-04` y sus entregas), sin corrección.
