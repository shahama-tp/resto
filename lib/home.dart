import 'package:flutter/material.dart';
import 'package:resto_home_page/widgets/side_bar.dart';
import 'package:resto_home_page/widgets/table_card.dart';
import 'package:resto_home_page/widgets/top_navigation.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 248, 248),
      body: Row(
        children: [
          const Sidebar(),
          Expanded(
            child: Column(
              children: [
                const TopNavigation(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tables Overview',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 30),
                        Expanded(
                          child: GridView.count(
                            crossAxisCount: 3,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: 1.2,
                            children: const [
                              TableCard(
                                table: 'T1',
                                items: [
                                  'Masala Dosa',
                                  'Chicken Biriyani(1)',
                                  '2 Porotta',
                                  'Alfam',
                              
                                ],
                                time: '2 min',
                                status: 'Pending',
                                bgColor: Colors.white,
                              ),
                              TableCard(
                                table: 'T2',
                                items: [
                                  'Alfam',
                                  'Tea',
                                  '2 Porotta',
                                ],
                                time: '5 min',
                                status: 'Preparing',
                                bgColor: Color(0xFFE6F3FF),
                              ),
                              TableCard(
                                table: 'T3',
                                items: [],
                                status: 'No Order',
                                bgColor: Colors.white,
                              ),
                              TableCard(
                                table: 'T4',
                                items: [
                                  'Grilled Chicken',
                                  'Apple Juice',
                                  '2 Porotta',
                                ],
                                time: '7 min',
                                status: 'Preparing',
                                bgColor: Color(0xFFE6F3FF),
                              ),
                              TableCard(
                                table: 'T5',
                                items: [],
                                status: 'No Order',
                                bgColor: Colors.white,
                              ),
                              TableCard(
                                table: 'T6',
                                items: [
                                  'Full Mandhi',
                                  'Apple Juice',
                                  '2 Porotta',
                                ],
                                time: '8 min',
                                status: 'Completed',
                                bgColor: Color.fromARGB(255, 232, 245, 232),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
