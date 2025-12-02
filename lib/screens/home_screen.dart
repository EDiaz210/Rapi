import 'package:flutter/material.dart';
import '../widgets/food_drawer.dart';

class HomeScreen extends StatefulWidget {
  final Function(int) onSelect;
  const HomeScreen({Key? key, required this.onSelect}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'Pizza';

  @override
  Widget build(BuildContext context) {
    String promoText;
    String promoImg;
    Color promoColor;
    switch (selectedCategory) {
      case 'Pizza':
        promoText = '¡Pizza familiar gratis en tu primera orden! Prueba la mejor masa artesanal.';
        promoImg = 'https://cdn.tictuk.com/8d2f7265-71c2-bfdd-48f2-a2a7ae575b90/5a4ec404-3310-2c9a-d98f-a6e98ef59fd1.jpeg?a=b5016128-3cc6-82a5-cc2d-357834624aeb';
        promoColor = Colors.deepOrange[100]!;
        break;
      case 'Hamburguesa':
        promoText = 'Hamburguesa doble con papas y bebida por solo 9.99. ¡Sabor irresistible!';
        promoImg = 'https://tofuu.getjusto.com/orioneat-local/resized2/PGJ3c567zfmNs3LPm-300-x.webp';
        promoColor = Colors.amber[100]!;
        break;
      case 'Postres':
        promoText = '2x1 en helados artesanales todo el día. ¡Endulza tu tarde!';
        promoImg = 'https://cazaofertas.com.mx/wp-content/uploads/2019/03/Nutrisa-2x1.jpg';
        promoColor = Colors.purple[100]!;
        break;
      default:
        promoText = '¡Promociones especiales solo por hoy!';
        promoImg = 'https://images.milenio.com/Ewp1cGshblNar9DEw2xnUR7qz44=/942x532/uploads/media/2025/02/04/febrero-llega-promociones-descuentos-especiales.jpg';
        promoColor = Colors.deepPurple[100]!;
    }
    return Scaffold(
      appBar: AppBar(title: Text('Rappi - Inicio')),
      drawer: FoodDrawer(onSelect: widget.onSelect),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text('Categorías', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton.icon(
                icon: Icon(Icons.local_pizza),
                label: Text('Pizza'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedCategory == 'Pizza' ? Color(0xFF0066CC) : Colors.white,
                  foregroundColor: selectedCategory == 'Pizza' ? Colors.white : Colors.black,
                  side: BorderSide(color: Color(0xFF0066CC)),
                ),
                onPressed: () => setState(() => selectedCategory = 'Pizza'),
              ),
              ElevatedButton.icon(
                icon: Icon(Icons.lunch_dining),
                label: Text('Hamburguesa'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedCategory == 'Hamburguesa' ? Color(0xFF0066CC) : Colors.white,
                  foregroundColor: selectedCategory == 'Hamburguesa' ? Colors.white : Colors.black,
                  side: BorderSide(color: Color(0xFF0066CC)),
                ),
                onPressed: () => setState(() => selectedCategory = 'Hamburguesa'),
              ),
              ElevatedButton.icon(
                icon: Icon(Icons.icecream),
                label: Text('Postres'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedCategory == 'Postres' ? Color(0xFF0066CC) : Colors.white,
                  foregroundColor: selectedCategory == 'Postres' ? Colors.white : Colors.black,
                  side: BorderSide(color: Color(0xFF0066CC)),
                ),
                onPressed: () => setState(() => selectedCategory = 'Postres'),
              ),
            ],
          ),
          SizedBox(height: 32),
          Text('Promociones', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: promoColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
                  child: Image.network(
                    promoImg,
                    width: 140,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      promoText,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
