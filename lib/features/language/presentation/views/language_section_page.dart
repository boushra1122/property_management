import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/api/end_points.dart';
import 'package:property_management/features/language/manager/locale_cubit.dart';

class LanguageSection extends StatefulWidget {
  const LanguageSection({super.key});

  @override
  State<LanguageSection> createState() => _LanguageSectionState();
}

class _LanguageSectionState extends State<LanguageSection> {
  bool _isChanging = false;

  Future<void> _changeLanguage(String locale) async {
    if (_isChanging) return; 
    
    setState(() => _isChanging = true);

    Get.updateLocale(Locale(locale == 'ar' ? 'ar' : 'en', locale == 'ar' ? 'EG' : 'US'));
    await CacheHelper.saveData(key: ApiKey.locale, value: locale);

    if (!mounted) return; 
    
    await context.read<LocaleCubit>().changeLocale(locale);

    if (!mounted) return; 
    setState(() => _isChanging = false);
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      childrenPadding: EdgeInsets.only(left: 16),
      iconColor: Colors.white,
      collapsedIconColor: Colors.white,
      minTileHeight: 5,
      leading: Icon(FontAwesomeIcons.globe, color: Colors.white, size: 20),
      title: Text(
        'Language',
        style: Styles.styleRegular16.copyWith(color: Colors.white),
      ),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: () => _changeLanguage('ar'),
            child: Text(
              'عربي',
              style: Styles.styleRegular16.copyWith(color: Colors.white),
            ),
          ),
        ),
        Divider(height: 25),
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: () => _changeLanguage('en'),
            child: Text(
              'English',
              style: Styles.styleRegular16.copyWith(color: Colors.white),
            ),
          ),
        ),
        SizedBox(height: 8),
      ],
    );
  }
}
