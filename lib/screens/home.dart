import 'package:flutter/material.dart';
import 'package:lugat/screens/fragments/quiz.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;
  final PageController _controller = PageController();
  List<Map<String, dynamic>> royxat = [
    {
      "name": "Task 1",
      "words": [
        {"uz": "Salom", "en": "Hello"},
        {"uz": "Olma", "en": "Hello"},
        {"uz": "Salom", "en": "Hello"},
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
  }

  void newRoyxat() {
    String name = "";
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Yangi ro'yxat"),
          content: TextField(
            onChanged: (value) {
              name = value;
            },
            decoration: InputDecoration(
              hint: Opacity(opacity: .7, child: Text("Ro'yxat nomi")),
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Bekor qilish"),
            ),
            TextButton(
              onPressed: () {
                if (name.isEmpty) return;
                setState(() {
                  royxat.add({"name": name, "words": []});
                });
                Navigator.pop(context);
              },
              child: Text("Qo'shish"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> fragments = [
      Placeholder(),
      Placeholder(),
      Quiz(
        royxat: royxat,
        onUpdate: (delete, index, value) {
          if (delete) {
            setState(() {
              royxat.removeAt(index);
            });
          } else {
            setState(() {
              royxat[index] = value;
            });
          }
        },
        newRoyxat: () {
          newRoyxat();
        },
      ),
      Placeholder(),
    ];
    return Scaffold(
      appBar: AppBar(title: Text("Lug'at")),
      body: Center(
        child: PageView.builder(
          itemCount: 4,
          controller: _controller,
          onPageChanged: (value) {
            setState(() {
              _selectedIndex = value;
            });
          },
          itemBuilder: (context, index) {
            return fragments[index];
          },
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
            _controller.jumpToPage(value);
            //_controller.animateToPage(
            //  value,
            //  duration: Duration(milliseconds: 200),
            //  curve: Curves.elasticInOut,
            //);
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_rounded),
            label: "Asosiy",
          ),
          NavigationDestination(
            icon: Icon(Icons.book_rounded),
            label: "Lug'at",
          ),
          NavigationDestination(icon: Icon(Icons.abc_rounded), label: "Quiz"),
          NavigationDestination(
            icon: Icon(Icons.settings_rounded),
            label: "Sozlamalar",
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 2
          ? FloatingActionButton.extended(
              onPressed: () {
                newRoyxat();
              },
              icon: Icon(Icons.add_rounded),
              label: Text("Qo'shish"),
            )
          : null,
    );
  }
}
