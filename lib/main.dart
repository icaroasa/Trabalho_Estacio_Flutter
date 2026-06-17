// Imports do Flutter
import 'package:flutter/material.dart';

/// Função principal que inicializa o aplicativo Flutter
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

/// Widget raiz do aplicativo
/// Configura o tema e a estrutura básica do MaterialApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SKYJOURNEY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Página inicial do aplicativo
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SKYJOURNEY',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 31, 99, 119), // Verde escuro
            shadows: [
                Shadow(offset: Offset(-1, -1), color: Colors.black),
                Shadow(offset: Offset(1, -1), color: Colors.black),
                Shadow(offset: Offset(-1, 1), color: Colors.black),
                Shadow(offset: Offset(1, 1), color: Colors.black),]
          ),
        ),
        backgroundColor: const Color.fromARGB(48, 33, 149, 243),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner de Destaque
            _buildBannerSection(),
            
            // Campo de Pesquisa Rápida
            _buildSearchSection(context),
            
            // Seção de Título
            _buildTitleSection(context),
            
            // Seção de Botões (Navegação)
            _buildButtonSection(context),
            
            // Seção de Texto (Sobre a Agência)
            _buildTextSection(),
            
            // Seção de Destinos Populares
            _buildDestinationsSection(context),
          ],
        ),
      ),
    );
  }

  /// Banner de Destaque com imagem
  Widget _buildBannerSection() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color.fromARGB(255, 235, 148, 35), Colors.green.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.public,
              size: 64,
              color: Colors.white,
            ),
            SizedBox(height: 16),
            Text(
              'Descubra destinos incríveis!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Planeje sua próxima aventura com segurança e conforto.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Campo de Pesquisa Rápida
  Widget _buildSearchSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: '🔎 Pesquisar destinos ou pacotes...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
        onSubmitted: (value) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Buscando por: $value'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
      ),
    );
  }

  /// Passo 5: Construindo a Coluna da Seção Título
  Widget _buildTitleSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'SKYJOURNEY',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                Text(
                  'Agência de Viagens',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.star,
            color: Colors.red[500],
            size: 32,
          ),
          const SizedBox(width: 8),
          const Text(
            '4.6',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// Passo 6: Construindo a Seção de Botões
  Widget _buildButtonSection(BuildContext context) {
    Color color = Theme.of(context).primaryColor;
    
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.location_on, 'DESTINOS'),
        _buildButtonColumn(color, Icons.card_travel, 'PACOTES'),
        _buildButtonColumn(color, Icons.phone, 'CONTATO'),
        _buildButtonColumn(color, Icons.info, 'SOBRE'),
      ],
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: buttonSection,
    );
  }

  /// Método auxiliar para criar colunas de botões
  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 32),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  /// Passo 7: Definindo a Seção de Texto
  Widget _buildTextSection() {
    return Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'A SKYJOURNEY conecta você aos melhores destinos e experiências de viagem. Nossa missão é tornar cada jornada especial, oferecendo opções cuidadosamente selecionadas para atender diferentes perfis de viajantes. Com suporte dedicado e planejamento personalizado, ajudamos você a descobrir lugares incríveis, vivenciar novas culturas e aproveitar cada momento com tranquilidade. Seja para lazer, aventura ou descanso, estamos prontos para transformar sua próxima viagem em uma experiência memorável.',
        softWrap: true,
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
        ),
      ),
    );
  }

  /// Seção de Destinos Populares com avaliações
  Widget _buildDestinationsSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Destinos Populares',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 300,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildDestinationCard(
                  context,
                  'Paris',
                  'Capital da França',
                  4.9,
                  Icons.location_city,
                  Colors.green,
                  'images/paris.jpg',
                ),
                _buildDestinationCard(
                  context,
                  'Toquio',
                  'Capital do Japão',
                  4.8,
                  Icons.forest,
                  Colors.green,
                  'images/toquio.webp',
                ),
                _buildDestinationCard(
                  context,
                  'Rio de Janeiro',
                  'Capital do Rio de Janeiro',
                  4.7,
                  Icons.beach_access,
                  Colors.green,
                  'images/riodejaneiro.jpeg',
                ),
                _buildDestinationCard(
                  context,
                  'Nova York',
                  'Estátua da Liberdade',
                  5.0,
                  Icons.spa,
                  Colors.green,
                  'images/novayork.jpg',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Card de destino com avaliação de estrelas
  Widget _buildDestinationCard(
    BuildContext context,
    String title,
    String subtitle,
    double rating,
    IconData icon,
    Color color,
    String imageUrl,
  ) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DestinationDetailPage(
                  title: title,
                  subtitle: subtitle,
                  rating: rating,
                  icon: icon,
                  color: color,
                  imageUrl: imageUrl,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.asset(
                    imageUrl,
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: color.withOpacity(0.2),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                icon,
                                size: 64,
                                color: color,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Adicione a imagem',
                                style: TextStyle(
                                  color: color,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (index) => Icon(
                            index < rating.floor()
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          rating.toString(),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Página de detalhes do destino
class DestinationDetailPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final double rating;
  final IconData icon;
  final Color color;
  final String imageUrl;

  const DestinationDetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.icon,
    required this.color,
    required this.imageUrl,
  });

  String _getDestinationInfo() {
    switch (title) {
      case 'Paris':
       return '''Paris é a capital e maior cidade da França, mundialmente conhecida como a "Cidade Luz" e um dos destinos turísticos mais visitados do mundo.

📍 Localização: Situada no norte da França, às margens do Rio Sena, no coração da região da Île-de-France.

🏛️ Principais Atrações:
• Torre Eiffel - símbolo mais famoso da cidade
• Museu do Louvre - lar da Mona Lisa
• Catedral de Notre-Dame - marco histórico e arquitetônico
• Arco do Triunfo - monumento em homenagem aos soldados franceses
• Champs-Élysées - uma das avenidas mais famosas do mundo
• Basílica de Sacré-Cœur - localizada no bairro de Montmartre

🥐 Cultura e Gastronomia:
• Croissants e baguetes tradicionais
• Cafés e bistrôs charmosos
• Alta gastronomia francesa
• Moda, arte e história em cada esquina

🌡️ Clima: Temperado, com verões agradáveis e invernos frios.

✈️ Melhor época: Abril a junho e setembro a outubro, quando o clima é mais agradável e a cidade está especialmente bonita.''';

      case 'Toquio':
        return '''Tóquio é uma das cidades mais fascinantes do mundo, combinando tradição milenar com tecnologia de ponta e uma cultura única.

⭐ O que os turistas mais procuram:
• Cruzamento de Shibuya, um dos mais movimentados do mundo
• Torre de Tóquio e Tokyo Skytree
• Templos históricos como Sensō-ji
• Bairros tecnológicos de Akihabara
• Jardins e parques tradicionais japoneses
• Compras em Shinjuku e Ginza
• Experiências com cultura anime e mangá
• Gastronomia japonesa autêntica

🍜 Experiências imperdíveis:
• Experimentar sushi, ramen e tempurá
• Visitar mercados tradicionais e modernos
• Conhecer cafés temáticos e centros de entretenimento
• Participar de festivais e eventos culturais japoneses

✈️ Tóquio é o destino ideal para quem deseja explorar inovação, cultura, entretenimento e a rica tradição do Japão.''';

      case 'Rio de Janeiro':
        return '''O Rio de Janeiro é um dos destinos mais famosos do Brasil, conhecido por suas paisagens deslumbrantes, praias icônicas e clima vibrante.

⭐ O que os turistas mais procuram:
• Cristo Redentor, uma das Sete Maravilhas do Mundo Moderno
• Pão de Açúcar e seus teleféricos panorâmicos
• Praias de Copacabana e Ipanema
• Escadaria Selarón, repleta de arte e cores
• Jardim Botânico e suas áreas verdes
• Estádio do Maracanã
• Vida noturna na Lapa
• Trilhas e mirantes com vistas incríveis da cidade

🏖️ Experiências imperdíveis:
• Assistir ao pôr do sol em Ipanema
• Caminhar pelo calçadão de Copacabana
• Experimentar a culinária carioca
• Conhecer o samba e a cultura local

✈️ O Rio de Janeiro é o destino perfeito para quem busca praias, natureza, cultura e diversão em uma das cidades mais bonitas do mundo.''';

      case 'Nova York':
        return '''Nova York é uma das cidades mais icônicas do mundo, conhecida por seus arranha-céus, diversidade cultural e ritmo vibrante que atrai milhões de visitantes todos os anos.

⭐ O que os turistas mais procuram:
• Estátua da Liberdade
• Times Square e seus painéis luminosos
• Central Park
• Empire State Building
• Ponte do Brooklyn
• Quinta Avenida e suas lojas famosas
• Broadway e seus espetáculos musicais
• Museu Metropolitano de Arte (MET)

🗽 Experiências imperdíveis:
• Passear pelo Central Park
• Assistir a um musical da Broadway
• Admirar o horizonte de Manhattan
• Experimentar a culinária internacional da cidade
• Visitar observatórios com vista panorâmica

✈️ Nova York é o destino ideal para quem busca cultura, entretenimento, compras e experiências inesquecíveis em uma das cidades mais famosas do planeta.''';

      default:
        return 'Informações sobre este destino em breve.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Banner do destino com imagem real
            Stack(
              children: [
                Container(
                  height: 300,
                  width: double.infinity,
                  child: Image.asset(
                    imageUrl,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [color.withOpacity(0.3), color],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(icon, size: 80, color: Colors.white),
                              const SizedBox(height: 16),
                              const Text(
                                'Adicione a imagem',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Overlay escuro para melhorar legibilidade do texto
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                // Conteúdo sobre a imagem
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ...List.generate(
                              5,
                              (index) => Icon(
                                index < rating.floor()
                                    ? Icons.star
                                    : Icons.star_border,
                                color: Colors.amber,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              rating.toString(),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Informações do destino
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sobre o Destino',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _getDestinationInfo(),
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Funcionalidade de reserva em desenvolvimento'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.card_travel),
                      label: const Text('Reservar Agora'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: color,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
