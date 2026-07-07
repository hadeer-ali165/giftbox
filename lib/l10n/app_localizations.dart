import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'GiftBox'**
  String get appTitle;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'A motivational platform for parent and child'**
  String get tagline;

  /// No description provided for @parentLogin.
  ///
  /// In en, this message translates to:
  /// **'Parent login'**
  String get parentLogin;

  /// No description provided for @childLogin.
  ///
  /// In en, this message translates to:
  /// **'Child login'**
  String get childLogin;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// No description provided for @pinLabel.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get pinLabel;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginButton;

  /// No description provided for @parentToggle.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get parentToggle;

  /// No description provided for @childToggle.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get childToggle;

  /// No description provided for @parentLoginError.
  ///
  /// In en, this message translates to:
  /// **'Invalid parent credentials'**
  String get parentLoginError;

  /// No description provided for @childLoginError.
  ///
  /// In en, this message translates to:
  /// **'Invalid username or PIN'**
  String get childLoginError;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get navStore;

  /// No description provided for @navLamp.
  ///
  /// In en, this message translates to:
  /// **'Lamp'**
  String get navLamp;

  /// No description provided for @navApprovals.
  ///
  /// In en, this message translates to:
  /// **'Approvals'**
  String get navApprovals;

  /// No description provided for @navTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get navTasks;

  /// No description provided for @navFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get navFamily;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get welcomeTo;

  /// No description provided for @childHomeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}!'**
  String childHomeGreeting(String name);

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Collect points, complete tasks, and earn awesome rewards!'**
  String get heroSubtitle;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your summary'**
  String get summaryTitle;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @rewardsReady.
  ///
  /// In en, this message translates to:
  /// **'Rewards ready'**
  String get rewardsReady;

  /// No description provided for @tasksCompleted.
  ///
  /// In en, this message translates to:
  /// **'Tasks done'**
  String get tasksCompleted;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @dailyActionTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like to do today?'**
  String get dailyActionTitle;

  /// No description provided for @dailyActionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Updates and new tasks are waiting for you'**
  String get dailyActionSubtitle;

  /// No description provided for @exploreNow.
  ///
  /// In en, this message translates to:
  /// **'Explore now'**
  String get exploreNow;

  /// No description provided for @rewardWhenYouSee.
  ///
  /// In en, this message translates to:
  /// **'When you see the '**
  String get rewardWhenYouSee;

  /// No description provided for @rewardLampOn.
  ///
  /// In en, this message translates to:
  /// **'lamp light on'**
  String get rewardLampOn;

  /// No description provided for @rewardWaiting.
  ///
  /// In en, this message translates to:
  /// **',\nsomething is waiting for you. '**
  String get rewardWaiting;

  /// No description provided for @rewardOpenGift.
  ///
  /// In en, this message translates to:
  /// **'Open the gift box and take '**
  String get rewardOpenGift;

  /// No description provided for @rewardSmallGift.
  ///
  /// In en, this message translates to:
  /// **'your little challenge'**
  String get rewardSmallGift;

  /// No description provided for @rewardThen.
  ///
  /// In en, this message translates to:
  /// **''**
  String get rewardThen;

  /// No description provided for @rewardTurnOff.
  ///
  /// In en, this message translates to:
  /// **''**
  String get rewardTurnOff;

  /// No description provided for @rewardEnd.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get rewardEnd;

  /// No description provided for @giftBoxLabel.
  ///
  /// In en, this message translates to:
  /// **'Gift Box'**
  String get giftBoxLabel;

  /// No description provided for @lampTitle.
  ///
  /// In en, this message translates to:
  /// **'Success lamp'**
  String get lampTitle;

  /// No description provided for @lampLit.
  ///
  /// In en, this message translates to:
  /// **'Great! The lamp is on'**
  String get lampLit;

  /// No description provided for @lampReadyToTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Ready to turn on — parent can switch it'**
  String get lampReadyToTurnOn;

  /// No description provided for @lampCompleteTasks.
  ///
  /// In en, this message translates to:
  /// **'Complete your tasks to light the lamp'**
  String get lampCompleteTasks;

  /// No description provided for @turnOnLamp.
  ///
  /// In en, this message translates to:
  /// **'Turn on lamp'**
  String get turnOnLamp;

  /// No description provided for @turnOffLamp.
  ///
  /// In en, this message translates to:
  /// **'Turn off lamp'**
  String get turnOffLamp;

  /// No description provided for @lampTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Lamp turned off'**
  String get lampTurnedOff;

  /// No description provided for @pointUnit.
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get pointUnit;

  /// No description provided for @pointsRemainingLamp.
  ///
  /// In en, this message translates to:
  /// **'{remaining} points left to light the lamp'**
  String pointsRemainingLamp(int remaining);

  /// No description provided for @lampScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Collect points to light the lamp and earn a reward'**
  String get lampScreenSubtitle;

  /// No description provided for @pointsTabPositive.
  ///
  /// In en, this message translates to:
  /// **'Positive tasks'**
  String get pointsTabPositive;

  /// No description provided for @pointsTabFocus.
  ///
  /// In en, this message translates to:
  /// **'Needs focus'**
  String get pointsTabFocus;

  /// No description provided for @activateLamp.
  ///
  /// In en, this message translates to:
  /// **'Activate lamp'**
  String get activateLamp;

  /// No description provided for @noTasksInSection.
  ///
  /// In en, this message translates to:
  /// **'No tasks in this section'**
  String get noTasksInSection;

  /// No description provided for @homePointsLabel.
  ///
  /// In en, this message translates to:
  /// **'{points} home points'**
  String homePointsLabel(int points);

  /// No description provided for @parentDashboard.
  ///
  /// In en, this message translates to:
  /// **'Parent dashboard'**
  String get parentDashboard;

  /// No description provided for @parentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your child\'s progress and approve achievements'**
  String get parentSubtitle;

  /// No description provided for @dailySummary.
  ///
  /// In en, this message translates to:
  /// **'Today\'s status summary'**
  String get dailySummary;

  /// No description provided for @currentPoints.
  ///
  /// In en, this message translates to:
  /// **'Current points'**
  String get currentPoints;

  /// No description provided for @lampLighting.
  ///
  /// In en, this message translates to:
  /// **'Lamp progress'**
  String get lampLighting;

  /// No description provided for @taskManagement.
  ///
  /// In en, this message translates to:
  /// **'Task management'**
  String get taskManagement;

  /// No description provided for @totalTasksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} tasks total'**
  String totalTasksCount(int count);

  /// No description provided for @allTasksComplete.
  ///
  /// In en, this message translates to:
  /// **'All tasks complete — well done!'**
  String get allTasksComplete;

  /// No description provided for @noCompletedTasks.
  ///
  /// In en, this message translates to:
  /// **'No completed tasks yet'**
  String get noCompletedTasks;

  /// No description provided for @tabIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete ({count})'**
  String tabIncomplete(int count);

  /// No description provided for @tabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed ({count})'**
  String tabCompleted(int count);

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusPendingApproval.
  ///
  /// In en, this message translates to:
  /// **'Pending approval'**
  String get statusPendingApproval;

  /// No description provided for @categoryPositive.
  ///
  /// In en, this message translates to:
  /// **'Positive task'**
  String get categoryPositive;

  /// No description provided for @categoryNeedsFocus.
  ///
  /// In en, this message translates to:
  /// **'Needs focus'**
  String get categoryNeedsFocus;

  /// No description provided for @noApprovals.
  ///
  /// In en, this message translates to:
  /// **'No approval requests right now'**
  String get noApprovals;

  /// No description provided for @approvalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Approval requests'**
  String get approvalsTitle;

  /// No description provided for @reviewAchievements.
  ///
  /// In en, this message translates to:
  /// **'Review {childName}\'s achievements'**
  String reviewAchievements(String childName);

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @familyManagement.
  ///
  /// In en, this message translates to:
  /// **'Family management'**
  String get familyManagement;

  /// No description provided for @createChildAccount.
  ///
  /// In en, this message translates to:
  /// **'Create a new child account'**
  String get createChildAccount;

  /// No description provided for @childNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Child name'**
  String get childNameLabel;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @registeredChildren.
  ///
  /// In en, this message translates to:
  /// **'Registered children'**
  String get registeredChildren;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logout;

  /// No description provided for @accountCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Child account created successfully'**
  String get accountCreatedSuccess;

  /// No description provided for @editChild.
  ///
  /// In en, this message translates to:
  /// **'Edit child'**
  String get editChild;

  /// No description provided for @editParentAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get editParentAccount;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPasswordLabel;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @passwordOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to keep current password'**
  String get passwordOptionalHint;

  /// No description provided for @parentAccountUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account updated successfully'**
  String get parentAccountUpdatedSuccess;

  /// No description provided for @parentAccountUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update account. Please try again.'**
  String get parentAccountUpdateFailed;

  /// No description provided for @currentPasswordIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Current password is incorrect'**
  String get currentPasswordIncorrect;

  /// No description provided for @emailAlreadyTaken.
  ///
  /// In en, this message translates to:
  /// **'This email is already in use'**
  String get emailAlreadyTaken;

  /// No description provided for @deleteChild.
  ///
  /// In en, this message translates to:
  /// **'Delete child'**
  String get deleteChild;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @deleteChildConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete child account?'**
  String get deleteChildConfirmTitle;

  /// No description provided for @deleteChildConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {childName}? This cannot be undone.'**
  String deleteChildConfirmBody(String childName);

  /// No description provided for @childUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Child account updated successfully'**
  String get childUpdatedSuccess;

  /// No description provided for @childDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Child account deleted successfully'**
  String get childDeletedSuccess;

  /// No description provided for @deleteTask.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get deleteTask;

  /// No description provided for @deleteTaskConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete task?'**
  String get deleteTaskConfirmTitle;

  /// No description provided for @deleteTaskConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{taskTitle}\"? This cannot be undone.'**
  String deleteTaskConfirmBody(String taskTitle);

  /// No description provided for @taskDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Task deleted successfully'**
  String get taskDeletedSuccess;

  /// No description provided for @taskDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the task. Please try again.'**
  String get taskDeleteFailed;

  /// No description provided for @deleteGift.
  ///
  /// In en, this message translates to:
  /// **'Delete gift'**
  String get deleteGift;

  /// No description provided for @deleteGiftConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete gift?'**
  String get deleteGiftConfirmTitle;

  /// No description provided for @deleteGiftConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{giftName}\"? It will be removed for you and your child.'**
  String deleteGiftConfirmBody(String giftName);

  /// No description provided for @giftDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Gift deleted successfully'**
  String get giftDeletedSuccess;

  /// No description provided for @giftDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the gift. Please try again.'**
  String get giftDeleteFailed;

  /// No description provided for @pinOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to keep current PIN'**
  String get pinOptionalHint;

  /// No description provided for @addNewTask.
  ///
  /// In en, this message translates to:
  /// **'Add new task'**
  String get addNewTask;

  /// No description provided for @taskTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Task title'**
  String get taskTitleLabel;

  /// No description provided for @pointsLabel.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get pointsLabel;

  /// No description provided for @taskType.
  ///
  /// In en, this message translates to:
  /// **'Task type'**
  String get taskType;

  /// No description provided for @taskIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose a task icon'**
  String get taskIconLabel;

  /// No description provided for @pluginRestartRequired.
  ///
  /// In en, this message translates to:
  /// **'Stop the app completely, then run it again with flutter run (not hot reload).'**
  String get pluginRestartRequired;

  /// No description provided for @loginNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your internet connection and try again.'**
  String get loginNetworkError;

  /// No description provided for @childUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the child. Please try again.'**
  String get childUpdateFailed;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please sign in again.'**
  String get sessionExpired;

  /// No description provided for @lampActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the lamp. Please try again.'**
  String get lampActionFailed;

  /// No description provided for @taskSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the task. Please try again.'**
  String get taskSubmitFailed;

  /// No description provided for @positiveChip.
  ///
  /// In en, this message translates to:
  /// **'Positive'**
  String get positiveChip;

  /// No description provided for @focusChip.
  ///
  /// In en, this message translates to:
  /// **'Needs focus'**
  String get focusChip;

  /// No description provided for @saveTask.
  ///
  /// In en, this message translates to:
  /// **'Save task'**
  String get saveTask;

  /// No description provided for @taskSentForApproval.
  ///
  /// In en, this message translates to:
  /// **'Sent \"{taskTitle}\" for parent approval'**
  String taskSentForApproval(String taskTitle);

  /// No description provided for @taskDetailsDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Did you finish the task?'**
  String get taskDetailsDialogTitle;

  /// No description provided for @taskDetailsDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the check if you did it, or the X if not yet.'**
  String get taskDetailsDialogSubtitle;

  /// No description provided for @taskDetailsChoiceYes.
  ///
  /// In en, this message translates to:
  /// **'Yes ✓'**
  String get taskDetailsChoiceYes;

  /// No description provided for @taskDetailsChoiceNo.
  ///
  /// In en, this message translates to:
  /// **'No ✗'**
  String get taskDetailsChoiceNo;

  /// No description provided for @taskDetailsSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send to parent'**
  String get taskDetailsSubmit;

  /// No description provided for @taskDetailsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get taskDetailsCancel;

  /// No description provided for @childTaskDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Child\'s details'**
  String get childTaskDetailsLabel;

  /// No description provided for @lampReadyActivation.
  ///
  /// In en, this message translates to:
  /// **'The lamp is ready to activate!'**
  String get lampReadyActivation;

  /// No description provided for @needMorePoints.
  ///
  /// In en, this message translates to:
  /// **'You need {remaining} more points to activate the lamp'**
  String needMorePoints(int remaining);

  /// No description provided for @giftEnjoyMessage.
  ///
  /// In en, this message translates to:
  /// **'Congrats! Enjoy your gift — lamp turned off'**
  String get giftEnjoyMessage;

  /// No description provided for @newTaskFromParent.
  ///
  /// In en, this message translates to:
  /// **'New task from parent'**
  String get newTaskFromParent;

  /// No description provided for @taskDoneSuffix.
  ///
  /// In en, this message translates to:
  /// **' completed'**
  String get taskDoneSuffix;

  /// No description provided for @task1Title.
  ///
  /// In en, this message translates to:
  /// **'Tidy your room'**
  String get task1Title;

  /// No description provided for @task1Desc.
  ///
  /// In en, this message translates to:
  /// **'Make your bed and put your toys away.'**
  String get task1Desc;

  /// No description provided for @task2Title.
  ///
  /// In en, this message translates to:
  /// **'Read for 15 minutes'**
  String get task2Title;

  /// No description provided for @task2Desc.
  ///
  /// In en, this message translates to:
  /// **'Read a short story or a chapter of your favorite book.'**
  String get task2Desc;

  /// No description provided for @task3Title.
  ///
  /// In en, this message translates to:
  /// **'Help in the kitchen'**
  String get task3Title;

  /// No description provided for @task3Desc.
  ///
  /// In en, this message translates to:
  /// **'Help prepare a snack or set the table.'**
  String get task3Desc;

  /// No description provided for @task4Title.
  ///
  /// In en, this message translates to:
  /// **'Drink water'**
  String get task4Title;

  /// No description provided for @task4Desc.
  ///
  /// In en, this message translates to:
  /// **'Drink 6 glasses of water during the day.'**
  String get task4Desc;

  /// No description provided for @task5Title.
  ///
  /// In en, this message translates to:
  /// **'Share a toy'**
  String get task5Title;

  /// No description provided for @task5Desc.
  ///
  /// In en, this message translates to:
  /// **'Share a toy with a family member.'**
  String get task5Desc;

  /// No description provided for @task6Title.
  ///
  /// In en, this message translates to:
  /// **'Math homework'**
  String get task6Title;

  /// No description provided for @task6Desc.
  ///
  /// In en, this message translates to:
  /// **'Finish today\'s math exercises.'**
  String get task6Desc;

  /// No description provided for @task7Title.
  ///
  /// In en, this message translates to:
  /// **'Speak quietly'**
  String get task7Title;

  /// No description provided for @task7Desc.
  ///
  /// In en, this message translates to:
  /// **'Keep a quiet voice while playing or studying.'**
  String get task7Desc;

  /// No description provided for @task8Title.
  ///
  /// In en, this message translates to:
  /// **'Put away phone'**
  String get task8Title;

  /// No description provided for @task8Desc.
  ///
  /// In en, this message translates to:
  /// **'Stay away from your phone for one hour.'**
  String get task8Desc;

  /// No description provided for @task9Title.
  ///
  /// In en, this message translates to:
  /// **'Wake up on time'**
  String get task9Title;

  /// No description provided for @task9Desc.
  ///
  /// In en, this message translates to:
  /// **'Wake up on time without delay.'**
  String get task9Desc;

  /// No description provided for @approval6Title.
  ///
  /// In en, this message translates to:
  /// **'Math homework completed'**
  String get approval6Title;

  /// No description provided for @defaultChildName.
  ///
  /// In en, this message translates to:
  /// **'Layla'**
  String get defaultChildName;

  /// No description provided for @percentValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String percentValue(int percent);

  /// No description provided for @pointsPlus.
  ///
  /// In en, this message translates to:
  /// **'+{points}'**
  String pointsPlus(int points);

  /// No description provided for @pointsSlash.
  ///
  /// In en, this message translates to:
  /// **' / {target}'**
  String pointsSlash(int target);

  /// No description provided for @lampTargetTitle.
  ///
  /// In en, this message translates to:
  /// **'Points needed to light the lamp'**
  String get lampTargetTitle;

  /// No description provided for @lampTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Set how many points the child must earn before the lamp can turn on.'**
  String get lampTargetHint;

  /// No description provided for @lampTargetSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get lampTargetSave;

  /// No description provided for @lampTargetUpdated.
  ///
  /// In en, this message translates to:
  /// **'Lamp target updated'**
  String get lampTargetUpdated;

  /// No description provided for @childPhoto.
  ///
  /// In en, this message translates to:
  /// **'Child photo'**
  String get childPhoto;

  /// No description provided for @pickPhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get pickPhoto;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotifications;

  /// No description provided for @targetReachedNotification.
  ///
  /// In en, this message translates to:
  /// **'{childName} reached {target}/{target}! Turn on the lamp so they can open the gift box.'**
  String targetReachedNotification(String childName, int target);

  /// No description provided for @addTaskGroup.
  ///
  /// In en, this message translates to:
  /// **'Task group + quiz + gifts'**
  String get addTaskGroup;

  /// No description provided for @addTaskGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Add tasks in one group, link quiz questions, then set numbered gifts.'**
  String get addTaskGroupHint;

  /// No description provided for @addTaskGroupMenuHint.
  ///
  /// In en, this message translates to:
  /// **'Tasks + quiz + numbered reward'**
  String get addTaskGroupMenuHint;

  /// No description provided for @taskGroupTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get taskGroupTitleLabel;

  /// No description provided for @taskGroupTasksSection.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get taskGroupTasksSection;

  /// No description provided for @taskGroupQuizSection.
  ///
  /// In en, this message translates to:
  /// **'Quiz questions'**
  String get taskGroupQuizSection;

  /// No description provided for @taskGroupGiftsSection.
  ///
  /// In en, this message translates to:
  /// **'Gift numbers'**
  String get taskGroupGiftsSection;

  /// No description provided for @taskGroupGiftsHint.
  ///
  /// In en, this message translates to:
  /// **'Each number maps to a gift — child picks after passing the quiz.'**
  String get taskGroupGiftsHint;

  /// No description provided for @giftTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Gift name'**
  String get giftTitleHint;

  /// No description provided for @saveTaskGroup.
  ///
  /// In en, this message translates to:
  /// **'Save group'**
  String get saveTaskGroup;

  /// No description provided for @taskGroupCreated.
  ///
  /// In en, this message translates to:
  /// **'Task group created successfully'**
  String get taskGroupCreated;

  /// No description provided for @taskGroupValidationError.
  ///
  /// In en, this message translates to:
  /// **'Please complete all required fields'**
  String get taskGroupValidationError;

  /// No description provided for @quizQuestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get quizQuestionLabel;

  /// No description provided for @quizQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the question'**
  String get quizQuestionHint;

  /// No description provided for @quizOptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Option'**
  String get quizOptionLabel;

  /// No description provided for @giftStoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Gift store'**
  String get giftStoreTitle;

  /// No description provided for @giftStoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gifts your child chose after the quiz'**
  String get giftStoreSubtitle;

  /// No description provided for @giftStoreEmpty.
  ///
  /// In en, this message translates to:
  /// **'No gifts chosen yet'**
  String get giftStoreEmpty;

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Group quiz'**
  String get quizTitle;

  /// No description provided for @quizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Answer all questions correctly to pick your gift number'**
  String get quizSubtitle;

  /// No description provided for @quizSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit answers'**
  String get quizSubmit;

  /// No description provided for @quizAnswerAll.
  ///
  /// In en, this message translates to:
  /// **'Please answer all questions'**
  String get quizAnswerAll;

  /// No description provided for @quizWrongAnswers.
  ///
  /// In en, this message translates to:
  /// **'Some answers are wrong — try again'**
  String get quizWrongAnswers;

  /// No description provided for @quizPassed.
  ///
  /// In en, this message translates to:
  /// **'Great! Pick your gift number from the gift box'**
  String get quizPassed;

  /// No description provided for @quizAvailableBanner.
  ///
  /// In en, this message translates to:
  /// **'Tasks done! Quiz is ready'**
  String get quizAvailableBanner;

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get startQuiz;

  /// No description provided for @pickGiftNumberTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a number'**
  String get pickGiftNumberTitle;

  /// No description provided for @pickGiftNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Each number has a different gift — pick one'**
  String get pickGiftNumberHint;

  /// No description provided for @giftRevealedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your gift!'**
  String get giftRevealedTitle;

  /// No description provided for @giftNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Number {number}'**
  String giftNumberLabel(int number);

  /// No description provided for @giftRevealClose.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get giftRevealClose;

  /// No description provided for @giftPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not pick the gift. Please try again.'**
  String get giftPickFailed;

  /// No description provided for @lampMustBeOnForGift.
  ///
  /// In en, this message translates to:
  /// **'The lamp must be on — ask your parent to turn it on'**
  String get lampMustBeOnForGift;

  /// No description provided for @giftAddedToStore.
  ///
  /// In en, this message translates to:
  /// **'Your gift was added to the store!'**
  String get giftAddedToStore;

  /// No description provided for @addGiftImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get addGiftImage;

  /// No description provided for @changeGiftImage.
  ///
  /// In en, this message translates to:
  /// **'Change image'**
  String get changeGiftImage;

  /// No description provided for @giftSlotNeedsNameOrImage.
  ///
  /// In en, this message translates to:
  /// **'Each number needs a gift name or an image'**
  String get giftSlotNeedsNameOrImage;

  /// No description provided for @approvalFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not approve. Please try again.'**
  String get approvalFailed;

  /// No description provided for @approvalAlreadyProcessed.
  ///
  /// In en, this message translates to:
  /// **'This task was already approved — list refreshed'**
  String get approvalAlreadyProcessed;

  /// No description provided for @approvalServerError.
  ///
  /// In en, this message translates to:
  /// **'Server error — make sure the latest backend is uploaded and migrate was run'**
  String get approvalServerError;

  /// No description provided for @childGiftStoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gifts you earned'**
  String get childGiftStoreSubtitle;

  /// No description provided for @quizSelectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Select answer'**
  String get quizSelectAnswer;

  /// No description provided for @quizNotReady.
  ///
  /// In en, this message translates to:
  /// **'Quiz is not ready — refresh or complete tasks first'**
  String get quizNotReady;

  /// No description provided for @completeTasksForGift.
  ///
  /// In en, this message translates to:
  /// **'Complete all group tasks first to unlock the quiz'**
  String get completeTasksForGift;

  /// No description provided for @moreGiftsCount.
  ///
  /// In en, this message translates to:
  /// **'+{count} more gifts'**
  String moreGiftsCount(int count);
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
