import 'package:flutter/material.dart';
import 'package:skill_waves/pages/internshipdetail.dart';
import 'package:skill_waves/widget/app_drawer.dart';

class InternshipPage extends StatefulWidget {
  const InternshipPage({Key? key}) : super(key: key);

  @override
  State<InternshipPage> createState() => _InternshipPageState();
}

class _InternshipPageState extends State<InternshipPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
        duration: const Duration(milliseconds: 1000), vsync: this);
    _slideController = AnimationController(
        duration: const Duration(milliseconds: 1200), vsync: this);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut));
    _slideAnimation = Tween<Offset>(
            begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          "SKILL WAVES",
          style: theme.textTheme.titleLarge?.copyWith(
            color: colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        // 👇 Waves icon to open drawer
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.waves, size: 28),
            color: colorScheme.onPrimary,
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 90),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _hero(context),
            _searchBar(context),
            _internshipList(context),
          ],
        ),
      ),
    );
  }

  Widget _hero(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      child: SlideTransition(
        position: _slideAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Discover Opportunities",
                style: theme.textTheme.headlineMedium?.copyWith(
                    color: colorScheme.onBackground,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
                "Find internships from top companies and start your career journey",
                style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onBackground.withOpacity(0.7))),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _searchBar(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.search,
                  color: colorScheme.onSurface.withOpacity(0.6), size: 20),
              const SizedBox(width: 12),
              Expanded(
                  child: Text("Search internships, companies...",
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface.withOpacity(0.6)))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _internshipList(BuildContext context) {
    final internships = [
      {
        'title': 'Flutter Developer Intern',
        'company': 'Google',
        'location': 'Remote',
        'time': 'Posted 2h ago',
        'description':
            'Work with our Flutter team to build mobile apps with Firebase and modern UI/UX.'
      },
      {
        'title': 'React Developer Intern',
        'company': 'Meta',
        'location': 'Online',
        'time': 'Updated 4h ago',
        'description':
            'Join the React team at Meta to create cutting-edge web experiences.'
      },
      {
        'title': 'Data Science Bootcamp',
        'company': 'IBM',
        'location': 'Hybrid',
        'time': 'Starting next week',
        'description':
            'Get hands-on with Python, ML, and Big Data tools in this IBM internship.'
      },
    ];

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Available Internships",
              style: theme.textTheme.titleLarge?.copyWith(
                  color: colorScheme.onBackground,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Column(
            children: internships.map((i) {
              return _internshipCard(
                context,
                title: i['title']!,
                company: i['company']!,
                location: i['location']!,
                time: i['time']!,
                description: i['description']!,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _internshipCard(
    BuildContext context, {
    required String title,
    required String company,
    required String location,
    required String time,
    required String description,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => InternshipDetailPage(
                title: title,
                company: company,
                location: location,
                description: description,
              ),
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            // removed border for clean cards
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              )
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: colorScheme.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(Icons.work,
                    color: colorScheme.primary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: theme.textTheme.bodyLarge?.copyWith(
                              color: colorScheme.onSurface,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text("$company • $location • $time",
                          style: theme.textTheme.bodySmall?.copyWith(
                              color:
                                  colorScheme.onSurface.withOpacity(0.6))),
                    ]),
              ),
              Icon(Icons.arrow_forward_ios,
                  color: colorScheme.onSurface.withOpacity(0.6), size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
