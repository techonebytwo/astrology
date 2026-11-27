import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PageScaffold(
      appBar: AppBar(title: Text(l.privacyPolicy)),
      body: ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          GlassCard(
            blur: false,
            child: Text(
              l.privacyBody,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
