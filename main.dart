import 'package:flutter/material.dart';

void main() => runApp(const AarogyaApp());

class AarogyaApp extends StatefulWidget {
  const AarogyaApp({super.key});
  @override
  State<AarogyaApp> createState() => _AarogyaAppState();
}

class _AarogyaAppState extends State<AarogyaApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() => setState(() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  });

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF16856B);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aarogya AI',
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF6F8F7),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        ),
      ),
      home: MainShell(onToggleTheme: toggleTheme),
    );
  }
}

class PersonProfile {
  PersonProfile({required this.name, required this.ageGroup, required this.initials});
  final String name;
  final String ageGroup;
  final String initials;
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;
  int _profileIndex = 0;
  int _waterMl = 750;
  final List<PersonProfile> _profiles = [
    PersonProfile(name: 'My Profile', ageGroup: 'Adult profile', initials: 'ME'),
    PersonProfile(name: 'Family Member', ageGroup: 'Adult profile', initials: 'FM'),
    PersonProfile(name: 'Child Profile', ageGroup: 'Child profile', initials: 'CH'),
  ];
  final List<String> _meals = [];

  PersonProfile get activeProfile => _profiles[_profileIndex];

  void _addWater() => setState(() => _waterMl += 250);
  void _addMeal(String meal) => setState(() => _meals.insert(0, meal));

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(profile: activeProfile, waterMl: _waterMl, meals: _meals,
        onAddWater: _addWater, onAddMeal: _addMeal, onNavigate: (i) => setState(() => _tab = i)),
      const CoachPage(),
      NutritionPage(meals: _meals, onAddMeal: _addMeal),
      const ProgressPage(),
      SettingsPage(profiles: _profiles, selected: _profileIndex,
        onSelect: (i) => setState(() => _profileIndex = i),
        onToggleTheme: widget.onToggleTheme),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'AI Coach'),
          NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Nutrition'),
          NavigationDestination(icon: Icon(Icons.insights_rounded), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}

class PageHeading extends StatelessWidget {
  const PageHeading(this.title, {super.key, this.subtitle, this.trailing});
  final String title;
  final String? subtitle;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
        if (subtitle != null) ...[
          const SizedBox(height: 5),
          Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ],
      ])),
      if (trailing != null) trailing!,
    ]),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.profile, required this.waterMl, required this.meals,
    required this.onAddWater, required this.onAddMeal, required this.onNavigate});
  final PersonProfile profile;
  final int waterMl;
  final List<String> meals;
  final VoidCallback onAddWater;
  final ValueChanged<String> onAddMeal;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListView(padding: const EdgeInsets.only(bottom: 24), children: [
      PageHeading('Good day 👋', subtitle: '${profile.name} · Your wellness overview',
        trailing: CircleAvatar(backgroundColor: cs.primaryContainer, child: Text(profile.initials))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Card(
        color: cs.primaryContainer,
        child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Your health, in one place', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: cs.onPrimaryContainer)),
          const SizedBox(height: 6),
          Text('Build steady habits with guidance that respects your age, preferences and personal context.', style: TextStyle(color: cs.onPrimaryContainer)),
          const SizedBox(height: 14),
          FilledButton.tonalIcon(onPressed: () => onNavigate(1), icon: const Icon(Icons.auto_awesome), label: const Text('Talk to your AI coach')),
        ])),
      )),
      Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 8), child: Text('Today at a glance', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Row(children: [
        Expanded(child: MetricCard(icon: Icons.water_drop, title: 'Water', value: '${(waterMl / 1000).toStringAsFixed(2)} L', note: 'Logged today')),
        const SizedBox(width: 12),
        Expanded(child: MetricCard(icon: Icons.restaurant, title: 'Meals', value: '${meals.length}', note: 'Entries today')),
      ])),
      Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 8), child: Text('Daily habits', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Card(child: Padding(
        padding: const EdgeInsets.all(18), child: Column(children: [
          Row(children: [const Icon(Icons.water_drop_outlined), const SizedBox(width: 10), const Expanded(child: Text('Water tracker', style: TextStyle(fontWeight: FontWeight.w700))), Text('$waterMl ml')]),
          const SizedBox(height: 12),
          ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: (waterMl / 2000).clamp(0, 1), minHeight: 9)),
          const SizedBox(height: 12),
          Align(alignment: Alignment.centerRight, child: FilledButton.tonalIcon(onPressed: onAddWater, icon: const Icon(Icons.add), label: const Text('Add 250 ml'))),
          const Divider(height: 24),
          Row(children: [const Icon(Icons.restaurant_menu), const SizedBox(width: 10), const Expanded(child: Text('Food diary', style: TextStyle(fontWeight: FontWeight.w700))), Text('${meals.length} entries')]),
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerRight, child: TextButton.icon(onPressed: () => onNavigate(2), icon: const Icon(Icons.add), label: const Text('Log food'))),
        ]),
      ))),
      Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 8), child: Text('Explore', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Wrap(spacing: 10, runSpacing: 10, children: [
        ActionChip(avatar: const Icon(Icons.restaurant, size: 18), label: const Text('Meal planner'), onPressed: () => onNavigate(2)),
        ActionChip(avatar: const Icon(Icons.insights, size: 18), label: const Text('Progress'), onPressed: () => onNavigate(3)),
        ActionChip(avatar: const Icon(Icons.chat_bubble_outline, size: 18), label: const Text('Ask AI'), onPressed: () => onNavigate(1)),
      ])),
    ]);
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.icon, required this.title, required this.value, required this.note});
  final IconData icon; final String title, value, note;
  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: Theme.of(context).colorScheme.primary),
      const SizedBox(height: 12),
      Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      Text(note, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
    ]),
  ));
}

class CoachPage extends StatefulWidget {
  const CoachPage({super.key});
  @override
  State<CoachPage> createState() => _CoachPageState();
}
class _CoachPageState extends State<CoachPage> {
  final _controller = TextEditingController();
  final List<String> _messages = ['Hi! I can help with general nutrition, movement, sleep and healthy habits. What would you like to understand?'];
  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add('You: $text');
      _messages.add('Coach: This starter app is not connected to a live AI service yet. Once the secure AI backend is configured, I can research your question, explain the evidence and tailor general guidance to the selected profile. For medical symptoms or report interpretation, involve a qualified healthcare professional.');
      _controller.clear();
    });
  }
  @override
  Widget build(BuildContext context) => Column(children: [
    const PageHeading('AI Coach', subtitle: 'Your wellness questions, organized in one place'),
    Expanded(child: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondaryContainer, borderRadius: BorderRadius.circular(18)), child: const Text('I can explain general health and nutrition information. I do not diagnose conditions or replace a clinician or registered dietitian.')),
      const SizedBox(height: 16),
      for (final m in _messages) Align(alignment: m.startsWith('You:') ? Alignment.centerRight : Alignment.centerLeft, child: Container(
        constraints: const BoxConstraints(maxWidth: 320), margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14), decoration: BoxDecoration(
          color: m.startsWith('You:') ? Theme.of(context).colorScheme.primaryContainer : Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16)),
        child: Text(m),
      )),
    ])),
    SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 12), child: Row(children: [
      Expanded(child: TextField(controller: _controller, onSubmitted: (_) => _send(), decoration: const InputDecoration(hintText: 'Ask a wellness question…', border: OutlineInputBorder(), isDense: true))),
      const SizedBox(width: 8), IconButton.filled(onPressed: _send, icon: const Icon(Icons.send)),
    ]))),
  ]);
}

class NutritionPage extends StatelessWidget {
  const NutritionPage({super.key, required this.meals, required this.onAddMeal});
  final List<String> meals;
  final ValueChanged<String> onAddMeal;
  Future<void> _showAdd(BuildContext context) async {
    final c = TextEditingController();
    final result = await showDialog<String>(context: context, builder: (ctx) => AlertDialog(
      title: const Text('Add vegetarian food'),
      content: TextField(controller: c, autofocus: true, decoration: const InputDecoration(hintText: 'e.g. dal, rice, paneer bhurji')),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: const Text('Add'))],
    ));
    if (result != null && result.isNotEmpty) onAddMeal(result);
  }
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.only(bottom: 24), children: [
    PageHeading('Nutrition', subtitle: 'A simple diary for vegetarian meals'),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Food diary', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 6), const Text('Log meals by name for now. Photo recognition, portion estimation and nutrient databases will be connected in a later build.'),
      const SizedBox(height: 14), FilledButton.icon(onPressed: () => _showAdd(context), icon: const Icon(Icons.add), label: const Text('Add food')),
    ])))),
    Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 8), child: Text('Recent entries', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))),
    if (meals.isEmpty) const Padding(padding: EdgeInsets.all(20), child: Text('No meals logged yet. Add your first vegetarian meal.')),
    for (final meal in meals) ListTile(leading: const CircleAvatar(child: Icon(Icons.restaurant)), title: Text(meal), subtitle: const Text('Food entry · nutrition estimate not connected')),
  ]);
}

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.only(bottom: 24), children: [
    const PageHeading('Progress', subtitle: 'Your long-term wellness timeline'),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Icon(Icons.insights_rounded, size: 32),
      const SizedBox(height: 12),
      Text('Your journey starts here', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('As tracking features are connected, this space will show trends for activity, hydration, sleep and nutrition. No health trend or target is inferred from missing data.'),
    ])))),
    const Padding(padding: EdgeInsets.fromLTRB(20, 16, 20, 8), child: Text('Coming in the next development stage', style: TextStyle(fontWeight: FontWeight.bold))),
    const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Wrap(spacing: 8, runSpacing: 8, children: [
      Chip(label: Text('Weekly summaries')), Chip(label: Text('Sleep trends')), Chip(label: Text('Activity history')), Chip(label: Text('Report timeline')),
    ])),
  ]);
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.profiles, required this.selected, required this.onSelect, required this.onToggleTheme});
  final List<PersonProfile> profiles; final int selected; final ValueChanged<int> onSelect; final VoidCallback onToggleTheme;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.only(bottom: 24), children: [
    const PageHeading('Profiles & settings', subtitle: 'Keep each person’s information separate'),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Card(child: Column(children: [
      for (int i = 0; i < profiles.length; i++) ListTile(
        leading: CircleAvatar(child: Text(profiles[i].initials)),
        title: Text(profiles[i].name), subtitle: Text(profiles[i].ageGroup),
        trailing: selected == i ? const Icon(Icons.check_circle, color: Colors.green) : null,
        onTap: () => onSelect(i),
      ),
    ]))),
    Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 8), child: Text('Preferences', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Card(child: Column(children: [
      ListTile(leading: const Icon(Icons.dark_mode_outlined), title: const Text('Switch light / dark theme'), trailing: const Icon(Icons.chevron_right), onTap: onToggleTheme),
      const Divider(height: 1),
      const ListTile(leading: Icon(Icons.privacy_tip_outlined), title: Text('Privacy & data'), subtitle: Text('Secure account and consent controls are required before production use')),
      const Divider(height: 1),
      const ListTile(leading: Icon(Icons.health_and_safety_outlined), title: Text('Health information'), subtitle: Text('Educational support, not medical diagnosis or treatment')),
    ]))),
  ]);
}
