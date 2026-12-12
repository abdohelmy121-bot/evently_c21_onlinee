import 'package:evently_c21_online/core/theme/app_colors.dart';
import 'package:evently_c21_online/modules/auth/screens/login_screen.dart';
import 'package:evently_c21_online/modules/event/screens/add_event_screen.dart';
import 'package:evently_c21_online/modules/layout/screens/fav_screen.dart';
import 'package:evently_c21_online/modules/layout/screens/home_screen.dart';
import 'package:evently_c21_online/modules/layout/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int index = 0;
  List<Widget> screens = [HomeScreen(), FavScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: theme.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(360)),
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return AddEventScreen();
          },));
        },
      ),
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
          onTap: (value) {
            index = value;
            setState(() {});
          },
          currentIndex: index,
          items: [
            BottomNavigationBarItem(
                icon: ImageIcon(
                  AssetImage("assets/icons/home.png"),
                  size: 26,
                ),
                label: "Home"),
            BottomNavigationBarItem(
                icon: ImageIcon(
                  AssetImage("assets/icons/heart.png"),
                  size: 26,
                ),
                label: "Favorite"),
            BottomNavigationBarItem(
                icon: ImageIcon(
                  AssetImage("assets/icons/user.png"),
                  size: 26,
                ),
                label: "Profile"),
          ]),
    );
  }
}
