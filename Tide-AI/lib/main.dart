import 'package:flutter/material.dart';

void main() => runApp(const TideApp());

class TideColors {
  static const background = Color(0xFFF5EFE6);
  static const card = Color(0xFFFFFCF8);
  static const ink = Color(0xFF2F2B28);
  static const inkMuted = Color(0xFF8B8178);
  static const border = Color(0xFFE7DCCB);
  static const primary = Color(0xFF7EA3B0);

  static const priHigh = Color(0xFFE07A5F);
  static const priMed = Color(0xFFE9C46A);
  static const priLow = Color(0xFF84A98C);

  static const darkBg = Color(0xFF181818);
  static const darkCard = Color(0xFF252525);
  static const darkInk = Color(0xFFF7F2EC);
  static const darkMuted = Color(0xFFB9B1AA);
  static const darkBorder = Color(0xFF333333);
}

class Task {
  String title, priority;
  bool isDone;
  Task({required this.title, this.priority = 'med', this.isDone = false});

  Color get priorityColor {
    switch (priority) {
      case 'high':
        return TideColors.priHigh;
      case 'low':
        return TideColors.priLow;
      default:
        return TideColors.priMed;
    }
  }
}

class TideApp extends StatefulWidget {
  const TideApp({super.key});
  @override
  State<TideApp> createState() => _TideAppState();
}

class _TideAppState extends State<TideApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: TideColors.background,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: TideColors.darkBg,
        useMaterial3: true,
      ),
      home: HomeScreen(
        isDark: isDark,
        toggleTheme: () => setState(() => isDark = !isDark),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback toggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.toggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> tasks = [
    Task(title: 'Submit DBMS assignment', priority: 'high'),
    Task(title: 'Call Amma'),
    Task(title: 'Gym - leg day', priority: 'low'),
    Task(title: 'Review Figma prototype', isDone: true)
  ];

  void addTask(String title, String priority) {
    if (title.trim().isEmpty) return;
    setState(() => tasks.add(Task(title: title.trim(), priority: priority)));
  }

  void openSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: widget.isDark ? TideColors.darkCard : TideColors.card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (_) => AddTaskSheet(onAdd: addTask),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.isDark;
    final text = dark ? TideColors.darkInk : TideColors.ink;
    final muted = dark ? TideColors.darkMuted : TideColors.inkMuted;
    final card = dark ? TideColors.darkCard : TideColors.card;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: openSheet,
        backgroundColor: TideColors.primary,
        elevation: 10,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Tide AI",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      color: text,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: IconButton(
                      onPressed: widget.toggleTheme,
                      icon: Icon(
                        dark
                            ? Icons.light_mode_rounded
                            : Icons.dark_mode_rounded,
                        color: TideColors.primary,
                      ),
                    ),
                  )
                ],
              ),
              Text(
                "your calm productivity space",
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: dark ? TideColors.darkBorder : TideColors.border,
                    ),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                        color: Colors.black.withOpacity(.05),
                      )
                    ]),
                child: Row(
                  children: [
                    const Text(
                      "🐚",
                      style: TextStyle(fontSize: 30),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        "Small waves make big oceans.\nJust finish the next task.",
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: text,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "${tasks.where((e) => !e.isDone).length} tasks remaining",
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final t = tasks[index];

                    return GestureDetector(
                      onTap: () {
                        setState(() => t.isDone = !t.isDone);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: card,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                              color: Colors.black.withOpacity(.04),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Checkbox(
                              value: t.isDone,
                              activeColor: TideColors.priLow,
                              onChanged: (_) {
                                setState(() => t.isDone = !t.isDone);
                              },
                            ),
                            Expanded(
                              child: Text(
                                t.title,
                                style: TextStyle(
                                  color: text,
                                  decoration: t.isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                            ),
                            CircleAvatar(
                              radius: 6,
                              backgroundColor: t.priorityColor,
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class AddTaskSheet extends StatefulWidget {
  final Function(String, String) onAdd;

  const AddTaskSheet({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final controller = TextEditingController();

  String priority = 'med';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "New Task",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "What needs doing?",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: ['high', 'med', 'low'].map((p) {
              final color = p == 'high'
                  ? TideColors.priHigh
                  : p == 'low'
                      ? TideColors.priLow
                      : TideColors.priMed;

              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ChoiceChip(
                  label: Text(p.toUpperCase()),
                  selected: priority == p,
                  selectedColor: color,
                  labelStyle: TextStyle(
                    color: priority == p ? Colors.white : Colors.black,
                  ),
                  onSelected: (_) {
                    setState(() => priority = p);
                  },
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: TideColors.primary,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),
              ),
              onPressed: () {
                widget.onAdd(
                  controller.text,
                  priority,
                );

                Navigator.pop(context);
              },
              child: const Text(
                "Save Task",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
