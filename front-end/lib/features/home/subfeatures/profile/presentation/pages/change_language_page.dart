import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../../core/util/app_context.dart';
import '../../../../../../core/components/app_bar_widget.dart';

class ChangeLanguagePage extends StatelessWidget {
  const ChangeLanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSurface,
      appBar: AppBarWidget(
        title: 'profile.changeLanguage'.tr(),
        onBackPressed: () => context.pop(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'profile.selectLanguage'.tr(),
              style: context.textTheme.headlineMedium?.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 32),
            _buildLanguageOption(
              context,
              'English',
              'en',
              Icons.language,
              context.locale.languageCode == 'en',
            ),
            const SizedBox(height: 16),
            _buildLanguageOption(
              context,
              'العربية',
              'ar',
              Icons.language,
              context.locale.languageCode == 'ar',
            ),
            const SizedBox(height: 32),
            Text(
              'profile.languageNote'.tr(),
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colors.onSecondaryContainer.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String title,
    String languageCode,
    IconData icon,
    bool isSelected,
  ) {
    return InkWell(
      onTap: () => _changeLanguage(context, languageCode),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? context.colors.primaryContainer
                  : context.colors.surfaceContainer,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                isSelected
                    ? context.colors.primary
                    : context.colors.outline.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color:
                  isSelected
                      ? context.colors.primary
                      : context.colors.onSecondaryContainer,
              size: 28,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: context.textTheme.titleLarge?.copyWith(
                  color:
                      isSelected
                          ? context.colors.primary
                          : context.colors.onSecondaryContainer,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: context.colors.primary, size: 24),
          ],
        ),
      ),
    );
  }

  void _changeLanguage(BuildContext context, String languageCode) {
    context.setLocale(Locale(languageCode));

    // إظهار رسالة نجاح
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('profile.languageChanged'.tr()),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );

    // العودة للصفحة السابقة
    Future.delayed(const Duration(seconds: 1), () {
      context.pop();
    });
  }
}
