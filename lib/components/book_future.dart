import 'package:flutter/material.dart';

class BookFuture extends StatelessWidget {
  const BookFuture({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Upcoming Reads',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        SizedBox(
          height: 550, // Adjust based on your needs
          child: GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.75,
            children: [
              _buildBookCard(
                context,
                'The Midnight Library',
                'Matt Haig',
                'Fiction',
                '85%',
                Icons.auto_stories,
              ),
              _buildBookCard(
                context,
                'Project Hail Mary',
                'Andy Weir',
                'Science Fiction',
                '60%',
                Icons.rocket_launch,
              ),
              _buildBookCard(
                context,
                'Atomic Habits',
                'James Clear',
                'Self-Help',
                '40%',
                Icons.psychology,
              ),
              _buildBookCard(
                context,
                'The Psychology of Money',
                'Morgan Housel',
                'Finance',
                '25%',
                Icons.attach_money,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBookCard(
    BuildContext context,
    String title,
    String author,
    String genre,
    String progress,
    IconData icon,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDarkMode
        ? Theme.of(context).colorScheme.secondary
        : Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onLongPress: () => _showQuickMenu(context, title, author),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Book Cover Placeholder - covers entire card
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  icon,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            // Book Details - positioned on top of image
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.8),
                      Colors.transparent,
                    ],
                  ),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(12),
                  ),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      author,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.8),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        genre,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /******************* Modify the menu so that its a small quick context menu and not a drawer ****************/
  void _showQuickMenu(BuildContext context, String title, String author) {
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
                child: Column(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      author,
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              // Menu options
              _buildMenuOption(
                context,
                Icons.play_arrow,
                'Start Reading',
                () {
                  Navigator.pop(context);
                  _startReading(context, title);
                },
              ),
              _buildMenuOption(
                context,
                Icons.bookmark_add,
                'Add to Reading List',
                () {
                  Navigator.pop(context);
                  _addToReadingList(context, title);
                },
              ),
              _buildMenuOption(
                context,
                Icons.favorite_border,
                'Add to Favorites',
                () {
                  Navigator.pop(context);
                  _addToFavorites(context, title);
                },
              ),
              _buildMenuOption(
                context,
                Icons.share,
                'Share Book',
                () {
                  Navigator.pop(context);
                  _shareBook(context, title, author);
                },
              ),
              _buildMenuOption(
                context,
                Icons.info_outline,
                'View Details',
                () {
                  Navigator.pop(context);
                  _viewDetails(context, title);
                },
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
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: Theme.of(context).colorScheme.primary,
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

  void _startReading(BuildContext context, String title) {
    // TODO: Implement start reading functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Started reading: $title'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  void _addToReadingList(BuildContext context, String title) {
    // TODO: Implement add to reading list functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added to reading list: $title'),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }

  void _addToFavorites(BuildContext context, String title) {
    // TODO: Implement add to favorites functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added to favorites: $title'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _shareBook(BuildContext context, String title, String author) {
    // TODO: Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: $title by $author'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _viewDetails(BuildContext context, String title) {
    // TODO: Implement view details functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Viewing details for: $title'),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
