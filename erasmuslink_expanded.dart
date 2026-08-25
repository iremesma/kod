// ErasmusLink — DartPad-ready demo with Sustainability, Auth & Upcycling

// This is a SINGLE-FILE, pure-Flutter version meant to paste straight into dartpad.dev

import 'package:flutter/material.dart';

void main() => runApp(const ErasmusApp());

// ============================================================================
// DATA MODELS
// ============================================================================

class ErasmusUser {
  String username;
  String projectCode;
  String? photoUrl;
  bool isVerified;
  String bio;
  bool isAdminApproved;
  double waterFootprint;
  double carbonFootprint;
  int ecoScore;

  ErasmusUser({
    required this.username,
    required this.projectCode,
    this.photoUrl,
    this.isVerified = false,
    this.bio = '',
    this.isAdminApproved = false,
    this.waterFootprint = 0,
    this.carbonFootprint = 0,
    this.ecoScore = 0,
  });
}

class ErasmusPost {
  final String id;
  final String authorUsername;
  final String? authorPhotoUrl;
  final String caption;
  final String? imageUrl;
  final DateTime createdAt;
  int likeCount;
  bool likedByMe;
  final String? cityName;
  final Offset? mapPosition;

  ErasmusPost({
    required this.id,
    required this.authorUsername,
    this.authorPhotoUrl,
    required this.caption,
    this.imageUrl,
    required this.createdAt,
    this.likeCount = 0,
    this.likedByMe = false,
    this.cityName,
    this.mapPosition,
  });

  void toggleLike() {
    if (likedByMe) {
      likedByMe = false;
      likeCount = (likeCount - 1).clamp(0, 1 << 30).toInt();
    } else {
      likedByMe = true;
      likeCount += 1;
    }
  }
}

class UpcyclingItem {
  final String name;
  final List<String> steps;
  final List<String> diyIdeas;
  final List<String> usageMethods;

  const UpcyclingItem({
    required this.name,
    required this.steps,
    required this.diyIdeas,
    required this.usageMethods,
  });
}

// Upcycling veritabanı
final Map<String, UpcyclingItem> upcyclingDatabase = {
  'tişört': UpcyclingItem(
    name: 'Tişört',
    steps: [
      '1. Tişörtü temizle ve kurutma yapın',
      '2. İstenmeyen bölümleri kesip ayırın',
      '3. Kenarları dikiş ile sabitleyin',
      '4. Boyut ve form ayarlaması yapın',
      '5. Son dokunuşları tamamlayın'
    ],
    diyIdeas: [
      'Bez torba veya alışveriş çantası yap',
      'Yastık kılıfı veya dekoratif yastık yap',
      'Kedi/köpek yatağı yap',
      'Çorap veya başlık bandı yap',
      'Patchwork battaniye parçası olarak kullan'
    ],
    usageMethods: [
      'Temizlik bezleri olarak kullan',
      'Workout veya yoga kıyafeti olarak dönüştür',
      'Uyku gömlekleri yap',
      'Esneme kumaşı olarak depo ve gerektiğinde kullan'
    ],
  ),
  'plastik şişe': UpcyclingItem(
    name: 'Plastik Şişe',
    steps: [
      '1. Şişeyi temizle ve etiketini çıkar',
      '2. İstenilen yükseklikte kes',
      '3. Kesik kenarları zımpara ile yumuşat',
      '4. Gerekirse boyayın veya dekore edin',
      '5. Nihai amaca göre hazırla'
    ],
    diyIdeas: [
      'Sulamak için sulama şişesi yap',
      'Saklama kabı veya organizer yap',
      'Mum tutucu veya vazolar yap',
      'Kuş yuvası veya eğitim aracı yap',
      'Fideli sürahiler yap'
    ],
    usageMethods: [
      'Bahçede bitki sulamada kullan',
      'Küçük eşya depolama için kullan',
      'Masa dekorasyonu olarak kullan',
      'Okul veya sanat projeleri için kullan'
    ],
  ),
  'karton kutu': UpcyclingItem(
    name: 'Karton Kutu',
    steps: [
      '1. Kutunun duruşunu kontrol et',
      '2. İç bölmelerini gerekirse değiştir',
      '3. Kutunun üzeri ve altını güvenle bantla',
      '4. Dekoratif kaplama ile kaplama yap',
      '5. İçeriği düzenle ve kullan'
    ],
    diyIdeas: [
      'Saklama kutusu veya organizer yap',
      'Oyuncak sandığı veya çocuk oyun evi yap',
      'Kitap rafı veya açık raf yap',
      'Kedi evi veya evcil hayvan yatağı yap',
      'Bahçe tozu veya composting kutusu yap'
    ],
    usageMethods: [
      'Ofis malzemeleri depolamak için kullan',
      'Mevsimlik eşyaları saklamak için kullan',
      'Taşıma sırasında paketleme malzemesi olarak kullan',
      'Çocuklara yaratıcı oyun alanı sağla'
    ],
  ),
  'cam şişe': UpcyclingItem(
    name: 'Cam Şişe',
    steps: [
      '1. Şişeyi temizle ve sterilize et',
      '2. Etiketleri çıkar',
      '3. İstenirse kesme işlemi yap (dikkatli ol)',
      '4. Boyama veya dekore etme',
      '5. Kullanım amacına göre hazırla'
    ],
    diyIdeas: [
      'Çiçek vazası veya test tüpü çiçek standı yap',
      'Mum tutucu veya lambader yap',
      'Sıvı depolama şişesi veya dressing şişesi yap',
      'Bahçe dekoru olarak ışıklı şişe yap',
      'Teraryum veya kapalı ekosistem yap'
    ],
    usageMethods: [
      'Taze çiçek depolamak için kullan',
      'Ev yapımı sıvı sabun veya yağ saklamak için kullan',
      'Dekoratif ışıklarla süsle',
      'Kompost siperi olarak kullan'
    ],
  ),
  'denim': UpcyclingItem(
    name: 'Denim',
    steps: [
      '1. Denim kumaşını ölçü al',
      '2. Desen çiz ve kes',
      '3. Parçaları hazırla',
      '4. Uygun dikişle birleştir',
      '5. Son işleme ve dekorasyon yap'
    ],
    diyIdeas: [
      'Çanta veya sırt çantası yap',
      'Ped veya çöp kutusu yap',
      'Atkı veya başlık bandı yap',
      'Cüzdan veya kart tutucu yap',
      'Yastık kılıfı veya duvar dekoru yap'
    ],
    usageMethods: [
      'Dayanıklı depolama torbası olarak kullan',
      'Ofis malzemeleri için organizer yap',
      'Bahçe eller için eldiven veya kap yap'
    ],
  ),
};

const List<String> demoPhotoPool = [
  'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?auto=format&fit=crop&w=800&q=80',
  'https://images.unsplash.com/photo-1467269204594-9661b134dd2b?auto=format&fit=crop&w=800&q=80',
  'https://images.unsplash.com/photo-1523906834658-6e24ef2386f9?auto=format&fit=crop&w=800&q=80',
];

const Map<String, String> supportedLanguages = {
  'tr': 'Türkçe',
  'en': 'English',
  'de': 'Deutsch',
};

const Map<String, Map<String, String>> translations = {
  'tr': {
    'appTitle': 'ErasmusLink',
    'navFeed': 'Akış',
    'navMap': 'Harita',
    'navCreate': 'Paylaş',
    'navProfile': 'Profil',
    'navSettings': 'Ayarlar',
    'navSustainability': 'Sürdürülebilirlik',
    'navUpcycling': 'İleri Dönüşüm',
    'loginTitle': 'Giriş Yap',
    'usernameLabel': 'Kullanıcı Adı',
    'projectCodeLabel': 'Proje Kodu',
    'loginButton': 'Giriş Yap',
    'logoutButton': 'Çıkış Yap',
    'darkMode': 'Karanlık Mod',
    'language': 'Dil',
    'like': 'Beğen',
    'unlike': 'Beğenmekten Vazgeç',
    'share': 'Paylaş',
    'postButton': 'Gönder',
    'writeCaption': 'Bir şeyler yazın...',
    'addPhoto': 'Fotoğraf Ekle',
    'verified': 'Onaylı',
    'bio': 'Hakkında',
    'noPostsYet': 'Henüz gönderi yok',
    'cancel': 'İptal',
    'save': 'Kaydet',
    'sustainabilityQuiz': 'Sürdürülebilirlik Testi',
    'calculateFootprint': 'Ayak İzini Hesapla',
    'waterFootprint': 'Su Ayak İzi',
    'carbonFootprint': 'Karbon Ayak İzi',
    'ecoScore': 'Ekolojik Skor',
    'tips': 'Öneriler',
    'searchUpcycling': 'Geri Dönüşüm Arayın',
    'upcyclingSearch': 'İleri Dönüşüm Arama',
    'upcyclingSteps': 'Geri Dönüşüm Adımları',
    'diyIdeas': 'DIY Fikirleri',
    'usageMethods': 'Kullanım Yöntemleri',
    'adminApproval': 'Yönetici Onayı Beklemede',
    'approvalPending': 'Onay Beklemede',
  },
  'en': {
    'appTitle': 'ErasmusLink',
    'navFeed': 'Feed',
    'navMap': 'Map',
    'navCreate': 'Post',
    'navProfile': 'Profile',
    'navSettings': 'Settings',
    'navSustainability': 'Sustainability',
    'navUpcycling': 'Upcycling',
    'loginTitle': 'Log In',
    'usernameLabel': 'Username',
    'projectCodeLabel': 'Project Code',
    'loginButton': 'Log In',
    'logoutButton': 'Log Out',
    'darkMode': 'Dark Mode',
    'language': 'Language',
    'like': 'Like',
    'unlike': 'Unlike',
    'share': 'Share',
    'postButton': 'Post',
    'writeCaption': 'Write something...',
    'addPhoto': 'Add Photo',
    'verified': 'Verified',
    'bio': 'Bio',
    'noPostsYet': 'No posts yet',
    'cancel': 'Cancel',
    'save': 'Save',
    'sustainabilityQuiz': 'Sustainability Quiz',
    'calculateFootprint': 'Calculate Footprint',
    'waterFootprint': 'Water Footprint',
    'carbonFootprint': 'Carbon Footprint',
    'ecoScore': 'Eco Score',
    'tips': 'Tips',
    'searchUpcycling': 'Search Upcycling',
    'upcyclingSearch': 'Upcycling Search',
    'upcyclingSteps': 'Upcycling Steps',
    'diyIdeas': 'DIY Ideas',
    'usageMethods': 'Usage Methods',
    'adminApproval': 'Awaiting Admin Approval',
    'approvalPending': 'Approval Pending',
  },
  'de': {
    'appTitle': 'ErasmusLink',
    'navFeed': 'Feed',
    'navMap': 'Karte',
    'navCreate': 'Beitrag',
    'navProfile': 'Profil',
    'navSettings': 'Einstellungen',
    'navSustainability': 'Nachhaltigkeit',
    'navUpcycling': 'Upcycling',
    'loginTitle': 'Anmelden',
    'usernameLabel': 'Benutzername',
    'projectCodeLabel': 'Projektcode',
    'loginButton': 'Anmelden',
    'logoutButton': 'Abmelden',
    'darkMode': 'Dunkler Modus',
    'language': 'Sprache',
    'like': 'Gefällt mir',
    'unlike': 'Gefällt mir nicht mehr',
    'share': 'Teilen',
    'postButton': 'Veröffentlichen',
    'writeCaption': 'Schreiben Sie etwas...',
    'addPhoto': 'Foto hinzufügen',
    'verified': 'Verifiziert',
    'bio': 'Über mich',
    'noPostsYet': 'Noch keine Beiträge',
    'cancel': 'Abbrechen',
    'save': 'Speichern',
    'sustainabilityQuiz': 'Nachhaltigkeitstests',
    'calculateFootprint': 'Fußabdruck berechnen',
    'waterFootprint': 'Wasser-Fußabdruck',
    'carbonFootprint': 'Kohlenstoff-Fußabdruck',
    'ecoScore': 'Öko-Punktzahl',
    'tips': 'Tipps',
    'searchUpcycling': 'Upcycling durchsuchen',
    'upcyclingSearch': 'Upcycling-Suche',
    'upcyclingSteps': 'Upcycling-Schritte',
    'diyIdeas': 'DIY-Ideen',
    'usageMethods': 'Verwendungsmethoden',
    'adminApproval': 'Warte auf Admin-Genehmigung',
    'approvalPending': 'Genehmigung ausstehend',
  },
};

String tr(BuildContext context, String key) {
  final langCode = AppScope.of(context).locale;
  final table = translations[langCode] ?? translations['en']!;
  return table[key] ?? translations['en']![key] ?? key;
}

// ============================================================================
// APP STATE
// ============================================================================

class AppState extends ChangeNotifier {
  ErasmusUser? currentUser;
  ThemeMode themeMode = ThemeMode.light;
  String locale = 'en';
  final List<ErasmusPost> posts = [];
  bool isAdminMode = false; // Demo: set true for admin approval

  bool get isLoggedIn => currentUser != null;

  AppState() {
    _seedMockPosts();
  }

  bool login(String username, String projectCode) {
    if (username.trim().isEmpty || projectCode.trim().isEmpty) return false;
    currentUser = ErasmusUser(
      username: username.trim(),
      projectCode: projectCode.trim(),
      isAdminApproved: false, // Start pending
    );
    notifyListeners();
    return true;
  }

  void approveUser() {
    if (currentUser != null) {
      currentUser!.isAdminApproved = true;
      notifyListeners();
    }
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }

  void setProfilePhoto(String url) {
    currentUser?.photoUrl = url;
    notifyListeners();
  }

  void updateBio(String bio) {
    currentUser?.bio = bio;
    notifyListeners();
  }

  void setVerified(bool verified) {
    currentUser?.isVerified = verified;
    notifyListeners();
  }

  void toggleDarkMode(bool isDark) {
    themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLanguage(String code) {
    locale = code;
    notifyListeners();
  }

  void addPost({required String caption, String? imageUrl}) {
    if (currentUser == null) return;
    posts.insert(
      0,
      ErasmusPost(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        authorUsername: currentUser!.username,
        authorPhotoUrl: currentUser!.photoUrl,
        caption: caption,
        imageUrl: imageUrl,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void toggleLike(String postId) {
    posts.firstWhere((p) => p.id == postId).toggleLike();
    notifyListeners();
  }

  void calculateFootprint(Map<String, int> answers) {
    if (currentUser == null) return;
    
    double water = 0;
    double carbon = 0;
    
    // Simple calculation logic
    water = (answers['water'] ?? 0) * 2.5;
    carbon = (answers['energy'] ?? 0) * 1.8 + (answers['transport'] ?? 0) * 3.2;
    
    currentUser!.waterFootprint = water;
    currentUser!.carbonFootprint = carbon;
    currentUser!.ecoScore = (100 - (water + carbon) / 2).clamp(0, 100).toInt();
    
    notifyListeners();
  }

  void _seedMockPosts() {
    posts.addAll([
      ErasmusPost(
        id: 'seed1',
        authorUsername: 'eco_student',
        caption: 'Just completed my sustainability assessment! 🌱',
        imageUrl: demoPhotoPool[0],
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        likeCount: 24,
      ),
      ErasmusPost(
        id: 'seed2',
        authorUsername: 'upcycling_fan',
        caption: 'Made a DIY plant pot from an old plastic bottle! ♻️',
        imageUrl: demoPhotoPool[1],
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
        likeCount: 17,
      ),
    ]);
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'No AppScope found in context');
    return scope!.notifier!;
  }
}

// ============================================================================
// THEME
// ============================================================================

class ErasmusTheme {
  static const Color primary = Color(0xFF003399);
  static const Color accent = Color(0xFFFFCC00);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
      );
}

// ============================================================================
// ROOT APP
// ============================================================================

class ErasmusApp extends StatefulWidget {
  const ErasmusApp({super.key});

  @override
  State<ErasmusApp> createState() => _ErasmusAppState();
}

class _ErasmusAppState extends State<ErasmusApp> {
  final AppState appState = AppState();

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: appState,
      child: AnimatedBuilder(
        animation: appState,
        builder: (context, _) {
          return MaterialApp(
            title: 'ErasmusLink',
            debugShowCheckedModeBanner: false,
            theme: ErasmusTheme.light,
            darkTheme: ErasmusTheme.dark,
            themeMode: appState.themeMode,
            home: appState.isLoggedIn
                ? (appState.currentUser?.isAdminApproved ?? false)
                    ? const MainScreen()
                    : const ApprovalPendingScreen()
                : const LoginScreen(),
          );
        },
      ),
    );
  }
}

// ============================================================================
// LOGIN SCREEN
// ============================================================================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _projectCodeController = TextEditingController();

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    AppScope.of(context).login(
      _usernameController.text,
      _projectCodeController.text,
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _projectCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('✈️', textAlign: TextAlign.center, style: TextStyle(fontSize: 64)),
                  const SizedBox(height: 12),
                  Text(
                    tr(context, 'appTitle'),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 32),
                  Text(tr(context, 'loginTitle'), textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: tr(context, 'usernameLabel'),
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _projectCodeController,
                    decoration: InputDecoration(
                      labelText: tr(context, 'projectCodeLabel'),
                      prefixIcon: const Icon(Icons.vpn_key_outlined),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _submit,
                    child: Text(tr(context, 'loginButton')),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// APPROVAL PENDING SCREEN
// ============================================================================

class ApprovalPendingScreen extends StatelessWidget {
  const ApprovalPendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.pending_actions, size: 64, color: Colors.orange),
            const SizedBox(height: 24),
            Text(
              tr(context, 'adminApproval'),
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text('${state.currentUser?.username ?? ''} ${tr(context, 'approvalPending')}'),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: state.isAdminMode ? () => state.approveUser() : null,
              icon: const Icon(Icons.check),
              label: const Text('Approve (Admin Only)'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => state.logout(),
              child: Text(tr(context, 'logoutButton')),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// MAIN SCREEN
// ============================================================================

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  static const _screens = [
    FeedScreen(),
    SustainabilityScreen(),
    UpcyclingScreen(),
    ProfileScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dynamic_feed_outlined),
            selectedIcon: const Icon(Icons.dynamic_feed),
            label: tr(context, 'navFeed'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.eco_outlined),
            selectedIcon: const Icon(Icons.eco),
            label: tr(context, 'navSustainability'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.recycling_outlined),
            selectedIcon: const Icon(Icons.recycling),
            label: tr(context, 'navUpcycling'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: tr(context, 'navProfile'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: tr(context, 'navSettings'),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// FEED SCREEN
// ============================================================================

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'appTitle'))),
      body: state.posts.isEmpty
          ? Center(child: Text(tr(context, 'noPostsYet')))
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                final post = state.posts[index];
                return PostCard(
                  post: post,
                  onLike: () => state.toggleLike(post.id),
                );
              },
            ),
    );
  }
}

class PostCard extends StatelessWidget {
  final ErasmusPost post;
  final VoidCallback onLike;

  const PostCard({super.key, required this.post, required this.onLike});

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inDays > 0) return '${diff.inDays}d';
    if (diff.inHours > 0) return '${diff.inHours}h';
    return 'now';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  child: Text(post.authorUsername.isNotEmpty ? post.authorUsername[0].toUpperCase() : '?'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.authorUsername, style: const TextStyle(fontWeight: FontWeight.w600)),
                      Text(_timeAgo(post.createdAt), style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Text(post.caption),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    post.likedByMe ? Icons.favorite : Icons.favorite_border,
                    color: post.likedByMe ? Colors.redAccent : null,
                  ),
                  onPressed: onLike,
                ),
                Text('${post.likeCount}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SUSTAINABILITY SCREEN
// ============================================================================

class SustainabilityScreen extends StatefulWidget {
  const SustainabilityScreen({super.key});

  @override
  State<SustainabilityScreen> createState() => _SustainabilityScreenState();
}

class _SustainabilityScreenState extends State<SustainabilityScreen> {
  Map<String, int> answers = {
    'water': 5,
    'energy': 5,
    'transport': 5,
  };

  void _calculate() {
    AppScope.of(context).calculateFootprint(answers);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(tr(context, 'calculateFootprint'))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AppScope.of(context).currentUser;
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'navSustainability'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr(context, 'sustainabilityQuiz'), style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            Text('💧 ${tr(context, 'waterFootprint')}'),
            Slider(
              value: answers['water']!.toDouble(),
              min: 0,
              max: 10,
              onChanged: (v) => setState(() => answers['water'] = v.toInt()),
            ),
            const SizedBox(height: 16),
            Text('⚡ Enerji Tüketimi'),
            Slider(
              value: answers['energy']!.toDouble(),
              min: 0,
              max: 10,
              onChanged: (v) => setState(() => answers['energy'] = v.toInt()),
            ),
            const SizedBox(height: 16),
            Text('🚗 Ulaşım'),
            Slider(
              value: answers['transport']!.toDouble(),
              min: 0,
              max: 10,
              onChanged: (v) => setState(() => answers['transport'] = v.toInt()),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _calculate,
              child: Text(tr(context, 'calculateFootprint')),
            ),
            if (user != null && user.ecoScore > 0) ...[
              const SizedBox(height: 32),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        '🏆 ${tr(context, 'ecoScore')}: ${user.ecoScore}',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Text('💧 ${tr(context, 'waterFootprint')}: ${user.waterFootprint.toStringAsFixed(1)} L'),
                      Text('♻️ ${tr(context, 'carbonFootprint')}: ${user.carbonFootprint.toStringAsFixed(1)} kg CO2'),
                      const SizedBox(height: 12),
                      Text(
                        user.ecoScore > 70
                            ? '🌱 Harika! Sürdürülebilir bir yaşam tarzınız var.'
                            : 'Daha iyiye gidebilirsiniz. Karbonunuzu azaltmaya çalışın.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// UPCYCLING SCREEN
// ============================================================================

class UpcyclingScreen extends StatefulWidget {
  const UpcyclingScreen({super.key});

  @override
  State<UpcyclingScreen> createState() => _UpcyclingScreenState();
}

class _UpcyclingScreenState extends State<UpcyclingScreen> {
  final _searchController = TextEditingController();
  UpcyclingItem? selectedItem;

  void _search(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        selectedItem = null;
      } else {
        selectedItem = upcyclingDatabase[query.toLowerCase()];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'navUpcycling'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: tr(context, 'searchUpcycling'),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => selectedItem = null);
                        },
                      )
                    : null,
              ),
              onChanged: _search,
            ),
            const SizedBox(height: 24),
            if (selectedItem == null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${tr(context, 'navUpcycling')} Örnekleri:', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: upcyclingDatabase.keys.map((key) {
                      return FilterChip(
                        label: Text(key),
                        onSelected: (_) {
                          _searchController.text = key;
                          _search(key);
                        },
                      );
                    }).toList(),
                  ),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(selectedItem!.name, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 20),
                  Text('${tr(context, 'upcyclingSteps')}:', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ...selectedItem!.steps.map((step) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('✓ '),
                        Expanded(child: Text(step)),
                      ],
                    ),
                  )),
                  const SizedBox(height: 20),
                  Text('💡 ${tr(context, 'diyIdeas')}:', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ...selectedItem!.diyIdeas.map((idea) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• '),
                        Expanded(child: Text(idea)),
                      ],
                    ),
                  )),
                  const SizedBox(height: 20),
                  Text('📌 ${tr(context, 'usageMethods')}:', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ...selectedItem!.usageMethods.map((method) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('🔹 '),
                        Expanded(child: Text(method)),
                      ],
                    ),
                  )),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PROFILE SCREEN
// ============================================================================

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.currentUser;
    if (user == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'navProfile'))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 56,
              child: Text(user.username.isNotEmpty ? user.username[0].toUpperCase() : '?', style: const TextStyle(fontSize: 32)),
            ),
          ),
          const SizedBox(height: 14),
          Center(child: Text(user.username, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          Center(child: Text('Erasmus: ${user.projectCode}', style: const TextStyle(color: Colors.grey))),
          if (user.ecoScore > 0) ...[
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text('🌱 Eco Score: ${user.ecoScore}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ============================================================================
// SETTINGS SCREEN
// ============================================================================

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'navSettings'))),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(tr(context, 'darkMode')),
            value: state.themeMode == ThemeMode.dark,
            onChanged: state.toggleDarkMode,
          ),
          const Divider(),
          ListTile(
            title: Text(tr(context, 'language')),
            subtitle: Text(supportedLanguages[state.locale] ?? ''),
            onTap: () => _showLanguagePicker(context, state),
          ),
          const Divider(),
          ListTile(
            title: Text(tr(context, 'logoutButton')),
            trailing: const Icon(Icons.logout),
            onTap: () => state.logout(),
          ),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, AppState state) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView.builder(
          itemCount: supportedLanguages.length,
          itemBuilder: (context, index) {
            final code = supportedLanguages.keys.toList()[index];
            final name = supportedLanguages[code]!;
            return RadioListTile<String>(
              title: Text(name),
              value: code,
              groupValue: state.locale,
              onChanged: (value) {
                if (value != null) {
                  state.setLanguage(value);
                  Navigator.pop(context);
                }
              },
            );
          },
        );
      },
    );
  }
}
