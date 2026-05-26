import 'package:flutter/material.dart';
import 'home_screen.dart'; // Importaremos a home depois
import '../db/database_helper.dart'; // Ajuste o caminho se a sua pasta db estiver em outro local
// ==========================================
// TELA 1: WELCOME SCREEN (Iniciar)
// ==========================================
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity, 
          child: Column(
            // Trocamos para spaceBetween para distribuir melhor os itens nos extremos
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40), // Um pequeno respiro no topo da tela
              
              // 1. Logo do app no topo
              Image.asset('assets/logo.png', height: 250), 
              
              // 2. O Spacer empurra tudo o que está abaixo dele para o fundo da tela
              const Spacer(), 
              
              // 3. Botão Iniciar
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AuthSelectionScreen()));
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                ),
                child: const Text('Iniciar', style: TextStyle(fontSize: 18, color: Colors.black)),
              ),
              
              const SizedBox(height: 30), // Espaço de segurança entre o botão e a cabeça das pessoas
              
              // 4. Imagem das pessoas (agora fixada na base da tela)
              Image.asset('assets/pessoas.png', height: 250), 
            ], 
          ),
        ),   
      ),
    );          
  }
}
// ==========================================
// TELA 2: OPÇÕES DE AUTENTICAÇÃO
// ==========================================
class AuthSelectionScreen extends StatelessWidget {
  const AuthSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // === ALTERAÇÃO AQUI: Substituímos o círculo provisório pela sua logo ===
              Image.asset('assets/logo.png', height: 120), // Ajuste a altura se precisar
              
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                child: const Text('Cadastro'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                child: const Text('Login'),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.g_mobiledata, color: Colors.red),
                label: const Text('Conecte-se via Google', style: TextStyle(color: Colors.black)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                icon: const Icon(Icons.facebook, color: Colors.white),
                label: const Text('Conecte-se via Facebook'),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1877F2)),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// TELA 3: CADASTRO (Conectada ao SQLite)
// ==========================================
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // 1. Criando os controladores para ler os textos digitados
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _confirmarSenhaController = TextEditingController();

  // 2. Função que pega os dados e envia para o banco
  void _salvarUsuario() async {
    // Validação básica: verifica se os campos estão vazios
    if (_nomeController.text.isEmpty || _emailController.text.isEmpty || _senhaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha todos os campos!'), backgroundColor: Colors.red),
      );
      return;
    }

    // Validação: verifica se as senhas batem
    if (_senhaController.text != _confirmarSenhaController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('As senhas não coincidem!'), backgroundColor: Colors.red),
      );
      return;
    }

    // Criando o "pacote" com os dados do usuário
    Map<String, dynamic> novoUsuario = {
      'nome': _nomeController.text,
      'email': _emailController.text,
      'senha': _senhaController.text,
    };

    // Chamando o SQLite para salvar!
    await DatabaseHelper.instance.inserirUsuario(novoUsuario);

    // Mostrando um aviso de sucesso na tela
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuário cadastrado com sucesso no SQLite!'), backgroundColor: Colors.green),
      );
      
      // Limpa os campos após salvar
      _emailController.clear();
      _nomeController.clear();
      _senhaController.clear();
      _confirmarSenhaController.clear();
      
      // Volta para a tela de Login automaticamente
      Navigator.pop(context); 
    }
  }

  // Boa prática: limpar a memória quando fechar a tela
  @override
  void dispose() {
    _emailController.dispose();
    _nomeController.dispose();
    _senhaController.dispose();
    _confirmarSenhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/logo.png', height: 100), 
              const SizedBox(height: 40),
              
              // 3. Conectando os campos de texto aos controladores
              _buildTextField('Email', controller: _emailController),
              const SizedBox(height: 15),
              _buildTextField('Nome Usuário', controller: _nomeController),
              const SizedBox(height: 15),
              _buildTextField('Senha', obscureText: true, controller: _senhaController),
              const SizedBox(height: 15),
              _buildTextField('Confirmar Senha', obscureText: true, controller: _confirmarSenhaController),
              const SizedBox(height: 40),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _salvarUsuario, // Aciona a função de salvar no banco!
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0033CC)), 
                  child: const Text('Cadastrar', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Atualizamos o método construtor de campos para receber o controlador
  Widget _buildTextField(String hint, {bool obscureText = false, TextEditingController? controller}) {
    return TextField(
      controller: controller, // Recebe o controlador aqui
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(color: Colors.black54),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: BorderSide.none),
      ),
    );
  }
}
// ==========================================
// TELA 4: LOGIN (Conectada ao Banco)
// ==========================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Controladores para ler o email e a senha digitados
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();

  // 2. Função que valida o login
  void _realizarLogin() async {
    // Verifica se os campos estão vazios
    if (_emailController.text.isEmpty || _senhaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha email e senha!'), backgroundColor: Colors.red),
      );
      return;
    }

    // 3. Busca no banco de dados (shared_preferences) se existe alguém com esses dados
    var usuarioEncontrado = await DatabaseHelper.instance.fazerLogin(
      _emailController.text,
      _senhaController.text,
    );

    // Se a lista não estiver vazia, o usuário existe!
    if (usuarioEncontrado.isNotEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Bem-vindo, ${usuarioEncontrado.first['nome']}!'), 
            backgroundColor: Colors.green
          ),
        );
        
       // Navega para a tela principal (MainScreen) e impede de voltar para o login
        Navigator.pushAndRemoveUntil(
          context, 
          MaterialPageRoute(
            builder: (_) => MainScreen(nomeUsuario: usuarioEncontrado.first['nome']) // Enviando o nome do banco!
          ), 
          (route) => false
        );
      }
    } else {
      // Se a lista estiver vazia, dados incorretos
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email ou senha incorretos!'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // A sua logo configurada anteriormente
              Image.asset('assets/logo.png', height: 100), 
              
              const SizedBox(height: 40),
              
              // Campo de Email conectado ao controlador
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  hintText: 'Email', 
                  filled: true, 
                  fillColor: Colors.white, 
                  hintStyle: const TextStyle(color: Colors.black54),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 15),
              
              // Campo de Senha conectado ao controlador
              TextField(
                controller: _senhaController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Senha', 
                  filled: true, 
                  fillColor: Colors.white, 
                  hintStyle: const TextStyle(color: Colors.black54),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: BorderSide.none),
                ),
              ),
              
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {},
                child: const Text('Esqueci minha Senha', style: TextStyle(color: Colors.white, decoration: TextDecoration.underline)),
              ),
              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _realizarLogin, // Chama a função de login ao clicar
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0033CC)),
                  child: const Text('Login', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}