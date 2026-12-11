---
type: opportunity
tags: [product, delivery, operations, architecture]
summary: Oportunidades priorizadas para promocionar cambios entre ramas de entorno con resultados verificables y controles de GitHub.
---

# Promoción entre ramas de entorno

El caso de uso original, según el mantenedor el 2026-12-11, era automatizar la promoción de cambios en organizaciones con una rama por entorno. El [README](../../../README.md) conserva dos casos concretos: sincronizar `development → staging → uat` y enviar una rama de release o los cambios de un PR a un entorno de validación. La oportunidad es hacer visible **qué revisión se promovió, adónde y con qué resultado**, especialmente cuando la promoción tiene varias etapas o la rama destino exige controles.

## Cuándo aporta valor

| Flujo | Papel de la acción | Control de GitHub |
| --- | --- | --- |
| Ramas de entorno persistentes | Promover una revisión concreta al siguiente destino y conservar el historial de integración. | Merge directo donde la política lo permita. PR de promoción donde se exijan revisiones, checks o cola de merge. |
| Validación de una release o un PR en una rama compartida | Elegir el SHA exacto y determinar qué promociones deben completarse antes de reutilizar la rama. | Controles de rama y concurrencia por destino. |
| La misma revisión o artefacto se despliega sucesivamente en varios entornos | Una arquitectura con un solo tronco puede prescindir de la sincronización de ramas. | GitHub Environments permite establecer aprobaciones, secretos y restricciones de despliegue. |

La protección de una rama gobierna qué cambios entran en ella. Las reglas de un Environment gobiernan el job de despliegue asociado. Ambos controles pueden coexistir. [Ramas protegidas de GitHub](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches) · [Gestión de entornos](https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/manage-environments)

## Prioridades propuestas

| Prioridad | Oportunidad y evidencia | Criterio de aceptación |
| --- | --- | --- |
| P1 | **Resultados consumibles por el workflow.** El manifiesto carece de outputs y el mensaje de éxito aparece tras la llamada de merge aunque GitHub distinga entre merge creado y revisión ya integrada. El [registro de resultados](merge-outcomes.md) reúne los reportes y la propuesta inicial. | Una prueba del entry point distingue merge creado, ya integrado, etiqueta omitida, comparación idéntica omitida y conflicto. Un fallo sigue fallando el step y el workflow puede leer su resultado, con SHA de merge cuando exista. |
| P1 | **Origen reproducible y disparadores acotados.** La cadena del README resuelve nombres de ramas mutables y usa un disparador amplio. En `pull_request`, el fallback `GITHUB_SHA` puede representar el merge de prueba. [Issue #11](https://github.com/devmasx/merge-branch/issues/11) · [Eventos de Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#pull_request) | Ejemplos con push a una rama origen concreta, referencia explícita para PRs y aprobación documentada cuando corresponda. En el encadenamiento, el siguiente salto usa la revisión resultante del salto anterior y se detiene si falla. La precedencia de los inputs existentes se conserva. |
| P1 | **Previsibilidad de permisos y despliegues posteriores.** Hay reportes de 403 con forks y de workflows de destino ausentes. Un push producido con `GITHUB_TOKEN` no inicia otro workflow de push. [Issue #19](https://github.com/devmasx/merge-branch/issues/19) · [Issue #42](https://github.com/devmasx/merge-branch/issues/42) · [Disparadores de GitHub](https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow#triggering-a-workflow-from-a-workflow) | Documentar permisos mínimos y comportamiento por evento, incluidos forks. Validar en un repositorio de prueba tanto el encadenamiento en el mismo workflow como el disparo posterior con una GitHub App de alcance limitado, si ese flujo se necesita. |
| P1 | **Pruebas del contrato REST y distribución.** Los [smokes actuales](../../../script/test.sh) prueban el arranque, una omisión y un input inválido antes de llamar a GitHub. La [ficha del repositorio](../Knowledge/Repositories/merge-branch.md) identifica correcciones que siguen fuera del tag documentado. | Ejercitar el contenedor contra respuestas REST controladas, incluyendo `201`, `204`, `403`, `404` y `409`. Validar el artefacto en un workflow consumidor con ref fija antes de publicar un tag y documentar cómo migrar. [API de merge](https://docs.github.com/en/rest/branches/branches#merge-a-branch) |
| P2 | **Concurrencia y reejecución.** La comparación y el merge son solicitudes distintas y la acción no coordina dos ejecuciones que escriben el mismo destino. El modo por defecto de concurrencia en Actions puede sustituir una ejecución pendiente. [Concurrencia en Actions](https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency) | Probar dos solicitudes a un destino y la repetición del mismo SHA. Documentar si el flujo admite quedarse con la revisión más reciente o debe conservar todas las promociones. Una repetición tras una respuesta incierta debe poder identificar que la revisión ya está integrada. |
| P2 | **PR de promoción para destinos protegidos.** La operación actual llama directamente a la API de merge de ramas. El [issue #26](https://github.com/devmasx/merge-branch/issues/26) registra la duda sobre protección de rama. | Probar primero un workflow de referencia que reutilice un único PR abierto por ruta de promoción y respete reviews, checks y merge queue. Medir su uso antes de ampliar la interfaz de la acción con un modo propio. |
| P3 | **Semántica de historial.** `disable_fastforwards` omite comparaciones idénticas. Las peticiones de evitar commits de merge y preservar autoría o mensaje tienen requisitos diferentes. [Issues #24](https://github.com/devmasx/merge-branch/issues/24) · [#32](https://github.com/devmasx/merge-branch/issues/32) | Aclarar el nombre histórico del input y sus resultados en el README. Antes de proponer otras estrategias, recopilar ejemplos de historial esperado y comprobar qué políticas de rama deben respetar. |

## Secuencia de validación

1. Acordar los resultados de la acción y probarlos en el contenedor. Revisar en paralelo los ejemplos de origen, permisos y disparadores.
2. Probar en un repositorio de prueba una promoción de dos saltos, un conflicto, dos solicitudes al mismo destino y una reejecución. Registrar por intento el SHA esperado, el SHA resultante y el estado del despliegue posterior.
3. Probar el PR de promoción en un destino protegido. Comparar el número de intervenciones manuales y la trazabilidad del SHA con el flujo directo donde ambos estén permitidos.

Queda por confirmar cuántos consumidores siguen usando ramas persistentes por entorno, cuáles requieren PR de promoción y cuáles necesitan ejecutar cada solicitud pendiente. El historial público acredita la existencia de estos casos y síntomas. Su frecuencia en organizaciones es una pregunta abierta.

## Fuentes

- Contexto original aportado por el mantenedor el 2026-12-11.
- [Repositorio inspeccionado en `f7d8b47`](https://github.com/devmasx/merge-branch/tree/f7d8b47a548a89e7b39208a541b329bf9ad5230a) · [manifiesto](../../../action.yml) · [entry point](../../../lib/index.rb).
- [Historial de GitHub](../History/Records/github-issues-and-pull-requests.md) · [guía de diagnóstico](../Processes/Runbooks/github-actions/merge-workflow.md).
