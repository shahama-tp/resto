import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'order_item.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 270,
      color: const Color(0xFFFF8C00),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.restaurant,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Brand Name',
                  style: GoogleFonts.montserrat(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Latest Orders',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: const [
                OrderItem(
                  table: 'T1',
                  items: [
                    'Masala Dosa',
                    'Chicken Biriyani(1)',
                    '2 Porotta',
                    'Grilled Chicken',
                  ],
                  time: '2 min',
                ),
                OrderItem(
                  table: 'T2',
                  items: [
                    'Alfam',
                    'Tea',
                    '2 Porotta',
                  ],
                  time: '5 min',
                ),
                OrderItem(
                  table: 'T4',
                  items: [
                    'Grilled Chicken',
                    'Apple Juice',
                    '2 Porotta',
                  ],
                  time: '7 min',
                ),
                OrderItem(
                  table: 'T6',
                  items: [
                    'Full Mandhi',
                    'Apple Juice',
                    '2 Porotta',
                  ],
                  time: '8 min',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
