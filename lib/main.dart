import 'package:material_ui/material_ui.dart';
import 'package:globus/models/event.dart';

const List<Color> eventColors = [
  Color(0xFF241333),
  Color(0xFF32001B),
  Color(0xFF51054B),
  Color(0xFF400071),
  Color(0xFF65009D),
  Color(0xFF8701C3),
  Color(0xFFC77DFF),
];

List<Event> events = [
  Event(
    datetime: DateTime(2027, 01, 03),
    name: 'Homework',
    description: 'Finish flutter project',
    category: 'task',
    start: const TimeOfDay(hour: 15, minute: 30),
  ),

  Event(
    datetime: DateTime(2026, 12, 23),
    name: 'Dad',
    category: 'birthday',
  ),
];

/*    Adding a new event
setState(() {
  events.add(
    Event(
      datetime: DateTime.now(),
      name: 'New event',
      description: 'Something',
      category: 'Other',
    ),
  );
});
*/

void main() {
  runApp(const MainApp());
}

class Week {
  final DateTime startDate;

  const Week({
    required this.startDate,
  });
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
    QuickNotes(),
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

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final DateTime startDate = DateTime(2025, 1, 1);
  final DateTime endDate = DateTime(2030, 12, 31);

  final ScrollController _scrollController = ScrollController();

  List<Week> generateWeeks() {
    // Find Monday of the starting week
    DateTime firstMonday = startDate.subtract(
      Duration(days: startDate.weekday - DateTime.monday),
    );

    List<Week> weeks = [];

    DateTime currentMonday = firstMonday;

    // Generate weeks until the end date
    while (!currentMonday.isAfter(endDate)) {
      weeks.add(
        Week(startDate: currentMonday),
      );

      currentMonday = currentMonday.add(
        const Duration(days: 7),
      );
    }

    return weeks;
  }

  bool isCurrentWeek(Week week) {
    DateTime now = DateTime.now();

    DateTime monday = now.subtract(
      Duration(days: now.weekday - DateTime.monday),
    );

    return week.startDate == DateTime(
      monday.year,
      monday.month,
      monday.day,
    );
  }

  @override
  Widget build(BuildContext context) {

    final weeks = generateWeeks();

    final int rowCount = (weeks.length / 6).ceil();

    return Scaffold(
      backgroundColor: const Color(0xFF1D043E),

      body: Padding(
        padding: const EdgeInsets.only(
          top: 60,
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
                    ),
                  ),

                  height: 160,

                  child: SingleChildScrollView(
                    controller: _scrollController,
                    scrollDirection: Axis.vertical,

                    child: Column(
                      children: List.generate(rowCount, (rowIndex) {

                        return Row(
                          children: List.generate(6, (columnIndex) {

                            int weekIndex =
                                rowIndex * 6 + columnIndex;

                            // Handle incomplete final row
                            if (weekIndex >= weeks.length) {
                              return const SizedBox(
                                width: 38,
                                height: 38,
                              );
                            }

                            Week week = weeks[weekIndex];

                            return Container(
                              width: 30,
                              height: 30,
                              margin: const EdgeInsets.all(4),

                              decoration: BoxDecoration(
                                color: isCurrentWeek(week)
                                    ? Colors.white
                                    : const Color(0xFF241333),

                                borderRadius:
                                    BorderRadius.circular(11),
                              ),

                              alignment: Alignment.center,
                            );
                          }),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),

              child: Text(
                'Total weeks: ${weeks.length}',

                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
            ),

            Text(
              'Current date: ${DateTime.now().toString().split(' ')[0]}',

              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

class QuickNotes extends StatelessWidget {
  const QuickNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Home Page'),
      ),
    );
  }
}
