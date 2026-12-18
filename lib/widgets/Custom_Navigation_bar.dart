
import 'package:flutter/material.dart';

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({super.key});

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    const Center(child: Text('Home Screen')),
    const Center(child: Text('Booking Screen')),
    const Center(child: Text('Category Screen')),
    const Center(child: Text('Profile Screen')),
  ];

  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.calendar_month_rounded,
    Icons.grid_view_rounded,
    Icons.person_rounded,
  ];

  final List<String> titles = [
    'Home',
    'Booking',
    'Category',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),

        child: Row(
          children: List.generate(4, (index) {
            bool isSelected = selectedIndex == index;

            return Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icons[index],
                      size: 26,
                      color: isSelected
                          ? const Color(0xFF0090FF)
                          : Colors.grey,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      titles[index],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? const Color(0xFF0090FF)
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
