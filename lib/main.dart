import 'package:flutter/material.dart';

void main() => runApp(const BarberAppointmentApp());

const lime = Color(0xFFC7F36A);
const ink = Color(0xFF101114);
const panel = Color(0xFF1C1E23);
const muted = Color(0xFFA2A3AA);

class BarberAppointmentApp extends StatelessWidget {
  const BarberAppointmentApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'BARBER APPOINTMENT',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ink,
      colorScheme: const ColorScheme.dark(primary: lime, surface: panel),
      useMaterial3: true,
      fontFamily: 'Roboto',
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: panel,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        hintStyle: const TextStyle(color: muted),
      ),
    ),
    home: const MainShell(),
  );
}

class Barber {
  final String name, area, category, emoji;
  final double rating;
  final List<Service> services;
  const Barber(this.name, this.area, this.category, this.emoji, this.rating, this.services);
}
class Service {
  final String name;
  final int price;
  const Service(this.name, this.price);
}
class Booking {
  final Barber barber;
  final Service service;
  final DateTime date;
  final String time;
  Booking(this.barber, this.service, this.date, this.time);
}

const barbers = [
  Barber('Black Crown', 'Cabecera, Bucaramanga', 'Premium', '👑', 4.9, [
    Service('Corte clásico', 25000), Service('Fade premium', 35000), Service('Corte + barba', 45000)]),
  Barber('Urban Cuts', 'Piedecuesta', 'Moderna', '✂️', 4.8, [
    Service('Corte moderno', 30000), Service('Fade', 32000), Service('Barba', 18000)]),
  Barber('Old School', 'Centro, Bucaramanga', 'Clásica', '💈', 4.7, [
    Service('Corte tradicional', 20000), Service('Corte + barba', 35000)]),
  Barber('Fresh Studio', 'Floridablanca', 'Moderna', '⚡', 4.9, [
    Service('Corte fresh', 28000), Service('Diseño', 35000), Service('Barba', 18000)]),
];

String money(int n) => '\$${n.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int tab = 0;
  final List<Booking> bookings = [];
  String filter = 'Todas';
  String search = '';

  void go(int i) => setState(() => tab = i);
  void openBarber(Barber barber) => Navigator.push(context, MaterialPageRoute(
    builder: (_) => BarberDetailPage(barber: barber, onBook: (service) => _book(barber, service))));
  void _book(Barber barber, Service service) async {
    final result = await Navigator.push<Booking>(context, MaterialPageRoute(
      builder: (_) => BookingPage(barber: barber, service: service)));
    if (result != null && mounted) {
      setState(() { bookings.add(result); tab = 2; });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('¡Tu cita quedó reservada!')));
    }
  }

  @override Widget build(BuildContext context) {
    final pages = [
      HomePage(onExplore: () => go(1), onOpen: openBarber, bookings: bookings),
      ExplorePage(onOpen: openBarber, filter: filter, onFilter: (v) => setState(() => filter = v),
        search: search, onSearch: (v) => setState(() => search = v)),
      AppointmentsPage(bookings: bookings, onCancel: (b) => setState(() => bookings.remove(b))),
      const ProfilePage(),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab, onDestinationSelected: go,
        backgroundColor: const Color(0xFF17181C), indicatorColor: lime.withOpacity(.15),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Explorar'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'Mis citas'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ]),
    );
  }
}

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});
  @override Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(20, 14, 20, 16),
    child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('YOUR STYLE. YOUR TIME.', style: TextStyle(color: lime, fontSize: 10, letterSpacing: 2.4, fontWeight: FontWeight.w800)),
        SizedBox(height: 4),
        Text('BARBER APPOINTMENT.', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, letterSpacing: -.5)),
      ])),
      CircleAvatar(backgroundColor: panel, child: Icon(Icons.person_outline, color: lime)),
    ]),
  );
}

class HomePage extends StatelessWidget {
  final VoidCallback onExplore;
  final ValueChanged<Barber> onOpen;
  final List<Booking> bookings;
  const HomePage({super.key, required this.onExplore, required this.onOpen, required this.bookings});
  @override Widget build(BuildContext context) => ListView(padding: EdgeInsets.zero, children: [
    const BrandHeader(),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Container(
      padding: const EdgeInsets.all(20), decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22), gradient: const LinearGradient(colors: [lime, Color(0xFF91B83C)])),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('ES HORA DE RENOVARTE', style: TextStyle(color: ink, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        const SizedBox(height: 10),
        const Text('Tu próximo look\ncomienza aquí.', style: TextStyle(color: ink, fontSize: 29, fontWeight: FontWeight.w900, height: 1.05)),
        const SizedBox(height: 8),
        const Text('Encuentra tu barbería ideal y reserva.', style: TextStyle(color: ink, fontSize: 12)),
        const SizedBox(height: 18),
        FilledButton(onPressed: onExplore, style: FilledButton.styleFrom(backgroundColor: ink, foregroundColor: Colors.white), child: const Text('ENCONTRAR BARBERÍA  ↗')),
      ]),
    )),
    Padding(padding: const EdgeInsets.fromLTRB(18, 24, 18, 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      const Text('Barberías destacadas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      TextButton(onPressed: onExplore, child: const Text('Ver todas', style: TextStyle(color: lime))),
    ])),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: GridView.builder(
      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: 2,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .91),
      itemBuilder: (_, i) => BarberCard(barber: barbers[i], onTap: () => onOpen(barbers[i])))),
    if (bookings.isNotEmpty) Padding(padding: const EdgeInsets.all(16), child: _Panel(child: Row(children: [
      const Icon(Icons.event_available, color: lime, size: 30), const SizedBox(width: 12),
      Expanded(child: Text('Tienes ${bookings.length} cita(s) reservada(s).', style: const TextStyle(fontWeight: FontWeight.w700))),
    ]))),
    const SizedBox(height: 20),
  ]);
}

class _Panel extends StatelessWidget {
  final Widget child;
  const _Panel({required this.child});
  @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF303138))), child: child);
}

class BarberCard extends StatelessWidget {
  final Barber barber; final VoidCallback onTap;
  const BarberCard({super.key, required this.barber, required this.onTap});
  @override Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: _Panel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: Container(width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), gradient: const LinearGradient(colors: [Color(0xFF49413A), Color(0xFF17191D)])), child: Center(child: Text(barber.emoji, style: const TextStyle(fontSize: 42))))),
    const SizedBox(height: 9), Text(barber.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
    const SizedBox(height: 3), Text(barber.area, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: muted, fontSize: 10)),
    const SizedBox(height: 6), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text('★ ${barber.rating}', style: const TextStyle(fontSize: 11)),
      Text('Desde ${money(barber.services.map((s) => s.price).reduce((a,b) => a < b ? a : b))}', style: const TextStyle(color: lime, fontSize: 10, fontWeight: FontWeight.bold)),
    ]),
  ])));
}

class ExplorePage extends StatelessWidget {
  final ValueChanged<Barber> onOpen; final String filter, search;
  final ValueChanged<String> onFilter, onSearch;
  const ExplorePage({super.key, required this.onOpen, required this.filter, required this.onFilter, required this.search, required this.onSearch});
  @override Widget build(BuildContext context) {
    final items = barbers.where((b) => (filter == 'Todas' || b.category == filter) &&
      ('${b.name} ${b.area}'.toLowerCase().contains(search.toLowerCase()))).toList();
    return ListView(padding: const EdgeInsets.fromLTRB(16, 20, 16, 20), children: [
      const Text('Explorar barberías', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5), const Text('Encuentra el lugar perfecto para tu estilo.', style: TextStyle(color: muted, fontSize: 12)),
      const SizedBox(height: 18),
      TextField(onChanged: onSearch, decoration: const InputDecoration(hintText: 'Buscar barbería o sector...', prefixIcon: Icon(Icons.search))),
      const SizedBox(height: 14),
      SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: ['Todas','Premium','Clásica','Moderna'].map((f) => Padding(
        padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(f), selected: filter == f,
          selectedColor: lime, labelStyle: TextStyle(color: filter == f ? ink : Colors.white), onSelected: (_) => onFilter(f)))).toList())),
      const SizedBox(height: 14),
      if (items.isEmpty) const Padding(padding: EdgeInsets.all(30), child: Text('No encontramos barberías con esa búsqueda.', textAlign: TextAlign.center, style: TextStyle(color: muted))),
      GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .91),
        itemBuilder: (_, i) => BarberCard(barber: items[i], onTap: () => onOpen(items[i]))),
    ]);
  }
}

class BarberDetailPage extends StatelessWidget {
  final Barber barber; final ValueChanged<Service> onBook;
  const BarberDetailPage({super.key, required this.barber, required this.onBook});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Barbería'), backgroundColor: ink),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      Container(height: 170, decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: [Color(0xFF49413A), Color(0xFF17191D)])),
        child: Center(child: Text(barber.emoji, style: const TextStyle(fontSize: 68)))),
      const SizedBox(height: 18), Text(barber.name, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5), Text('📍 ${barber.area}  ·  ${barber.category}', style: const TextStyle(color: muted, fontSize: 12)),
      const SizedBox(height: 8), Text('★ ${barber.rating}  ·  Valoración de demostración', style: const TextStyle(color: lime)),
      const SizedBox(height: 25), const Text('Nuestros servicios', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      ...barber.services.map((s) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _Panel(child: Row(children: [
        const CircleAvatar(backgroundColor: Color(0xFF30352A), child: Icon(Icons.content_cut, color: lime)),
        const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(money(s.price), style: const TextStyle(color: lime, fontSize: 12)),
        ])),
        FilledButton(onPressed: () => onBook(s), style: FilledButton.styleFrom(backgroundColor: lime, foregroundColor: ink), child: const Text('Reservar')),
      ])))),
      const SizedBox(height: 10), const Text('El pago se realiza directamente en la barbería.', style: TextStyle(color: muted, fontSize: 12), textAlign: TextAlign.center),
    ]));
}

class BookingPage extends StatefulWidget {
  final Barber barber; final Service service;
  const BookingPage({super.key, required this.barber, required this.service});
  @override State<BookingPage> createState() => _BookingPageState();
}
class _BookingPageState extends State<BookingPage> {
  DateTime date = DateTime.now();
  String time = '09:00';
  final times = ['09:00','10:00','11:00','12:00','14:00','15:00','16:00','17:00','18:00'];
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Reserva tu cita'), backgroundColor: ink),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('Elige cómo y cuándo', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 18), _Panel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('BARBERÍA', style: TextStyle(color: muted, fontSize: 10)), const SizedBox(height: 5), Text(widget.barber.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 13), const Text('SERVICIO', style: TextStyle(color: muted, fontSize: 10)), const SizedBox(height: 5), Text(widget.service.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 13), Text(money(widget.service.price), style: const TextStyle(color: lime, fontSize: 18, fontWeight: FontWeight.w900)),
      ])),
      const SizedBox(height: 22), const Text('Selecciona la fecha', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), OutlinedButton.icon(onPressed: () async {
        final d = await showDatePicker(context: context, initialDate: date, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 90)),
          builder: (context, child) => Theme(data: ThemeData.dark().copyWith(colorScheme: const ColorScheme.dark(primary: lime, onPrimary: ink, surface: panel)), child: child!));
        if (d != null) setState(() => date = d);
      }, icon: const Icon(Icons.calendar_month, color: lime), label: Text('${date.day.toString().padLeft(2,'0')}/${date.month.toString().padLeft(2,'0')}/${date.year}'), style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(15))),
      const SizedBox(height: 22), const Text('Selecciona la hora', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 10), Wrap(spacing: 9, runSpacing: 9, children: times.map((t) => ChoiceChip(label: Text(t), selected: time == t, selectedColor: lime,
        labelStyle: TextStyle(color: time == t ? ink : Colors.white), onSelected: (_) => setState(() => time = t))).toList()),
      const SizedBox(height: 24), _Panel(child: const Row(children: [Icon(Icons.payments_outlined, color: lime), SizedBox(width: 10), Expanded(child: Text('Pagarás directamente en la barbería.', style: TextStyle(fontSize: 12)))])),
      const SizedBox(height: 20), SizedBox(height: 52, child: FilledButton(onPressed: () => Navigator.pop(context, Booking(widget.barber, widget.service, date, time)),
        style: FilledButton.styleFrom(backgroundColor: lime, foregroundColor: ink), child: const Text('CONFIRMAR RESERVA', style: TextStyle(fontWeight: FontWeight.w900)))),
      const SizedBox(height: 8), const Text('Prototipo: los horarios son de ejemplo y todavía no se verifican con la barbería.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 10)),
    ]));
}

class AppointmentsPage extends StatelessWidget {
  final List<Booking> bookings; final ValueChanged<Booking> onCancel;
  const AppointmentsPage({super.key, required this.bookings, required this.onCancel});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('Mis citas', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
    const SizedBox(height: 5), const Text('Aquí puedes consultar tus reservas.', style: TextStyle(color: muted, fontSize: 12)),
    const SizedBox(height: 18),
    if (bookings.isEmpty) _Panel(child: Column(children: [
      const Icon(Icons.calendar_month_outlined, color: lime, size: 48), const SizedBox(height: 12),
      const Text('Todavía no tienes citas', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 5), const Text('Explora barberías y reserva tu primer corte.', style: TextStyle(color: muted, fontSize: 12)),
    ])),
    ...bookings.map((b) => Padding(padding: const EdgeInsets.only(bottom: 12), child: _Panel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(b.barber.name, style: const TextStyle(fontWeight: FontWeight.w800))), const Text('RESERVADA', style: TextStyle(color: lime, fontSize: 10, fontWeight: FontWeight.bold))]),
      const SizedBox(height: 8), Text(b.service.name, style: const TextStyle(color: muted, fontSize: 12)),
      const SizedBox(height: 8), Text('📅 ${b.date.day}/${b.date.month}/${b.date.year}   ·   🕒 ${b.time}'),
      const SizedBox(height: 8), Text(money(b.service.price), style: const TextStyle(color: lime, fontWeight: FontWeight.bold)),
      Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => onCancel(b), child: const Text('Cancelar cita', style: TextStyle(color: Colors.redAccent)))),
    ])))),
  ]);
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('Mi perfil', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
    const SizedBox(height: 20), _Panel(child: const Column(children: [
      CircleAvatar(radius: 34, backgroundColor: Color(0xFF30352A), child: Icon(Icons.person, color: lime, size: 38)),
      SizedBox(height: 12), Text('Usuario de prueba', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      SizedBox(height: 5), Text('Cliente BARBER APPOINTMENT', style: TextStyle(color: muted, fontSize: 12)),
    ])),
    const SizedBox(height: 15), _Panel(child: const Column(children: [
      ListTile(contentPadding: EdgeInsets.zero, leading: Icon(Icons.location_on_outlined, color: lime), title: Text('Zona de lanzamiento'), subtitle: Text('Bucaramanga y área metropolitana')),
      Divider(color: Color(0xFF34353B)),
      ListTile(contentPadding: EdgeInsets.zero, leading: Icon(Icons.payments_outlined, color: lime), title: Text('Método de pago'), subtitle: Text('Pago directamente en la barbería')),
      Divider(color: Color(0xFF34353B)),
      ListTile(contentPadding: EdgeInsets.zero, leading: Icon(Icons.info_outline, color: lime), title: Text('Versión'), subtitle: Text('Prototipo 1.0')),
    ])),
    const SizedBox(height: 25), const Center(child: Text('BARBER APPOINTMENT © 2026', style: TextStyle(color: muted, fontSize: 10))),
  ]);
}
