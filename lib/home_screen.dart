import 'package:flutter/material.dart';

class MarvelPin {
  final String title;
  final String character;
  final String imageUrl;
  final double height;
  final Color fallbackColor;

  const MarvelPin({
    required this.title,
    required this.character,
    required this.imageUrl,
    required this.height,
    required this.fallbackColor,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color marvelRed = Color(0xFFED1D24);
  static const Color deepCrimson = Color(0xFF3B0204);

  String _selectedCategory = 'All';

  final List<String> _categories = const [
    'All',
    'Iron Man',
    'Spider-Man',
    'Avengers',
    'Anti-Heroes',
    'X Men',
  ];

  final List<MarvelPin> _marvelWallpapers = const [
    MarvelPin(
      title: 'Iron Man Mark LXXXV Armor',
      character: 'Iron Man',
      imageUrl: 'https://wallpapers.com/images/hd/iron-man-red-armor-kxqkj0umbu2yc2b4.jpg',
      height: 240,
      fallbackColor: Color(0xFF9E1B1E),
    ),
    MarvelPin(
      title: 'Spider-Man Red & Black Suit',
      character: 'Spider-Man',
      imageUrl: 'https://wallpapers.com/images/hd/spider-man-4k-red-suit-4k-wallpaper-0m8a3p4y6w1x7q2z.jpg',
      height: 190,
      fallbackColor: Color(0xFFB81D24),
    ),
    MarvelPin(
      title: 'GOD OF MULTIVERSE ',
      character: 'Avengers',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ03tkbR7-hUGwOF0RJk9cuvExPBO0WMAwkA8DrZq2PpA&s=10',
      height: 220,
      fallbackColor: Color(0xFF1D3557),
    ),
    MarvelPin(
      title: 'Thor God of Thunder',
      character: 'Avengers',
      imageUrl: 'https://mir-s3-cdn-cf.behance.net/project_modules/hd/4e998824040635.5632d0f5d486f.jpg',
      height: 260,
      fallbackColor: Color(0xFF2B2D42),
    ),
    MarvelPin(
      title: 'Deadpool Crimson Suit',
      character: 'Anti-Heroes',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtcUiX-t8tiMHFFp44SvFJ9HcqsL6N1srTQKE7pI0hFw&s=10',
      height: 210,
      fallbackColor: Color(0xFF8E0B10),
    ),
    MarvelPin(
      title: 'Black Panther Wakanda',
      character: 'Avengers',
      imageUrl: 'https://wallpapers.com/images/hd/black-panther-purple-glow-4k-wallpaper-1v2w3x4y5z6a7b8c.jpg',
      height: 250,
      fallbackColor: Color(0xFF240046),
    ),
    MarvelPin(
      title: 'Doctor Strange Multiverse',
      character: 'Avengers',
      imageUrl: 'https://wallpapers.com/images/hd/doctor-strange-magic-4k-wallpaper-9d0e1f2g3h4i5j6k.jpg',
      height: 200,
      fallbackColor: Color(0xFF780000),
    ),
    MarvelPin(
      title: 'Venom Dark Symbiote',
      character: 'Anti-Heroes',
      imageUrl: 'https://wallpapers.com/images/hd/venom-dark-4k-wallpaper-7l8m9n0o1p2q3r4s.jpg',
      height: 235,
      fallbackColor: Color(0xFF1A1A1A),
    ),
     MarvelPin(
      title: 'black widow',
      character: 'Avengers',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR9u-M5WZ-S3VlNc6mF105x_w87Q2ULGsTfvateeonZbQ&s=10',
      height: 235,
      fallbackColor: Color(0xFF1A1A1A),
    ),
     MarvelPin(
      title: 'jean grey',
      character: 'X Men',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrl3hRkpNHQS7DCHCcXxrpR0eaZYvNwH6PmRTuSnB2OQ&s=10',
      height: 235,
      fallbackColor: Color(0xFF1A1A1A),
    ),
  ];

  List<MarvelPin> get _filteredWallpapers {
    if (_selectedCategory == 'All') return _marvelWallpapers;
    return _marvelWallpapers
        .where((pin) => pin.character == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredWallpapers;
    final leftColumn = <MarvelPin>[];
    final rightColumn = <MarvelPin>[];

    for (int i = 0; i < filtered.length; i++) {
      if (i.isEven) {
        leftColumn.add(filtered[i]);
      } else {
        rightColumn.add(filtered[i]);
      }
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF8E0B10),
              Color(0xFF5C0508),
              deepCrimson,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 12, 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: marvelRed,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      child: const Text(
                        'ZONE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Marvel Wallpapers',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.white),
                      tooltip: 'Log out',
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 42,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = category == _selectedCategory;
                    return ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() => _selectedCategory = category);
                      },
                      selectedColor: marvelRed,
                      backgroundColor: Colors.black.withOpacity(0.35),
                      labelStyle: TextStyle(
                        color: Colors.white,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected ? Colors.white : Colors.white24,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: leftColumn
                              .map((pin) => _buildWallpaperCard(pin))
                              .toList(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          children: rightColumn
                              .map((pin) => _buildWallpaperCard(pin))
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWallpaperCard(MarvelPin pin) {
    return GestureDetector(
      onTap: () => _openWallpaperPreview(pin),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                height: pin.height,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: pin.fallbackColor,
                  border: Border.all(color: Colors.white24, width: 1),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      pin.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: pin.fallbackColor,
                          padding: const EdgeInsets.all(12),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.shield_outlined,
                                color: Colors.white70,
                                size: 32,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                pin.character.toUpperCase(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: marvelRed.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          pin.character,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      pin.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.more_horiz,
                    color: Colors.white70,
                    size: 18,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openWallpaperPreview(MarvelPin pin) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFF4A0407),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 320,
                  width: double.infinity,
                  child: Image.network(
                    pin.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: pin.fallbackColor,
                      alignment: Alignment.center,
                      child: Text(
                        pin.character.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                pin.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white38),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text('Close'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: marvelRed,
                            content: Text('Saved "${pin.title}" to Zone!'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.push_pin, size: 18),
                      label: const Text('Save Pin'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: marvelRed,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}