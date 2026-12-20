import 'package:material_ui/material_ui.dart';

void main() => runApp(const CartDemo());

class CartDemo extends StatefulWidget {
  const CartDemo({super.key});
  @override
  State<CartDemo> createState() => _CartDemoState();
}

class _CartDemoState extends State<CartDemo> {
  final count = ValueNotifier<int>(0);
  bool showPrice = false;
  @override
  void dispose() {
    count.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => MaterialApp(home: Scaffold(body: Center(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      ValueListenableBuilder<int>(valueListenable: count,
        builder: (_,n,child) => Text('Items: $n')),
      TextButton(onPressed: () => count.value++, child: const Text('Add')),
      TextButton(onPressed: () => setState(() => showPrice = !showPrice),
        child: const Text('Toggle price')),
      if (showPrice) ValueListenableBuilder<int>(valueListenable: count,
        builder: (_,n,child) => Text('Total: ${n * 3} EUR')),
    ]),
  )));
}
