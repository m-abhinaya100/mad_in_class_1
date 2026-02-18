import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tabs Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: DefaultTabController(
        length: 4,
        child: const _TabsNonScrollableDemo(),
      ),
    );
  }
}

class _TabsNonScrollableDemo extends StatefulWidget {
  const _TabsNonScrollableDemo();

  @override
  State<_TabsNonScrollableDemo> createState() => _TabsNonScrollableDemoState();
}

class _TabsNonScrollableDemoState extends State<_TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;
  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String get restorationId => 'tab_non_scrollable_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: [
            for (final tab in tabs) Tab(text: tab),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTab1(tabs[0]),
          _buildTab2(tabs[1]),
          _buildTab3(tabs[2]),
          _buildTab4(tabs[3]),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).colorScheme.primaryContainer,
        shape: const CircularNotchedRectangle(),
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.home),
                onPressed: () => _tabController.animateTo(0),
              ),
              IconButton(
                icon: const Icon(Icons.image),
                onPressed: () => _tabController.animateTo(1),
              ),
              IconButton(
                icon: const Icon(Icons.touch_app),
                onPressed: () => _tabController.animateTo(2),
              ),
              IconButton(
                icon: const Icon(Icons.list),
                onPressed: () => _tabController.animateTo(3),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Tab 1: Text widget with customized styling + Alert Dialog
  Widget _buildTab1(String tabName) {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to $tabName',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade900,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'This tab shows styled text and an Alert Dialog.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue.shade700,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _showAlertDialog(context, tabName),
              icon: const Icon(Icons.info_outline),
              label: const Text('Show Alert Dialog'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAlertDialog(BuildContext context, String tabName) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Alert in $tabName'),
          content: const Text(
            'This is an Alert Dialog. You can use it to show important messages or confirm actions.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  /// Tab 2: Image from network + Text input widgets
  Widget _buildTab2(String tabName) {
    return Container(
      color: Colors.green.shade50,
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            Center(
              child: Image.network(
                'https://picsum.photos/200',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 150,
                  height: 150,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.broken_image, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Enter your name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Enter a message',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Tab 3: Elevated button with Snackbar
  Widget _buildTab3(String tabName) {
    return Container(
      color: Colors.amber.shade50,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Button pressed in $tabName tab!'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: const Text('Click me'),
        ),
      ),
    );
  }

  /// Tab 4: ListView with Card widgets for list items
  Widget _buildTab4(String tabName) {
    final items = [
      ('Item 1', 'First list item description'),
      ('Item 2', 'Second list item description'),
      ('Item 3', 'Third list item description'),
      ('Item 4', 'Fourth list item description'),
      ('Item 5', 'Fifth list item description'),
    ];

    return Container(
      color: Colors.purple.shade50,
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              'List in $tabName',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple.shade900,
              ),
            ),
          ),
          for (final item in items)
            Card(
              color: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(
                  item.$1,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(item.$2),
                leading: CircleAvatar(
                  backgroundColor: Colors.purple.shade200,
                  child: Icon(Icons.star, color: Colors.purple.shade800),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
