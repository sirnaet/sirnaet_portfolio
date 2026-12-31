import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/link.dart';

import 'content.dart';
import 'effects.dart';
import 'theme.dart';

Future<void> open(String url) => launchUrl(Uri.parse(url));

class Section extends StatelessWidget {
  const Section(
      {super.key,
      required this.label,
      required this.title,
      required this.child});
  final String label;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Reveal(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 56),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('// $label', style: mono(color: green)),
            const SizedBox(height: 8),
            Text(title,
                style:
                    const TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
            const SizedBox(height: 28),
            child,
          ],
        ),
      ),
    );
  }
}

/// Equal-width cards: up to [columns] per row, fewer on narrow screens.
class CardGrid extends StatelessWidget {
  const CardGrid({super.key, required this.children, this.columns = 3});
  final List<Widget> children;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fit = (constraints.maxWidth / 290).floor().clamp(1, columns);
        final width = (constraints.maxWidth - 20 * (fit - 1)) / fit;
        return Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            for (final child in children) SizedBox(width: width, child: child)
          ],
        );
      },
    );
  }
}

class Hero extends StatelessWidget {
  const Hero({super.key, required this.onViewWork, required this.onContact});
  final VoidCallback onViewWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 700;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: narrow ? 64 : 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Hi, I'm $handle.", style: mono(size: 16, color: green)),
          const SizedBox(height: 16),
          ShaderMask(
            shaderCallback: (bounds) =>
                const LinearGradient(colors: [green, cyan, violet])
                    .createShader(bounds),
            child: Text(
              name,
              style: TextStyle(
                fontSize: narrow ? 44 : 76,
                height: 1.05,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Typewriter(
              phrases: roles,
              style: mono(size: narrow ? 15 : 22, color: muted)),
          const SizedBox(height: 36),
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: [
              FilledButton(
                  onPressed: onViewWork, child: const Text('View my work')),
              OutlinedButton(
                  onPressed: onContact, child: const Text('Get in touch')),
            ],
          ),
        ],
      ),
    );
  }
}

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    const accents = [green, violet, cyan];
    return CardGrid(
      columns: 2,
      children: [
        for (var i = 0; i < projects.length; i++)
         Link(
            uri: projects[i].url.isEmpty ? null : Uri.parse(projects[i].url),
            target: LinkTarget.blank,
            builder: (context, followLink) => HoverCard(
            accent: accents[i % accents.length],
            onTap: followLink,
            child: _ProjectBody(projects[i]),
    ),
),
      ],
    );
  }
}

class _ProjectBody extends StatelessWidget {
  const _ProjectBody(this.project);
  final Project project;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (project.status != null) ...[
          Text('● ${project.status}', style: mono(size: 12, color: cyan)),
          const SizedBox(height: 8),
        ],
        Text(project.title,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text(project.summary,
            style: const TextStyle(color: muted, height: 1.5)),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final tag in project.tags) Tag(tag)],
        ),
      ],
    );
  }
}

class Experiences extends StatelessWidget {
  const Experiences({super.key});

  @override
  Widget build(BuildContext context) {
    return CardGrid(
      children: [
        for (final experience in experiences)
          Link(
            uri: experience.url.isEmpty ? null : Uri.parse(experience.url),
            target: LinkTarget.blank,
            builder: (context, followLink) => HoverCard(
            accent: cyan,
            onTap: followLink,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (experience.time != null) ...[
                     Text(experience.time!, style: mono(size: 12, color: cyan)),
                       const SizedBox(height: 8),
                  ],
                  Text(
                    experience.title,
                     style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                     experience.organization,
                      style: mono(size: 14, weight: FontWeight.bold, color: green),
                  ),
                  const SizedBox(height: 12),
                  Text(
                     experience.summary,
                     style: const TextStyle(color: muted, height: 1.5),
                  ),
                ],
            ),
          ),
         ),  
      ],
    );
  }
}

class Tag extends StatelessWidget {
  const Tag(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: mono(size: 12, color: green)),
    );
  }
}

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    return CardGrid(
      columns: 2,
      children: [
        for (final group in skills.entries)
          HoverCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(group.key, style: mono(size: 16, weight: FontWeight.bold)),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final skill in group.value) Tag(skill)],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class Services extends StatelessWidget {
  const Services({super.key});

  @override
  Widget build(BuildContext context) {
    return CardGrid(
      children: [
        for (final (title, detail) in services)
          HoverCard(
            accent: violet,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(detail, style: const TextStyle(color: muted, height: 1.5)),
              ],
            ),
          ),
      ],
    );
  }
}

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    final links = [
      if (email.isNotEmpty) ('Email me', 'mailto:$email'),
      if (githubUrl.isNotEmpty) ('GitHub', githubUrl),
      if (linkedInUrl.isNotEmpty) ('LinkedIn', linkedInUrl),
      if (instagramUrl.isNotEmpty) ('Instagram', instagramUrl),
      if (xUrl.isNotEmpty) ('X', xUrl),
      if (whatsappUrl.isNotEmpty) ('WhatsApp', whatsappUrl),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hiring, or have a project in mind? I would like to hear about it.',
          style: TextStyle(fontSize: 18, color: muted),
        ),
        const SizedBox(height: 24),
        if (links.isEmpty)
          Text('Add your links in lib/content.dart', style: mono(color: cyan))
        else
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: [
              for (final (label, url) in links)
                FilledButton(onPressed: () => open(url), child: Text(label)),
            ],
          ),
      ],
    );
  }
}
