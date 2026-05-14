class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  DatabaseHelper._init();

  Future<bool> loginUsuario(String usuario, String clave) async {
    return usuario == 'admin' && clave == '1234';
  }
}
