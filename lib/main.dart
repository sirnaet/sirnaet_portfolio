import 'package:flutter/material.dart' hide Hero;

import 'content.dart';
import 'effects.dart';
import 'sections.dart';
import 'theme.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$handle | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _about = GlobalKey();
  final _work = GlobalKey();
  final _skills = GlobalKey();
  final _contact = GlobalKey();

  void _goTo(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final nav = {
      'About': _about,
      'Work': _work,
      'Skills': _skills,
      'Contact': _contact
    };
    final narrow = MediaQuery.sizeOf(context).width < 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        title: Text('<$handle/>',
            style: mono(color: green, weight: FontWeight.bold)),
        actions: narrow
            ? [
                PopupMenuButton<GlobalKey>(
                  icon: const Icon(Icons.menu),
                  onSelected: _goTo,
                  itemBuilder: (_) => [
                    for (final item in nav.entries)
                      PopupMenuItem(value: item.value, child: Text(item.key)),
                  ],
                ),
              ]
            : [
                for (final item in nav.entries)
                  TextButton(
                      onPressed: () => _goTo(item.value),
                      child: Text(item.key)),
                const SizedBox(width: 16),
              ],
      ),
      body: Stack(
        children: [
          const Positioned.fill(child: GlowBackground()),
          SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Hero(
                          onViewWork: () => _goTo(_work),
                          onContact: () => _goTo(_contact)),
                      Section(
                        key: _about,
                        label: 'about',
                        title: 'Who I am',
                        child: const Text(
                          '$about\n\n$beyondCode',
                          style: TextStyle(
                              fontSize: 18, height: 1.6, color: muted),
                        ),
                      ),
                      Section(
                          key: _work,
                          label: 'work',
                          title: 'Projects',
                          child: const Projects()),
                      Section(
                        label: 'work',
                        title: 'Experiences',
                        child: const Experiences()),
                      Section(
                          key: _skills,
                          label: 'skills',
                          title: 'Toolbox',
                          child: const Skills()),
                      const Section(
                          label: 'freelance',
                          title: 'What I can do for you',
                          child: Services()),
                      Section(
                          key: _contact,
                          label: 'contact',
                          title: "Let's talk",
                          child: const Contact()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 32),
                        child: Text(
                          '$name · $location · ${DateTime.now().year}',
                          textAlign: TextAlign.center,
                          style: mono(size: 12, color: muted),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
