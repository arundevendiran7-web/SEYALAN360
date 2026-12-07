import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const SeyalanApp());
}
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





const Map<String, List<String>> villageData = {
  'அரியலூர்': [
    'Alagiyamanavalam', 'Alanthuraiyarkattali', 'Ameenabath',
    'Andipattakadu', 'Annimangalam', 'Ariyalur (North)',
    'Ariyalur (South)', 'Arunkal', 'Ayan Athur', 'Ayansuthamalli',
    'Chennivanam', 'Chinnapattakadu', 'Elakurichi', 'Elanthakudam',
    'Govindapuram', 'Idayathankudi', 'Iluppaiyur', 'Kadaugur',
    'Kairlabath', 'Kallankurichi', 'Kamarasavalli',
    'Kandirathertham', 'Karaiyavetti', 'Karupilakattalai',
    'Karupursenapatti', 'Kavanoor', 'Keelakavattankurichi',
    'Keelakolathur', 'Keelapalur', 'Kelaiyur',
    'Kovil Esanai (East)', 'Kovil Esanai (West)', 'Kovilur',
    'Kulamanickam (East)', 'Kulamanickam (West)', 'Kuruvadi',
    'Mallur', 'Manjamedu', 'Melapalur', 'Nagamangalam', 'Oriyur',
    'Ottakoil', 'Palinganatham', 'Parpanacherri', 'Periyanagalur',
    'Periyathirukonam', 'Poondi', 'Pottaveli', 'Pudupalayam',
    'Pungankuzi', 'Rayampuram', 'Rettipalyam', 'Sannavur (North)',
    'Sannavur (South)', 'Sathamnagalam', 'Siruvalur', 'Sullankudi',
    'Thelur', 'Thirumalapadi', 'Thirumanur', 'Thuthur',
    'Vadugapalayam', 'Valaja Nagaram', 'Varanavasi', 'Venganoor',
    'Vetriyur', 'Vilankudi', 'Vilupanakurichi',
  ],
  'செந்துறை': [
    'Aananthavadi', 'Alathiyur', 'Asaveerankudikadu',
    'Athanakurichi', 'Ayanthathanur', 'Irumpilikurichi',
    'Keezhamaligai', 'Kilimangalam', 'Kuzhumur', 'Manakudaiyan',
    'Manapathur', 'Maruvathur', 'Nagalkuzhi', 'Nakkampadi',
    'Namangunam', 'Paranam', 'Periyakurichi', 'Pilakurichi',
    'Ponparappi', 'Sannasinallur', 'Sendurai', 'Sirukadambur',
    'Sirukalathur', 'Thalavai (North)', 'Thalavai (South)',
    'Thular', 'Unjini', 'Vanjinapuram',
  ],
  'உடையார்பாளையம்': [
    'Amankkanthondi', 'Ambapur', 'Anaikudam',
    'Angarayanallur (East)', 'Angarayanallur (West)',
    'Cholamadevi', 'Devamangalam', 'Dharmasamuthiram', 'Edayar',
    'Eravangudi', 'Govindaputhur', 'Idankanni',
    'Ilaiyaperumalnallur', 'Irugaiyur', 'Jayakondacholapuram',
    'Kadambur', 'Karaikurichi', 'Kattakaram (North)',
    'Kattakaram (South)', 'Keelakudiyiruppu', 'Keelanatham',
    'Kodalikaruppur', 'Kodankudi (North)', 'Kodankudi (South)',
    'Kulothunganallur', 'Kundaveli (East)', 'Kundaveli (West)',
    'Kuruvalapparkoil', 'Manakethi', 'Muthuservamadam',
    'Naduvalur (East)', 'Naduvalur (West)', 'Nayaganaipriyal',
    'Pappakudi (North)', 'Pappakudi (South)', 'Parukkal (East)',
    'Parukkal (West)', 'Periyavalayam', 'Pilichakuzhi',
    'Pirancheri', 'Pitchanur', 'Sathampadi', 'Sripuranthan (North)',
    'Sripuranthan (South)', 'Suriyamanal', 'Suthamalli',
    'T. Cholankurichi (North)', 'T. Cholankurichi (South)',
    'T. Palur', 'Thaluthalaimedu', 'Thandalai',
    'Thathanoor (East)', 'Thathanoor (West)',
    'Thenkatchiperumalnatham', 'Udayanatham (East)',
    'Udayanatham (West)', 'Udayarpalayam (East)',
    'Udayarpalayam (West)', 'Udayavartheyanur', 'Ulliyakudi',
    'Utkottai (North)', 'Utkottai (South)', 'Valaikurichi',
    'Vanathirayanpattinam', 'Vangudi', 'Vembukudi',
    'Venmankondan (East)', 'Venmankondan (West)',
    'Vethiiyarvettu',
  ],
  'ஆண்டிமடம்': [
    'Aiyyur', 'Andimadam', 'Anikuthichan (North)',
    'Anikuthichan (South)', 'Athukurichi', 'Azhagapuram',
    'Dhevanur', 'Edayakurichi', 'Ilaiyur (East)', 'Ilaiyur (West)',
    'Kattathur (North)', 'Kattathur (South)', 'Kodukkur',
    'Koovathur (North)', 'Koovathur (South)', 'Kuvagam',
    'Maruthur', 'Melur', 'Olaiyur', 'Periyakrishnapuram',
    'Rangiyam', 'Silambur (North)', 'Silambur (South)',
    'Siluvaicheri', 'Sriraman', 'Thirukalapur',
    'Varadharajanpettai', 'Variyankaval', 'Vilanthai (North)',
    'Vilanthai (South)',
  ],
};

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedTaluk = 'அரியலூர்';
  String? selectedVillage;

  Future<void> chooseVillage() async {
    final villages = villageData[selectedTaluk] ?? [];

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        String search = '';

        return StatefulBuilder(
          builder: (context, setDialogState) {
            final filtered = villages
                .where((v) =>
                    v.toLowerCase().contains(search.toLowerCase()))
                .toList();

            return AlertDialog(
              title: Text('$selectedTaluk - கிராமங்கள்'),
              content: SizedBox(
                width: double.maxFinite,
                height: 400,
                child: Column(
                  children: [
                    TextField(
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: 'கிராமத்தைத் தேடுங்கள்',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        setDialogState(() => search = value);
                      },
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: filtered.isEmpty
                          ? const Center(
                              child: Text('கிராமம் கிடைக்கவில்லை'),
                            )
                          : ListView.builder(
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final village = filtered[index];
                                return ListTile(
                                  title: Text(village),
                                  onTap: () {
                                    Navigator.pop(
                                        dialogContext, village);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () =>
                      Navigator.pop(dialogContext),
                  child: const Text('ரத்து செய்'),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() => selectedVillage = result);
    }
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
                                selectedVillage = null;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        const Text('கிராமம்'),
                        const SizedBox(height: 6),
                        InkWell(
                          onTap: chooseVillage,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              prefixIcon:
                                  Icon(Icons.home_outlined),
                              suffixIcon: Icon(Icons.search),
                            ),
                            child: Text(
                              selectedVillage ??
                                  'கிராமத்தைத் தேடித் தேர்வு செய்யுங்கள்',
                              style: TextStyle(
                                color: selectedVillage == null
                                    ? Colors.grey
                                    : ink,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brand,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14),
                            ),
                            onPressed: () {
                              if (selectedVillage == null) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'முதலில் கிராமத்தைத் தேர்வு செய்யுங்கள்'),
                                  ),
                                );
                                return;
                              }

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'தேர்வு: $selectedTaluk - $selectedVillage',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(
                                Icons.check_circle_outline),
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('கணக்கு')),
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          final user = snapshot.data;

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFB9F6D0),
                child: Icon(Icons.person, size: 45, color: brand),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  user?.email ?? 'SEYALAN 360 பயனர்',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              if (user == null) ...[
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.email_outlined),
                    title: const Text('Email Login / பதிவு'),
                    subtitle: const Text(
                      'Email மூலம் கணக்கு உருவாக்கவும்',
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EmailLoginPage(),
                        ),
                      );
                    },
                  ),
                ),
              ] else ...[
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.verified, color: brand),
                    title: Text('Login வெற்றிகரமாக உள்ளது'),
                    subtitle: Text('Firebase பயனர் கணக்கு'),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.person_outline,
                      color: brand,
                    ),
                    title: const Text('எனது Profile'),
                    subtitle: const Text(
                      'தனிப்பட்ட விவரங்களைப் பதிவு செய்யுங்கள்',
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfilePage(),
                        ),
                      );
                    },
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.logout,
                      color: Colors.red,
                    ),
                    title: const Text('Logout'),
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                    },
                  ),
                ),
              ],

              const Card(
                child: ListTile(
                  leading: Icon(Icons.storefront),
                  title: Text('சேவை வழங்குநர் பதிவு'),
                ),
              ),
              const Card(
                child: ListTile(
                  leading: Icon(Icons.verified_user_outlined),
                  title: Text('நிர்வாக சரிபார்ப்பு'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}


class EmailLoginPage extends StatefulWidget {
  EmailLoginPage({super.key});

  @override
  State<EmailLoginPage> createState() => _EmailLoginPageState();
}

class _EmailLoginPageState extends State<EmailLoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isRegister = true;
  bool isLoading = false;
  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email மற்றும் Password உள்ளிடுங்கள்'),
        ),
      );
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்'),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      if (isRegister) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isRegister
                ? 'பதிவு வெற்றிகரமாக முடிந்தது!'
                : 'Login வெற்றிகரமாக முடிந்தது!',
          ),
        ),
      );

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      String message = 'மீண்டும் முயற்சி செய்யுங்கள்';

      if (e.code == 'email-already-in-use') {
        message = 'இந்த Email ஏற்கனவே பதிவு செய்யப்பட்டுள்ளது';
      } else if (e.code == 'invalid-email') {
        message = 'சரியான Email முகவரியை உள்ளிடுங்கள்';
      } else if (e.code == 'weak-password') {
        message = 'வலுவான Password பயன்படுத்துங்கள்';
      } else if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        message = 'Email அல்லது Password சரியாக இல்லை';
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ஏதோ பிழை ஏற்பட்டுள்ளது. மீண்டும் முயற்சி செய்யுங்கள்'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isRegister ? 'புதிய பயனர் பதிவு' : 'Email Login'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),
          const Icon(
            Icons.account_circle,
            size: 85,
            color: brand,
          ),
          const SizedBox(height: 20),

          Text(
            isRegister ? 'புதிய கணக்கு உருவாக்குங்கள்' : 'மீண்டும் வரவேற்கிறோம்',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: ink,
            ),
          ),

          const SizedBox(height: 25),

          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email முகவரி',
              prefixIcon: Icon(Icons.email_outlined),
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: passwordController,
            obscureText: hidePassword,
            decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: const Icon(Icons.lock_outline),
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() => hidePassword = !hidePassword);
                },
                icon: Icon(
                  hidePassword
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brand,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: isLoading ? null : submit,
              child: isLoading
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                  : Text(
                      isRegister ? 'பதிவு செய்யுங்கள்' : 'Login செய்யுங்கள்',
                    ),
            ),
          ),

          TextButton(
            onPressed: isLoading
                ? null
                : () {
                    setState(() {
                      isRegister = !isRegister;
                    });
                  },
            child: Text(
              isRegister
                  ? 'ஏற்கனவே கணக்கு உள்ளதா? Login செய்யுங்கள்'
                  : 'புதிய பயனரா? பதிவு செய்யுங்கள்',
            ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final districtController = TextEditingController();

        
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final districtController = TextEditingController();
  final talukController = TextEditingController();
  final villageController = TextEditingController();

  bool isLoading = false;
  bool isLoadingProfile = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    districtController.dispose();
    talukController.dispose();
    villageController.dispose();
    super.dispose();
  }

  Future<void> loadProfile() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (mounted) {
        setState(() => isLoadingProfile = false);
      }
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists && mounted) {
        final data = doc.data()!;

        nameController.text = data['name'] ?? '';
        phoneController.text = data['phone'] ?? '';
        districtController.text = data['district'] ?? '';
        talukController.text = data['taluk'] ?? '';
        villageController.text = data['village'] ?? '';
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile விவரங்களைப் பெற முடியவில்லை'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoadingProfile = false);
      }
    }
  }

  Future<void> saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    setState(() => isLoading = true);

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set({
        'name': nameController.text.trim(),
        'phone': phoneController.text.trim(),
        'district': districtController.text.trim(),
        'taluk': talukController.text.trim(),
        'village': villageController.text.trim(),
        'email': user.email,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile வெற்றிகரமாக சேமிக்கப்பட்டது!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile சேமிக்க முடியவில்லை'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Widget profileField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label உள்ளிடவும்';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('எனது Profile'),
      ),
      body: isLoadingProfile
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const CircleAvatar(
                    radius: 38,
                    backgroundColor: Color(0xFFB9F6D0),
                    child: Icon(
                      Icons.person,
                      size: 42,
                      color: brand,
                    ),
                  ),
                  const SizedBox(height: 20),

                  profileField('முழுப் பெயர்', nameController),
                  profileField(
                    'மொபைல் எண்',
                    phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  profileField('மாவட்டம்', districtController),
                  profileField('தாலுகா', talukController),
                  profileField('கிராமம்', villageController),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brand,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: isLoading ? null : saveProfile,
                    child: isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : const Text('Profile சேமிக்கவும்'),
                  ),
                ],
              ),
            ),
    );
  }
}
