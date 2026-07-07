// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'GiftBox';

  @override
  String get tagline => 'A motivational platform for parent and child';

  @override
  String get parentLogin => 'Parent login';

  @override
  String get childLogin => 'Child login';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get usernameLabel => 'Username';

  @override
  String get pinLabel => 'PIN code';

  @override
  String get loginButton => 'Sign in';

  @override
  String get parentToggle => 'Parent';

  @override
  String get childToggle => 'Child';

  @override
  String get parentLoginError => 'Invalid parent credentials';

  @override
  String get childLoginError => 'Invalid username or PIN';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get navHome => 'Home';

  @override
  String get navStore => 'Store';

  @override
  String get navLamp => 'Lamp';

  @override
  String get navApprovals => 'Approvals';

  @override
  String get navTasks => 'Tasks';

  @override
  String get navFamily => 'Family';

  @override
  String get welcomeTo => 'Welcome to';

  @override
  String childHomeGreeting(String name) {
    return 'Hi, $name!';
  }

  @override
  String get heroSubtitle =>
      'Collect points, complete tasks, and earn awesome rewards!';

  @override
  String get summaryTitle => 'Your summary';

  @override
  String get viewAll => 'View all';

  @override
  String get rewardsReady => 'Rewards ready';

  @override
  String get tasksCompleted => 'Tasks done';

  @override
  String get points => 'Points';

  @override
  String get dailyActionTitle => 'What would you like to do today?';

  @override
  String get dailyActionSubtitle => 'Updates and new tasks are waiting for you';

  @override
  String get exploreNow => 'Explore now';

  @override
  String get rewardWhenYouSee => 'When you see the ';

  @override
  String get rewardLampOn => 'lamp light on';

  @override
  String get rewardWaiting => ',\nsomething is waiting for you. ';

  @override
  String get rewardOpenGift => 'Open the gift box and take ';

  @override
  String get rewardSmallGift => 'your little challenge';

  @override
  String get rewardThen => '';

  @override
  String get rewardTurnOff => '';

  @override
  String get rewardEnd => '.';

  @override
  String get giftBoxLabel => 'Gift Box';

  @override
  String get lampTitle => 'Success lamp';

  @override
  String get lampLit => 'Great! The lamp is on';

  @override
  String get lampReadyToTurnOn => 'Ready to turn on — parent can switch it';

  @override
  String get lampCompleteTasks => 'Complete your tasks to light the lamp';

  @override
  String get turnOnLamp => 'Turn on lamp';

  @override
  String get turnOffLamp => 'Turn off lamp';

  @override
  String get lampTurnedOff => 'Lamp turned off';

  @override
  String get pointUnit => 'pts';

  @override
  String pointsRemainingLamp(int remaining) {
    return '$remaining points left to light the lamp';
  }

  @override
  String get lampScreenSubtitle =>
      'Collect points to light the lamp and earn a reward';

  @override
  String get pointsTabPositive => 'Positive tasks';

  @override
  String get pointsTabFocus => 'Needs focus';

  @override
  String get activateLamp => 'Activate lamp';

  @override
  String get noTasksInSection => 'No tasks in this section';

  @override
  String homePointsLabel(int points) {
    return '$points home points';
  }

  @override
  String get parentDashboard => 'Parent dashboard';

  @override
  String get parentSubtitle =>
      'Track your child\'s progress and approve achievements';

  @override
  String get dailySummary => 'Today\'s status summary';

  @override
  String get currentPoints => 'Current points';

  @override
  String get lampLighting => 'Lamp progress';

  @override
  String get taskManagement => 'Task management';

  @override
  String totalTasksCount(int count) {
    return '$count tasks total';
  }

  @override
  String get allTasksComplete => 'All tasks complete — well done!';

  @override
  String get noCompletedTasks => 'No completed tasks yet';

  @override
  String tabIncomplete(int count) {
    return 'Incomplete ($count)';
  }

  @override
  String tabCompleted(int count) {
    return 'Completed ($count)';
  }

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusPendingApproval => 'Pending approval';

  @override
  String get categoryPositive => 'Positive task';

  @override
  String get categoryNeedsFocus => 'Needs focus';

  @override
  String get noApprovals => 'No approval requests right now';

  @override
  String get approvalsTitle => 'Approval requests';

  @override
  String reviewAchievements(String childName) {
    return 'Review $childName\'s achievements';
  }

  @override
  String get reject => 'Reject';

  @override
  String get approve => 'Approve';

  @override
  String get familyManagement => 'Family management';

  @override
  String get createChildAccount => 'Create a new child account';

  @override
  String get childNameLabel => 'Child name';

  @override
  String get createAccount => 'Create account';

  @override
  String get registeredChildren => 'Registered children';

  @override
  String get logout => 'Sign out';

  @override
  String get accountCreatedSuccess => 'Child account created successfully';

  @override
  String get editChild => 'Edit child';

  @override
  String get editParentAccount => 'Edit account';

  @override
  String get currentPasswordLabel => 'Current password';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get passwordOptionalHint => 'Leave empty to keep current password';

  @override
  String get parentAccountUpdatedSuccess => 'Account updated successfully';

  @override
  String get parentAccountUpdateFailed =>
      'Could not update account. Please try again.';

  @override
  String get currentPasswordIncorrect => 'Current password is incorrect';

  @override
  String get emailAlreadyTaken => 'This email is already in use';

  @override
  String get deleteChild => 'Delete child';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get deleteChildConfirmTitle => 'Delete child account?';

  @override
  String deleteChildConfirmBody(String childName) {
    return 'Are you sure you want to delete $childName? This cannot be undone.';
  }

  @override
  String get childUpdatedSuccess => 'Child account updated successfully';

  @override
  String get childDeletedSuccess => 'Child account deleted successfully';

  @override
  String get deleteTask => 'Delete task';

  @override
  String get deleteTaskConfirmTitle => 'Delete task?';

  @override
  String deleteTaskConfirmBody(String taskTitle) {
    return 'Are you sure you want to delete \"$taskTitle\"? This cannot be undone.';
  }

  @override
  String get taskDeletedSuccess => 'Task deleted successfully';

  @override
  String get taskDeleteFailed => 'Could not delete the task. Please try again.';

  @override
  String get deleteGift => 'Delete gift';

  @override
  String get deleteGiftConfirmTitle => 'Delete gift?';

  @override
  String deleteGiftConfirmBody(String giftName) {
    return 'Are you sure you want to delete \"$giftName\"? It will be removed for you and your child.';
  }

  @override
  String get giftDeletedSuccess => 'Gift deleted successfully';

  @override
  String get giftDeleteFailed => 'Could not delete the gift. Please try again.';

  @override
  String get pinOptionalHint => 'Leave empty to keep current PIN';

  @override
  String get addNewTask => 'Add new task';

  @override
  String get taskTitleLabel => 'Task title';

  @override
  String get pointsLabel => 'Points';

  @override
  String get taskType => 'Task type';

  @override
  String get taskIconLabel => 'Choose a task icon';

  @override
  String get pluginRestartRequired =>
      'Stop the app completely, then run it again with flutter run (not hot reload).';

  @override
  String get loginNetworkError =>
      'Could not reach the server. Check your internet connection and try again.';

  @override
  String get childUpdateFailed =>
      'Could not update the child. Please try again.';

  @override
  String get sessionExpired => 'Session expired. Please sign in again.';

  @override
  String get lampActionFailed => 'Could not update the lamp. Please try again.';

  @override
  String get taskSubmitFailed => 'Could not send the task. Please try again.';

  @override
  String get positiveChip => 'Positive';

  @override
  String get focusChip => 'Needs focus';

  @override
  String get saveTask => 'Save task';

  @override
  String taskSentForApproval(String taskTitle) {
    return 'Sent \"$taskTitle\" for parent approval';
  }

  @override
  String get taskDetailsDialogTitle => 'Did you finish the task?';

  @override
  String get taskDetailsDialogSubtitle =>
      'Tap the check if you did it, or the X if not yet.';

  @override
  String get taskDetailsChoiceYes => 'Yes ✓';

  @override
  String get taskDetailsChoiceNo => 'No ✗';

  @override
  String get taskDetailsSubmit => 'Send to parent';

  @override
  String get taskDetailsCancel => 'Cancel';

  @override
  String get childTaskDetailsLabel => 'Child\'s details';

  @override
  String get lampReadyActivation => 'The lamp is ready to activate!';

  @override
  String needMorePoints(int remaining) {
    return 'You need $remaining more points to activate the lamp';
  }

  @override
  String get giftEnjoyMessage => 'Congrats! Enjoy your gift — lamp turned off';

  @override
  String get newTaskFromParent => 'New task from parent';

  @override
  String get taskDoneSuffix => ' completed';

  @override
  String get task1Title => 'Tidy your room';

  @override
  String get task1Desc => 'Make your bed and put your toys away.';

  @override
  String get task2Title => 'Read for 15 minutes';

  @override
  String get task2Desc =>
      'Read a short story or a chapter of your favorite book.';

  @override
  String get task3Title => 'Help in the kitchen';

  @override
  String get task3Desc => 'Help prepare a snack or set the table.';

  @override
  String get task4Title => 'Drink water';

  @override
  String get task4Desc => 'Drink 6 glasses of water during the day.';

  @override
  String get task5Title => 'Share a toy';

  @override
  String get task5Desc => 'Share a toy with a family member.';

  @override
  String get task6Title => 'Math homework';

  @override
  String get task6Desc => 'Finish today\'s math exercises.';

  @override
  String get task7Title => 'Speak quietly';

  @override
  String get task7Desc => 'Keep a quiet voice while playing or studying.';

  @override
  String get task8Title => 'Put away phone';

  @override
  String get task8Desc => 'Stay away from your phone for one hour.';

  @override
  String get task9Title => 'Wake up on time';

  @override
  String get task9Desc => 'Wake up on time without delay.';

  @override
  String get approval6Title => 'Math homework completed';

  @override
  String get defaultChildName => 'Layla';

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String pointsPlus(int points) {
    return '+$points';
  }

  @override
  String pointsSlash(int target) {
    return ' / $target';
  }

  @override
  String get lampTargetTitle => 'Points needed to light the lamp';

  @override
  String get lampTargetHint =>
      'Set how many points the child must earn before the lamp can turn on.';

  @override
  String get lampTargetSave => 'Save';

  @override
  String get lampTargetUpdated => 'Lamp target updated';

  @override
  String get childPhoto => 'Child photo';

  @override
  String get pickPhoto => 'Choose photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get noNotifications => 'No notifications yet';

  @override
  String targetReachedNotification(String childName, int target) {
    return '$childName reached $target/$target! Turn on the lamp so they can open the gift box.';
  }

  @override
  String get addTaskGroup => 'Task group + quiz + gifts';

  @override
  String get addTaskGroupHint =>
      'Add tasks in one group, link quiz questions, then set numbered gifts.';

  @override
  String get addTaskGroupMenuHint => 'Tasks + quiz + numbered reward';

  @override
  String get taskGroupTitleLabel => 'Group name';

  @override
  String get taskGroupTasksSection => 'Tasks';

  @override
  String get taskGroupQuizSection => 'Quiz questions';

  @override
  String get taskGroupGiftsSection => 'Gift numbers';

  @override
  String get taskGroupGiftsHint =>
      'Each number maps to a gift — child picks after passing the quiz.';

  @override
  String get giftTitleHint => 'Gift name';

  @override
  String get saveTaskGroup => 'Save group';

  @override
  String get taskGroupCreated => 'Task group created successfully';

  @override
  String get taskGroupValidationError => 'Please complete all required fields';

  @override
  String get quizQuestionLabel => 'Question';

  @override
  String get quizQuestionHint => 'Enter the question';

  @override
  String get quizOptionLabel => 'Option';

  @override
  String get giftStoreTitle => 'Gift store';

  @override
  String get giftStoreSubtitle => 'Gifts your child chose after the quiz';

  @override
  String get giftStoreEmpty => 'No gifts chosen yet';

  @override
  String get quizTitle => 'Group quiz';

  @override
  String get quizSubtitle =>
      'Answer all questions correctly to pick your gift number';

  @override
  String get quizSubmit => 'Submit answers';

  @override
  String get quizAnswerAll => 'Please answer all questions';

  @override
  String get quizWrongAnswers => 'Some answers are wrong — try again';

  @override
  String get quizPassed => 'Great! Pick your gift number from the gift box';

  @override
  String get quizAvailableBanner => 'Tasks done! Quiz is ready';

  @override
  String get startQuiz => 'Start quiz';

  @override
  String get pickGiftNumberTitle => 'Pick a number';

  @override
  String get pickGiftNumberHint =>
      'Each number has a different gift — pick one';

  @override
  String get giftRevealedTitle => 'Your gift!';

  @override
  String giftNumberLabel(int number) {
    return 'Number $number';
  }

  @override
  String get giftRevealClose => 'OK';

  @override
  String get giftPickFailed => 'Could not pick the gift. Please try again.';

  @override
  String get lampMustBeOnForGift =>
      'The lamp must be on — ask your parent to turn it on';

  @override
  String get giftAddedToStore => 'Your gift was added to the store!';

  @override
  String get addGiftImage => 'Add image';

  @override
  String get changeGiftImage => 'Change image';

  @override
  String get giftSlotNeedsNameOrImage =>
      'Each number needs a gift name or an image';

  @override
  String get approvalFailed => 'Could not approve. Please try again.';

  @override
  String get approvalAlreadyProcessed =>
      'This task was already approved — list refreshed';

  @override
  String get approvalServerError =>
      'Server error — make sure the latest backend is uploaded and migrate was run';

  @override
  String get childGiftStoreSubtitle => 'Gifts you earned';

  @override
  String get quizSelectAnswer => 'Select answer';

  @override
  String get quizNotReady =>
      'Quiz is not ready — refresh or complete tasks first';

  @override
  String get completeTasksForGift =>
      'Complete all group tasks first to unlock the quiz';

  @override
  String moreGiftsCount(int count) {
    return '+$count more gifts';
  }
}
