import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Aster'**
  String get appTitle;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Plan smart. Move faster.'**
  String get splashTagline;

  /// No description provided for @splashDescription.
  ///
  /// In en, this message translates to:
  /// **'A refined starter experience for onboarding, authentication, and a polished home shell.'**
  String get splashDescription;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Design your day with intent.'**
  String get onboardingTitle;

  /// No description provided for @onboardingDescription.
  ///
  /// In en, this message translates to:
  /// **'Aster combines a calm interface with strong information hierarchy so the first-run experience already feels like a product, not a placeholder.'**
  String get onboardingDescription;

  /// No description provided for @onboardingItem1Title.
  ///
  /// In en, this message translates to:
  /// **'Daily flow'**
  String get onboardingItem1Title;

  /// No description provided for @onboardingItem1Description.
  ///
  /// In en, this message translates to:
  /// **'Plan work blocks, personal rituals, and focus windows.'**
  String get onboardingItem1Description;

  /// No description provided for @onboardingItem2Title.
  ///
  /// In en, this message translates to:
  /// **'Shared cadence'**
  String get onboardingItem2Title;

  /// No description provided for @onboardingItem2Description.
  ///
  /// In en, this message translates to:
  /// **'Keep teams aligned with simple status snapshots.'**
  String get onboardingItem2Description;

  /// No description provided for @onboardingItem3Title.
  ///
  /// In en, this message translates to:
  /// **'Better follow-through'**
  String get onboardingItem3Title;

  /// No description provided for @onboardingItem3Description.
  ///
  /// In en, this message translates to:
  /// **'Move from goals to action with less friction.'**
  String get onboardingItem3Description;

  /// No description provided for @continueToLogin.
  ///
  /// In en, this message translates to:
  /// **'Continue to login'**
  String get continueToLogin;

  /// No description provided for @onboardingFooter.
  ///
  /// In en, this message translates to:
  /// **'Curated for clean onboarding, scalable architecture, and quick iteration.'**
  String get onboardingFooter;

  /// No description provided for @onboardingCompleted.
  ///
  /// In en, this message translates to:
  /// **'Onboarding completed'**
  String get onboardingCompleted;

  /// No description provided for @loginWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginWelcomeBack;

  /// No description provided for @loginDescription.
  ///
  /// In en, this message translates to:
  /// **'Log in to continue your flow, review priorities, and pick up where you left off.'**
  String get loginDescription;

  /// No description provided for @workEmail.
  ///
  /// In en, this message translates to:
  /// **'Work email'**
  String get workEmail;

  /// No description provided for @workEmailHint.
  ///
  /// In en, this message translates to:
  /// **'name@company.com'**
  String get workEmailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordNotReady.
  ///
  /// In en, this message translates to:
  /// **'Forgot password flow is not connected yet'**
  String get forgotPasswordNotReady;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @welcomeBackToast.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBackToast;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials provided'**
  String get invalidCredentials;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick access'**
  String get quickAccess;

  /// No description provided for @biometricReady.
  ///
  /// In en, this message translates to:
  /// **'Biometric ready'**
  String get biometricReady;

  /// No description provided for @ssoCompatible.
  ///
  /// In en, this message translates to:
  /// **'SSO compatible'**
  String get ssoCompatible;

  /// No description provided for @secureSession.
  ///
  /// In en, this message translates to:
  /// **'Secure session'**
  String get secureSession;

  /// No description provided for @homeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// No description provided for @profileTab.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTab;

  /// No description provided for @settingsTab.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTab;

  /// No description provided for @switchedTo.
  ///
  /// In en, this message translates to:
  /// **'Switched to {tab}'**
  String switchedTo(String tab);

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good morning, Krishna'**
  String get homeGreeting;

  /// No description provided for @homeDescription.
  ///
  /// In en, this message translates to:
  /// **'Your day is balanced across focus work, meetings, and recovery.'**
  String get homeDescription;

  /// No description provided for @todayScore.
  ///
  /// In en, this message translates to:
  /// **'Today score'**
  String get todayScore;

  /// No description provided for @todayScoreDescription.
  ///
  /// In en, this message translates to:
  /// **'You are trending ahead of your weekly planning target.'**
  String get todayScoreDescription;

  /// No description provided for @focusBlocks.
  ///
  /// In en, this message translates to:
  /// **'Focus blocks'**
  String get focusBlocks;

  /// No description provided for @meetings.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get meetings;

  /// No description provided for @nextUp.
  ///
  /// In en, this message translates to:
  /// **'Next up'**
  String get nextUp;

  /// No description provided for @designCritique.
  ///
  /// In en, this message translates to:
  /// **'Design critique'**
  String get designCritique;

  /// No description provided for @designCritiqueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review mobile onboarding and component polish.'**
  String get designCritiqueSubtitle;

  /// No description provided for @deepWorkSprint.
  ///
  /// In en, this message translates to:
  /// **'Deep work sprint'**
  String get deepWorkSprint;

  /// No description provided for @deepWorkSprintSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Finalize UI scaffolding and document tokens.'**
  String get deepWorkSprintSubtitle;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Krishna Kumar Verma'**
  String get profileName;

  /// No description provided for @profileRole.
  ///
  /// In en, this message translates to:
  /// **'Senior Product Builder'**
  String get profileRole;

  /// No description provided for @skillUiSystems.
  ///
  /// In en, this message translates to:
  /// **'UI Systems'**
  String get skillUiSystems;

  /// No description provided for @skillFlutter.
  ///
  /// In en, this message translates to:
  /// **'Flutter'**
  String get skillFlutter;

  /// No description provided for @skillStrategy.
  ///
  /// In en, this message translates to:
  /// **'Strategy'**
  String get skillStrategy;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @teamValue.
  ///
  /// In en, this message translates to:
  /// **'Product Experience'**
  String get teamValue;

  /// No description provided for @locationValue.
  ///
  /// In en, this message translates to:
  /// **'Bengaluru, India'**
  String get locationValue;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsDescription.
  ///
  /// In en, this message translates to:
  /// **'The environment strategy is already wired so QA, DEV, and PROD can diverge safely when services are added.'**
  String get settingsDescription;

  /// No description provided for @currentEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Current environment'**
  String get currentEnvironment;

  /// No description provided for @networkStatus.
  ///
  /// In en, this message translates to:
  /// **'Network status'**
  String get networkStatus;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @localStorage.
  ///
  /// In en, this message translates to:
  /// **'Local storage'**
  String get localStorage;

  /// No description provided for @onboardingStatus.
  ///
  /// In en, this message translates to:
  /// **'Onboarding: {value}'**
  String onboardingStatus(String value);

  /// No description provided for @loggedInStatus.
  ///
  /// In en, this message translates to:
  /// **'Logged in: {value}'**
  String loggedInStatus(String value);

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan alerts, reminders, and delivery preferences.'**
  String get notificationsSubtitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @appearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Color tokens and typography now come from one theme layer.'**
  String get appearanceSubtitle;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @privacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Authentication and session rules can attach here later.'**
  String get privacySubtitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how the app text should appear.'**
  String get languageSubtitle;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
