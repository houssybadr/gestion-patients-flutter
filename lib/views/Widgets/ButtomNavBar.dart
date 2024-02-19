import 'package:flutter/material.dart';

// class ButtomNavBar extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return BottomAppBar(
//       child: Container(
//         height: 60.0,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: <Widget>[
//             IconButton(
//               icon: Icon(Icons.home),
//               onPressed: () {},
//             ),
//             IconButton(
//               icon: Icon(Icons.search),
//               onPressed: () {},
//             ),
//             IconButton(
//               icon: Icon(Icons.notifications),
//               onPressed: () => {},
//             ),
//             IconButton(
//               icon: Icon(Icons.person),
//               onPressed: () => {},
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class ButtomNavBar extends StatefulWidget {
  @override
  _ButtomNavBarState createState() => _ButtomNavBarState();
}

class _ButtomNavBarState extends State<ButtomNavBar> {
  int _selectedIndex = 0;
  final List<IconData> _icons = [
    Icons.home,
    Icons.people,
    Icons.analytics,
    Icons.local_activity
  ];
  final List<String> _labels = [
    'Home',
    'Patient',
    'Analytics',
    'Tickets',
  ];

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      child: Container(
        height: 60.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_icons.length, (index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _icons[index],
                    color: _selectedIndex == index ? Colors.purple : Colors.black,
                  ),
                  Text(
                    _labels[index],
                    style: TextStyle(
                      color: _selectedIndex == index ? Colors.purple : Colors.black,
                      fontSize: 12.0,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}


