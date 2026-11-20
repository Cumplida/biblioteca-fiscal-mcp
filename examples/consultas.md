# Consultas listas para copiar

Con el conector agregado (`https://mcp.cumplida.com/mcp`), pegue cualquiera de estas preguntas en la conversación. La
columna de la derecha dice qué herramienta la responde.

## Ley vigente

| Pregunta | Herramienta |
| --- | --- |
| ¿Cuál es el plazo para concluir una visita domiciliaria según el CFF vigente hoy? | `normativa_vigente` → `leer_disposicion` |
| Léeme completo el artículo 69-B del CFF vigente al 30 de junio de 2026 y dame su cita formal. | `leer_disposicion` |
| ¿Qué decía el artículo 27 de la LISR en marzo de 2023? | `leer_disposicion` (`periodo: 2023-03`) |
| ¿Cuál es la tasa de recargos para 2027? | `normativa_vigente` (`periodo: 2027`) |
| Léeme la regla 2.7.1.21 de la Resolución Miscelánea Fiscal vigente. | `leer_disposicion` |

## Qué cambió

| Pregunta | Herramienta |
| --- | --- |
| ¿Qué cambió en el artículo 42 del CFF con la última reforma? | `que_cambio_en_la_norma` |
| ¿Qué publicó el DOF en la reforma fiscal 2027 y qué artículos cambió? | `que_publico_el_dof` |
| ¿Qué cambió en la Ley del ISR para 2027? | `que_publico_el_dof` (`ordenamiento: LISR`) |
| ¿Qué publicó el DOF el 13 de noviembre de 2026? | `que_publico_el_dof` (`fecha`) |

## Jurisprudencia

| Pregunta | Herramienta |
| --- | --- |
| ¿Qué jurisprudencia obligatoria dice que la orden de visita debe precisar su objeto? | `buscar_jurisprudencia` |
| ¿Qué precedentes interpretan el plazo para desvirtuar la presunción del artículo 69-B del CFF? | `precedentes_de_un_articulo` |
| Léeme la jurisprudencia 2a./J. 93/2019 (10a.) y dime a quién obliga. | `leer_precedente` |
| ¿Sigue vigente la 2a./J. 93/2019 (10a.)? | `vigencia_de_un_criterio` |
| ¿Hay criterios de PRODECON sobre la devolución del saldo a favor de IVA? | `buscar_jurisprudencia` (`fuentes: ["PRODECON"]`) |

## Verificar un borrador

| Pregunta | Herramienta |
| --- | --- |
| Verifica las citas de este escrito antes de entregarlo: «…» | `verificar_citas` |
| ¿La transcripción del artículo 46-A que puse entre comillas es literal? | `verificar_citas` |

Para que una transcripción se coteje literal, póngala entre comillas junto a la cita. Indique la fecha del hecho cuando
la pregunta se refiere a un ejercicio pasado.
