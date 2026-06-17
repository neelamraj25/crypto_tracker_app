import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<SettingsCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        children: [
          ListTile(
            title: Text(l10n.language, style: Theme.of(context).textTheme.bodyLarge),
            subtitle: Text(l10n.english),
            trailing: BlocBuilder<SettingsCubit, SettingsState>(
              builder: (context, state) => DropdownButton<String>(
                value: state.locale.languageCode,
                underline: const SizedBox.shrink(),
                items: [
                  DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                  DropdownMenuItem(value: 'hi', child: Text(l10n.hindi)),
                ],
                onChanged: (lang) {
                  if (lang != null) cubit.setLocale(Locale(lang));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
