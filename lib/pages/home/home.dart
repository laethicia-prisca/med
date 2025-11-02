import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:med/pages/actus/Actus.dart';
import 'package:med/pages/discussions/discussions.dart';
import 'package:med/pages/login/login.dart';
import 'package:med/pages/outils/outils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final pages = [
    const ActusPage(),
    const DiscussionsPage(),
    const OutilsPage(),
    const LoginPage(),
  ];

  int pageIndex = 0;
  int _currentCarouselIndex = 0;

  final List<String> carouselImages = [
    "assets/images/consult.jfif",
    "assets/images/artemesia.jfif",
    "assets/images/girofle.jfif",
  ];

  final List<String> menuItems = [
    'Digestif',
    'Respiration',
    'Plaie',
    'Maux de tête',
  ];

  final TextEditingController _searchController = TextEditingController();
  bool _menuOpen = false;

  late final AnimationController _menuAnimationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  final List<Map<String, String>> medicines = [
    {
      'name': 'Artemisia',
      'image': 'assets/images/artemesia.jfif',
      'description': 'Ampiasaina amin’ny fanafody mahazaka ny malaria sy tazo.',
    },
    {
      'name': 'Girofle',
      'image': 'assets/images/girofle.jfif',
      'description': 'Mampihena ny fanaintainana sy manampy amin’ny digestion.',
    },
    {
      'name': 'Consultation',
      'image': 'assets/images/consult.jfif',
      'description': 'Fanamarinana ara-pahasalamana sy torohevitra.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _menuAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _menuAnimationController,
      curve: Curves.easeInOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.2, 0),
      end: Offset.zero,
    ).animate(_menuAnimationController);
  }

  void toggleMenu() {
    setState(() {
      _menuOpen = !_menuOpen;
      if (_menuOpen) {
        _menuAnimationController.forward();
      } else {
        _menuAnimationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _menuAnimationController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: pageIndex == 0
          ? AppBar(
              elevation: 0,
              backgroundColor: Colors.transparent,
              title: const Text(
                "Accueil",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              leading: GestureDetector(
                onTap: toggleMenu,
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.menu, color: Colors.white, size: 28),
                ),
              ),
            )
          : null,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.fromARGB(255, 237, 240, 237), Color(0xFF087F23)],
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.2)),

          // Main Content
          IndexedStack(
            index: pageIndex,
            children: pages.map((page) {
              if (pageIndex == 0) {
                return Column(
                  children: [
                    const SizedBox(height: 100),
                    // Search Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: "Rechercher...",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Carousel
                    CarouselSlider(
                      options: CarouselOptions(
                        height:320,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        viewportFraction: 0.75,
                        onPageChanged: (index, reason) {
                          setState(() {
                            _currentCarouselIndex = index;
                          });
                        },
                      ),
                      items: carouselImages.map((item) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            image: DecorationImage(
                              image: AssetImage(item),
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: carouselImages.asMap().entries.map((entry) {
                        return Container(
                          width: 10,
                          height: 10,
                          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentCarouselIndex == entry.key
                                ? Colors.white
                                : Colors.white38,
                          ),
                        );
                      }).toList(),
                    ),

                    // Grid mitsivalana
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            children: [
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: medicines.length,
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1, // iray par ligne
                                  childAspectRatio: 2.5, // horizontal card
                                  mainAxisSpacing: 12,
                                ),
                                itemBuilder: (context, index) {
                                  final med = medicines[index];
                                  return Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        // Sary havia
                                        ClipRRect(
                                          borderRadius: const BorderRadius.horizontal(
                                              left: Radius.circular(16)),
                                          child: Image.asset(
                                            med['image']!,
                                            width: 120,
                                            height: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        // Texte havanana
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.all(12.0),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  med['name']!,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:30,
                                                  ),
                                                ),
                                                const SizedBox(height:10),
                                                Expanded(
                                                  child: SingleChildScrollView(
                                                    child: Text(
                                                      med['description']!,
                                                      style: const TextStyle(
                                                        fontSize: 14,
                                                        color: Colors.black87,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              return page;
            }).toList(),
          ),

          // Animated Menu
          if (_menuOpen) ...[
            GestureDetector(
              onTap: toggleMenu,
              child: Container(color: Colors.black38),
            ),
            SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Container(
                  margin: const EdgeInsets.only(top: 100),
                  width: 220,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF087F23), Color(0xFF0FA14A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black54,
                        blurRadius: 12,
                        offset: Offset(4, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: menuItems.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: InkWell(
                          onTap: () {
                            toggleMenu();
                            print('Clicked on $item');
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.local_hospital, color: Colors.white),
                                const SizedBox(width: 10),
                                Text(
                                  item,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: _buildNavigationBar(),
    );
  }

  Widget _buildNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.grey, spreadRadius: 2, blurRadius: 8),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: BottomNavigationBar(
          currentIndex: pageIndex,
          onTap: (index) {
            setState(() {
              pageIndex = index;
            });
          },
          backgroundColor: Colors.green,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.black87,
          items: const [
            BottomNavigationBarItem(
              label: 'Accueil',
              icon: Icon(Icons.home, size: 30),
            ),
            BottomNavigationBarItem(
              label: 'Discussions',
              icon: Icon(Icons.chat, size: 30),
            ),
            BottomNavigationBarItem(
              label: 'Outils',
              icon: Icon(Icons.handyman, size: 30),
            ),
            BottomNavigationBarItem(
              label: 'Login',
              icon: Icon(Icons.login, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}
