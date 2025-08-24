import 'package:flutter/material.dart';

class BookRecommendation {
  final String title;
  final String imageUrl;

  BookRecommendation({
    required this.title,
    required this.imageUrl,
  });
}

class BookRecomendations extends StatelessWidget {
  final List<BookRecommendation> recommendations = [
    BookRecommendation(
      title: "To Kill a Mockingbird",
      imageUrl: "https://picsum.photos/200/300",
    ),
    BookRecommendation(
      title: "Pride and Prejudice",
      imageUrl: "https://picsum.photos/200/300",
    ),
    BookRecommendation(
      title: "The Catcher in the Rye",
      imageUrl: "https://picsum.photos/200/300",
    ),
    BookRecommendation(
      title: "The Hobbit",
      imageUrl: "https://picsum.photos/200/300",
    ),
    BookRecommendation(
      title: "Fahrenheit 451",
      imageUrl: "https://picsum.photos/200/300",
    ),
    BookRecommendation(
      title: "The Alchemist",
      imageUrl: "https://picsum.photos/200/300",
    ),
  ];

  BookRecomendations({super.key});

  void _showLongPressMenu(
      BuildContext context, BookRecommendation book, Offset position) {
    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy,
        position.dx + 1,
        position.dy + 1,
      ),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      items: [
        PopupMenuItem<String>(
          value: 'add_to_library',
          child: Row(
            children: [
              Icon(Icons.add, color: Theme.of(context).primaryColor),
              const SizedBox(width: 8),
              const Text('Add to Library'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'add_to_wishlist',
          child: Row(
            children: [
              Icon(Icons.favorite_border,
                  color: Theme.of(context).primaryColor),
              const SizedBox(width: 8),
              const Text('Add to Wishlist'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'share',
          child: Row(
            children: [
              Icon(Icons.share, color: Theme.of(context).primaryColor),
              const SizedBox(width: 8),
              const Text('Share'),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value != null) {
        switch (value) {
          case 'add_to_library':
            // TODO: Implement add to library
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${book.title} added to library')),
            );
            break;
          case 'add_to_wishlist':
            // TODO: Implement add to wishlist
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${book.title} added to wishlist')),
            );
            break;
          case 'share':
            // TODO: Implement share
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Sharing ${book.title}')),
            );
            break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Recommended Books',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 400, // Height for two rows
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.7,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: recommendations.length,
            itemBuilder: (context, index) {
              final book = recommendations[index];
              return GestureDetector(
                onLongPressStart: (details) => _showLongPressMenu(
                  context,
                  book,
                  details.globalPosition,
                ),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 4,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Book Cover Image
                      Image.network(
                        book.imageUrl,
                        fit: BoxFit.cover,
                      ),
                      // Gradient overlay for better text visibility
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
                          ),
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            book.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      // Add button
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 20,
                            ),
                            onPressed: () {
                              // TODO: Implement add to reading list functionality
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
