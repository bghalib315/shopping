import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ourpro/login.dart';


class CustomBottomNavigationBar extends StatefulWidget {
  CustomBottomNavigationBar({super.key, required this.selectPage});
  String selectPage;
  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  // Track selected index
  late int? _selectedIndex;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.selectPage == 'profile') {
      _selectedIndex = 3;
    } else if (widget.selectPage == 'payment') {
      _selectedIndex = 2;
    } else if (widget.selectPage == 'customer') {
      _selectedIndex = 1;
    } else if (widget.selectPage == 'home' || widget.selectPage == null) {
      _selectedIndex = 0;
    }
  }

  // Update index when an item is tapped
  void _onNavBarItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Navigate to different pages based on the tapped index
    switch (index) {
      case 0:
        // Navigate to Home
     Navigator.pushReplacementNamed(context, "/HomePage");

        break;
      case 1:
        // Navigate to ride
        
          Navigator.pushReplacementNamed(context, "/customer_screen");
       
        
        break;
      case 2:
      
          Navigator.pushReplacementNamed(context, "/ReceiptScreen");
        
        break;
      case 3:
        // Navigate to Profile
       // Navigator.pushReplacementNamed(context, "/Profile");
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black.withOpacity(.2))),
      ),
      child: NavigationBar(
        animationDuration: const Duration(seconds: 1),
        backgroundColor: Theme.of(context).canvasColor,
        selectedIndex: _selectedIndex!,
        onDestinationSelected: (index) {
          // setState(() {
          //   _selectedIndex = index;
          // });
          _onNavBarItemTapped(index);
        },
        shadowColor: Colors.black87,
        destinations: [
          NavigationDestination(
            icon: Icon(CupertinoIcons.home),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_taxi_outlined),
            selectedIcon: Icon(Icons.local_taxi_outlined),
            label: "Ride",
          ),
          // NavigationDestination(
          //   icon: Icon(
          //     Icons.add_location_alt_outlined,
          //   ),
          //   selectedIcon: Icon(
          //     Icons.assistant_direction_rounded,
          //   ),
          //   label: "طلب رحلة",
          // ),
          NavigationDestination(
            icon: Icon(Icons.payments_outlined),
            selectedIcon: Icon(Icons.payments_outlined),
            label: 'Payment',
          ),
          NavigationDestination(
            icon: Icon(CupertinoIcons.person),
            selectedIcon: Icon(CupertinoIcons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
