import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/product.dart';

class PackBuilderScreen extends StatefulWidget {
  final void Function(List<Product> selectedProducts) onConfirmPack;

  const PackBuilderScreen({
    super.key,
    required this.onConfirmPack,
  });

  @override
  State<PackBuilderScreen> createState() => _PackBuilderScreenState();
}

class _PackBuilderScreenState extends State<PackBuilderScreen> {
  final List<Product> _selected = [];
  static const int _packSize = 5;

  List<Product> get _singleProducts =>
      kProducts.where((p) => p.id != 'tp_pack_x5').toList();

  double get _rawTotal => _selected.fold(0, (sum, p) => sum + p.price);
  double get _discountedTotal =>
      _selected.length == _packSize ? _rawTotal * 0.80 : _rawTotal;

  void _toggleProduct(Product product) {
    setState(() {
      if (_selected.contains(product)) {
        _selected.remove(product);
      } else if (_selected.length < _packSize) {
        _selected.add(product);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isComplete = _selected.length == _packSize;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text(
          'Arma tu Pack x5',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF111111),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Elige 5 proteínas y ahorra 20%',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: _selected.length / _packSize,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                  backgroundColor: Colors.white24,
                  color: const Color(0xFF00A9B7),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_selected.length} de $_packSize seleccionados',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ..._singleProducts.map((product) {
            final selected = _selected.contains(product);
            return Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: selected ? product.accentColor : Colors.grey.shade200,
                  width: selected ? 2 : 1,
                ),
              ),
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                onTap: () => _toggleProduct(product),
                leading: CircleAvatar(
                  backgroundColor: product.accentColor,
                  child: Icon(
                    product.category == PetCategory.dog
                        ? Icons.pets
                        : Icons.cruelty_free,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                title: Text(
                  product.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('\$${product.price.toStringAsFixed(0)} COP'),
                trailing: Icon(
                  selected ? Icons.check_circle : Icons.add_circle_outline,
                  color: selected ? product.accentColor : Colors.grey,
                ),
              ),
            );
          }),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Text('Total del pack'),
                  const Spacer(),
                  if (isComplete)
                    Text(
                      '\$${_rawTotal.toStringAsFixed(0)}',
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.black45,
                        fontSize: 13,
                      ),
                    ),
                  const SizedBox(width: 8),
                  Text(
                    '\$${_discountedTotal.toStringAsFixed(0)} COP',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor:
                      isComplete ? const Color(0xFF00A9B7) : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: isComplete
                    ? () {
                        widget.onConfirmPack(_selected);
                        Navigator.pop(context);
                      }
                    : null,
                child: Text(
                  isComplete
                      ? 'Agregar Pack x5 al carrito'
                      : 'Selecciona ${_packSize - _selected.length} más',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}