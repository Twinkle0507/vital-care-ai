import 'package:flutter/material.dart';
import 'package:my_app/screens/members_screen.dart';
import 'health_screen.dart';
import 'routine_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F7FB),

      body: SafeArea(
        child: Column(
          children: [

            // 🔝 HEADER
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    "VitalCare AI ✨",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),

                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        child: Icon(Icons.person),
                      ),
                      PopupMenuButton(
                        onSelected: (value) {
                          if (value == "logout") {
                            Navigator.pushNamedAndRemoveUntil(
                                context, '/login', (route) => false);
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(value: "logout", child: Text("Logout")),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),

            // 👋 HELLO ONLY IN AVATAR
            if (selectedIndex == 0)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello, User 👋",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "How are you feeling today?",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),

            SizedBox(height: selectedIndex == 0 ? 20 : 0),

            // 🔄 BODY
            Expanded(
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 300),
                child: getBody(),
              ),
            ),

            // 🔥 BOTTOM NAV
            Container(
              margin: EdgeInsets.all(12),
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10)
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  navItem(Icons.smart_toy, "Avatar", 0),
                  navItem(Icons.favorite, "Health", 1),
                  navItem(Icons.calendar_today, "Reports", 2),
                  navItem(Icons.group, "Members", 3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////
  // 🔄 BODY SWITCH
  //////////////////////////////////////////////////////
  Widget getBody() {
    switch (selectedIndex) {
      case 0:
        return avatarBody();
      case 1:
        return HealthScreen();
      case 2:
        return RoutineScreen();
      case 3:
        return MembersScreen();
      default:
        return avatarBody();
    }
  }

  //////////////////////////////////////////////////////
  // 🤖 AVATAR BODY
  //////////////////////////////////////////////////////
  Widget avatarBody() {
    return Column(
      children: [

        // ❤️ CARDS
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [

              Expanded(
                child: buildCard(
                  "Temperature",
                  "36.7°C",
                  Icons.thermostat,
                  Colors.green,
                ),
              ),

              SizedBox(width: 10),

              Expanded(
                child: buildCard(
                  "Heart Rate",
                  "72 BPM",
                  Icons.favorite,
                  Colors.red,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 25),

        // 🤖 AVATAR (CLICKABLE)
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/avatar');
          },
          child: CircleAvatar(
            radius: 65,
            backgroundImage: AssetImage("assets/images/logo.png"),
          ),
        ),

        SizedBox(height: 25),

        // 💬 CHAT CARD
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10)
              ],
            ),
            child: Row(
              children: [

                CircleAvatar(
                  backgroundColor: Colors.green.withOpacity(0.1),
                  child: Icon(Icons.smart_toy, color: Colors.green),
                ),

                SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Chat with AI",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        "Ask anything about your health",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: StadiumBorder(),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/ChatScreen');
                  },
                  child: Text("Start"),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  //////////////////////////////////////////////////////
  // 🔧 CARD
  //////////////////////////////////////////////////////
  Widget buildCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          SizedBox(height: 10),
          Text(value,
              style:
                  TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text(title, style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  //////////////////////////////////////////////////////
  // 🔧 NAV ITEM
  //////////////////////////////////////////////////////
  Widget navItem(IconData icon, String label, int index) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              color: isSelected ? Colors.green : Colors.black),
          SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}