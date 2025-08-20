import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prelim App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0; // mo track sa currently selected tab

  // pages
  static const List<Widget> _pages = <Widget>[
    Center(child: Text('Steps in setting up the environment for Flutter/Dart application:\n1. Download the FlutterSDK\n2. Extract the downloaded file to a desired folder.\n3. Open the file and locate "bin". Open it with terminal.\n4. In terminal, the steps are as follows; pwd.\n5. do; gedit .bas .bashrc ; and go to the lowest part and insert export PATH=(path). And save.\n6. If no gedit, you can use; nano ~/.bashrc ; go to the lowest and insert the export PATH=(path), and save it. Exit out of nano and type source ~/.bashrc\n7. Now you can test if successful by typing; flutter doctor ;\n\nSteps in creating a new Flutter application:\n1. Open terminal and create a new directory; mkdir proj_folder.\n2. Then create your flutter application; flutter create proj_name ; .\n3. Once the downloading has finished type; cd proj_name ; and you can run the app with ; flutter run ; you can edit the code using ; code . ;\n4. That is all!', style: TextStyle(fontSize: 25))),
    Center(child: Text('The difference between flutter and dart is that flutter is a UI framework and Dart is the programming language behind flutter.' , style: TextStyle(fontSize: 25))),
  ];


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prelim App'),
        backgroundColor: Colors.blue,
      ),
      body: _pages[_selectedIndex], // display
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.cyan[900],
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex, 
        selectedItemColor: Colors.white, 
        onTap: _onItemTapped,
      ),
    );
  }
}










