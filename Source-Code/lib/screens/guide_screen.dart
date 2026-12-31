import 'package:material_ui/material_ui.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Botanical system'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Text('Design foundation', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(
            'Calm, natural components for focused planning.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          Text('Colors', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _ColorSwatch('Forest', Color(0xFF254F32), Colors.white),
              _ColorSwatch('Sage', Color(0xFF8EA68D), Color(0xFF263128)),
              _ColorSwatch('Moss', Color(0xFF6E8158), Colors.white),
              _ColorSwatch('Blossom', Color(0xFFE8BFC2), Color(0xFF263128)),
              _ColorSwatch('Parchment', Color(0xFFF7F4EC), Color(0xFF263128)),
            ],
          ),
          const SizedBox(height: 24),
          Text('Typography', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Display / Garden notes', style: theme.textTheme.displaySmall),
                  const SizedBox(height: 8),
                  Text('Headline / Water wisely', style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text('Title / Collection summary', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    'Body / Every small collection makes a practical difference.',
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Buttons', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('Primary'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.favorite_border),
                    label: const Text('Secondary'),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Text action'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Cards', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.eco_outlined, color: colors.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Collection insight', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          'Use soft green surfaces and clear hierarchy for important insights.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Input fields', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Project name',
              hintText: 'Courtyard garden',
              prefixIcon: Icon(Icons.local_florist_outlined),
            ),
          ),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Rainfall',
              hintText: 'Enter millimeters',
              prefixIcon: Icon(Icons.water_drop_outlined),
              suffixText: 'mm',
            ),
            keyboardType: TextInputType.number,
          ),
        ],
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch(this.label, this.background, this.foreground);

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 78,
      padding: const EdgeInsets.all(12),
      alignment: Alignment.bottomLeft,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x22000000)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
