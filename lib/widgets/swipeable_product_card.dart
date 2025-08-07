import 'package:assignement/constants/app.assets.dart';
import 'package:assignement/widgets/product_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SwipeableProductCard extends StatefulWidget {
  final double height;
  final bool isActive;
  final int index;
  final VoidCallback onSwipeLeft;
  final VoidCallback onSwipeRight;

  const SwipeableProductCard({
    super.key,
    required this.height,
    required this.index,
    required this.isActive,
    required this.onSwipeLeft,
    required this.onSwipeRight,
  });

  @override
  State<SwipeableProductCard> createState() => _SwipeableProductCardState();
}

class _SwipeableProductCardState extends State<SwipeableProductCard> {
  Offset _offset = Offset.zero;
  double _rotation = 0;

  // void _onPanUpdate(DragUpdateDetails details) {
  //   setState(() {
  //     // Only update horizontal (dx), ignore vertical (dy)
  //     _offset = Offset(_offset.dx + details.delta.dx, 0);
  //     _rotation = _offset.dx / 300;
  //   });
  // }

  // void _onPanEnd(DragEndDetails details) {
  //   if (_offset.dx > 150) {
  //     widget.onSwipeRight();
  //   } else if (_offset.dx < -150) {
  //     widget.onSwipeLeft();
  //   }

  //   setState(() {
  //     _offset = Offset.zero;
  //     _rotation = 0;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background image - fixed during swipe
        ProductCard(
          image: AppAssets.pbVideo,
          title: 'ABC Videos',
          price: '₹3000 ${widget.index}',
          rating: 4.6,
          isActive: true,
          height: widget.height,
          profileImage: AppAssets.personImage,
          userId: '230942944',
          designation: 'Designation',
        ),

        // Swipeable card with gesture and transform
        GestureDetector(
          // onPanUpdate: _onPanUpdate,
          // onPanEnd: _onPanEnd,
          behavior: HitTestBehavior.translucent,
          onHorizontalDragUpdate: (details) {
            setState(() {
              _offset = Offset(_offset.dx + details.delta.dx, 0);
              _rotation = _offset.dx / 300;
            });
          },
          onHorizontalDragEnd: (details) {
            if (_offset.dx > 150) {
              widget.onSwipeRight();
            } else if (_offset.dx < -150) {
              widget.onSwipeLeft();
            }

            setState(() {
              _offset = Offset.zero;
              _rotation = 0;
            });
          },
          child: Transform.translate(
            offset: _offset,
            child: Transform.rotate(
              angle: _rotation,
              child: Stack(
                children: [
                  ProductCard(
                    image: AppAssets.pbVideo,
                    title: 'ABC Videos',
                    price: '₹3000 ${widget.index}',
                    rating: 4.6,
                    isActive: true,
                    height: widget.height,
                    profileImage: AppAssets.personImage,
                    userId: '230942944',
                    designation: 'Designation',
                  ),
                  if (_offset.dx > 0)
                    Center(
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Icon(
                          Icons.favorite,
                          size: 30,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  if (_offset.dx < 0)
                    Center(
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Icon(
                          CupertinoIcons.clear,
                          size: 30,
                          color: Colors.red,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
