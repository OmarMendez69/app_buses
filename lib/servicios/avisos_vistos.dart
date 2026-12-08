import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Avisos que el usuario ya vio (se guardan en el teléfono).
/// La campana cuenta solo los vigentes que no están aquí.
class AvisosVistos {
  AvisosVistos._();
  static const _clave = 'avisos_vistos';
  static final ValueNotifier<Set<int>> ids = ValueNotifier(<int>{});
  static bool _cargado = false;

  static Future<void> cargar() async {
    if (_cargado) return;
    _cargado = true;
    final p = await SharedPreferences.getInstance();
    ids.value = (p.getStringList(_clave) ?? const []).map(int.tryParse).whereType<int>().toSet();
  }

  /// Marca como vistos [vigentes] y olvida los que ya no están vigentes (para no crecer sin fin).
  static Future<void> marcar(Iterable<int> vigentes) async {
    final nuevos = vigentes.toSet();
    if (setEquals(nuevos, ids.value)) return;
    ids.value = nuevos;
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_clave, [for (final i in nuevos) '$i']);
  }
}
