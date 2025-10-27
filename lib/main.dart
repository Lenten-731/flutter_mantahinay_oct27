import 'package:flutter/material.dart';

void main() {
  runApp(const ListCycleApp());
}

class ListCycleApp extends StatelessWidget {
  const ListCycleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Cycle App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CycleScreen(),
    );
  }
}

class CycleScreen extends StatefulWidget {
  const CycleScreen({super.key});

  @override
  State<CycleScreen> createState() => _CycleScreenState();
}

class _CycleScreenState extends State<CycleScreen> {
  // ✅ List of quotes
  final List<String> items = [
    'Quote 1: "The only way to do great work is to love what you do." - Steve Jobs',
    'Quote 2: "Believe you can and you\'re halfway there." - Theodore Roosevelt',
    'Quote 3: "The future belongs to those who believe in the beauty of their dreams." - Eleanor Roosevelt',
    'Quote 4: "You miss 100% of the shots you don\'t take." - Wayne Gretzky',
    'Quote 5: "In the middle of every difficulty lies opportunity." - Albert Einstein',
  ];

  int currentIndex = 0;

  // Function to cycle to the next quote
  void cycleNext() {
    if (items.isEmpty) return;
    setState(() {
      currentIndex = (currentIndex + 1) % items.length;
    });
  }

  // Function to delete the current quote
  void deleteQuote() {
    if (items.isEmpty) return;

    setState(() {
      final removed = items.removeAt(currentIndex);

      if (currentIndex >= items.length) {
        currentIndex = 0;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Deleted: $removed')),
      );
    });
  }

  // 🆕 Function to add a new quote
  void addQuote() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add a New Quote'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter your quote here...',
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newQuote = controller.text.trim();
              if (newQuote.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Quote cannot be empty!')),
                );
                return;
              }

              setState(() {
                items.add('Quote ${items.length + 1}: "$newQuote" - You');
                currentIndex = items.length - 1;
              });

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Added new quote: "$newQuote"')),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Cycle App')),
      body: Center(
        child: items.isEmpty
            ? const Text(
                'No more quotes left!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CycleItem(text: items[currentIndex]),
                  const SizedBox(height: 20),
                  CycleButton(
                    label: 'Cycle Next',
                    onPressed: cycleNext,
                  ),
                  const SizedBox(height: 10),
                  CycleButton(
                    label: 'Delete Quote',
                    onPressed: deleteQuote,
                  ),
                  const SizedBox(height: 10),
                  // 🆕 Add Quote Button
                  CycleButton(
                    label: 'Add Quote',
                    onPressed: addQuote,
                  ),
                ],
              ),
      ),
    );
  }
}

// Custom Widget: Card displaying a quote
class CycleItem extends StatelessWidget {
  final String text;

  const CycleItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          text,
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

// Custom Widget: Button that accepts a function as parameter
class CycleButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const CycleButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(label),
    );
  }
}
