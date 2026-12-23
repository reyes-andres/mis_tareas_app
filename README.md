# Mis Tareas

App en Flutter para ver los usuarios de un equipo, consultar sus tareas y guardar las favoritas.

## Autor
- **Nombre:** Andrés Samuel Reyes Silva
- **GitHub:** [reyes-andres](https://github.com/reyes-andres)
- **Asignatura:** Programación para Dispositivos Móviles (Programación IV)
- **Docente:** Gregorio Cruz
- **Colaboradores:** ninguno. Trabajo individual, con autorización del docente.

## Capturas
| Equipo | Detalle |
|---|---|
| ![Equipo](docs/equipo.png) | ![Detalle](docs/detalle.png) |

| Favoritas | Búsqueda |
|---|---|
| ![Favoritas](docs/favoritas.png) | ![Búsqueda](docs/busqueda.png) |

## Funcionalidades
- Lista de usuarios obtenida de una API REST.
- Detalle de cada usuario con sus tareas.
- Indicador de carga, mensaje de error y botón para reintentar.
- Tareas favoritas que se conservan al cerrar la app.
- Búsqueda de tareas con validación y filtro de pendientes.

## Tecnologías y paquetes
- Flutter 3.50.4 y Dart 3.14.4
- `http`: peticiones a [JSONPlaceholder](https://jsonplaceholder.typicode.com/)
- `provider`: estado compartido
- `shared_preferences`: almacenamiento local

## Cómo ejecutar
```bash
git clone https://github.com/reyes-andres/mis_tareas_app.git
cd mis_tareas_app
flutter pub get
flutter run -d chrome
```
Para correr las pruebas: `flutter test`

## Investigación: Provider
**Qué problema resuelve:** Si Favoritas y Detalle tuvieran cada una su propia lista, dejarían de coincidir. Si marco una tarea como favorita en Detalle, no aparecería en Favoritas a menos que yo actualice la otra lista a mano. Con Provider eso no pasa, porque todas las pantallas leen la misma lista.

**Cómo se instala y configura:** Provider se instala con el comando `flutter pub add provider`. Después creé la clase `FavoritesProvider`, que extiende de `ChangeNotifier` y por eso puede avisar cuando cambia la lista de favoritas. En `main.dart` envolví toda la aplicación con `ChangeNotifierProvider`, así cualquier pantalla puede acceder a la misma información.

**Fragmento explicado** (`lib/providers/favorites_provider.dart`):
```dart
Future<void> toggle(Task task) async {
  if (isFavorite(task.id)) {
    _favorites.removeWhere((item) => item.id == task.id);
  } else {
    _favorites.add(task);
  }
  notifyListeners();
  await _storage.save(_favorites);
}
```
`toggle` revisa si la tarea ya está en favoritas. Si está, la quita; si no, la agrega. Luego llama a `notifyListeners()` para actualizar la interfaz y guarda los cambios en el dispositivo con `_storage.save()`, para que no se pierdan al cerrar la aplicación.

Cuando se llama a `notifyListeners()`, los widgets que están escuchando reciben el aviso de que algo cambió y se vuelven a construir. En mi aplicación, cuando marco una tarea como favorita, la estrella cambia de color y la lista de favoritas se actualiza sin recargar la pantalla.

El botón usa `read` porque solo ejecuta una acción al presionarlo: agregar o quitar la tarea de favoritas. No necesita enterarse de los cambios. La lista sí, y por eso usa `watch`. También lo usé en la tarjeta de cada tarea, para saber si la estrella va marcada o no.

**Dificultades:** Lo que más me costó fue entender cómo compartir la información entre pantallas con Provider, y sobre todo cuándo usar `read` y cuándo `watch`. Guardar las favoritas con `shared_preferences` también me tomó tiempo, porque tuve que convertir las tareas a JSON para almacenarlas y recuperarlas al abrir la aplicación.

**Fuentes consultadas:**
- Dash Overflow. (s. f.). *provider* [Paquete de Dart]. pub.dev. Recuperado el 22 de diciembre de 2026, de https://pub.dev/packages/provider
- Flutter. (s. f.). *Simple app state management*. Recuperado el 22 de diciembre de 2026, de https://docs.flutter.dev/data-and-backend/state-mgmt/simple
- Flutter. (s. f.). *shared_preferences* [Paquete de Flutter]. pub.dev. Recuperado el 22 de diciembre de 2026, de https://pub.dev/packages/shared_preferences

## Colaboración
Los Pull Requests son del autor, porque el trabajo fue individual:
- [#2 Tareas favoritas](https://github.com/reyes-andres/mis_tareas_app/pull/2)
- [#4 Búsqueda de tareas](https://github.com/reyes-andres/mis_tareas_app/pull/4)

## Uso de IA
Usé Claude como guía y validador de codigo. El código de la app se escribió a partir de fragmentos sugeridos por la IA, que integré y probé. Definí el tiempo de espera de la API y el mensaje de error, descarté cambiar los nombres de los usuarios por datos locales y, en mi revisión del primer Pull Request, pedí la indicación en la pantalla de favoritas y el color amarillo de la estrella. La declaración completa está en el informe PDF.

## Demo
[Ver video de la app](https://drive.google.com/file/d/1BVzxYiltNNlWr4PsMTroAE5spRUchPq5/view?usp=sharing)
