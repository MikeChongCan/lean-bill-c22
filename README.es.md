# El proyecto de ley C-22 en breve

[English](README.md) | **Español** | [Français](README.fr.md) | [繁體中文](README.zh-Hant.md) | [简体中文](README.zh.md)

Un resumen breve y con fuentes sobre el proyecto de ley C-22 de Canadá, la *Ley de Acceso Legal de 2026* (*Lawful Access Act, 2026*). Parte de dos publicaciones en X y las contrasta con los registros del Parlamento. También incluye un [modelo en Lean 4](#el-modelo-en-lean) del proyecto y de las pruebas constitucionales que aplicaría un tribunal.

**Situación al 16 de diciembre de 2026:** aprobado por ambas cámaras, [a la espera de la sanción real](https://www.parl.ca/legisinfo/en/bill/45-1/c-22). Todavía no es ley.

## Las dos publicaciones

> El polémico proyecto de ley C-22 ha pasado por el Senado y espera la sanción real.
>
> En 180 días, los proveedores deberán empezar a almacenar hasta 6 meses de metadatos de los usuarios. En una era de ciberataques impulsados por IA, esto pone una diana sobre los canadienses.
>
> Las empresas dijeron a los senadores que podrían irse.

[Build Canada, 15 de diciembre de 2026](https://x.com/buildcanada/status/2132897896316194874) (traducción)

> Es una enorme vergüenza para Canadá ser tan corto de miras

[Tobi Lütke, director ejecutivo de Shopify, 16 de diciembre de 2026 (UTC)](https://x.com/tobi/status/2133038061227503659), citando la publicación anterior (traducción)

## Qué hace el proyecto

**Parte 1: acceso de la policía y del Servicio Canadiense de Inteligencia de Seguridad (CSIS) a los datos**

- La policía puede exigir a un proveedor de telecomunicaciones que confirme si presta servicio a una persona, cuenta o identificador. Para ello necesita motivos razonables para sospechar que hay un delito, pero no necesita un juez.
- Un juez o un juez de paz puede ordenar a cualquier persona que preste servicios al público que entregue información de abonados, como nombre, dirección, correo electrónico, números de cuenta e identificadores de dispositivos. El criterio también es el de motivos razonables para sospechar.

**Parte 2: obligaciones de los proveedores de servicios electrónicos** (la *Ley de Apoyo al Acceso Autorizado a la Información*, *Supporting Authorized Access to Information Act*)

- El gabinete puede dictar reglamentos que exijan a los «proveedores principales» crear capacidades de acceso y conservar categorías de metadatos hasta por seis meses.
- El ministro de Seguridad Pública puede imponer los mismos deberes a cualquier proveedor de servicios electrónicos mediante una orden. Una orden dura dos años como máximo y requiere la aprobación del Comisionado de Inteligencia (*Intelligence Commissioner*).
- Un proveedor no debe divulgar una orden, su contenido ni la invitación del ministro a comentarla, salvo que lo permita la Ley, la orden, el ministro o la *Ley de Pruebas de Canadá* (*Canada Evidence Act*). Esta prohibición no tiene fecha de fin.
- La sanción administrativa máxima habitual es de 50 000 dólares canadienses para una persona física y de 250 000 para cualquier otra persona. Algunas infracciones, como divulgar una orden, pueden en cambio ser objeto de un proceso penal: las multas llegan a 100 000 y 500 000 dólares, por cada día.

**Límites en la Parte 2**

- Las reglas de conservación no pueden exigir datos que revelen el contenido de los mensajes, el historial de navegación web ni la actividad en redes sociales.
- Las reglas de conservación y de capacidades no permiten por sí mismas que la policía o el CSIS vean información personal. Para eso se necesita otra autorización legal. Los inspectores que verifican el cumplimiento pueden examinar los datos electrónicos de un proveedor (artículo 20).
- Un proveedor no tiene que descifrar datos que el usuario cifró, salvo que el proveedor haya suministrado el cifrado y tenga los medios para descifrarlos.
- Un proveedor no tiene que cumplir cuando ello introduzca una «vulnerabilidad sistémica». La definición excluye los riesgos que se refieren solo a personas que ya están bajo una orden judicial (*warrant*) u otra autorización similar.

## Comprobación de las afirmaciones

| Afirmación de Build Canada | Resultado | Qué dice el registro |
| --- | --- | --- |
| El proyecto pasó por el Senado y espera la sanción real | Correcto | El Senado aceptó la respuesta de la Cámara de los Comunes el 14 de diciembre. |
| «En 180 días, los proveedores deberán empezar a almacenar» metadatos | **No es lo que dice el texto** | El plazo de 180 días se aplica a la Parte 1 (artículo 40 del proyecto). La conservación de metadatos está en la Parte 2, que entra en vigor el día que elija el gabinete (artículo 47 del proyecto). Después hace falta un reglamento o una orden ministerial. La lista de proveedores principales sigue vacía en el texto aprobado por la Cámara. |
| Hasta 6 meses de metadatos | Correcto como máximo | Véase el artículo 5(2)(d) de la nueva Ley. |
| Ya no se puede ordenar a los proveedores que instalen herramientas de vigilancia | En su mayor parte correcto | Se eliminó la palabra «instalación» del artículo 5(2)(b). Sigue vigente la facultad sobre el «uso, funcionamiento y gestión» de los dispositivos, y también la de exigir capacidades técnicas. |
| El informe anual al Parlamento fue eliminado | Correcto, pero limitado | El informe eliminado cubría las órdenes de información de abonados y las incautaciones urgentes sin orden. Sigue vigente un informe público anual distinto sobre las órdenes ministeriales (artículo 49). |
| Las empresas dijeron que podrían irse | Respaldado en el caso de Signal | [Michael Geist](https://www.michaelgeist.ca/2026/12/i-obviously-believe-it-can-senate-passes-bill-c-22-after-rejecting-an-encryption-safeguard-as-both-unnecessary-and-harmful-to-lawful-access/) informa de que Signal dijo a ambos comités que se iría antes que comprometer su servicio. No verificamos por separado a las demás empresas. |

## Qué pasó con los cambios del Senado

| Cambio | Resultado |
| --- | --- |
| Eliminar la facultad de exigir la *instalación* de dispositivos | Mantenido |
| Comité asesor, al que el ministro debe consultar sobre una orden si el proveedor lo pide | Mantenido |
| La «vulnerabilidad sistémica» abarca también que los datos sean *alterados*, y ya no remite a normas técnicas internacionales | Mantenido |
| Los formularios de las órdenes de información de abonados deben especificar la información que se busca, como el proyecto ya exigía | Mantenido |
| El ministro debe ponderar el interés público en divulgar una orden | Mantenido |
| Establecer que eludir o debilitar protecciones electrónicas crea una vulnerabilidad sistémica, si crea un riesgo creíble | Rechazado |
| *Cada obligación* debe ser necesaria y proporcionada | Sustituido. Una orden ministerial *en su conjunto* debe cumplir el criterio. Los reglamentos no tienen una prueba explícita así. |
| Informe anual sobre las órdenes de información de abonados y las incautaciones urgentes | Rechazado |

## ¿Es legal? ¿Se puede impugnar?

**¿Es constitucional?** Ningún tribunal ha decidido. Una ley se considera válida hasta que un tribunal diga lo contrario. La mayor cuestión abierta es si obligar a una *empresa* a almacenar datos es un registro o una incautación realizados por el *Estado*. No encontramos ninguna decisión de un tribunal de apelación canadiense sobre ese punto.

**¿Se puede demandar al gobierno federal por esto?** Sí, después de la sanción real. El artículo 52(1) de la *Ley Constitucional de 1982* (*Constitution Act, 1982*) dice que una ley incompatible con la Constitución no tiene fuerza ni efecto, en la medida de esa incompatibilidad. Una impugnación de partes concretas tiene posibilidades reales. Es mucho menos probable que se anule toda la ley.

### Qué partes están más expuestas

| Medida | Principal argumento en contra | Principal argumento a favor | Nuestra valoración del riesgo |
| --- | --- | --- | --- |
| Conservación de metadatos | Artículo 8 de la *Carta Canadiense de Derechos y Libertades* (registros o incautaciones irrazonables): puede almacenar datos de personas de las que no se sospecha nada, sin juez. En *Bykovets* (2024), la Corte Suprema protegió incluso una dirección IP. | Una empresa almacena los datos, no el Estado. La policía sigue necesitando otra facultad legal para obtenerlos. | La más alta, si las reglas son amplias |
| Secreto de las órdenes | Artículo 2(b) (libertad de expresión): la prohibición no tiene fecha de fin y cubre incluso la invitación a comentar. La [Declaración sobre la Carta](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html) del gobierno dice que este derecho entra en juego. | Artículo 1 (límites razonables): protege los métodos policiales, y el ministro debe ponderar el interés público en la divulgación. | Medio |
| Solicitudes de confirmación de la policía y del CSIS | Artículo 8: ningún juez las aprueba antes. La versión del CSIS no tiene un criterio expreso de sospecha. | Dan un dato básico, y el proveedor puede pedir a un juez que las anule. | Medio |
| Incautación urgente de información de abonados | Artículo 8: no hay orden de un juez, y el artículo no exige aviso después. | Los tribunales aceptan desde hace tiempo los registros urgentes, y deben existir las condiciones para una orden. | Medio |
| Orden de información de abonados | Artículo 8: la sospecha es un criterio más bajo que el habitual de «motivos razonables para creer». | La aprueba un juez, y los tribunales han aceptado el criterio de sospecha para algunos registros. | Menor |
| Parte 2 en su conjunto | Distribución de competencias: regula empresas locales, algo que suele ser provincial. | El derecho penal y las telecomunicaciones son federales. | Menor |

Esta clasificación es una opinión, no un resultado de Lean. La Declaración sobre la Carta del gobierno, de abril de 2026, no menciona los metadatos ni la conservación en absoluto.

### Quién puede demandar, dónde y cuándo

- **Ahora:** nadie puede pedir a un tribunal que anule el proyecto, porque todavía no es ley. El gabinete federal puede pedir una opinión a la Corte Suprema, y el gabinete de una provincia puede pedirla a su propio tribunal de apelación.
- **Después de la sanción real:** una persona o empresa cuyos propios derechos resulten afectados puede demandar al Fiscal General de Canadá, normalmente ante un tribunal superior provincial. Un grupo de interés público también puede demandar si el tribunal le reconoce legitimación. Una empresa no puede basarse sin más en los derechos de privacidad de sus clientes.
- **El principal obstáculo es el momento.** La conservación todavía no tiene reglamento ni orden, así que el gobierno puede alegar que el caso es prematuro. El caso se fortalece cuando existe un reglamento o una orden.
- **Después de un reglamento o una orden:** el Tribunal Federal puede revisarlo. Puede anular un reglamento o una orden defectuosos mientras la ley sigue en vigor. El plazo normal para pedir la revisión de una decisión es de 30 días, y un proveedor además debe dar al ministro un aviso por escrito, con copia de la solicitud, al menos 15 días antes de presentarla (artículo 17 de la nueva Ley).
- **En un caso penal:** una persona acusada puede impugnar la facultad que produjo la prueba. Para que se excluya la prueba, debe demostrar una violación de sus propios derechos.
- **La respuesta del Parlamento:** el proyecto no usa la cláusula derogatoria (*notwithstanding clause*, artículo 33). El Parlamento podría usarla más adelante para mantener la ley en vigor a pesar de los artículos 2 u 8, por períodos de cinco años.

No encontramos ninguna demanda al 16 de diciembre de 2026. OpenMedia dijo a [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/) que «buscará apoyar una impugnación judicial» (traducción).

## El modelo en Lean

[Lean](https://lean-lang.org) comprueba que cada conclusión se sigue de sus supuestos. No puede comprobar que los supuestos sean ciertos, y no puede predecir lo que hará un juez. Por eso el modelo mantiene separadas estas cosas: el texto del proyecto, las pruebas jurídicas, unas pocas premisas declaradas y las conclusiones que solo un tribunal puede dar.

| Archivo | Contenido |
| --- | --- |
| [`C22/Bill.lean`](C22/Bill.lean) | Fechas de entrada en vigor, reglas de conservación, órdenes, exenciones y salvaguardas, por artículo del proyecto |
| [`C22/Constitution.lean`](C22/Constitution.lean) | Artículos 1, 2(b) y 8 de la *Carta*, competencias federales, artículo 52(1), quién debe probar qué |
| [`C22/Challenge.lean`](C22/Challenge.lean) | Quién puede demandar, por qué vía y cuándo |
| [`C22/Analysis.lean`](C22/Analysis.lean) | Los teoremas |
| [`C22/Audit.lean`](C22/Audit.lean) | Hace fallar la compilación si un teorema de abajo usa `sorry` o un axioma propio |

| Teorema | Significado |
| --- | --- |
| `post_claim_does_not_follow` | «En 180 días, los proveedores deberán empezar a almacenar» no se deduce del proyecto. |
| `retention_by_day_180_is_possible` | Aun así podría ocurrir para entonces, si el gabinete actúa a tiempo. |
| `expired_order_requires_nothing` | Después de su último día, una orden ya no exige almacenar datos. Su secreto puede continuar. |
| `government_must_justify_iff` | Cuatro de las siete medidas modeladas no tienen juez previo. Si un tribunal concluye que una de ellas es un registro, el gobierno debe demostrar que es razonable. |
| `retention_turns_on_section_eight` | Si la conservación está dentro del poder federal y no limita la expresión, el resultado depende exactamente de los artículos 8 y 1. |
| `secrecy_turns_on_section_one` | Con las premisas del modelo, si el secreto está dentro del poder federal, el resultado depende exactamente del artículo 1. |
| `premises_do_not_decide` | Las premisas del modelo son compatibles con ambos resultados: todas las medidas se mantienen, o solo cae la conservación. Esto es un hecho sobre el modelo, no una prueba de que la ley sea poco clara. |
| `no_declaration_before_assent` | Ninguna pretensión de anular el proyecto antes de la sanción real. |
| `part_one_not_in_federal_court_review` | La revisión del Tribunal Federal conforme a la Parte 2 no alcanza las facultades de la policía y del CSIS de la Parte 1. |
| `one_path_to_win` | Un conjunto de conclusiones que basta para derrotar la conservación. Hay otros. |

Para comprobarlo, instale [elan](https://github.com/leanprover/elan) y ejecute `lake build`.

El modelo cubre las impugnaciones de la ley misma, no de un registro, reglamento u orden concretos. Deja fuera los artículos 7 y 11 de la *Carta*, las solicitudes extranjeras, las inspecciones, la divulgación voluntaria y la elección de la medida de reparación. Dos revisores de IA (GPT y Gemini) probaron la primera versión con contraejemplos de Lean, y el modelo se reescribió para corregir lo que encontraron. Ningún abogado lo ha revisado.

## Las dos posturas

**Quienes apoyan el proyecto** dicen que las investigaciones se paralizan cuando los proveedores no pueden responder a una orden judicial o cuando los datos ya no existen. También dicen que la Parte 2 no da por sí sola ningún acceso nuevo.

**Los críticos** dicen que los metadatos almacenados son un blanco para los atacantes, que las órdenes secretas dañan la confianza y que los costos empujan a las empresas fuera de Canadá. El comité del Senado apoyó la modernización del acceso legal, pero también dejó constancia de «preocupaciones significativas» (traducción) sobre la privacidad, la ciberseguridad y la competitividad.

## Cronología (2026)

| Fecha | Hecho |
| --- | --- |
| 12 de marzo | Presentado en la Cámara de los Comunes |
| 18 de junio | Aprobado por la Cámara, con enmiendas |
| 26 de noviembre | El comité del Senado informa el proyecto con enmiendas |
| 3 de diciembre | Aprobado por el Senado, 58 a 6, con 3 abstenciones |
| 9 de diciembre | La Cámara acepta ocho puntos, modifica uno y rechaza los demás |
| 14 de diciembre | El Senado no insiste en sus enmiendas |
| Siguiente | Sanción real. La Parte 1 entra en vigor 180 días después, excepto el artículo 39 del proyecto. La Parte 2 entra en vigor por orden del gabinete. |

## Fuentes

- [LEGISinfo: proyecto de ley C-22](https://www.parl.ca/legisinfo/en/bill/45-1/c-22)
- [Texto del proyecto aprobado por la Cámara, 18 de junio](https://www.parl.ca/DocumentViewer/en/45-1/bill/C-22/third-reading). Este texto no incluye los cambios posteriores del Senado.
- [Informe del comité del Senado con el texto de las enmiendas, 26 de noviembre](https://sencanada.ca/en/content/sen/chamber/451/journals/107jr_2026-11-26-e)
- [Diario del Senado, 14 de diciembre](https://sencanada.ca/en/content/sen/chamber/451/journals/114jr_2026-12-14-e), con la respuesta de la Cámara
- [Debates del Senado, 14 de diciembre](https://sencanada.ca/en/content/sen/chamber/451/debates/114db_2026-12-14-e)
- [Ceiba Law: qué significa el proyecto para las empresas de tecnología](https://ceiba.law/insights/bill-c-22-senate-committee-amendments-tech-industry)
- [Charterpedia: artículo 8](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art8.html), [artículo 1](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art1.html), [artículo 33](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art33.html) y [artículo 52(1)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art521.html), Justice Canada
- [*R. v. Bykovets*, 2024 SCC 6, resumen del caso](https://www.scc-csc.ca/judgments-jugements/cb/2024/40269/)
- [*Council of Canadians with Disabilities*, 2022 SCC 27](https://www.canlii.org/en/ca/scc/doc/2022/2022scc27/2022scc27.html), sobre la legitimación de interés público
- [*Reference re Same-Sex Marriage*, 2004 SCC 79](https://www.canlii.org/en/ca/scc/doc/2004/2004scc79/2004scc79.html), sobre un proyecto de ley
- [Charterpedia: artículo 2(b)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art2b.html) y [artículo 24(1)](https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art241.html), Justice Canada
- [*Ley de Tribunales Federales* (*Federal Courts Act*), artículo 18.1](https://laws-lois.justice.gc.ca/eng/acts/F-7/section-18.1.html)

Las fuentes están en inglés. Esta traducción fue hecha con IA y no ha sido revisada por un abogado ni por un traductor profesional.

## Imágenes de la publicación

Las imágenes son © Build Canada y se conservan aquí como referencia. Están almacenadas con Git LFS, así que ejecute `git lfs install` antes de clonar.

<p>
<img src="assets/build-canada/1.jpg" width="24%" alt="Build Canada: el proyecto de ley C-22 ha pasado por el Senado y ahora espera la sanción real">
<img src="assets/build-canada/2.jpg" width="24%" alt="Build Canada: qué hace el proyecto de ley C-22">
<img src="assets/build-canada/3.jpg" width="24%" alt="Build Canada: cambios del Senado que se mantuvieron y que se eliminaron">
<img src="assets/build-canada/4.jpg" width="24%" alt="Build Canada: citas de Windscribe, Signal y Meta">
</p>

Esto es un resumen y un modelo simplificado, no asesoría jurídica. Hable con un abogado constitucionalista antes de actuar con base en él.
