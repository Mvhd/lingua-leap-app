import 'package:flutter/material.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:lingua_leap/providers/locale_provider.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:lingua_leap/services/language_service.dart';
import 'package:lingua_leap/models/language_model.dart';

void showLanguageSelector(BuildContext context) {
  final languageService = LanguageService();
  
  showDialog(
    context: context,
    builder: (context) => ShadDialog(
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
      removeBorderRadiusWhenTiny: false,
      title: Text(AppLocalizations.of(context)!.selectLanguage),
      child: FutureBuilder<List<Language>>(
        future: languageService.getSupportedLanguages(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SizedBox(
              height: 100,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            );
          }
          
          if (snapshot.hasError || !snapshot.hasData) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Error loading languages"),
            );
          }

          final languages = snapshot.data!;
          // Sort languages so that English and Spanish are at the top if they exist, 
          // or just show them all.
          
          return ListView.separated(
            shrinkWrap: true,
            itemCount: languages.length,
            separatorBuilder: (context, index) => const SizedBox(height: 5),
            itemBuilder: (context, index) {
              final lang = languages[index];
              return GestureDetector(
                child: ShadCard(
                  padding: const EdgeInsets.all(10),
                  leading: Text('${lang.flag} ${lang.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                ),
                onTap: () {
                  Provider.of<LocaleProvider>(context, listen: false).setLocale(Locale(lang.code));
                  Navigator.of(context).pop();
                },
              );
            },
          );
        },
      ),
    ),
  );
}
