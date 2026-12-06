import 'package:flutter/material.dart';

void main() => runApp(const SeyalanApp());

const brand = Color(0xFF126B45);
const ink = Color(0xFF17352A);

class SeyalanApp extends StatelessWidget {
  const SeyalanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SEYALAN 360',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        scaffoldBackgroundColor: const Color(0xFFF6F8F6),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: brand, foregroundColor: Colors.white,
          centerTitle: false, elevation: 0,
        ),
      ),
      home: const MainShell(),
    );
  }
}

class ServiceItem {
  final String name, subtitle, icon;
  const ServiceItem(this.name, this.subtitle, this.icon);
}

const services = [
  ServiceItem('வாகன வாடகை', 'டிராக்டர், JCB, கார், லாரி', '🚜'),
  ServiceItem('ஓட்டுநர்கள்', 'டிரைவர் மற்றும் ஆபரேட்டர்கள்', '🧑‍✈️'),
  ServiceItem('விவசாயக் கடைகள்', 'விதை, உரம், கருவிகள்', '🌱'),
  ServiceItem('விளைபொருள் விலை', 'நெல், மக்காச்சோளம் மற்றும் பல', '🌾'),
  ServiceItem('உள்ளூர் சேவைகள்', 'எலக்ட்ரீஷியன், பிளம்பர், மேஸ்திரி', '🛠️'),
  ServiceItem('மெக்கானிக்', 'கார், டிராக்டர், லாரி', '🔧'),
];

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [HomePage(), ExplorePage(), BookingPage(), AccountPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'முகப்பு'),
          NavigationDestination(icon: Icon(Icons.search), label: 'தேடல்'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Booking'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'கணக்கு'),
        ],
      ),
    );
  }
}


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedTaluk = 'அரியலூர்';
  final villageController = TextEditingController();

  @override
  void dispose() {
    villageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 158,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsetsDirectional.only(
                start: 18, bottom: 16),
            title: const Text(
              'SEYALAN 360',
              style: TextStyle(
                  fontWeight: FontWeight.w900, letterSpacing: .5),
            ),
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [brand, Color(0xFF1E9870)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const SafeArea(
                child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Icon(Icons.public,
                        size: 76, color: Colors.white24),
                  ),
                ),
              ),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            )
          ],
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'உங்கள் ஊர், உங்கள் வாய்ப்பு!',
                  style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: ink),
                ),
                const SizedBox(height: 4),
                Text(
                  'அரியலூர் மாவட்ட சேவைகள்',
                  style: TextStyle(color: Colors.grey.shade700),
                ),

                const SizedBox(height: 16),

                // LOCATION SELECTION
                Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.location_on, color: brand),
                            SizedBox(width: 8),
                            Text(
                              'உங்கள் ஊரைத் தேர்வு செய்யுங்கள்',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        const Text('மாவட்டம்'),
                        const SizedBox(height: 6),

                        DropdownButtonFormField<String>(
                          value: 'அரியலூர்',
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.map_outlined),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'அரியலூர்',
                              child: Text('அரியலூர்'),
                            ),
                          ],
                          onChanged: (value) {},
                        ),

                        const SizedBox(height: 12),

                        const Text('வட்டம்'),
                        const SizedBox(height: 6),

                        DropdownButtonFormField<String>(
                          value: selectedTaluk,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.location_city),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'அரியலூர்',
                              child: Text('அரியலூர்'),
                            ),
                            DropdownMenuItem(
                              value: 'செந்துறை',
                              child: Text('செந்துறை'),
                            ),
                            DropdownMenuItem(
                              value: 'உடையார்பாளையம்',
                              child: Text('உடையார்பாளையம்'),
                            ),
                            DropdownMenuItem(
                              value: 'ஆண்டிமடம்',
                              child: Text('ஆண்டிமடம்'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedTaluk = value;
                              });
                            }
                          },
                        ),

                        const SizedBox(height: 12),

                        const Text('கிராமம்'),
                        const SizedBox(height: 6),

                        TextField(
                          controller: villageController,
                          decoration: const InputDecoration(
                            hintText: 'உங்கள் கிராமத்தின் பெயர்',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.home_outlined),
                          ),
                        ),

                        const SizedBox(height: 14),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brand,
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: () {
                              if (villageController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('கிராமத்தின் பெயரை உள்ளிடுங்கள்'),
                                  ),
                                );
                                return;
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'தேர்வு: $selectedTaluk - ${villageController.text.trim()}',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text('ஊரைத் தேர்வு செய்'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                TextField(
                  decoration: InputDecoration(
                    hintText: 'எதைத் தேடுகிறீர்கள்?',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  'சேவைகள்',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                final s = services[i];
                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ListingPage(title: s.name),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                          color: const Color(0xFFE5ECE7)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.icon,
                            style: const TextStyle(fontSize: 30)),
                        const Spacer(),
                        Text(
                          s.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          s.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: services.length,
            ),
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.18,
            ),
          ),
        ),

        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'உங்கள் சேவையையும் பதிவு செய்யுங்கள்',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'வாகனம், கடை அல்லது தொழில் சேவையை மக்களிடம் கொண்டு செல்லுங்கள்.',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}


class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('சேவைகளைத் தேடுங்கள்')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Text('உங்களுக்கு தேவையான பிரிவைத் தேர்வு செய்யுங்கள்', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      ...services.map((s) => Card(
        child: ListTile(
          leading: Text(s.icon, style: const TextStyle(fontSize: 27)),
          title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(s.subtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ListingPage(title: s.name))),
        ),
      )),
    ]),
  );
}

class ListingPage extends StatelessWidget {
  final String title;
  const ListingPage({super.key, required this.title});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('இந்தப் பிரிவில் பதிவுகள் விரைவில் சேர்க்கப்படும்.'))),
      const SizedBox(height: 8),
      const Text('இது ஆரம்ப Demo. உண்மையான கடைகள் மற்றும் சேவை வழங்குநர்களின் விவரங்கள் சரிபார்ப்புக்குப் பிறகு இணைக்கப்படும்.'),
    ]),
  );
}

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('எனது Booking')),
    body: const Center(child: Padding(
      padding: EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.event_note_outlined, size: 64, color: brand),
        SizedBox(height: 12),
        Text('இன்னும் Booking இல்லை', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        SizedBox(height: 6),
        Text('சேவையைத் தேர்வு செய்து Booking கோரிக்கை அனுப்பலாம்.', textAlign: TextAlign.center),
      ]),
    )),
  );
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('கணக்கு')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const CircleAvatar(radius: 34, child: Icon(Icons.person, size: 36)),
      const SizedBox(height: 12),
      const Center(child: Text('SEYALAN 360 பயனர்', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
      const SizedBox(height: 18),
      const Card(child: ListTile(leading: Icon(Icons.person_add_alt_1), title: Text('பயனர் பதிவு'), subtitle: Text('Login மற்றும் OTP வசதி அடுத்த கட்டத்தில் இணைக்கப்படும்'))),
      const Card(child: ListTile(leading: Icon(Icons.storefront), title: Text('சேவை வழங்குநர் பதிவு'))),
      const Card(child: ListTile(leading: Icon(Icons.verified_user_outlined), title: Text('நிர்வாக சரிபார்ப்பு'))),
      const Padding(padding: EdgeInsets.all(12), child: Text('குறிப்பு: இது ஆரம்ப வடிவமைப்பு. உண்மையான கணக்குகள், தகவல் சேமிப்பு, Booking மற்றும் Admin கட்டுப்பாடுகளுக்கு பாதுகாப்பான backend இணைக்கப்பட வேண்டும்.', textAlign: TextAlign.center)),
    ]),
  );
}
