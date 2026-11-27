import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/states.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Local diagnostic log (never uploaded automatically).
class LogsScreen extends StatefulWidget {
  const LogsScreen({super.key});

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  late Future<String> _log = AppLogger.instance?.read() ?? Future.value('');

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PageScaffold(
      appBar: AppBar(
        title: Text(l.logs),
        actions: [
          IconButton(
            tooltip: l.shareLogs,
            icon: const Icon(Icons.share),
            onPressed: () async {
              final f = AppLogger.instance?.file;
              if (f == null || !f.existsSync()) return;
              await SharePlus.instance.share(
                ShareParams(files: [XFile(f.path, mimeType: 'text/plain')]),
              );
            },
          ),
          IconButton(
            tooltip: l.clearLogs,
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await AppLogger.instance?.clear();
              setState(() => _log = Future.value(''));
            },
          ),
        ],
      ),
      body: FutureBuilder<String>(
        future: _log,
        builder: (context, snap) {
          if (!snap.hasData) return const SkeletonList();
          final text = snap.data!;
          if (text.trim().isEmpty) {
            return Center(
              child: EmptyState(title: l.logs, body: l.noLogs),
            );
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(Space.md),
            child: SelectableText(
              text,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
            ),
          );
        },
      ),
    );
  }
}
