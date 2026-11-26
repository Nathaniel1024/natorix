import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/templates/template_provider.dart';

class TemplateCatalogSheet extends ConsumerWidget {
  const TemplateCatalogSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seeder = ref.read(templateSeederProvider);

    Future<void> run(Future<void> Function() callback) async {
      await callback();
      if (context.mounted) Navigator.pop(context);
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text('New from Template', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          _item(
            context,
            icon: Icons.http,
            title: 'HTTP / REST Basics',
            subtitle: 'jsonplaceholder + httpbin starter requests',
            onTap: () => run(seeder.seedHttpBasics),
          ),
          _item(
            context,
            icon: Icons.schema,
            title: 'GraphQL Basics',
            subtitle: 'countries.trevorblades.com starter queries',
            onTap: () => run(seeder.seedGraphqlBasics),
          ),
          _item(
            context,
            icon: Icons.key,
            title: 'Auth & Headers Playground',
            subtitle: 'Bearer, Basic, API key style auth examples',
            onTap: () => run(seeder.seedAuthPlayground),
          ),
          _item(
            context,
            icon: Icons.upload_file,
            title: 'Form & Multipart Upload',
            subtitle: 'x-www-form-urlencoded and multipart examples',
            onTap: () => run(seeder.seedFormAndMultipart),
          ),
          _item(
            context,
            icon: Icons.developer_mode,
            title: 'Localhost Dev Server',
            subtitle: '10.0.2.2 and localhost starter endpoints',
            onTap: () => run(seeder.seedLocalhostDevServer),
          ),
          _item(
            context,
            icon: Icons.folder,
            title: 'Blank Custom Collection',
            subtitle: 'Create an empty collection folder',
            onTap: () => run(
              () => seeder.seedBlankCustomCollection(
                name: 'Blank Collection',
                iconName: 'folder',
                colorHex: 0xFF17C3B2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }
}
