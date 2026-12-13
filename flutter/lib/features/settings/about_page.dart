import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;
import 'package:url_launcher/url_launcher.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/prism_host.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/expressive/motion.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/flight.dart';
import '../../l10n/generated/app_localizations.dart';

const String _authorName = 'Hotsteel2901';
const String _githubProfileUrl = 'https://github.com/Hotsteel2901';
const String _codebergProfileUrl = 'https://codeberg.org/hotsteel';
const String _githubRepoUrl =
    'https://github.com/Hotsteel2901/SuperCalculator_Next-Era';
const String _codebergRepoUrl =
    'https://codeberg.org/hotsteel/SuperCalculator_Next-Era';
const String _licenseUrl = 'https://www.gnu.org/licenses/agpl-3.0.html';

/// About page with the author, both source repositories and the license.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = SuperCalcDesignTokens.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return FeaturePageFrame(
      title: l10n.about,
      icon: Icons.info_outline,
      subtitle: l10n.aboutTagline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AppCard(
            padding: EdgeInsets.zero,
            color: scheme.primaryContainer,
            child: Padding(
              padding: EdgeInsets.all(tokens.pagePadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(
                    Icons.calculate_outlined,
                    size: 48,
                    color: scheme.onPrimaryContainer,
                  ),
                  SizedBox(width: tokens.cardGap),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.appTitle,
                          style: textTheme.titleLarge?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.versionLabel(l10n.version),
                          style: textTheme.bodyMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                        SizedBox(height: tokens.controlGap),
                        Text(
                          l10n.aboutBody,
                          style: textTheme.bodyMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: tokens.cardGap),
          FeatureCard(
            title: l10n.aboutAuthor,
            icon: Icons.person_outline,
            child: const Column(
              children: <Widget>[
                _LinkTile(
                  icon: Icons.person_outline,
                  title: '$_authorName · GitHub',
                  url: _githubProfileUrl,
                ),
                SoftDivider(),
                _LinkTile(
                  icon: Icons.person_outline,
                  title: '$_authorName · Codeberg',
                  url: _codebergProfileUrl,
                ),
              ],
            ),
          ),
          SizedBox(height: tokens.cardGap),
          FeatureCard(
            title: l10n.aboutSourceCode,
            icon: Icons.code,
            child: const Column(
              children: <Widget>[
                _LinkTile(
                  icon: Icons.code,
                  title: 'GitHub',
                  url: _githubRepoUrl,
                ),
                SoftDivider(),
                _LinkTile(
                  icon: Icons.code,
                  title: 'Codeberg',
                  url: _codebergRepoUrl,
                ),
              ],
            ),
          ),
          SizedBox(height: tokens.cardGap),
          FeatureCard(
            title: l10n.aboutLicense,
            icon: Icons.gavel_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(l10n.licenseName, style: textTheme.titleMedium),
                SizedBox(height: tokens.controlGap),
                Text(
                  l10n.aboutBuiltWith,
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: tokens.controlGap),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: p.OutlinedButton.icon(
                    onPressed: () => _openUrl(context, _licenseUrl),
                    icon: const Icon(Icons.open_in_new),
                    label: Text(l10n.licenseView),
                  ),
                ),
                const SoftDivider(),
                FlightAnchor(
                  key: const ValueKey('prism-licenses'),
                  identity: 'prism-ui-license',
                  builder: (source) => PressableScale(
                    onTap: () => openWorkbench(
                      source,
                      '/settings/about/prism',
                      fullscreen: (_) => const _PrismNotice(),
                    ),
                    child: p.ListRow(
                      padding: EdgeInsets.zero,
                      minHeight: 64,
                      title: const Text('Prism UI 0.1.3'),
                      subtitle: Text(
                        nextEraText(
                          context,
                          'Source, changes and licenses',
                          '源码、修改说明与许可',
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _openUrl(BuildContext context, String url) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  try {
    opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  } catch (_) {
    opened = false;
  }
  if (opened) return;
  await Clipboard.setData(ClipboardData(text: url));
  messenger.showSnackBar(SnackBar(content: Text(l10n.linkOpenFailed)));
}

class _LinkTile extends StatelessWidget {
  const _LinkTile({required this.icon, required this.title, required this.url});

  final IconData icon;
  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return PressableScale(
      onTap: () => _openUrl(context, url),
      child: p.ListRow(
        padding: EdgeInsets.zero,
        minHeight: 64,
        leading: Icon(icon, color: scheme.primary),
        title: Text(title),
        subtitle: Text(
          url,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: scheme.primary),
        ),
        trailing: p.IconButton(
          tooltip: l10n.copyLink,
          icon: const Icon(Icons.copy_all_outlined),
          onPressed: () => _copyUrl(context, url),
        ),
      ),
    );
  }
}

Future<void> _copyUrl(BuildContext context, String url) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  await Clipboard.setData(ClipboardData(text: url));
  messenger.showSnackBar(SnackBar(content: Text(l10n.linkCopied)));
}

class _PrismNotice extends StatefulWidget {
  const _PrismNotice();

  @override
  State<_PrismNotice> createState() => _PrismNoticeState();
}

class _PrismNoticeState extends State<_PrismNotice> {
  late final _notice = rootBundle
      .load(prismNotice)
      .then(
        (bytes) => utf8.decode(
          bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
        ),
      );

  @override
  Widget build(BuildContext context) => FeaturePageFrame(
    title: 'Prism UI 0.1.3',
    subtitle: 'FlClash 3a20990 · prism_ui cae9a43 · GPL-3.0',
    icon: Icons.gavel_outlined,
    child: FutureBuilder<String>(
      future: _notice,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const SelectableText(
            'https://github.com/chen08209/prism_ui/tree/cae9a43572bddb9b20b9350ef7fde3f434a758c7',
          );
        }
        if (!snapshot.hasData) return const p.LinearProgressIndicator();
        return AppCard(
          child: SelectableText(
            snapshot.requireData,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        );
      },
    ),
  );
}
