# Binarius Inferer v1 · Licencia de uso de los binarios

**Versión 1.0 del acuerdo · 31 de diciembre de 2026** · [English](BINARY-LICENSE.md) · [Componentes](LICENSE.md)

**Licenciante** — LAST REMIX LLC, Missouri, Estados Unidos. Notificaciones — [legals@lastremix.com](mailto:legals@lastremix.com).

**Licenciatario** — Persona o entidad que acepta el acuerdo para su propio uso. Quien actúe por una entidad deberá contar con autorización para representarla.

**Edición cubierta** — Binarius Inferer v1 para Linux x86-64, sm_120a. Edición binarius-inferer-v1-linux-x86_64-sm120a del 31 de diciembre de 2026. Los archivos de esta edición se identifican en el manifiesto SHA256SUMS que la acompaña.

**Contacto** — [Contact@lastremix.com](mailto:Contact@lastremix.com)

## 1. Qué se licencia

El licenciante concede una licencia no exclusiva para instalar y ejecutar, en los términos de este acuerdo, las porciones propias de binarius-core, binarius-serve, binarius-perplexity, binarius-constellation y binarius-kimi-node incluidas en la edición cubierta. En este acuerdo, «motor» designa esas porciones en la medida en que el licenciante pueda licenciarlas en estos términos. El acuerdo no transfiere su titularidad ni exige entregar el código fuente privado del motor. Se mantienen los derechos ya concedidos y los de la sección 5.

Los programas de línea de comandos binarius y binarius-inferer conservan su licencia MIT, incluida la posibilidad de uso comercial y redistribución bajo sus condiciones. Ejecutar o redistribuir esos dos programas por separado no requiere el contrato Enterprise descrito en la sección 3. Cuando invocan el motor, el uso del motor se rige por este acuerdo. Las aplicaciones, los pesos, los datos y las bibliotecas de terceros conservan sus propios términos.

## 2. Free

Free permite el uso personal, educativo y de investigación con fines no comerciales. También permite a las empresas evaluar internamente el motor fuera de producción y sin prestar servicios a terceros. Comparar modelos con un equipo interno en un entorno de prueba está permitido. Usar los resultados en las operaciones diarias de la empresa o entregarlos a sus clientes queda fuera de esa evaluación.

Free comprende todas las funciones de la edición, sin topes de licencia por GPU, equipo o nodo. El propósito y el destino del uso determinan si está permitido, con independencia de la cantidad de recursos.

## 3. Supporter y Enterprise

Supporter es un aporte voluntario de USD 10 al mes. Aportar o dejar de aportar no cambia los permisos de Free ni las funciones disponibles. El aporte no incluye licencia comercial, soporte garantizado ni nivel de servicio.

Enterprise es un contrato previo y separado para el uso comercial del motor fuera de la evaluación permitida. Se requiere para producción interna empresarial, inferencia para clientes por API o alojamiento, trabajo remunerado para terceros e incorporación del motor en productos para terceros. El contrato identificará las entidades, los usos y el plazo cubiertos. Solo incluirá redistribución, SAML o compromisos de servicio si así se pacta expresamente. Contacto comercial en [Contact@lastremix.com](mailto:Contact@lastremix.com).

## 4. Copias y distribución

Para los usos permitidos, el licenciatario puede hacer instalaciones propias del motor, hacer copias de respaldo y mantener contenedores privados bajo su control. Conservará los avisos aplicables. El canal oficial comprende GitHub Releases de lastremix/binarius y la página de descarga del licenciante identificada desde ese repositorio para esta edición. Se puede compartir ese enlace. La distribución pública del motor queda reservada al canal oficial. Salvo autorización expresa o derechos independientes, el licenciatario no podrá ofrecer copias en espejos, registros públicos de contenedores, paquetes de terceros u otros canales públicos.

Esas reglas se limitan a los binarios propios. No restringen los permisos independientes sobre los dos clientes MIT, las bibliotecas, sus fuentes ni los materiales de terceros. Se preservan los derechos que resulten de las condiciones aplicables al canal de distribución.

## 5. Bibliotecas y componentes de terceros

Las condiciones de las secciones 2 a 4 se limitan al motor. No restringen las autorizaciones otorgadas con anterioridad ni los derechos sobre componentes sujetos a otras licencias. Los avisos y licencias de esos componentes figuran en `notices/INDEX.md`. Quien ya tenga derechos MIT sobre algún material los conserva respecto de ese material. Las partes de Infernix y NInfer conservan Apache 2.0. Se respetan también las licencias Apache 2.0 y GNU AGPLv3 de copias que se hubieran recibido bajo esos términos. Consultá el [aviso de origen](notices/ORIGINS.md).

**FFmpeg.** binarius-core, binarius-serve y binarius-perplexity usan bibliotecas compartidas de [FFmpeg](https://ffmpeg.org/) 8.1.4. Las bibliotecas pertenecen a sus respectivos titulares y, al igual que su uso, se rigen por la GNU LGPL versión 2.1 o posterior. Se incluyen el texto en `notices/ffmpeg/COPYING.LGPLv2.1`, las fuentes correspondientes y el parche en `source/` y las instrucciones para reconstruir y sustituir las bibliotecas en `source/README.md`.

De acuerdo con la sección 6 de la LGPL 2.1, se permite modificar la obra combinada para uso propio y efectuar ingeniería inversa para depurar esas modificaciones. El usuario puede reemplazar las bibliotecas por versiones modificadas de interfaz compatible. Las huellas identifican los archivos originales y no condicionan el uso de esas sustituciones. El usuario conserva los derechos de copia, modificación y redistribución que la LGPL otorga sobre las bibliotecas.

**NVIDIA.** Solo la aplicación que incorpora las partes redistribuibles de CUDA puede acceder a ellas, en sistemas con GPU NVIDIA. El sistema proporciona el controlador. Se conservarán los avisos de titularidad. Se aplican a esas partes las condiciones y restricciones del SDK identificadas en `notices/CUDA-EULA.txt`. No se otorga una licencia independiente para extraer, modificar o redistribuir el SDK. Las limitaciones de ingeniería inversa, descompilación y desensamblado del SDK se circunscriben a las partes de NVIDIA a las que se aplican. Se preservan los derechos indicados para FFmpeg, los términos específicos de cada componente y los derechos irrenunciables.

## 6. Aceptación y versiones

Leé y guardá este acuerdo antes de instalar o usar el motor. En la página de descarga del licenciante, aceptás al marcar la casilla de esta versión y confirmar la descarga. Si obtenés una copia directa por GitHub Releases, la descarga por sí sola no expresa aceptación. Después de tener oportunidad de leer las condiciones adjuntas, al instalar o ejecutar voluntariamente las partes propias manifestás tu conformidad, en la medida permitida por ley. Si no estás de acuerdo, no las instales ni las uses. Podés conservar y usar los componentes independientes según sus licencias.

Cada actualización indicará sus condiciones. Una actualización o un cambio en el sitio no modifica retroactivamente los derechos sobre materiales ya recibidos. Frente a una diferencia sobre el uso del motor, prevalece un acuerdo particular firmado por ambas partes dentro de su alcance y luego este acuerdo, siempre con las excepciones de la sección 5.

## 7. Duración y finalización

El permiso comienza con la aceptación y continúa mientras se cumplan estas condiciones. Podés terminarlo dejando de usar las partes propias y retirando las copias bajo tu control. Ante un incumplimiento sustancial subsanable, el licenciante indicará el motivo por escrito y otorgará 30 días corridos desde la recepción del aviso para corregirlo. Si el incumplimiento subsiste, o resulta insubsanable, podrá terminar la licencia por notificación escrita.

Al finalizar, cesá el uso y eliminá las copias alcanzadas, salvo las autorizadas de manera independiente o que debas conservar por ley. La finalización no extingue derechos nacidos antes de ella, las licencias independientes ni las cláusulas necesarias para resolver reclamos pendientes.

## 8. Datos, seguridad y cumplimiento

Elegís los archivos, los modelos y las conexiones que usás. Si habilitás servidores, equipos remotos o funciones de red, los destinatarios configurados pueden recibir solicitudes y contenido. Limitá el acceso y usá únicamente datos y pesos que puedas procesar. Verificá los resultados antes de utilizarlos. Cumplí las normas aplicables de privacidad, exportación y uso de los componentes.

La [política de privacidad](https://lastremix.com/privacy.html) describe los tratamientos incluidos en su alcance. Los servicios de terceros, incluido GitHub, aplican sus propias condiciones. Las consultas comerciales pueden dirigirse al contacto indicado arriba. Para notificaciones legales, usá el correo del licenciante.

## 9. Garantías y responsabilidad

En la medida permitida por ley, el motor se ofrece en su estado actual, sin garantías de exactitud, disponibilidad, adecuación a un fin particular o compatibilidad con todas las configuraciones. Free y Supporter no garantizan mantenimiento, actualizaciones ni asistencia. Conservá copias de tus archivos antes de probar una versión nueva.

En la medida permitida por ley, el licenciante no responde por daños indirectos, incidentales o consecuentes ni por lucro cesante. Nada excluye responsabilidades por dolo, culpa grave u otros supuestos que la ley prohíba limitar. Se conservan las garantías y los recursos irrenunciables del consumidor.

## 10. Ley aplicable, jurisdicción e idioma

Rigen las leyes del estado de Missouri, Estados Unidos, sin sus reglas de conflicto. Los tribunales estatales y federales competentes de Missouri conocerán de las controversias, salvo derechos imperativos a otra ley o foro, incluidos los del consumidor en su lugar de residencia. Si una cláusula resulta inaplicable, las demás conservan su vigencia en cuanto sea posible. Ante diferencias de traducción prevalece el texto inglés salvo que una norma imperativa disponga otra cosa. Las guías y los ejemplos de uso tienen carácter informativo.
