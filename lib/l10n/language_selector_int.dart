import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:lingua_leap/providers/locale_provider.dart';
import 'package:provider/provider.dart';

import '../models/language_model.dart';
import '../services/language_service.dart';

final LanguageService _languageService = LanguageService();

void showLanguageSelector(BuildContext context) {
  final localeProvider = context.watch<LocaleProvider1>();
  final currentLocale = localeProvider.locale;
  showShadDialog(
    context: context,
    builder: (context) => ShadDialog(
        closeIcon: ShadIconButton.ghost(icon: Icon(LucideIcons.x),),
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
        title: Text(AppLocalizations.of(context)!.selectLanguage),
        child: FutureBuilder<List<Language>>(
          future: _languageService.getSupportedLanguages(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(
                child: Text('Error loading languages: ${snapshot.error}'),
              );
            }

            final languages = snapshot.data ?? [];

            if (languages.isEmpty) {
              return const Center(child: Text("No supported languages found."));
            }

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: languages.length,
              separatorBuilder: (context, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final lang = languages[index];
                final isSelected = currentLocale?.languageCode == lang.code;

                return Card(
                  elevation: isSelected ? 3 : 1,
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
                      : null,
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      leading: Text(lang.code),
                      title: Text(
                        lang.name,
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      subtitle: Text(lang.code.toUpperCase()),
                      trailing: isSelected
                          ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                          : const Icon(Icons.language),
                      onTap: () async {
                        final newLocale = Locale(lang.code);
                        await localeProvider.setLocale(newLocale);
                        if (!context.mounted) return;
                        // Notify the user
                        ShadToaster.of(context).show(
                          ShadToast(
                            description: Text('Language changed to ${lang.name}'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        Navigator.pop(context);
                      },
                    ),
                  ),
                );
              },
            );
          },
        )
    ),
  );
}