---
type: reference
tags: [documentation]
summary: Tipos de memoria, rutas y etiquetas de la wiki.
---

# Clasificación de la wiki

Cada nota tiene un `type`, de una a seis etiquetas temáticas y un `summary` de una frase. La carpeta organiza la navegación y el tipo indica qué contiene la nota.

| Conocimiento | Tipo | Carpeta | Qué guarda |
| --- | --- | --- | --- |
| Vigente | reference | `Knowledge/Architecture/`, `Knowledge/Repositories/` | Aplicaciones, dominios, ejecución de los sistemas y repositorios. Enlaza la documentación canónica del servicio. |
| Vigente | product | `Knowledge/Products/` | Producto y catálogo |
| Episódico | meeting | `History/Meetings/` | Conversación y acuerdos de una reunión fechada |
| Episódico | record | `History/Records/` | Fuentes históricas y afirmaciones por confirmar |
| Episódico | sprint | `History/Sprints/` | Entregas y cambios de una iteración |
| Episódico | incident | `History/incidents/` | Impacto, cronología y recuperación |
| Episódico | security-patch | `History/security-patches/` | Aplicación y validación de un parche |
| Procedimental | runbook | `Processes/Runbooks/<área>/` | Pasos, verificaciones y recuperación de una operación técnica |
| Procedimental | process | `Processes/` | Actividades recurrentes, responsables y cómo comprobar el resultado |
| Oportunidad | opportunity | `Opportunities/` | Necesidad o fricción observada, evidencia e impacto |
| Decisión | decision | `Decisions/` | Alternativas, resolución y consecuencias cuando afectan a varios equipos |

Las propuestas transversales empiezan como notas `type: decision` con `status: proposed`. Actualiza el estado a `accepted`, `rejected` o `superseded` cuando corresponda y conserva la ruta de la nota. Registra la implementación por separado cuando se pueda verificar. Los ADRs de un solo servicio pueden conservarse junto a su código, con un enlace desde su ficha en la wiki.

Empieza por las etiquetas `documentation`, `architecture`, `operations`, `product`, `security` y `delivery`. Si surge un tema recurrente que no encaja, añade aquí la etiqueta con su definición.
