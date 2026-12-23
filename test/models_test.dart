import 'package:flutter_test/flutter_test.dart';
import 'package:mis_tareas_app/models/task.dart';
import 'package:mis_tareas_app/models/user.dart';

void main() {
  test('Task.fromJson lee los datos de la API', () {
    final task = Task.fromJson({
      'id': 1,
      'userId': 2,
      'title': 'Preparar informe',
      'completed': true,
    });

    expect(task.title, 'Preparar informe');
    expect(task.completed, isTrue);
  });

  test('Task usa valores por defecto si faltan datos', () {
    final task = Task.fromJson({'id': 1, 'userId': 2});

    expect(task.title, 'Sin título');
    expect(task.completed, isFalse);
  });

  test('User.fromJson lee la empresa y tolera que falte', () {
    final withCompany = User.fromJson({
      'id': 1,
      'name': 'Leanne Graham',
      'company': {'name': 'Romaguera-Crona'},
    });
    final withoutCompany = User.fromJson({'id': 2, 'name': 'Ervin Howell'});

    expect(withCompany.companyName, 'Romaguera-Crona');
    expect(withoutCompany.companyName, 'Sin empresa');
  });
}
