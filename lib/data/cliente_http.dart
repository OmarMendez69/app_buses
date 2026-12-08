import 'dart:async';

import 'package:http/http.dart' as http;

/// Cliente HTTP con límite de espera para Supabase.
/// Algunas redes (escolares, públicas) bloquean o retienen las conexiones al servidor:
/// sin límite, la app se quedaba esperando minutos. Con él, falla a tiempo y
/// la app muestra un mensaje claro y sigue con los datos guardados.
class ClienteConLimite extends http.BaseClient {
  ClienteConLimite(this._interno, {this.limite = const Duration(seconds: 30)});

  final http.Client _interno;
  final Duration limite;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      _interno.send(request).timeout(limite, onTimeout: () => throw TimeoutException('El servidor no respondió', limite));

  @override
  void close() => _interno.close();
}
