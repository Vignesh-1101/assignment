import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final double rating;
  final bool isActive;
  final double height;
  final String profileImage;
  final String userId;
  final String designation;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.rating,
    this.isActive = false,
    required this.height,
    required this.profileImage,
    required this.userId,
    required this.designation,
  });

  @override
  Widget build(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width * 0.9;

    return Card(
      // Card creates shadow and handles shape
      elevation: 8,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      clipBehavior: Clip.antiAlias, // Ensures rounded clip for its children
      child: Container(
        width: cardWidth,
        height: height,
        color: Colors.transparent,
        child: Stack(
          children: [
            // The background image
            Positioned.fill(child: Image.asset(image, fit: BoxFit.cover)),

            // Dark overlay for readability
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.25)),
            ),

            // Central Play button
            Center(
              child: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white70,
                child: Icon(Icons.play_arrow, color: Colors.black, size: 36),
              ),
            ),

            // Top profile row
            Positioned(
              left: 16,
              right: 16,
              top: 14,
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(profileImage),
                    radius: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '#$userId',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    designation,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            // Bottom info (title, icons, price, rating)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                // The semi-transparent box at the bottom
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(20),
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title with icons
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.share_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 14),
                        Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Price and Rating
                    Row(
                      children: [
                        Text(
                          price,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                        const Spacer(),
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                      ],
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
}
