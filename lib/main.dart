import 'package:bookapp/components/book_future.dart';
import 'package:bookapp/components/book_stats.dart';
import 'package:bookapp/components/reading_heatmap.dart';
import 'package:bookapp/pages/explore_p.dart';
import 'package:bookapp/pages/login_p.dart';
import 'package:bookapp/pages/profile_p.dart';
import 'package:flutter/material.dart';
import 'components/reading.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void setThemeMode(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFE0C7A7),
          onPrimary: Color(0xFF2C3534),
          secondary: Color(0xFF1E2625),
          onSecondary: Colors.white,
          surface: Color(0xFFF5F0E8),
          onSurface: Color(0xFF2C3534),
          background: Color(0xFFFDFBF8),
          onBackground: Color(0xFF2C3534),
          error: Color(0xFFB00020),
          onError: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF1E2625),
          onPrimary: Colors.white,
          secondary: Color(0xFFE0C7A7),
          onSecondary: Colors.black,
          surface: Color(0xFF2C3534),
          onSurface: Colors.white,
          background: Color(0xFF1E2625),
          onBackground: Colors.white,
          error: Colors.red,
          onError: Colors.white,
        ),
      ),
      themeMode: _themeMode,
      home: MainScreen(setThemeMode: setThemeMode),
    );
  }
}

class MainScreen extends StatefulWidget {
  final Function(ThemeMode) setThemeMode;

  const MainScreen({super.key, required this.setThemeMode});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const HomeScreen(),
      const ExploreScreen(),
      ProfileScreen(setThemeMode: widget.setThemeMode),
      const LoginPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        backgroundColor: Theme.of(context).colorScheme.surface,
        indicatorColor: Theme.of(context).colorScheme.secondary,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'login',
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  List<dynamic> _searchResults = [];
  bool _isLoading = false;
  String? _error;

  Future<void> _searchBooks(String query) async {
    setState(() {
      _isLoading = true;
      _error = null;
      _searchResults = [];
    });
    try {
      final url = Uri.parse('https://openlibrary.org/search.json?q=' +
          Uri.encodeComponent(query));
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _searchResults = data['docs'];
        });
      } else {
        setState(() {
          _error = 'Failed to fetch books.';
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error: ' + e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _prefillBook(Map<String, dynamic> book) {
    _searchController.text = book['title'] ?? '';
    _authorController.text =
        (book['author_name'] != null && book['author_name'].isNotEmpty)
            ? book['author_name'][0]
            : '';
    _yearController.text = book['first_publish_year']?.toString() ?? '';
  }

  @override
  void dispose() {
    _searchController.dispose();
    _authorController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
            child: Column(
          children: [
            Reading(),
            const BookStats(),
            const BookFuture(),
          ],
        )),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Theme.of(context).colorScheme.surface,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              builder: (BuildContext context) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Container(
                    width: double.maxFinite,
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Add Book',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildAddOption(
                              context,
                              'Search Title',
                              Icons.format_align_center_rounded,
                              () {
                                /* ************  add book by title *************** */
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor:
                                      Theme.of(context).colorScheme.surface,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(24)),
                                  ),
                                  builder: (BuildContext context) {
                                    return Padding(
                                      padding: EdgeInsets.only(
                                        bottom: MediaQuery.of(context)
                                            .viewInsets
                                            .bottom,
                                      ),
                                      child: Container(
                                        width: double.maxFinite,
                                        padding: const EdgeInsets.all(24),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Book',
                                                  style: TextStyle(
                                                    fontSize: 24,
                                                    fontWeight: FontWeight.bold,
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onSurface,
                                                  ),
                                                ),
                                                IconButton(
                                                  icon: const Icon(Icons.close),
                                                  onPressed: () =>
                                                      Navigator.pop(context),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 24),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                _buildAddOption(
                                                  context,
                                                  'Cover Image',
                                                  Icons.photo_outlined,
                                                  () {
                                                    // TODO: Implement image picker
                                                  },
                                                ),
                                                const SizedBox(
                                                  width: 16,
                                                ),
                                                const Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const Text(
                                                      "Title",
                                                      style: TextStyle(
                                                          fontSize: 26,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    const Text("Author"),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 24),
                                            Text(
                                              'Add To Collection',
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .onSurface,
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            Row(
                                              children: [
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child:
                                                      DropdownButtonFormField(
                                                    onChanged: (value) {},
                                                    items: [
                                                      const DropdownMenuItem(
                                                        value: '1',
                                                        child: const Text(
                                                            'To Read'),
                                                      ),
                                                      const DropdownMenuItem(
                                                        value: '2',
                                                        child: const Text(
                                                            'Reading'),
                                                      ),
                                                      const DropdownMenuItem(
                                                        value: '3',
                                                        child:
                                                            const Text('Read'),
                                                      ),
                                                    ],
                                                    decoration: InputDecoration(
                                                      hintText: 'To Read',
                                                      border:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .background,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 24),
                                            SizedBox(
                                              width: double.infinity,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  // TODO: Implement add book functionality
                                                  Navigator.pop(context);
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                  foregroundColor:
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .onPrimary,
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 16),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                ),
                                                child: const Text(
                                                  'Add Book',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                            _buildAddOption(
                              context,
                              'Scan ID',
                              Icons.qr_code_scanner_rounded,
                              () {
                                // TODO: Implement scan functionality
                              },
                            ),
                            _buildAddOption(
                              context,
                              'Cover Image',
                              Icons.photo_outlined,
                              () {
                                // TODO: Implement image picker
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Search Book',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Enter book title or ISBN',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Theme.of(context).colorScheme.background,
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: () {
                                if (_searchController.text.trim().isNotEmpty) {
                                  _searchBooks(_searchController.text.trim());
                                }
                              },
                            ),
                          ),
                          onSubmitted: (value) {
                            if (value.trim().isNotEmpty) {
                              _searchBooks(value.trim());
                            }
                          },
                        ),
                        const SizedBox(height: 8),
                        if (_isLoading)
                          const Center(child: CircularProgressIndicator()),
                        if (_error != null)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(_error!,
                                style: const TextStyle(color: Colors.red)),
                          ),
                        if (_searchResults.isNotEmpty)
                          SizedBox(
                            height: 200,
                            child: ListView.builder(
                              itemCount: _searchResults.length,
                              itemBuilder: (context, index) {
                                final book = _searchResults[index];
                                final title = book['title'] ?? '';
                                final author = (book['author_name'] != null &&
                                        book['author_name'].isNotEmpty)
                                    ? book['author_name'][0]
                                    : '';
                                final year =
                                    book['first_publish_year']?.toString() ??
                                        '';
                                final coverId = book['cover_i'];
                                final coverUrl = coverId != null
                                    ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg'
                                    : null;
                                return ListTile(
                                  leading: coverUrl != null
                                      ? Image.network(coverUrl,
                                          width: 40,
                                          height: 60,
                                          fit: BoxFit.cover)
                                      : const Icon(Icons.book),
                                  title: Text(title),
                                  subtitle: Text(
                                      '$author${year.isNotEmpty ? ' • $year' : ''}'),
                                  onTap: () {
                                    _prefillBook(book);
                                  },
                                );
                              },
                            ),
                          ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _authorController,
                                decoration: InputDecoration(
                                  hintText: 'Author',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor:
                                      Theme.of(context).colorScheme.background,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _yearController,
                                decoration: InputDecoration(
                                  hintText: 'Year',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor:
                                      Theme.of(context).colorScheme.background,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // TODO: Implement add book functionality
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              foregroundColor:
                                  Theme.of(context).colorScheme.onPrimary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Add Book',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildAddOption(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 32,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
