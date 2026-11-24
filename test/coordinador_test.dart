import 'package:evora_mobile/models/ficha_visita.dart';
import 'package:evora_mobile/models/user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('el perfil coordinador es un usuario valido de la app', () {
    for (final perfil in ['coach', 'colaborador', 'coordinador']) {
      final u = User.fromJson({'id': 1, 'nombre': 'x', 'perfil': perfil});
      expect(u.isInstalador, isTrue, reason: perfil);
    }
    final admin = User.fromJson({'id': 2, 'nombre': 'x', 'perfil': 'admin'});
    expect(admin.isInstalador, isFalse);
  });

  test('FichaResponse lee mostrar_auditoria y auditoria', () {
    final r = FichaResponse.fromJson({
      'ficha': <String, dynamic>{},
      'exists': true,
      'legacy': false,
      'cuestionario': <String, dynamic>{'preguntas': []},
      'respuestas': [],
      'mostrar_auditoria': true,
      'auditoria': {'baldas_lrp': 3, 'presencia_marcas_loreal': ['Vichy']},
    });
    expect(r.mostrarAuditoria, isTrue);
    expect(r.auditoria?['baldas_lrp'], 3);
  });

  test('sin los campos nuevos no se muestra auditoria (coach/colaborador)', () {
    final r = FichaResponse.fromJson({'ficha': <String, dynamic>{}, 'exists': false});
    expect(r.mostrarAuditoria, isFalse);
    expect(r.auditoria, isNull);
  });
}
