import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class DatabaseHelper {
  // Padrão Singleton para manter a consistência
  static final DatabaseHelper instance = DatabaseHelper._init();

  DatabaseHelper._init();

  // ==========================================
  // MÉTODOS PARA INSERIR E BUSCAR DADOS (WEB)
  // ==========================================

  // Inserir um novo utilizador (Usado na janela de Cadastro)
  Future<void> inserirUsuario(Map<String, dynamic> usuario) async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. Puxa a lista de utilizadores que já existe no navegador (se houver)
    String? usuariosString = prefs.getString('usuarios');
    List<dynamic> usuariosLista = [];
    
    if (usuariosString != null) {
      usuariosLista = jsonDecode(usuariosString);
    }
    
    // 2. Adiciona o novo utilizador à lista
    usuariosLista.add(usuario);
    
    // 3. Salva a lista atualizada de volta no navegador
    await prefs.setString('usuarios', jsonEncode(usuariosLista));
  }

  // Buscar utilizador por email e senha (Usado na janela de Login)
  Future<List<Map<String, dynamic>>> fazerLogin(String email, String senha) async {
    final prefs = await SharedPreferences.getInstance();
    String? usuariosString = prefs.getString('usuarios');
    
    if (usuariosString != null) {
      List<dynamic> usuariosLista = jsonDecode(usuariosString);
      
      // Filtra a lista para encontrar alguém com o mesmo email e senha
      var usuarioEncontrado = usuariosLista.where((u) => u['email'] == email && u['senha'] == senha).toList();
      
      return List<Map<String, dynamic>>.from(usuarioEncontrado);
    }
    return [];
  }

  // Inserir um novo serviço (Para o Feed)
  Future<void> inserirServico(Map<String, dynamic> servico) async {
    final prefs = await SharedPreferences.getInstance();
    String? servicosString = prefs.getString('servicos');
    List<dynamic> servicosLista = [];
    
    if (servicosString != null) {
      servicosLista = jsonDecode(servicosString);
    }
    
    servicosLista.add(servico);
    await prefs.setString('servicos', jsonEncode(servicosLista));
  }

  // Buscar todos os serviços (Para o Feed)
  Future<List<Map<String, dynamic>>> buscarServicos() async {
    final prefs = await SharedPreferences.getInstance();
    String? servicosString = prefs.getString('servicos');
    
    if (servicosString != null) {
      List<dynamic> servicosLista = jsonDecode(servicosString);
      return List<Map<String, dynamic>>.from(servicosLista);
    }
    return [];
  }
// ==========================================
  // MÉTODOS PARA O CHAT ISOLADO
  // ==========================================

  // Salvar uma mensagem vinculada a um contato específico
  Future<void> salvarMensagem(String contato, Map<String, dynamic> mensagem) async {
    final prefs = await SharedPreferences.getInstance();
    String chave = 'chat_$contato'; // Ex: 'chat_Marcelo'
    
    String? chatString = prefs.getString(chave);
    List<dynamic> chatLista = [];
    
    if (chatString != null) {
      chatLista = jsonDecode(chatString);
    }
    
    chatLista.add(mensagem);
    await prefs.setString(chave, jsonEncode(chatLista));
  }

  // Buscar o histórico de mensagens de um contato
  Future<List<Map<String, dynamic>>> buscarMensagens(String contato) async {
    final prefs = await SharedPreferences.getInstance();
    String chave = 'chat_$contato';
    
    String? chatString = prefs.getString(chave);
    if (chatString != null) {
      List<dynamic> chatLista = jsonDecode(chatString);
      return List<Map<String, dynamic>>.from(chatLista);
    }
    return []; // Retorna vazio se nunca conversou com a pessoa
  }

  // Deletar a conversa inteira
  Future<void> deletarChat(String contato) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('chat_$contato');
  }
}