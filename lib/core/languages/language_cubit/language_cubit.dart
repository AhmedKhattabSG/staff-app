import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff_attendance/core/helper/app_preferences.dart';
import 'package:staff_attendance/core/helper/service_locator.dart';
import 'package:staff_attendance/core/languages/language_cubit/language_state.dart';
 


 
class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageInitial());
  static LanguageCubit get(context) => BlocProvider.of(context);

  Future<void> changeLanguage(BuildContext context,
      {required String language}) async {
    context.setLocale(Locale(language));
    String x = await getIt.get<AppPreferences>().getAppLanguage();
    if(language != x){
      await getIt.get<AppPreferences>().changeAppLanguage();
    }
    emit(LanguageChanged());
  }
}
