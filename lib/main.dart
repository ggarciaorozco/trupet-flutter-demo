import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/mock_data.dart';
import 'models/product.dart';
import 'screens/auth_screen.dart';
import 'screens/pack_builder_screen.dart';
import 'screens/product_detail_screen.dart';
import 'services/storage_service.dart';
import 'widgets/modern.dart';
import 'widgets/bento_showcase.dart';

const ink = Color(0xFF121212);
const muted = Color(0xFF5F5F5F);
const soft = Color(0xFFF5F5F5);
const aqua = Color(0xFF1FFFEC);
const orange = Color(0xFFEC6208);
const purple = Color(0xFF9C3FB5);
const mint = Color(0xFFE6FAF7);
const teal = Color(0xFFA9E5DC);

String cop(num v) =>
    '\$${v.round().toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';

void main() => runApp(const TruPetApp());

class TruPetApp extends StatelessWidget {
  const TruPetApp({super.key});

  @override
  Widget build(BuildContext context) {
    const square = StadiumBorder();
    return MaterialApp(
      title: 'TruPet Kitchen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Assistant',
        colorScheme: ColorScheme.fromSeed(seedColor: ink)
            .copyWith(primary: ink, onPrimary: Colors.white, surface: Colors.white),
        scaffoldBackgroundColor: Colors.white,
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(shape: square, minimumSize: const Size(48, 48)),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            shape: square,
            minimumSize: const Size(48, 48),
            side: const BorderSide(color: ink, width: 1.5),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _storage = StorageService();
  final _catalogKey = GlobalKey();
  final _scroll = ScrollController();
  List<CartItem> _cart = [];
  List<PastOrder> _orders = [];
  PetCategory _filter = PetCategory.all;
  bool _subscribe = false;
  String? _user;
  String _frequency = '30 días';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final cart = await _storage.loadCart();
    final orders = await _storage.loadOrders();
    final prefs = await SharedPreferences.getInstance();
    final user = prefs.getString('trupet_session');
    if (mounted) {
      setState(() {
        _cart = cart;
        _orders = orders;
        _user = user;
      });
    }
  }

  int get _count => _cart.fold(0, (s, i) => s + i.quantity);
  double get _total => _cart.fold(0, (s, i) => s + i.subtotal);

  void _add(Product p, {int qty = 1, bool? sub, bool inPack = false}) {
    final isSub = sub ?? _subscribe;
    final i = _cart.indexWhere((e) =>
        e.product.id == p.id && e.isSubscription == isSub && e.inPack == inPack);
    setState(() {
      if (i < 0) {
        _cart.add(CartItem(product: p, quantity: qty, isSubscription: isSub, inPack: inPack));
      } else {
        _cart[i].quantity += qty;
      }
    });
    _storage.saveCart(_cart);
  }

  void _notify(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text), behavior: SnackBarBehavior.floating));
  }

  void _addAndNotify(Product p) {
    _add(p);
    _notify('${p.name} está en tu carrito');
  }

  void _goToCatalog({PetCategory? filter}) {
    if (filter != null) {
      setState(() => _filter = filter);
    }
    final ctx = _catalogKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _openPackBuilder() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PackBuilderScreen(onConfirmPack: (list) {
          for (final p in list) {
            _add(p, sub: false, inPack: true);
          }
        }),
      ),
    );
  }

  Future<void> _account() async {
    if (_user != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('trupet_session');
      if (!mounted) return;
      setState(() => _user = null);
      _notify('Cerraste sesión');
      return;
    }
    final name = await Navigator.push<String>(
        context, MaterialPageRoute(builder: (_) => const AuthScreen()));
    if (name == null || !mounted) return;
    setState(() => _user = name);
    _notify('Hola, $name');
  }

  void _reorder() {
    for (final item in _orders.first.items) {
      _add(item.product, qty: item.quantity, sub: item.isSubscription);
    }
    _openCart();
  }

  void _checkout() {
    final order = PastOrder(
      id: 'TP-${DateTime.now().millisecondsSinceEpoch % 10000}',
      date: MaterialLocalizations.of(context).formatShortDate(DateTime.now()),
      frequency: _cart.any((i) => i.isSubscription) ? 'Cada $_frequency' : 'Compra única',
      status: 'En preparación',
      items: List.of(_cart),
    );
    setState(() {
      _orders.insert(0, order);
      _cart = [];
    });
    _storage.saveCart(_cart);
    _storage.saveOrders(_orders);
    Navigator.pop(context);
    _notify('Pedido ${order.id} simulado con éxito');
  }

  void _openCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => StatefulBuilder(
        builder: (context, refresh) {
          void change(CartItem item, int delta) {
            setState(() {
              item.quantity += delta;
              if (item.quantity <= 0) _cart.remove(item);
            });
            _storage.saveCart(_cart);
            refresh(() {});
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _title('Tu carrito'),
                  if (_cart.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Text('Aún no tienes snacks. Elige uno del catálogo.'),
                    ),
                  for (final item in _cart)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Image.asset('assets/images/${item.product.id}.jpg', width: 52),
                      title: Text(item.product.name),
                      subtitle: Text(
                          '${cop(item.subtotal)}${item.isSubscription ? ' · suscripción' : ''}${item.inPack ? ' · pack' : ''}'),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(
                            tooltip: 'Quitar uno',
                            onPressed: () => change(item, -1),
                            icon: const Icon(Icons.remove)),
                        Text('${item.quantity}'),
                        IconButton(
                            tooltip: 'Agregar uno',
                            onPressed: () => change(item, 1),
                            icon: const Icon(Icons.add)),
                      ]),
                    ),
                  if (_cart.isNotEmpty) ...[
                    const Divider(height: 32),
                    _title('Total ${cop(_total)} COP'),
                    const SizedBox(height: 12),
                    FilledButton(onPressed: _checkout, child: const Text('Finalizar compra (demo)')),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _title(String text) => Text(text,
      style: const TextStyle(fontSize: 26, height: 1.2, fontWeight: FontWeight.w600, color: ink));

  Widget _section(Widget child, {Color color = Colors.transparent, Key? key}) => Material(
        key: key,
        color: color,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        ),
      );

  Widget _hero(bool wide) {
    final main = Bento(
      height: wide ? 500 : 420,
      colors: const [Color(0xFF1FFFEC), Color(0xFFD9FBF6), Colors.white],
      child: Stack(children: [
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: AnimatedBuilder(
            animation: _scroll,
            builder: (context, child) {
              final still = MediaQuery.disableAnimationsOf(context);
              final offset = still || !_scroll.hasClients ? 0.0 : _scroll.offset;
              return Transform.translate(
                  offset: Offset(0, (offset * 0.3).clamp(0.0, 120.0)), child: child);
            },
            child: Image.asset('assets/images/hero.png',
                height: wide ? 370 : 280, semanticLabel: 'Cachorro dachshund'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Nutrición real,\n100% natural',
              style: TextStyle(
                  fontSize: wide ? 48 : 34, height: 1.05, fontWeight: FontWeight.w700)),
        ),
      ]),
    );

    final stat = Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: neu(28),
      child: const Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(children: [
            Text('50 mil+', style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700)),
            Text('peludos ya nos probaron'),
          ]),
        ),
      ),
    );
    final cta = Bento(
      height: 150,
      colors: const [Color(0xFFFF8A2B), Color(0xFFD94F00)],
      onTap: () => _goToCatalog(),
      child: const Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(children: [
            Icon(Icons.arrow_downward, color: Colors.white, size: 32),
            SizedBox(height: 8),
            Text('Ver snacks',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
          ]),
        ),
      ),
    );
    const claim = Bento(
      height: 168,
      colors: [Color(0xFF121212), Color(0xFF12453F)],
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text('Sin aditivos.\nLiofilizados.\nAltos en proteína.',
                style: TextStyle(
                    color: Colors.white, fontSize: 24, height: 1.3, fontWeight: FontWeight.w600)),
          ),
        ),
      ),
    );

    return _section(wide
        ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 2, child: main),
            const SizedBox(width: 16),
            Expanded(
              child: Column(children: [
                stat,
                const SizedBox(height: 16),
                claim,
                const SizedBox(height: 16),
                cta,
              ]),
            ),
          ])
        : Column(children: [
            main,
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: stat),
              const SizedBox(width: 16),
              Expanded(child: cta),
            ]),
            const SizedBox(height: 16),
            const SizedBox(width: double.infinity, child: claim),
          ]));
  }

  Widget _card(Product p, double width) {
    final price = _subscribe ? p.price * 0.85 : p.price;
    final before = _subscribe ? p.price : p.originalPrice;
    return Container(
      width: width,
      padding: const EdgeInsets.all(12),
      decoration: neu(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailScreen(product: p, onAddToCart: () => _add(p)),
              ),
            ),
            child: AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset('assets/images/${p.id}.jpg', fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: Text(p.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 16, height: 1.2, fontWeight: FontWeight.w700)),
          ),
          SizedBox(
            height: 28,
            child: FittedBox(
              alignment: Alignment.centerLeft,
              fit: BoxFit.scaleDown,
              child: Row(children: [
                Text(cop(price), style: const TextStyle(fontSize: 18)),
                if (before != null) ...[
                  const SizedBox(width: 6),
                  Text(cop(before),
                      style: const TextStyle(color: muted, decoration: TextDecoration.lineThrough)),
                  const SizedBox(width: 6),
                  ColoredBox(
                    color: aqua,
                    child: Text(' -${((1 - price / before) * 100).round()}% ',
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                ],
              ]),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton.filled(
              tooltip: 'Agregar al carrito',
              style: IconButton.styleFrom(backgroundColor: ink, foregroundColor: Colors.white),
              onPressed: () => _addAndNotify(p),
              icon: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }

  Widget _catalog() {
    const labels = {PetCategory.all: 'Todos', PetCategory.dog: 'Perros', PetCategory.cat: 'Gatos'};
    final items = kProducts
        .where((p) =>
            _filter == PetCategory.all || p.category == _filter || p.id == 'tp_pack_x5')
        .toList();
    return _section(
      key: _catalogKey,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title('Snacks para tu peludo'),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final e in labels.entries)
              ChoiceChip(
                label: Text(e.value),
                selected: _filter == e.key,
                showCheckmark: false,
                selectedColor: ink,
                labelStyle: TextStyle(color: _filter == e.key ? Colors.white : ink),
                onSelected: (_) => setState(() => _filter = e.key),
              ),
          ]),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Suscribirme y pagar 15% menos'),
            subtitle: const Text('Pausas o cancelas cuando quieras.'),
            value: _subscribe,
            onChanged: (v) => setState(() => _subscribe = v),
          ),
          if (_subscribe)
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final f in ['30 días', '45 días', '2 meses', '3 meses'])
                ChoiceChip(
                  label: Text('Cada $f'),
                  selected: _frequency == f,
                  onSelected: (_) => setState(() => _frequency = f),
                ),
            ]),
          const SizedBox(height: 20),
          LayoutBuilder(builder: (context, box) {
            final columns = box.maxWidth > 850 ? 3 : 2;
            final width = (box.maxWidth - 16 * (columns - 1)) / columns;
            return Wrap(
                spacing: 16,
                runSpacing: 32,
                children: [for (final p in items) _card(p, width)]);
          }),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 800;
    const benefits = [
      (Icons.eco_outlined, 'Proteína real', 'Solo ingredientes reales, sin rellenos.'),
      (Icons.ac_unit, 'Conserva nutrientes', 'El frío reduce la degradación de vitaminas.'),
      (Icons.backpack_outlined, 'Liviano y práctico', 'Sin agua pesa menos y ocupa menos.'),
    ];
    return Scaffold(
      body: Stack(children: [
        const Positioned.fill(child: Mesh()),
        CustomScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              floating: true,
              snap: true,
              toolbarHeight: 76,
              centerTitle: false,
              backgroundColor: Colors.white.withValues(alpha: 0.6),
              surfaceTintColor: Colors.transparent,
              flexibleSpace: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: const SizedBox.expand(),
                ),
              ),
              shape: const Border(bottom: BorderSide(color: Color(0xFFEAEAEA))),
              title: Image.asset('assets/images/logo.jpg', height: 62, semanticLabel: 'TruPet Kitchen'),
              actions: [
                IconButton(
                  tooltip: _user == null ? 'Iniciar sesión o registrarme' : 'Cerrar sesión ($_user)',
                  onPressed: _account,
                  icon: Icon(_user == null ? Icons.person_outline : Icons.logout),
                ),
                const SizedBox(width: 4),
                FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(backgroundColor: mint, foregroundColor: ink),
                  onPressed: _openCart,
                  icon: Badge(
                    isLabelVisible: _count > 0,
                    label: Text('$_count'),
                    backgroundColor: orange,
                    child: const Icon(Icons.shopping_bag_outlined),
                  ),
                  label: Text(cop(_total)),
                ),
                const SizedBox(width: 12),
              ],
            ),
            SliverToBoxAdapter(
              child: Column(children: [
                Container(
                  width: double.infinity,
                  color: aqua,
                  padding: const EdgeInsets.all(8),
                  child: const Text(
                    'Envíos gratis en compras mayores a \$120.000 (aplica para Bogotá)',
                    textAlign: TextAlign.center,
                  ),
                ),
                if (_orders.isNotEmpty)
                  ListTile(
                    tileColor: soft,
                    title: Text('Tu último pedido: ${_orders.first.id}'),
                    subtitle: Text('${_orders.first.date} · ${cop(_orders.first.total)}'),
                    trailing: TextButton(onPressed: _reorder, child: const Text('Repetir pedido')),
                  ),
                _hero(wide),
                _section(
                  TruPetBentoShowcase(
                    onPackTap: _openPackBuilder,
                    onDogsTap: () => _goToCatalog(filter: PetCategory.dog),
                    onCatsTap: () => _goToCatalog(filter: PetCategory.cat),
                  ),
                ),
                _catalog(),
                _section(
                  color: purple.withValues(alpha: 0.92),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    runSpacing: 16,
                    children: [
                      const Text('Arma tu pack x5\ncon tus proteínas favoritas',
                          style: TextStyle(color: Colors.white, fontSize: 26, height: 1.2)),
                      FilledButton(
                        style: FilledButton.styleFrom(
                            backgroundColor: Colors.white, foregroundColor: ink),
                        onPressed: _openPackBuilder,
                        child: const Text('Elegir mis snacks'),
                      ),
                    ],
                  ),
                ),
                _section(
                  Wrap(spacing: 16, runSpacing: 16, children: [
                    for (final (icon, name, text) in benefits)
                      Container(
                        width: 300,
                        padding: const EdgeInsets.all(12),
                        decoration: neu(),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(icon, color: ink, size: 32),
                          title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text(text),
                        ),
                      ),
                  ]),
                ),
                _section(Glass(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _title('Preguntas frecuentes'),
                      for (final (q, a) in const [
                        ('¿Qué es un producto liofilizado?',
                            'Se le retira el agua a baja temperatura, lo que conserva sabor y nutrientes sin conservantes artificiales.'),
                        ('¿Cómo funciona la suscripción?',
                            'Eliges tus snacks y la frecuencia. Luego puedes cambiar, saltar, pausar o cancelar.'),
                        ('¿Puedo mezclar snacks de perro y gato?', 'Sí, llegan en el mismo envío.'),
                      ])
                        ExpansionTile(
                          tilePadding: EdgeInsets.zero,
                          expandedAlignment: Alignment.centerLeft,
                          childrenPadding: const EdgeInsets.only(bottom: 16),
                          title: Text(q),
                          children: [Text(a)],
                        ),
                    ],
                  ),
                )),
              ]),
            ),
          ],
        ),
      ]),
    );
  }
}