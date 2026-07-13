import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get usuarioAtual => _auth.currentUser;

  Future<void> configurarPersistencia() async {
    if (kIsWeb) {
      await _auth.setPersistence(Persistence.LOCAL);
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'Nenhum usuário encontrado para esse e-mail.';
      } else if (e.code == 'wrong-password') {
        return 'Senha incorreta.';
      } else if (e.code == 'invalid-email') {
        return 'E-mail inválido.';
      } else if (e.code == 'invalid-credential') {
        return 'Credenciais inválidas.';
      } else {
        return 'Erro ao fazer login: ${e.message}';
      }
    } catch (_) {
      return 'Erro inesperado';
    }
  }

  Future<String?> criarConta({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        return 'E-mail já está em uso';
      } else if (e.code == 'weak-password') {
        return 'A senha é muito fraca.';
      } else if (e.code == 'invalid-email') {
        return 'E-mail inválido.';
      } else {
        return 'Erro ao criar conta.';
      }
    } catch (_) {
      return 'Erro inesperado';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
