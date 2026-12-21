# El proyecto de ley C-22 en breve

[TL;DR](README-TLDR.md) | [English](README.md) | **Español** | [Français](README.fr.md) | [한국어](README.ko.md) | [繁體中文](README.zh-Hant.md) | [简体中文](README.zh.md)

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
- El CSIS también puede pedir una respuesta de sí o no. El artículo 20.22 no tiene un criterio de sospecha aparte.
  Opera dentro del mandato del CSIS según el [artículo 12](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-12.html)
  y el [artículo 16](https://laws-lois.justice.gc.ca/eng/acts/C-23/section-16.html).
  El artículo 12 limita la recopilación a lo estrictamente necesario para investigar amenazas sospechadas
  con motivos razonables. El artículo 16 trata de la asistencia para reunir inteligencia extranjera.
- Un juez o un juez de paz puede ordenar a cualquier persona que preste servicios al público que entregue información de abonados, como nombre, dirección, correo electrónico, números de cuenta e identificadores de dispositivos. El criterio también es el de motivos razonables para sospechar.

**Parte 2: obligaciones de los proveedores de servicios electrónicos** (la *Ley de Apoyo al Acceso Autorizado a la Información*, *Supporting Authorized Access to Information Act*)

- El gabinete puede dictar reglamentos que exijan a los «proveedores principales» crear capacidades de acceso y conservar categorías de metadatos hasta por seis meses.
- El ministro de Seguridad Pública puede imponer los mismos deberes a cualquier proveedor de servicios electrónicos mediante una orden. Una orden dura dos años como máximo y requiere la aprobación del Comisionado de Inteligencia (*Intelligence Commissioner*).
- Un proveedor no debe divulgar una orden, su contenido ni la invitación del ministro a comentarla, salvo que lo permita la Ley, la orden, el ministro o la *Ley de Pruebas de Canadá* (*Canada Evidence Act*). Esta prohibición no tiene fecha de fin.
  Si se solicita, el ministro debe permitir la divulgación a un regulador si la información es pertinente para su trabajo. El ministro puede fijar condiciones (artículo 15(2)).
- La sanción administrativa máxima habitual es de 50 000 dólares canadienses para una persona física y de 250 000 para cualquier
  otra persona. Cada día cuenta como una infracción distinta según el artículo 29(3). El incumplimiento de un acuerdo de
  cumplimiento puede duplicar la sanción. Algunas infracciones, como divulgar una orden, pueden en cambio
  dar lugar a un proceso penal. Las multas pueden llegar a 100 000 y 500 000 dólares, respectivamente, por cada día.

**Límites en la Parte 2**

- Los reglamentos no pueden exigir datos que revelen el contenido de los mensajes, el historial de navegación web ni la actividad en redes sociales. Suponemos que esas exclusiones también se aplican a las órdenes. Suponemos que solo el gabinete debe determinar que cada categoría y todas sus partes son esenciales. Ambas lecturas son discutibles.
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
| El ministro puede consultar al comité antes de recomendar reglamentos (4(b)(vii)) | Mantenido |
| El secreto abarca también la información sobre las consultas al comité (4(e)(i)) | Mantenido |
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
| Conservación de metadatos | Artículo 8 de la *Carta Canadiense de Derechos y Libertades* (registros o incautaciones irrazonables): puede almacenar datos de personas de las que no se sospecha nada, sin juez. En *Bykovets* (2024), la Corte consideró que una solicitud de la policía de una dirección IP era un registro. Quienes impugnan argumentan que la ley hace que el proveedor actúe por el Estado. Si el almacenamiento forzoso cuenta como registro o incautación es discutido. | Una empresa almacena los datos, no el Estado. La policía sigue necesitando otra facultad legal para obtenerlos. | La más alta, si las reglas son amplias |
| Secreto de las órdenes | Artículo 2(b) (libertad de expresión): la prohibición no tiene fecha de fin y cubre incluso la invitación a comentar. La [Declaración sobre la Carta](https://www.justice.gc.ca/eng/csj-sjc/pl/charter-charte/c22_2.html) del gobierno dice que este derecho entra en juego. | Artículo 1 (límites razonables): protege los métodos policiales, y el ministro debe ponderar el interés público en la divulgación. | Medio |
| Solicitudes de confirmación de la policía y del CSIS | Artículo 8: ningún juez las aprueba antes. El artículo 20.22 de la ley del CSIS no añade un criterio de sospecha propio a los límites de los artículos 12 y 16. | Dan un dato básico, y el proveedor puede pedir a un juez que las anule. | Medio |
| Incautación urgente de información de abonados | Artículo 8: no hay orden de un juez, y el artículo no exige aviso después. | Los tribunales aceptan desde hace tiempo los registros urgentes, y deben existir las condiciones para una orden. | Medio |
| Orden de información de abonados | Artículo 8: la sospecha es un criterio más bajo que el habitual de «motivos razonables para creer». | La aprueba un juez, y los tribunales han aceptado el criterio de sospecha para algunos registros. | Menor |
| Parte 2 en su conjunto | Distribución de competencias: regula empresas locales, algo que suele ser provincial. | El derecho penal y las telecomunicaciones son federales. | Menor |

Esta clasificación es una opinión, no un resultado de Lean. La Declaración sobre la Carta del gobierno, de abril de 2026, no menciona los metadatos ni la conservación en absoluto.

### Quién puede demandar, dónde y cuándo

- **Ahora:** nadie puede pedir a un tribunal que anule el proyecto, porque todavía no es ley. El gabinete federal puede pedir una opinión a la Corte Suprema, y el gabinete de una provincia puede pedirla a su propio tribunal de apelación.
- **Después de la sanción real:** una persona o empresa cuyos propios derechos resulten afectados puede demandar al Fiscal General de Canadá, normalmente ante un tribunal superior provincial. Un grupo de interés público también puede demandar si el tribunal le reconoce legitimación. Una empresa no es titular de los derechos de privacidad de sus clientes. En *Rogers* ([2016 ONSC 70, resumen](https://www.blg.com/en/insights/2016/01/production-order-challenge-results-in-recognition-of-duty-to-assert-consumer-privacy-rights)), un juez de primera instancia de Ontario permitió que Rogers y Telus alegaran esos derechos frente a órdenes de entrega de registros.
- **El principal obstáculo es el momento.** La conservación todavía no tiene reglamento ni orden, así que el gobierno puede alegar que el caso es prematuro. El caso se fortalece cuando existe un reglamento o una orden.
- **Después de una solicitud de confirmación:** un proveedor puede presentar una solicitud por escrito dentro de cinco días hábiles
  desde que la recibe. Si la solicitud es de la policía, debe avisar al agente antes de que venza el plazo de la respuesta y
  acudir a un juez del distrito donde la recibió. Si es del CSIS, debe acudir al Tribunal Federal
  antes de que venza el plazo de la respuesta. Primero debe avisar a un empleado del CSIS y al juez, usando el formulario 0.2
  para el juez.
- **Después de un reglamento o una orden:** el Tribunal Federal puede revisarlo. Puede anular un reglamento o una orden defectuosos mientras la ley sigue en vigor. Para una orden o una decisión, el plazo habitual es de 30 días desde su comunicación, con posibilidad de prórroga. El artículo 17 también exige que un proveedor dé al ministro un aviso por escrito, con copia del aviso de solicitud, al menos 15 días completos antes de presentarla.
  Según el [artículo 27 de la Ley de Interpretación (*Interpretation Act*)](https://laws-lois.justice.gc.ca/PDF/I-21.pdf),
  ni el día del aviso ni el día de la presentación cuentan para esos 15 días. Si la decisión llega
  el día 0 y la presentación vence el día 30, el aviso vence el día 14. Si esas reglas cubren un
  reglamento es una cuestión aparte.
- **En un caso penal:** una persona acusada puede impugnar una facultad de la Parte 1 que produjo prueba
  en su contra o una regla de la Parte 2 que se le acusa de infringir. También puede impugnar una regla de la Parte 2
  relacionada con la forma en que se obtuvo la prueba. Para excluir la prueba se requiere una violación de sus propios derechos.
  En [*Big M*](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/43/1/document.do), la Corte dijo que cualquier persona acusada puede impugnar la ley en que se basa la acusación.
  Un proveedor puede impugnar una solicitud de confirmación de la policía si se le acusa de desobedecerla sin excusa legal. La multa máxima es de 5000 dólares (artículo 487.0197 del Código Penal de Canadá, *Criminal Code*).
- **La respuesta del Parlamento:** el proyecto no usa la cláusula derogatoria (*notwithstanding clause*, artículo 33). El Parlamento podría usarla más adelante para mantener la ley en vigor a pesar de los artículos 2 u 8, por períodos de cinco años.
  En [*English Montreal School Board*](https://www.scc-csc.ca/judgments-jugements/cb/2026/41231/), cuatro de siete jueces dijeron que un tribunal aún puede declarar una violación de la Carta sin dejar sin efecto la ley. La Corte no hizo esa declaración allí.

No encontramos ninguna demanda al 16 de diciembre de 2026. OpenMedia dijo a [BetaKit](https://betakit.com/civil-liberties-advocates-say-canada-is-making-generational-mistake-as-bill-c-22-moves-to-become-law/) que «buscará apoyar una impugnación judicial» (traducción).

## El modelo en Lean

[Lean](https://lean-lang.org) comprueba si una conclusión se sigue de un conjunto de supuestos.
No puede comprobar que los supuestos sean ciertos, y no puede predecir lo que hará un juez.
Por ejemplo, el proyecto da al gabinete a elegir la fecha de inicio de la Parte 2. Lean comprueba dos
ejemplos. En uno, ningún proveedor tiene que almacenar datos el día 180. En el otro, un proveedor sí tiene que hacerlo.

### Cómo leer los resultados

**¿Qué se prueba?** El inicio a los 180 días de la Parte 1 no nos dice cuándo empieza el almacenamiento.
Lean también comprueba qué pasa si un tribunal acepta el argumento de cualquiera de las partes sobre la privacidad.

**¿Qué se supone?** Imagine que un proveedor debe conservar direcciones IP durante seis meses. Los datos
siguen en la empresa. La regla no da a la policía ninguna facultad para leerlos. Suponga que el fin es
la investigación, que los usuarios pierden el control y que la regla alcanza a muchas personas de las que no se sospecha nada.
Suponga que el proveedor, de otro modo, borraría los datos antes.
Suponga también que el gobierno no logra justificar el límite.

**¿Qué debe decidir un tribunal?** El artículo 8 protege a las personas contra los registros
y las incautaciones irrazonables. ¿Almacenar datos cuenta como una intromisión del Estado en la privacidad? Las siguientes
decisiones explican por qué importa la respuesta.

- [Spencer] trató como un registro una solicitud de la policía que vinculaba a una persona con actividad anónima en línea.
- [Bykovets] llegó a ese resultado para una solicitud de la policía de una dirección IP.
- [Reeves] sostuvo que llevarse un computador quitaba el control de sus datos incluso antes de que la policía los leyera.

Los tres ejemplos suponen que los usuarios pueden esperar razonablemente privacidad en los datos almacenados.
En los dos ejemplos ganadores, el tribunal acepta el argumento de *Reeves* sobre la pérdida de control.
También concluye que la regla alcanza a demasiadas personas para ser razonable.
En el ejemplo perdedor, el tribunal no ve ninguna intromisión del Estado cuando solo el proveedor almacena los datos.
La policía sigue necesitando una autorización aparte para obtenerlos.

Hay dos argumentos más a favor de los usuarios. *Broyles* y *Buhay* preguntan si un particular
habría actuado igual sin la participación del Estado. *Eldridge* explica cuándo se aplica la
Carta a un organismo privado que ejecuta un programa del gobierno.
[ABlawg](https://ablawg.ca/2026/10/19/decrypting-bill-c-22-part-2-keeping-tabs-c-22-and-the-year-now-half-year-of-metadata-retention/)
argumenta que el almacenamiento forzoso hace que los proveedores actúen por el Estado. Eso es un comentario.
*Dyment* trató de una toma sin consentimiento. *McKinlay* trató la entrega obligatoria
de registros como una incautación. Aplicar cualquiera de los dos argumentos solo al almacenamiento es discutido.

*Collins* pregunta si un registro estaba autorizado, si la ley era razonable y si
el registro se llevó a cabo de manera razonable. Aquí suponemos una ejecución correcta y ponemos a prueba la ley.
*Goodwin* explica cómo un tribunal sopesa el fin, la fiabilidad y las salvaguardas de un registro.
*Chehil* trata de las falsas alarmas de un método de registro. Una regla puede alcanzar a muchas personas aunque no cometa ningún error.
*Tse* concluyó que una ley de interceptación de emergencia carecía de rendición de cuentas, incluido el aviso posterior.
Aplicar ese razonamiento a las incautaciones urgentes o a las órdenes secretas es un supuesto adicional.
En *Wakeling*, tres jueces no vieron necesidad de un aviso aparte sobre el intercambio cuando las personas ya habían recibido aviso de la interceptación. El gobierno podría argumentar que aquí también bastan otras salvaguardas.

El artículo 1 permite al gobierno defender un límite a un derecho. *Oakes* exige un objetivo importante
y una manera proporcionada de alcanzarlo. Un tribunal sopesa la prueba. Cuando ninguna de las partes
prueba un punto, pierde ese punto la parte que debía probarlo.

| Teorema | Qué comprueba Lean |
| --- | --- |
| `post_claim_does_not_follow` | Iniciar la Parte 1 el día 180 no obliga a que el almacenamiento empiece entonces. |
| `retention_by_day_180_is_possible` | El gabinete puede exigir el almacenamiento para el día 180. |
| `expired_order_requires_nothing` | Una orden vencida deja de exigir almacenamiento. |
| `government_must_justify_iff` | En cinco de siete facultades, el gobierno debe justificar cualquier registro. |
| `subscriber_burden` | Quien impugna debe demostrar que una ley de registro aprobada por un juez es irrazonable. |
| `subscriber_defect` | Un registro aprobado por un juez viola el artículo 8 si el tribunal concluye que hay demasiadas falsas alarmas. |
| `confirmation_open` | El modelo no decide si una solicitud de la policía de una respuesta de sí o no es un registro. |
| `capability_open` | El modelo no decide si exigir herramientas de acceso viola el artículo 8. |
| `premises_do_not_decide` | Con los mismos hechos de almacenamiento, quien impugna puede ganar contra la ley, ganar solo contra el reglamento o perder ambas impugnaciones. |
| `retention_win_requires_duty` | El modelo exige un deber vinculante para que gane quien impugna el almacenamiento real. |

Cinco medidas carecen de aprobación individual. Son las solicitudes de la policía y del CSIS,
la incautación urgente, el almacenamiento y las herramientas de acceso. Quien impugna debe primero establecer que hay un registro.

### Otros derechos y remedios

El artículo 2(b) protege la expresión. Un proveedor aún puede enfrentar límites si el permiso para hablar
viene con condiciones. El artículo 7 protege la vida, la libertad y la seguridad de la persona. El modelo
pregunta si una ley daña alguno de ellos sin una razón relacionada, si va demasiado lejos en a quién cubre o si
causa un daño groseramente desproporcionado a su objetivo. El artículo 11 da a las personas acusadas de
un delito protecciones como un juicio justo. Un tribunal decide si un proceso administrativo
es penal en esencia o tiene una consecuencia verdaderamente punitiva.

El artículo 24(1) permite a un tribunal dar a una persona una reparación justa por la violación de sus derechos.
El artículo 24(2) exige excluir la prueba vinculada a una violación si admitirla
desprestigiaría el sistema de justicia. *Grant* pregunta qué tan grave fue la conducta, cómo afectó
a la persona acusada y cuánto importa para la sociedad decidir el caso en cuanto al fondo.

El artículo 33 permite al Parlamento anular temporalmente el artículo 2 o los artículos 7 a 15. No puede
dar al Parlamento una facultad que pertenece a una provincia. Una regla sobre un asunto provincial
puede mantenerse si está lo bastante vinculada a una ley federal válida.

| Teorema | Qué comprueba Lean |
| --- | --- |
| `conditional_permission_can_limit` | El permiso para hablar puede dejar una publicación prohibida. |
| `different_proceedings` | El artículo 11 cubre el proceso penal, pero puede dejar fuera una sanción civil. |
| `part_two_exclusion_possible` | Una persona usuaria acusada puede lograr que se excluya la prueba si está estrechamente vinculada a una violación de sus derechos y admitirla desprestigiaría la justicia. |
| `ancillary_validity` | Una ley federal puede cubrir un asunto provincial estrechamente vinculado. |
| `federalism_survives` | Una anulación no puede suplir la falta de competencia federal. |
| `notice_window` | Con los dos plazos habituales, un proveedor debe dar aviso a más tardar el día 14. |
| `unbalanced_disclosure` | En revisión, una decisión de divulgación falla si el ministro omitió la ponderación de intereses exigida. |
| `regulation_alone_falls` | En un ejemplo, una regla de siete meses excede la Ley mientras la facultad de exigir seis meses sigue en pie. |
| `charter_regulation_falls` | En un ejemplo, una regla de seis meses encaja en la Ley pero viola la Carta. La Ley sigue en pie. |
| `tailored_first` | El modelo descarta anular toda la ley si el tribunal concluye que una reparación más estrecha basta. |

### Alcance y fuentes

El modelo pone a prueba la ley que permite almacenar una categoría permitida. Pone a prueba el reglamento
real por separado con los mismos hechos. El modelo permite la revisión de un reglamento o una orden una vez
dictados, incluso antes de que se apliquen, si la controversia está madura. Una decisión de divulgación posterior tiene
su propia revisión. Cada caso pone a prueba un solo objetivo. Dejamos fuera el secreto sobre las exenciones de los artículos 14(a) y (e).
Los tribunales deciden por sí mismos las cuestiones constitucionales. Suponemos una revisión ordinaria de razonabilidad en las demás cuestiones y un error lo bastante grave para justificar una reparación.
El tribunal decide si la propia Ley exige el límite o si lo eligió un funcionario. Contamos los días corridos sin ajustes por feriados y usamos un
tope de 731 días para dos años. Dejamos fuera las inspecciones, las solicitudes extranjeras, el acceso del público a los procesos
judiciales y una prueba completa de la presunción de inocencia del artículo 11(d).

[Bill.lean](C22/Bill.lean) registra el texto. [Analysis.lean](C22/Analysis.lean) da
los ejemplos. [Authorities.lean](C22/Authorities.lean) enumera los casos y las verificaciones de fuentes.
Usamos el resumen del caso de la Corte para la votación en *English Montreal School Board*.
Comprobamos los pasajes pertinentes en las sentencias, salvo la prueba de *Wigglesworth*.
Ese caso explica cuándo una sanción cuenta como castigo para el artículo 11. Comprobamos esa
prueba mediante [Charterpedia][s11].
Otros resúmenes útiles son el [resumen del caso de interceptación] y el [resumen de la Corte] sobre
cómo una provincia puede pedir una opinión a su tribunal de apelación.

Para ejecutar las pruebas y la [auditoría](C22/Audit.lean), instale
[elan](https://github.com/leanprover/elan) y ejecute `lake build`. Luego ejecute `lake env leanchecker C22 C22.Audit` para volver a comprobar las pruebas guardadas.
La auditoría del [paquete](C22/) rechaza axiomas locales, usos de `sorry` y declaraciones inseguras (*unsafe*), parciales u opacas en los módulos importados.
Permite los auxiliares de constructores propios de Lean. Comprueba las declaraciones guardadas, así que no puede comprobar los ejemplos descartados.
La auditoría por sí sola puede pasar por alto una prueba falsificada. Ninguna de las dos comprobaciones verifica la ley ni los supuestos.
Solo se permiten como supuestos básicos `propext`, `Quot.sound` y `Classical.choice` de Lean.

Tres revisores de IA encontraron errores en versiones anteriores. Esos errores se corrigieron.
Ningún abogado lo ha revisado.

[s11]: https://www.justice.gc.ca/eng/csj-sjc/rfc-dlc/ccrf-ccdl/check/art11.html
[Spencer]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/14233/1/document.do
[Bykovets]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/20302/1/document.do
[Reeves]: https://decisions.scc-csc.ca/scc-csc/scc-csc/en/17405/1/document.do
[resumen del caso de interceptación]: https://files.slaw.ca/cases/tse_2012-09-26.pdf
[resumen de la Corte]: https://www.scc-csc.ca/judgments-jugements/cb/2023/40195/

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
