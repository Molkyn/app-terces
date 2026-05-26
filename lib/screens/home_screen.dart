import 'package:flutter/material.dart';
import '../db/database_helper.dart'; // <--- Adicione esta linha exata!

// ==========================================
// ESTRUTURA COM BOTTOM NAVIGATION BAR
// ==========================================
class MainScreen extends StatefulWidget {
  final String nomeUsuario; // <--- 1. Criamos a variável para receber o nome

  const MainScreen({super.key, required this.nomeUsuario});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // 2. Colocamos a lista aqui dentro para conseguir repassar o nome para a Home
    final List<Widget> screens = [
      HomeScreen(nomeUsuario: widget.nomeUsuario), // Repassando o nome!
      const FeedScreen(),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: const Color(0xFF4FC3F7),
        unselectedItemColor: Colors.white54,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Serviços/Chat'),
        ],
      ),
    );
  }
}

// ==========================================
// TELA 5: HOME (Empregado / Empregador)
// ==========================================
class HomeScreen extends StatelessWidget {
  final String nomeUsuario; // <--- 3. A Home também exige a variável agora

  const HomeScreen({super.key, required this.nomeUsuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF26A69A), // Verde água do design
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.settings, size: 30),
                      // Card de Perfil
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.blue[100], borderRadius: BorderRadius.circular(15)),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // ==========================================
                                // AQUI ESTÁ A MÁGICA: Sai o Brad Pitt, entra a variável!
                                // ==========================================
                                Text(nomeUsuario, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
                                const Text('Empregado/Empregador', style: TextStyle(color: Colors.black87, fontSize: 10)),
                                const Text('Contato: +55 84 99157-7241', style: TextStyle(color: Colors.black87, fontSize: 10)),
                              ],
                            ),
                            const SizedBox(width: 10),
                            const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 80),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildRoleButton(context, 'Empregado', Icons.engineering),
                    _buildRoleButton(context, 'Empregador', Icons.business_center),
                  ],
                ),
              ],
            ),
            Positioned(
              bottom: 30,
              right: 30,
              child: FloatingActionButton(
                backgroundColor: Colors.white,
                onPressed: () {},
                child: const Icon(Icons.support_agent, color: Colors.black, size: 35),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRoleButton(BuildContext context, String title, IconData icon) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const FeedScreen()),
        );
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.black,
            child: Icon(icon, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        ],
      ),
    );
  }
}

// ==========================================
// TELA 6: FEED DE SERVIÇOS
// ==========================================
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF26A69A),
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        foregroundColor: Colors.black, 
        title: const Text(
          'Profissionais', 
          style: TextStyle(fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // 1º Profissional (Enviando 'Marcelo')
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => const ChatScreen(nomeContato: 'Marcelo') // Passando o parâmetro!
              )),
              child: _buildServiceCard('Serviços de Pintura', 'Marcelo', '36', '+55 (21) 99156-2495'),
            ),
            
            const SizedBox(height: 15),
            
            // 2º Profissional (Enviando 'Jalin')
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => const ChatScreen(nomeContato: 'Jalin') // Passando o parâmetro!
              )),
              child: _buildServiceCard('Precisando de Pedreiro', 'Jalin', '25', '+55 (26) 94933-1110'),
            ),
          ],
        ),
      ),
    );
  }

  // O card que desenha as informações na tela
  Widget _buildServiceCard(String title, String name, String age, String phone) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 25, backgroundColor: Colors.transparent, child: Icon(Icons.account_circle, size: 50, color: Colors.black87)),
              const SizedBox(width: 15),
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Nome: $name', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              Text('Idade: $age', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ],
          ),
          Text('Telefone: $phone', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          const Text('ver mais...', style: TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}
// ==========================================
// TELA 7: CHAT (Com Banco de Dados e Função Deletar)
// ==========================================
class ChatScreen extends StatefulWidget {
  final String nomeContato;

  const ChatScreen({super.key, required this.nomeContato});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _mensagemController = TextEditingController();
  List<Map<String, dynamic>> _mensagens = [];

  @override
  void initState() {
    super.initState();
    _carregarHistorico(); // Carrega as mensagens assim que entra na tela
  }

  // Busca as mensagens antigas deste contato no banco
  void _carregarHistorico() async {
    var mensagensSalvas = await DatabaseHelper.instance.buscarMensagens(widget.nomeContato);
    setState(() {
      _mensagens = mensagensSalvas;
    });
  }

  // Salva a nova mensagem e atualiza a tela
  void _enviarMensagem() async {
    if (_mensagemController.text.trim().isNotEmpty) {
      Map<String, dynamic> novaMensagem = {
        'texto': _mensagemController.text,
        'isIncoming': false,
      };

      // Salva no banco local
      await DatabaseHelper.instance.salvarMensagem(widget.nomeContato, novaMensagem);

      setState(() {
        _mensagens.add(novaMensagem);
        _mensagemController.clear();
      });
    }
  }

  // Apaga a conversa do banco e volta para a tela anterior
  void _deletarConversa() async {
    await DatabaseHelper.instance.deletarChat(widget.nomeContato);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chat apagado com sucesso!'), backgroundColor: Colors.red),
      );
      Navigator.pop(context); // Sai da tela de chat
    }
  }

  @override
  void dispose() {
    _mensagemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[800],
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.black54, 
              child: Icon(Icons.person, color: Colors.grey)
            ),
            const SizedBox(width: 10),
            Text(
              widget.nomeContato, 
              style: const TextStyle(fontWeight: FontWeight.bold)
            ),
          ],
        ),
        // Botão da lixeira para apagar o chat
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            onPressed: _deletarConversa,
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/fundo_pedras.png'), // Mantenha o nome do seu wallpaper aqui
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: _mensagens.length,
                itemBuilder: (context, index) {
                  final msg = _mensagens[index];
                  return _buildChatBubble(msg['texto'], msg['isIncoming']);
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              color: Colors.black,
              child: Row(
                children: [
                  const Icon(Icons.image, color: Colors.grey),
                  const SizedBox(width: 10),
                  const Icon(Icons.camera_alt, color: Colors.grey),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _mensagemController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Digite uma mensagem...',
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.grey[800],
                        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: _enviarMensagem,
                    child: const CircleAvatar(
                      backgroundColor: Color(0xFF00BCD4),
                      child: Icon(Icons.send, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildChatBubble(String text, bool isIncoming) {
    return Align(
      alignment: isIncoming ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isIncoming ? Colors.grey[700] : const Color(0xFF00BCD4),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: isIncoming ? TextAlign.left : TextAlign.right,
        ),
      ),
    );
  }
}