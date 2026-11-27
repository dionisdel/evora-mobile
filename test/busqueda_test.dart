import 'package:evora_mobile/services/farmacia_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('la busqueda libre se envia como q y se recorta', () {
    const p = BusquedaParams(texto: '  SAN FERNANDO DE HENARES ');
    expect(p.toQueryParams(), {'q': 'SAN FERNANDO DE HENARES'});
    expect(p.isEmpty, isFalse);
  });

  test('sin texto ni filtros no hay parametros', () {
    expect(const BusquedaParams().toQueryParams(), isEmpty);
    expect(const BusquedaParams(texto: '   ').toQueryParams(), isEmpty);
  });

  test('texto libre y filtros avanzados se combinan', () {
    const p = BusquedaParams(texto: 'prieto', poblacion: 'madrid');
    expect(p.toQueryParams(), {'q': 'prieto', 'poblacion': 'madrid'});
  });
}
