// lib/screens/list_widget.dart

import 'package:flutter/material.dart';

import '../models/models.dart';
// Importamos el modelo renombrado

class ListWidget extends StatefulWidget {
  const ListWidget({super.key});

  @override
  State<ListWidget> createState() => _ListWidgetState();
}

class _ListWidgetState extends State<ListWidget> {
  // Lista que usa el modelo Item
  List<Item> _items = [
    Item(
      // Usamos Item en lugar de Transaction
      id: '1',
      title: 'Supermercado',
      amountUSD: null,
      amountBS: '',
      icon: Icons.shopping_cart,
    ),
    Item(
      id: '2',
      title: '\$25.00',
      amountUSD: '887.50 Bs',
      amountBS: '',
      icon: Icons.local_gas_station,
    ),
    Item(
      id: '3',
      title: 'Gasolina',
      amountUSD: null,
      amountBS: '355.00 Bs',
      icon: Icons.local_gas_station,
    ),
  ];

  // Función para eliminar un ítem
  void _deleteItem(String id) {
    // Función renombrada
    setState(() {
      _items.removeWhere((item) => item.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Gastos'),
        backgroundColor: Colors.blue.shade800,
      ),
      body: ListView.builder(
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final item = _items[index]; // Usamos 'item'

          // Dismissible para deslizar y eliminar
          return Dismissible(
            key: ValueKey(item.id),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.white, size: 30),
            ),
            onDismissed: (direction) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${item.title} eliminado')),
              );
              _deleteItem(item.id);
            },

            child: _buildItemTile(item), // Usamos 'item'
          );
        },
      ),
    );
  }

  // Widget para construir la Fila, ahora recibe un Item
  Widget _buildItemTile(Item item) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 0.5),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),

        leading: Icon(item.icon, color: Colors.blueGrey),

        title: Text(
          item.title,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),

        // Contenido a la derecha (montos y botón)
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Monto en USD (si existe)
            if (item.amountUSD != null)
              Text(
                item.amountUSD!,
                style: const TextStyle(fontSize: 16, color: Colors.black54),
              ),

            // Espacio
            if (item.amountUSD != null && item.amountBS.isNotEmpty)
              const SizedBox(width: 10),

            // Monto en BS
            Text(
              item.amountBS,
              style: TextStyle(
                fontSize: 16,
                fontWeight:
                    item.amountUSD == null
                        ? FontWeight.w500
                        : FontWeight.normal,
                color: item.amountUSD == null ? Colors.black : Colors.black54,
              ),
            ),

            // Botón de Eliminar Explícito
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.title} eliminado')),
                );
                _deleteItem(item.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
