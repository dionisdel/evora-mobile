import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:evora_mobile/core/api_client.dart';
import 'package:evora_mobile/services/auth_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

/// Adaptador falso: responde siempre con el status indicado.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status, this.message);
  final int status;
  final String message;
  int llamadas = 0;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    llamadas++;
    final body = jsonEncode({
      'success': false,
      'error': {'message': message}
    });
    return ResponseBody.fromString(body, status, headers: {
      Headers.contentTypeHeader: ['application/json'],
    });
  }

  @override
  void close({bool force = false}) {}
}

Future<String> _codigoLogin(int status, String message,
    {_FakeAdapter? adapter}) async {
  apiClient.httpClientAdapter = adapter ?? _FakeAdapter(status, message);
  try {
    await AuthService.login(username: 'u', password: 'p');
    return 'OK';
  } on AuthException catch (e) {
    return e.code;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  FlutterSecureStorage.setMockInitialValues({});

  test('401 -> CREDENCIALES_INCORRECTAS (antes salia "Error de conexion")',
      () async {
    expect(await _codigoLogin(401, 'Credenciales incorrectas'),
        'CREDENCIALES_INCORRECTAS');
  });

  test('403 con perfil admin -> PERFIL_NO_AUTORIZADO', () async {
    expect(
        await _codigoLogin(
            403, 'Acceso restringido a instaladores (coach/colaborador)'),
        'PERFIL_NO_AUTORIZADO');
  });

  test('403 cuenta deshabilitada -> CUENTA_BLOQUEADA', () async {
    expect(await _codigoLogin(403, 'Tu cuenta está deshabilitada. Contacta'),
        'CUENTA_BLOQUEADA');
  });

  test('429 en login -> DEMASIADOS_INTENTOS sin reintento automatico',
      () async {
    final adapter = _FakeAdapter(429, 'Demasiados intentos fallidos');
    expect(await _codigoLogin(429, '', adapter: adapter),
        'DEMASIADOS_INTENTOS');
    expect(adapter.llamadas, 1,
        reason: 'reintentar reenviaria la contrasena y sumaria intentos');
  });
}
