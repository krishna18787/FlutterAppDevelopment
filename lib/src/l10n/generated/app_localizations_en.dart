// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Aster';

  @override
  String get splashTagline => 'Plan smart. Move faster.';

  @override
  String get splashDescription =>
      'A refined starter experience for onboarding, authentication, and a polished home shell.';

  @override
  String get onboardingTitle => 'Design your day with intent.';

  @override
  String get onboardingDescription =>
      'Aster combines a calm interface with strong information hierarchy so the first-run experience already feels like a product, not a placeholder.';

  @override
  String get onboardingItem1Title => 'Daily flow';

  @override
  String get onboardingItem1Description =>
      'Plan work blocks, personal rituals, and focus windows.';

  @override
  String get onboardingItem2Title => 'Shared cadence';

  @override
  String get onboardingItem2Description =>
      'Keep teams aligned with simple status snapshots.';

  @override
  String get onboardingItem3Title => 'Better follow-through';

  @override
  String get onboardingItem3Description =>
      'Move from goals to action with less friction.';

  @override
  String get continueToLogin => 'Continue to login';

  @override
  String get onboardingFooter =>
      'Curated for clean onboarding, scalable architecture, and quick iteration.';

  @override
  String get onboardingCompleted => 'Onboarding completed';

  @override
  String get loginWelcomeBack => 'Welcome back';

  @override
  String get loginDescription =>
      'Log in to continue your flow, review priorities, and pick up where you left off.';

  @override
  String get workEmail => 'Work email';

  @override
  String get workEmailHint => 'name@company.com';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordNotReady =>
      'Forgot password flow is not connected yet';

  @override
  String get login => 'Log in';

  @override
  String get welcomeBackToast => 'Welcome back';

  @override
  String get invalidCredentials => 'Invalid credentials provided';

  @override
  String get quickAccess => 'Quick access';

  @override
  String get biometricReady => 'Biometric ready';

  @override
  String get ssoCompatible => 'SSO compatible';

  @override
  String get secureSession => 'Secure session';

  @override
  String get homeTab => 'Home';

  @override
  String get profileTab => 'Profile';

  @override
  String get settingsTab => 'Settings';

  @override
  String switchedTo(String tab) {
    return 'Switched to $tab';
  }

  @override
  String get homeGreeting => 'Good morning, Krishna';

  @override
  String get homeDescription =>
      'Your day is balanced across focus work, meetings, and recovery.';

  @override
  String get todayScore => 'Today score';

  @override
  String get todayScoreDescription =>
      'You are trending ahead of your weekly planning target.';

  @override
  String get focusBlocks => 'Focus blocks';

  @override
  String get meetings => 'Meetings';

  @override
  String get nextUp => 'Next up';

  @override
  String get designCritique => 'Design critique';

  @override
  String get designCritiqueSubtitle =>
      'Review mobile onboarding and component polish.';

  @override
  String get deepWorkSprint => 'Deep work sprint';

  @override
  String get deepWorkSprintSubtitle =>
      'Finalize UI scaffolding and document tokens.';

  @override
  String get profileName => 'Krishna Kumar Verma';

  @override
  String get profileRole => 'Senior Product Builder';

  @override
  String get skillUiSystems => 'UI Systems';

  @override
  String get skillFlutter => 'Flutter';

  @override
  String get skillStrategy => 'Strategy';

  @override
  String get email => 'Email';

  @override
  String get team => 'Team';

  @override
  String get location => 'Location';

  @override
  String get teamValue => 'Product Experience';

  @override
  String get locationValue => 'Bengaluru, India';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsDescription =>
      'The environment strategy is already wired so QA, DEV, and PROD can diverge safely when services are added.';

  @override
  String get currentEnvironment => 'Current environment';

  @override
  String get networkStatus => 'Network status';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get localStorage => 'Local storage';

  @override
  String onboardingStatus(String value) {
    return 'Onboarding: $value';
  }

  @override
  String loggedInStatus(String value) {
    return 'Logged in: $value';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle =>
      'Plan alerts, reminders, and delivery preferences.';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceSubtitle =>
      'Color tokens and typography now come from one theme layer.';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacySubtitle =>
      'Authentication and session rules can attach here later.';

  @override
  String get language => 'Language';

  @override
  String get languageSubtitle => 'Choose how the app text should appear.';

  @override
  String get systemDefault => 'System default';

  @override
  String get english => 'English';

  @override
  String get hindi => 'Hindi';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';
}
