import 'package:flutter/material.dart';
import 'book_details.dart';

class Book {
  final String title;
  final String author;
  final String imageUrl;
  final int currentPage;
  final int totalPages;

  Book({
    required this.title,
    required this.author,
    required this.imageUrl,
    required this.currentPage,
    required this.totalPages,
  });
}

class Reading extends StatelessWidget {
  final List<Book> books = [
    Book(
      title: "The Great Gatsby",
      author: "F. Scott Fitzgerald",
      imageUrl: "https://picsum.photos/200/300",
      currentPage: 45,
      totalPages: 180,
    ),
    Book(
      title: "1984",
      author: "George Orwell",
      imageUrl: "https://picsum.photos/200/300",
      currentPage: 120,
      totalPages: 328,
    ),
    // Add more sample books as needed
  ];

  Reading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Currently Reading',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              final progress = book.currentPage / book.totalPages;
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetails(book: book),
                      ),
                    );
                  },
                  child: Card(
                    color: Theme.of(context).colorScheme.primary,
                    elevation: 4,
                    child: GestureDetector(
                      onLongPress: () => _showQuickMenu(context, book),
                      child: Container(
                        width: 350,
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            // Image Column
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                book.imageUrl,
                                height: 150,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Book Information Column
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    book.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    book.author,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Page ${book.currentPage} of ${book.totalPages}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(height: 8),
                                  LinearProgressIndicator(
                                    value: progress,
                                    backgroundColor:
                                        Theme.of(context).primaryColorLight,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Theme.of(context).colorScheme.secondary,
                                    ),
                                    minHeight: 8,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${(progress * 100).toStringAsFixed(1)}%',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Theme.of(context)
                                          .secondaryHeaderColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showQuickMenu(BuildContext context, Book book) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Book info header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Book cover
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        book.imageUrl,
                        height: 60,
                        width: 40,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 60,
                            width: 40,
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.1),
                            child: Icon(
                              Icons.book,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Book details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            book.author,
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.7),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Page ${book.currentPage} of ${book.totalPages}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // Menu options
              _buildMenuOption(
                context,
                Icons.play_arrow,
                'Continue Reading',
                () {
                  Navigator.pop(context);
                  _continueReading(context, book);
                },
                color: Colors.green,
              ),
              _buildMenuOption(
                context,
                Icons.pause,
                'Pause Reading',
                () {
                  Navigator.pop(context);
                  _pauseReading(context, book);
                },
                color: Colors.orange,
              ),
              _buildMenuOption(
                context,
                Icons.edit,
                'Update Pages Read',
                () {
                  Navigator.pop(context);
                  _updatePagesRead(context, book);
                },
                color: Colors.blue,
              ),
              _buildMenuOption(
                context,
                Icons.bookmark_add,
                'Add to Favorites',
                () {
                  Navigator.pop(context);
                  _addToFavorites(context, book);
                },
                color: Colors.purple,
              ),
              _buildMenuOption(
                context,
                Icons.share,
                'Share Progress',
                () {
                  Navigator.pop(context);
                  _shareProgress(context, book);
                },
                color: Colors.teal,
              ),
              _buildMenuOption(
                context,
                Icons.stop,
                'Drop Book',
                () {
                  Navigator.pop(context);
                  _dropBook(context, book);
                },
                color: Colors.red,
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuOption(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color? color,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: color ?? Theme.of(context).colorScheme.primary,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      onTap: onTap,
    );
  }

  void _pauseReading(BuildContext context, Book book) {
    // TODO: Implement pause reading functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Paused reading: ${book.title}'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _dropBook(BuildContext context, Book book) {
    // TODO: Implement drop book functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Dropped: ${book.title}'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _updatePagesRead(BuildContext context, Book book) {
    final TextEditingController pageController = TextEditingController(
      text: book.currentPage.toString(),
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Update Pages Read'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('How many pages have you read in "${book.title}"?'),
              const SizedBox(height: 16),
              TextField(
                controller: pageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Pages Read',
                  border: OutlineInputBorder(),
                  hintText: 'Enter current page number',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newPage = int.tryParse(pageController.text);
                if (newPage != null &&
                    newPage >= 0 &&
                    newPage <= book.totalPages) {
                  Navigator.pop(context);
                  // TODO: Update the book's current page in your data source
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Updated to page $newPage'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Please enter a valid page number (0-${book.totalPages})'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }

  void _continueReading(BuildContext context, Book book) {
    // TODO: Implement continue reading functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Continuing to read: ${book.title}'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _addToFavorites(BuildContext context, Book book) {
    // TODO: Implement add to favorites functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${book.title} to favorites'),
        backgroundColor: Colors.purple,
      ),
    );
  }

  void _shareProgress(BuildContext context, Book book) {
    // TODO: Implement share progress functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing progress for: ${book.title}'),
        backgroundColor: Colors.teal,
      ),
    );
  }
}
