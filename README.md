TestStore
---
Proyecto Flutter con arquitectura MVVM y organización basada en features.

Cómo ejecutar
---
- Tener Flutter instalado (>= 3.35.2).
- Desde la raíz del proyecto ejecutar: "flutter run"

Arquitectura
---

Patrón: MVVM

- Distribución de carpetas: basada en features (feature-based)
- Data: contiene los modelos idénticos a la API, repositorio de productos con su interfaz y servicios.
- Domain: contiene modelos con transformaciones aplicadas a partir de los modelos provenientes de Data o modelos usados entre los BLoCs.
- UI: contiene las vistas (views) y sus respectivos ViewModels.
- Inyección de dependencias: usando GetIt.

Decisiones clave
---

- Modo secuencial en CartBloc: se utiliza ejecución secuencial para garantizar que los eventos se procesen en orden.

- Persistencia del estado: se usa flutter_secure_storage para almacenar el estado de CartBloc.
  Se eligió en lugar de bloc_hydrated porque permite más control sobre cómo y cuándo se carga el estado almacenado.

- Dos BLoCs para manejo del carrito:
  Uno conserva el estado con IDs (ligero y persistible) y el otro carga los datos completos de los productos desde la API.
  Esto permite que, en caso de que cambie un producto, la API siga siendo la fuente de la verdad y los datos se actualicen desde el backend.

- Navegación: GoRouter con ShellRoute para mostrar un banner permanente.

¿Qué pasa después del pago?
---

La API utilizada no almacena modificaciones ni proporciona funcionalidad de pago. El comportamiento actual solo simula los efectos del pago.
En una solución real, la interacción con una pasarela/plataforma de pagos incluiría conocer y comprobar el estado del pago (por ejemplo: Pendiente, Cancelado, Exitoso, etc.).

- Si el pago falla, se regresa a la pantalla principal con el carrito intacto.
- Si el pago es exitoso, el carrito se vacía.
