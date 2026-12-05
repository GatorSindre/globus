import 'package:material_ui/material_ui.dart';

const List<Color> eventColors = [
  Color(0xFF241333), // 0
  Color(0xFF32001B), // 1-2
  Color(0xFF51054B), // 3-4
  Color(0xFF400071), // 5-6
  Color(0xFF65009D), // 7-8
  Color(0xFF8701C3), // 9-10
  Color(0xFFC77DFF), // 11+
];

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    QuickNotes()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D043E),
      body: Padding(
        padding: const EdgeInsets.only(
          top: 40,
          bottom: 20,
          left: 20,
          right: 20,
        ),
        child: Column(
          children: [
            Center(
            child: IntrinsicWidth(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF160D24),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                  color: const Color(0xFF49305F),
                  width: 3,
                  style: BorderStyle.solid,
                )
              ),
              height: 200,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: List.generate(8, (columnValue) {
                    return Row(
                      children: List.generate(6, (rowValue) {
                        return Container(
                          width: 30,
                          height: 30, 
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF241333),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          alignment: Alignment.center,
                        );
                      })
                    );
                  }),
                ),
              ),
            ),
            )
            )
          ],
        ),
      )
    );
  }
}

class QuickNotes extends StatelessWidget {
  const QuickNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Home Page')),
    );
  }
}