import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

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
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'SuperCalculator - Next Era'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @plotting.
  ///
  /// In en, this message translates to:
  /// **'Plotting'**
  String get plotting;

  /// No description provided for @calculus.
  ///
  /// In en, this message translates to:
  /// **'Calculus'**
  String get calculus;

  /// No description provided for @equations.
  ///
  /// In en, this message translates to:
  /// **'Equations'**
  String get equations;

  /// No description provided for @ode.
  ///
  /// In en, this message translates to:
  /// **'ODE'**
  String get ode;

  /// No description provided for @signals.
  ///
  /// In en, this message translates to:
  /// **'Signals'**
  String get signals;

  /// No description provided for @dataAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get dataAnalysis;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @linearAlgebra.
  ///
  /// In en, this message translates to:
  /// **'Linear algebra'**
  String get linearAlgebra;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'One fast workbench for exploring mathematics'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'SuperCalculator - Next Era brings function and multi-curve plotting, parameter controls, intersection markers and free coordinate points together with calculus, equations, ODE, data, matrices and finance.'**
  String get welcomeBody;

  /// No description provided for @openPlotter.
  ///
  /// In en, this message translates to:
  /// **'Open plotting workbench'**
  String get openPlotter;

  /// No description provided for @migrationStatus.
  ///
  /// In en, this message translates to:
  /// **'Next Era v8.0.0'**
  String get migrationStatus;

  /// No description provided for @expression.
  ///
  /// In en, this message translates to:
  /// **'Expression'**
  String get expression;

  /// No description provided for @argumentX.
  ///
  /// In en, this message translates to:
  /// **'x value'**
  String get argumentX;

  /// No description provided for @evaluate.
  ///
  /// In en, this message translates to:
  /// **'Evaluate'**
  String get evaluate;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @quickExamples.
  ///
  /// In en, this message translates to:
  /// **'Quick examples'**
  String get quickExamples;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @plotPreview.
  ///
  /// In en, this message translates to:
  /// **'Plot preview'**
  String get plotPreview;

  /// No description provided for @backend.
  ///
  /// In en, this message translates to:
  /// **'Backend'**
  String get backend;

  /// No description provided for @nativeFfi.
  ///
  /// In en, this message translates to:
  /// **'Native FFI'**
  String get nativeFfi;

  /// No description provided for @wasm.
  ///
  /// In en, this message translates to:
  /// **'WebAssembly'**
  String get wasm;

  /// No description provided for @dartFallback.
  ///
  /// In en, this message translates to:
  /// **'Dart fallback'**
  String get dartFallback;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ready;

  /// No description provided for @computing.
  ///
  /// In en, this message translates to:
  /// **'Computing…'**
  String get computing;

  /// No description provided for @invalidExpression.
  ///
  /// In en, this message translates to:
  /// **'Could not evaluate this expression.'**
  String get invalidExpression;

  /// No description provided for @noResult.
  ///
  /// In en, this message translates to:
  /// **'Enter an expression and evaluate it.'**
  String get noResult;

  /// No description provided for @featureComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This capability is part of the Next Era feature set and will keep gaining native and replaceable backend implementations.'**
  String get featureComingSoon;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'SuperCalculator - Next Era uses a Flutter application shell with replaceable native and Dart computation backends, while preserving the shared C core and the legacy platform capability set.'**
  String get aboutBody;

  /// The application version shown on the About page
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(Object version);

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'8.0.0'**
  String get version;

  /// Number of points currently rendered in the plot preview
  ///
  /// In en, this message translates to:
  /// **'{count} sampled points'**
  String plotPoints(Object count);

  /// Screen reader summary for the plot preview
  ///
  /// In en, this message translates to:
  /// **'Function plot for {expression}, with {count} finite samples.'**
  String accessibilityPlotSummary(Object count, Object expression);

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Theme, Material You dynamic color and expressive intensity.'**
  String get settingsSubtitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeMode;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @monetTitle.
  ///
  /// In en, this message translates to:
  /// **'Material You dynamic color'**
  String get monetTitle;

  /// No description provided for @monetDescription.
  ///
  /// In en, this message translates to:
  /// **'Derive the palette from your wallpaper and system accent color.'**
  String get monetDescription;

  /// No description provided for @monetUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device.'**
  String get monetUnavailable;

  /// No description provided for @expressiveIntensity.
  ///
  /// In en, this message translates to:
  /// **'Expressive intensity'**
  String get expressiveIntensity;

  /// No description provided for @intensityFoundational.
  ///
  /// In en, this message translates to:
  /// **'Foundational'**
  String get intensityFoundational;

  /// No description provided for @intensityExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get intensityExcellent;

  /// No description provided for @intensityTransformative.
  ///
  /// In en, this message translates to:
  /// **'Transformative'**
  String get intensityTransformative;

  /// No description provided for @intensityFoundationalDescription.
  ///
  /// In en, this message translates to:
  /// **'Clarity and familiarity first.'**
  String get intensityFoundationalDescription;

  /// No description provided for @intensityExcellentDescription.
  ///
  /// In en, this message translates to:
  /// **'Stronger color, type and shape while preserving established patterns.'**
  String get intensityExcellentDescription;

  /// No description provided for @intensityTransformativeDescription.
  ///
  /// In en, this message translates to:
  /// **'Bold shapes and motion for hero moments, with the same accessibility contract.'**
  String get intensityTransformativeDescription;

  /// No description provided for @aboutTagline.
  ///
  /// In en, this message translates to:
  /// **'A cross-platform scientific calculator and plotting workbench.'**
  String get aboutTagline;

  /// No description provided for @aboutAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get aboutAuthor;

  /// No description provided for @aboutSourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get aboutSourceCode;

  /// No description provided for @aboutLicense.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get aboutLicense;

  /// No description provided for @licenseName.
  ///
  /// In en, this message translates to:
  /// **'GNU Affero General Public License v3.0 or later'**
  String get licenseName;

  /// No description provided for @licenseView.
  ///
  /// In en, this message translates to:
  /// **'View license'**
  String get licenseView;

  /// No description provided for @aboutBuiltWith.
  ///
  /// In en, this message translates to:
  /// **'Built with Flutter, Riverpod and a replaceable C/Dart computation backend.'**
  String get aboutBuiltWith;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to the clipboard.'**
  String get linkCopied;

  /// No description provided for @linkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link; it was copied instead.'**
  String get linkOpenFailed;

  /// No description provided for @pocket.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get pocket;

  /// No description provided for @pocketHint.
  ///
  /// In en, this message translates to:
  /// **'Standard, scientific & memory'**
  String get pocketHint;

  /// No description provided for @standardMode.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get standardMode;

  /// No description provided for @scienceMode.
  ///
  /// In en, this message translates to:
  /// **'Scientific'**
  String get scienceMode;

  /// No description provided for @pocketMore.
  ///
  /// In en, this message translates to:
  /// **'More calculator tools'**
  String get pocketMore;

  /// No description provided for @pocketInput.
  ///
  /// In en, this message translates to:
  /// **'Expression (or use the keypad)'**
  String get pocketInput;

  /// No description provided for @pocketAnswer.
  ///
  /// In en, this message translates to:
  /// **'Current result'**
  String get pocketAnswer;

  /// No description provided for @pocketRecents.
  ///
  /// In en, this message translates to:
  /// **'Calculation tape'**
  String get pocketRecents;

  /// No description provided for @pocketRecall.
  ///
  /// In en, this message translates to:
  /// **'Recall expression'**
  String get pocketRecall;

  /// No description provided for @pocketRecallValue.
  ///
  /// In en, this message translates to:
  /// **'Use result'**
  String get pocketRecallValue;

  /// No description provided for @pocketNoHistory.
  ///
  /// In en, this message translates to:
  /// **'Press = to add a calculation here.'**
  String get pocketNoHistory;

  /// No description provided for @pocketAutoOff.
  ///
  /// In en, this message translates to:
  /// **'History recording is off.'**
  String get pocketAutoOff;

  /// No description provided for @pocketCopied.
  ///
  /// In en, this message translates to:
  /// **'Result copied'**
  String get pocketCopied;

  /// No description provided for @pocketShare.
  ///
  /// In en, this message translates to:
  /// **'Share calculation'**
  String get pocketShare;

  /// No description provided for @pocketCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy result'**
  String get pocketCopy;

  /// No description provided for @pocketPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste into expression'**
  String get pocketPaste;

  /// No description provided for @pocketEmptyClipboard.
  ///
  /// In en, this message translates to:
  /// **'No readable text on clipboard'**
  String get pocketEmptyClipboard;

  /// No description provided for @pocketHistory.
  ///
  /// In en, this message translates to:
  /// **'History & memory'**
  String get pocketHistory;

  /// No description provided for @pocketShareUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sharing unavailable. Calculation copied.'**
  String get pocketShareUnavailable;

  /// No description provided for @pocketQuick.
  ///
  /// In en, this message translates to:
  /// **'Open smart keypad'**
  String get pocketQuick;

  /// No description provided for @pocketKeys.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get pocketKeys;

  /// No description provided for @pocketKeysDetail.
  ///
  /// In en, this message translates to:
  /// **'Enter or = to calculate; Escape to clear; Delete to clear an entry; Backspace to erase a digit; F9 changes sign; Ctrl+C / V / Z / Y copy, paste, undo or redo. Ctrl+I opens smart input.'**
  String get pocketKeysDetail;

  /// No description provided for @pocketRule.
  ///
  /// In en, this message translates to:
  /// **'Standard: keypad operators calculate left to right. 200 + 10% gives 220. Scientific and pasted expressions use precedence. In scientific mode % means divide by 100; mod is remainder. The last arithmetic step repeats with = in standard mode.'**
  String get pocketRule;

  /// No description provided for @pocketMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get pocketMemory;

  /// No description provided for @pocketMemoryOff.
  ///
  /// In en, this message translates to:
  /// **'Memory is empty'**
  String get pocketMemoryOff;

  /// No description provided for @memoryClear.
  ///
  /// In en, this message translates to:
  /// **'Clear memory'**
  String get memoryClear;

  /// No description provided for @memoryRecall.
  ///
  /// In en, this message translates to:
  /// **'Recall memory'**
  String get memoryRecall;

  /// No description provided for @memoryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to memory'**
  String get memoryAdd;

  /// No description provided for @memorySubtract.
  ///
  /// In en, this message translates to:
  /// **'Subtract from memory'**
  String get memorySubtract;

  /// No description provided for @memorySave.
  ///
  /// In en, this message translates to:
  /// **'Store in memory'**
  String get memorySave;

  /// No description provided for @pocketBackspace.
  ///
  /// In en, this message translates to:
  /// **'Delete last character'**
  String get pocketBackspace;

  /// No description provided for @pocketClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear expression'**
  String get pocketClearAll;

  /// No description provided for @pocketClearEntry.
  ///
  /// In en, this message translates to:
  /// **'Clear current entry'**
  String get pocketClearEntry;

  /// No description provided for @pocketSign.
  ///
  /// In en, this message translates to:
  /// **'Change sign'**
  String get pocketSign;

  /// No description provided for @pocketDecimal.
  ///
  /// In en, this message translates to:
  /// **'Decimal point'**
  String get pocketDecimal;

  /// No description provided for @pocketEquals.
  ///
  /// In en, this message translates to:
  /// **'Equals'**
  String get pocketEquals;

  /// No description provided for @pocketAdd.
  ///
  /// In en, this message translates to:
  /// **'Plus'**
  String get pocketAdd;

  /// No description provided for @pocketSubtract.
  ///
  /// In en, this message translates to:
  /// **'Minus'**
  String get pocketSubtract;

  /// No description provided for @pocketMultiply.
  ///
  /// In en, this message translates to:
  /// **'Multiply'**
  String get pocketMultiply;

  /// No description provided for @pocketDivide.
  ///
  /// In en, this message translates to:
  /// **'Divide'**
  String get pocketDivide;

  /// No description provided for @pocketPercent.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get pocketPercent;

  /// No description provided for @pocketScientificPercent.
  ///
  /// In en, this message translates to:
  /// **'Divide by 100'**
  String get pocketScientificPercent;

  /// No description provided for @pocketPower.
  ///
  /// In en, this message translates to:
  /// **'Raise to a power'**
  String get pocketPower;

  /// No description provided for @pocketSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get pocketSquare;

  /// No description provided for @pocketCube.
  ///
  /// In en, this message translates to:
  /// **'Cube'**
  String get pocketCube;

  /// No description provided for @pocketRoot.
  ///
  /// In en, this message translates to:
  /// **'Square root'**
  String get pocketRoot;

  /// No description provided for @pocketCubeRoot.
  ///
  /// In en, this message translates to:
  /// **'Cube root'**
  String get pocketCubeRoot;

  /// No description provided for @pocketReciprocal.
  ///
  /// In en, this message translates to:
  /// **'Reciprocal'**
  String get pocketReciprocal;

  /// No description provided for @pocketFactorial.
  ///
  /// In en, this message translates to:
  /// **'Factorial'**
  String get pocketFactorial;

  /// No description provided for @pocketLeft.
  ///
  /// In en, this message translates to:
  /// **'Open parenthesis'**
  String get pocketLeft;

  /// No description provided for @pocketRight.
  ///
  /// In en, this message translates to:
  /// **'Close parenthesis'**
  String get pocketRight;

  /// No description provided for @pocketExponent.
  ///
  /// In en, this message translates to:
  /// **'Scientific exponent'**
  String get pocketExponent;

  /// No description provided for @pocketFraction.
  ///
  /// In en, this message translates to:
  /// **'Fraction'**
  String get pocketFraction;

  /// No description provided for @pocketNotation.
  ///
  /// In en, this message translates to:
  /// **'Scientific notation'**
  String get pocketNotation;

  /// No description provided for @pocketAnswerKey.
  ///
  /// In en, this message translates to:
  /// **'Last answer'**
  String get pocketAnswerKey;

  /// No description provided for @pocketDegrees.
  ///
  /// In en, this message translates to:
  /// **'Degrees'**
  String get pocketDegrees;

  /// No description provided for @pocketRadians.
  ///
  /// In en, this message translates to:
  /// **'Radians'**
  String get pocketRadians;

  /// No description provided for @pocketExact.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get pocketExact;

  /// No description provided for @pocketApprox.
  ///
  /// In en, this message translates to:
  /// **'Approximate'**
  String get pocketApprox;

  /// No description provided for @pocketAlt.
  ///
  /// In en, this message translates to:
  /// **'Inverse & hyperbolic'**
  String get pocketAlt;

  /// No description provided for @pocketFn.
  ///
  /// In en, this message translates to:
  /// **'Functions'**
  String get pocketFn;

  /// No description provided for @pocketExtras.
  ///
  /// In en, this message translates to:
  /// **'Constants & combinatorics'**
  String get pocketExtras;

  /// No description provided for @pocketUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get pocketUndo;

  /// No description provided for @pocketRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get pocketRedo;

  /// No description provided for @pocketRadix.
  ///
  /// In en, this message translates to:
  /// **'Programmer'**
  String get pocketRadix;

  /// No description provided for @pocketSummary.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get pocketSummary;

  /// No description provided for @pocketDate.
  ///
  /// In en, this message translates to:
  /// **'Date difference'**
  String get pocketDate;

  /// No description provided for @pocketConvert.
  ///
  /// In en, this message translates to:
  /// **'Unit conversion'**
  String get pocketConvert;

  /// No description provided for @pocketDates.
  ///
  /// In en, this message translates to:
  /// **'Choose two dates'**
  String get pocketDates;

  /// No description provided for @pocketDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String pocketDays(Object days);

  /// No description provided for @pocketUse.
  ///
  /// In en, this message translates to:
  /// **'Use in calculator'**
  String get pocketUse;

  /// No description provided for @pocketNumber.
  ///
  /// In en, this message translates to:
  /// **'Signed integer'**
  String get pocketNumber;

  /// No description provided for @pocketData.
  ///
  /// In en, this message translates to:
  /// **'Values separated by commas or spaces'**
  String get pocketData;

  /// No description provided for @pocketSum.
  ///
  /// In en, this message translates to:
  /// **'Sum'**
  String get pocketSum;

  /// No description provided for @pocketMean.
  ///
  /// In en, this message translates to:
  /// **'Mean'**
  String get pocketMean;

  /// No description provided for @pocketCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get pocketCount;

  /// No description provided for @pocketMedian.
  ///
  /// In en, this message translates to:
  /// **'Median'**
  String get pocketMedian;

  /// No description provided for @pocketStd.
  ///
  /// In en, this message translates to:
  /// **'Population standard deviation'**
  String get pocketStd;

  /// No description provided for @pocketSampleStd.
  ///
  /// In en, this message translates to:
  /// **'Sample standard deviation'**
  String get pocketSampleStd;

  /// No description provided for @pocketMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get pocketMin;

  /// No description provided for @pocketMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get pocketMax;

  /// No description provided for @pocketBase2.
  ///
  /// In en, this message translates to:
  /// **'Binary'**
  String get pocketBase2;

  /// No description provided for @pocketBase8.
  ///
  /// In en, this message translates to:
  /// **'Octal'**
  String get pocketBase8;

  /// No description provided for @pocketBase10.
  ///
  /// In en, this message translates to:
  /// **'Decimal'**
  String get pocketBase10;

  /// No description provided for @pocketBase16.
  ///
  /// In en, this message translates to:
  /// **'Hexadecimal'**
  String get pocketBase16;

  /// No description provided for @pocketWord.
  ///
  /// In en, this message translates to:
  /// **'Word size'**
  String get pocketWord;

  /// No description provided for @pocketNot.
  ///
  /// In en, this message translates to:
  /// **'Bitwise NOT'**
  String get pocketNot;

  /// No description provided for @pocketShiftLeft.
  ///
  /// In en, this message translates to:
  /// **'Shift left one bit'**
  String get pocketShiftLeft;

  /// No description provided for @pocketShiftRight.
  ///
  /// In en, this message translates to:
  /// **'Shift right one bit'**
  String get pocketShiftRight;

  /// No description provided for @pocketBitHint.
  ///
  /// In en, this message translates to:
  /// **'Signed two’s complement. Shifts wrap to the selected word size.'**
  String get pocketBitHint;

  /// No description provided for @issueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter an expression first.'**
  String get issueEmpty;

  /// No description provided for @issueLength.
  ///
  /// In en, this message translates to:
  /// **'Expression exceeds the input limit.'**
  String get issueLength;

  /// No description provided for @issueSyntax.
  ///
  /// In en, this message translates to:
  /// **'Check the marked expression.'**
  String get issueSyntax;

  /// No description provided for @issueIncompleteExponent.
  ///
  /// In en, this message translates to:
  /// **'Complete the exponent after E.'**
  String get issueIncompleteExponent;

  /// No description provided for @issueVariable.
  ///
  /// In en, this message translates to:
  /// **'Set a variable value or use Plotting.'**
  String get issueVariable;

  /// No description provided for @issueDivisionByZero.
  ///
  /// In en, this message translates to:
  /// **'The divisor must not be zero.'**
  String get issueDivisionByZero;

  /// No description provided for @issueDomain.
  ///
  /// In en, this message translates to:
  /// **'No real result in this domain.'**
  String get issueDomain;

  /// No description provided for @issueOverflow.
  ///
  /// In en, this message translates to:
  /// **'Result too large or not finite.'**
  String get issueOverflow;

  /// No description provided for @issueAnglePole.
  ///
  /// In en, this message translates to:
  /// **'Undefined at this angle. Check DEG / RAD.'**
  String get issueAnglePole;

  /// No description provided for @issueMemoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stored value.'**
  String get issueMemoryEmpty;

  /// No description provided for @issueIntegerRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid integer in this base and range.'**
  String get issueIntegerRequired;

  /// No description provided for @issueLimit.
  ///
  /// In en, this message translates to:
  /// **'Calculation exceeds the safe limit.'**
  String get issueLimit;

  /// No description provided for @assistNumeric.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get assistNumeric;

  /// No description provided for @assistSymbols.
  ///
  /// In en, this message translates to:
  /// **'Symbols'**
  String get assistSymbols;

  /// No description provided for @assistRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get assistRecent;

  /// No description provided for @assistTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get assistTemplate;

  /// No description provided for @assistConstant.
  ///
  /// In en, this message translates to:
  /// **'Constant'**
  String get assistConstant;

  /// No description provided for @assistVariable.
  ///
  /// In en, this message translates to:
  /// **'Variable'**
  String get assistVariable;

  /// No description provided for @assistFunction.
  ///
  /// In en, this message translates to:
  /// **'Function'**
  String get assistFunction;

  /// No description provided for @assistOperator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get assistOperator;

  /// No description provided for @assistUnit.
  ///
  /// In en, this message translates to:
  /// **'Conversion'**
  String get assistUnit;

  /// No description provided for @assistSlot.
  ///
  /// In en, this message translates to:
  /// **'Next parameter'**
  String get assistSlot;

  /// No description provided for @assistPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste and normalize symbols'**
  String get assistPaste;

  /// No description provided for @assistApply.
  ///
  /// In en, this message translates to:
  /// **'Apply this edit'**
  String get assistApply;

  /// No description provided for @assistRange.
  ///
  /// In en, this message translates to:
  /// **'Characters {first}–{last}'**
  String assistRange(Object first, Object last);

  /// No description provided for @assistHint.
  ///
  /// In en, this message translates to:
  /// **'Alt+1–3 to accept · Tab for next parameter'**
  String get assistHint;

  /// No description provided for @assistIme.
  ///
  /// In en, this message translates to:
  /// **'Finish composing to see suggestions.'**
  String get assistIme;

  /// No description provided for @assistReady.
  ///
  /// In en, this message translates to:
  /// **'Enter a number or pick a function'**
  String get assistReady;

  /// No description provided for @assistMore.
  ///
  /// In en, this message translates to:
  /// **'Show suggestions'**
  String get assistMore;

  /// No description provided for @assistWhy.
  ///
  /// In en, this message translates to:
  /// **'Why this suggestion?'**
  String get assistWhy;

  /// No description provided for @assistEditor.
  ///
  /// In en, this message translates to:
  /// **'Edit expression'**
  String get assistEditor;

  /// No description provided for @assistEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matches. Try a number, function or unit.'**
  String get assistEmpty;

  /// No description provided for @assistClose.
  ///
  /// In en, this message translates to:
  /// **'Close panel'**
  String get assistClose;

  /// No description provided for @assistMoveLeft.
  ///
  /// In en, this message translates to:
  /// **'Move cursor left'**
  String get assistMoveLeft;

  /// No description provided for @assistMoveRight.
  ///
  /// In en, this message translates to:
  /// **'Move cursor right'**
  String get assistMoveRight;

  /// No description provided for @assistRatio.
  ///
  /// In en, this message translates to:
  /// **'Insert numerator and denominator'**
  String get assistRatio;

  /// No description provided for @assistFixSymbols.
  ///
  /// In en, this message translates to:
  /// **'Convert full-width or mathematical symbols to plain notation.'**
  String get assistFixSymbols;

  /// No description provided for @assistFixMismatch.
  ///
  /// In en, this message translates to:
  /// **'Opening and closing brackets do not match.'**
  String get assistFixMismatch;

  /// No description provided for @assistFixMissingClose.
  ///
  /// In en, this message translates to:
  /// **'A bracket is open. Close it or remove it.'**
  String get assistFixMissingClose;

  /// No description provided for @assistFixExtraClose.
  ///
  /// In en, this message translates to:
  /// **'Closing bracket without a matching opening bracket.'**
  String get assistFixExtraClose;

  /// No description provided for @assistFixEmptySlot.
  ///
  /// In en, this message translates to:
  /// **'An argument is missing. Move to its slot.'**
  String get assistFixEmptySlot;

  /// No description provided for @assistFixMissingComma.
  ///
  /// In en, this message translates to:
  /// **'Separate arguments with a comma, or choose multiplication.'**
  String get assistFixMissingComma;

  /// No description provided for @assistFixOperators.
  ///
  /// In en, this message translates to:
  /// **'Two operators conflict. Choose which to keep.'**
  String get assistFixOperators;

  /// No description provided for @assistFixDecimal.
  ///
  /// In en, this message translates to:
  /// **'This number contains two decimal points.'**
  String get assistFixDecimal;

  /// No description provided for @assistFixExponent.
  ///
  /// In en, this message translates to:
  /// **'Complete the exponent, or use Euler’s constant explicitly.'**
  String get assistFixExponent;

  /// No description provided for @assistFixSpelling.
  ///
  /// In en, this message translates to:
  /// **'Unknown function. Did you mean one of these?'**
  String get assistFixSpelling;

  /// No description provided for @assistFixArity.
  ///
  /// In en, this message translates to:
  /// **'Check the number of parameters.'**
  String get assistFixArity;

  /// No description provided for @assistFixImplicit.
  ///
  /// In en, this message translates to:
  /// **'Implicit multiplication detected. Show the multiplication sign?'**
  String get assistFixImplicit;

  /// No description provided for @assistFixDomain.
  ///
  /// In en, this message translates to:
  /// **'No finite result for this input. Check the domain.'**
  String get assistFixDomain;

  /// No description provided for @assistFixZero.
  ///
  /// In en, this message translates to:
  /// **'Check the divisor; zero is not allowed.'**
  String get assistFixZero;

  /// No description provided for @assistFixPole.
  ///
  /// In en, this message translates to:
  /// **'No result at this angle. Check DEG / RAD before changing it.'**
  String get assistFixPole;

  /// No description provided for @assistFixLimit.
  ///
  /// In en, this message translates to:
  /// **'Input too large or too deeply nested.'**
  String get assistFixLimit;

  /// No description provided for @assistFixSyntax.
  ///
  /// In en, this message translates to:
  /// **'Review the marked input before evaluating.'**
  String get assistFixSyntax;

  /// No description provided for @assistFixMissingValue.
  ///
  /// In en, this message translates to:
  /// **'An operator needs another operand.'**
  String get assistFixMissingValue;

  /// No description provided for @assistFixAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Adjacent numbers can mean multiplication or one number.'**
  String get assistFixAmbiguous;

  /// No description provided for @assistFixAssignment.
  ///
  /// In en, this message translates to:
  /// **'Use the expression on the right of the equals sign.'**
  String get assistFixAssignment;

  /// No description provided for @assistFixAbsolute.
  ///
  /// In en, this message translates to:
  /// **'Use abs(…) to express an absolute value.'**
  String get assistFixAbsolute;

  /// No description provided for @uiDeterminantA.
  ///
  /// In en, this message translates to:
  /// **'Determinant A'**
  String get uiDeterminantA;

  /// No description provided for @uiInverseA.
  ///
  /// In en, this message translates to:
  /// **'Inverse A'**
  String get uiInverseA;

  /// No description provided for @uiTransposeA.
  ///
  /// In en, this message translates to:
  /// **'Transpose A'**
  String get uiTransposeA;

  /// No description provided for @uiAB.
  ///
  /// In en, this message translates to:
  /// **'A + B'**
  String get uiAB;

  /// No description provided for @uiAB1.
  ///
  /// In en, this message translates to:
  /// **'A − B'**
  String get uiAB1;

  /// No description provided for @uiAB2.
  ///
  /// In en, this message translates to:
  /// **'A × B'**
  String get uiAB2;

  /// No description provided for @uiRrefA.
  ///
  /// In en, this message translates to:
  /// **'RREF A'**
  String get uiRrefA;

  /// No description provided for @uiRankA.
  ///
  /// In en, this message translates to:
  /// **'Rank A'**
  String get uiRankA;

  /// No description provided for @uiEigenvaluesA22.
  ///
  /// In en, this message translates to:
  /// **'Eigenvalues A (2×2)'**
  String get uiEigenvaluesA22;

  /// No description provided for @uiDenseMatrixOperationsWithPivotingAndDimension.
  ///
  /// In en, this message translates to:
  /// **'Dense matrix operations with pivoting and dimension checks.'**
  String get uiDenseMatrixOperationsWithPivotingAndDimension;

  /// No description provided for @uiMatrixWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Matrix workspace'**
  String get uiMatrixWorkspace;

  /// No description provided for @uiMatrixA.
  ///
  /// In en, this message translates to:
  /// **'Matrix A'**
  String get uiMatrixA;

  /// No description provided for @uiRowsUseAndCellsUseCommas1.
  ///
  /// In en, this message translates to:
  /// **'Rows use ; and cells use commas: 1,2;3,4'**
  String get uiRowsUseAndCellsUseCommas1;

  /// No description provided for @uiMatrixB.
  ///
  /// In en, this message translates to:
  /// **'Matrix B'**
  String get uiMatrixB;

  /// No description provided for @uiOperation.
  ///
  /// In en, this message translates to:
  /// **'Operation'**
  String get uiOperation;

  /// No description provided for @uiRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get uiRun;

  /// No description provided for @uiSparseMatrixTools.
  ///
  /// In en, this message translates to:
  /// **'Sparse matrix tools'**
  String get uiSparseMatrixTools;

  /// No description provided for @uiCooEntriesUseRowColumnValueSeparate.
  ///
  /// In en, this message translates to:
  /// **'COO entries use row,column,value; separate entries with semicolons.'**
  String get uiCooEntriesUseRowColumnValueSeparate;

  /// No description provided for @uiCooEntries.
  ///
  /// In en, this message translates to:
  /// **'COO entries'**
  String get uiCooEntries;

  /// No description provided for @uiRunSparse.
  ///
  /// In en, this message translates to:
  /// **'Run sparse'**
  String get uiRunSparse;

  /// No description provided for @uiConjugateGradientDidNotConverge.
  ///
  /// In en, this message translates to:
  /// **'Conjugate gradient did not converge.'**
  String get uiConjugateGradientDidNotConverge;

  /// No description provided for @uiSparseOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'Sparse operation failed.'**
  String get uiSparseOperationFailed;

  /// No description provided for @uiTheMatrixOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The matrix operation failed.'**
  String get uiTheMatrixOperationFailed;

  /// No description provided for @uiHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get uiHistory;

  /// No description provided for @uiRecordingIsOffNothingNewIsStored.
  ///
  /// In en, this message translates to:
  /// **'Recording is off — nothing new is stored.'**
  String get uiRecordingIsOffNothingNewIsStored;

  /// No description provided for @uiCopyJson.
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get uiCopyJson;

  /// No description provided for @uiAutomaticRecordingIsDisabledInSettingsInput.
  ///
  /// In en, this message translates to:
  /// **'Automatic recording is disabled in Settings › Input.'**
  String get uiAutomaticRecordingIsDisabledInSettingsInput;

  /// No description provided for @uiRecentCalculations.
  ///
  /// In en, this message translates to:
  /// **'Recent calculations'**
  String get uiRecentCalculations;

  /// No description provided for @uiNoCalculationsYet.
  ///
  /// In en, this message translates to:
  /// **'No calculations yet.'**
  String get uiNoCalculationsYet;

  /// No description provided for @uiEvaluateAPlotOrAnExpressionTo.
  ///
  /// In en, this message translates to:
  /// **'Evaluate a plot or an expression to fill this list.'**
  String get uiEvaluateAPlotOrAnExpressionTo;

  /// No description provided for @uiCopyCsv.
  ///
  /// In en, this message translates to:
  /// **'Copy CSV'**
  String get uiCopyCsv;

  /// No description provided for @uiClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get uiClearHistory;

  /// No description provided for @uiStorageIsBestEffortPrivateBrowsingOr.
  ///
  /// In en, this message translates to:
  /// **'Storage is best-effort; private browsing or restricted profiles may keep history session-only.'**
  String get uiStorageIsBestEffortPrivateBrowsingOr;

  /// No description provided for @uiDeleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete entry'**
  String get uiDeleteEntry;

  /// No description provided for @uiCalculation.
  ///
  /// In en, this message translates to:
  /// **'Calculation'**
  String get uiCalculation;

  /// No description provided for @uiAdvancedTools.
  ///
  /// In en, this message translates to:
  /// **'Advanced tools'**
  String get uiAdvancedTools;

  /// No description provided for @uiComplexNumbersNumberTheoryDistributionsFinanceAnd.
  ///
  /// In en, this message translates to:
  /// **'Complex numbers, number theory, distributions, finance and custom functions share the same replaceable computation layer.'**
  String get uiComplexNumbersNumberTheoryDistributionsFinanceAnd;

  /// No description provided for @uiComplexNumbers.
  ///
  /// In en, this message translates to:
  /// **'Complex numbers'**
  String get uiComplexNumbers;

  /// No description provided for @uiCalculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get uiCalculate;

  /// No description provided for @uiNumberTheoryAndBitwise.
  ///
  /// In en, this message translates to:
  /// **'Number theory and bitwise'**
  String get uiNumberTheoryAndBitwise;

  /// No description provided for @uiBitWidth.
  ///
  /// In en, this message translates to:
  /// **'Bit width'**
  String get uiBitWidth;

  /// No description provided for @uiRunNumberTheory.
  ///
  /// In en, this message translates to:
  /// **'Run number theory'**
  String get uiRunNumberTheory;

  /// No description provided for @uiProbabilityDistributions.
  ///
  /// In en, this message translates to:
  /// **'Probability distributions'**
  String get uiProbabilityDistributions;

  /// No description provided for @uiDistribution.
  ///
  /// In en, this message translates to:
  /// **'Distribution'**
  String get uiDistribution;

  /// No description provided for @uiParameters.
  ///
  /// In en, this message translates to:
  /// **'Parameters'**
  String get uiParameters;

  /// No description provided for @uiNormalTBinomialNP.
  ///
  /// In en, this message translates to:
  /// **'normal: μ,σ; t: ν; binomial: n,p'**
  String get uiNormalTBinomialNP;

  /// No description provided for @uiEvaluatePdfCdfPpf.
  ///
  /// In en, this message translates to:
  /// **'Evaluate PDF / CDF / PPF'**
  String get uiEvaluatePdfCdfPpf;

  /// No description provided for @uiFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get uiFinance;

  /// No description provided for @uiCashFlowsUseCommaSeparatedValuesFor.
  ///
  /// In en, this message translates to:
  /// **'Cash flows use comma-separated values, for example -1000,300,400,500.'**
  String get uiCashFlowsUseCommaSeparatedValuesFor;

  /// No description provided for @uiProbability.
  ///
  /// In en, this message translates to:
  /// **'Probability'**
  String get uiProbability;

  /// No description provided for @uiCalculateProbability.
  ///
  /// In en, this message translates to:
  /// **'Calculate probability'**
  String get uiCalculateProbability;

  /// No description provided for @uiCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get uiCalendar;

  /// No description provided for @uiDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get uiDate;

  /// No description provided for @uiSecondDate.
  ///
  /// In en, this message translates to:
  /// **'Second date'**
  String get uiSecondDate;

  /// No description provided for @uiCalculateDate.
  ///
  /// In en, this message translates to:
  /// **'Calculate date'**
  String get uiCalculateDate;

  /// No description provided for @uiCustomFunctionsAndTableSeed.
  ///
  /// In en, this message translates to:
  /// **'Custom functions and table seed'**
  String get uiCustomFunctionsAndTableSeed;

  /// No description provided for @uiDefinitions.
  ///
  /// In en, this message translates to:
  /// **'Definitions'**
  String get uiDefinitions;

  /// No description provided for @uiUseFX21GSin.
  ///
  /// In en, this message translates to:
  /// **'Use f=x^2+1; g=sin(x)'**
  String get uiUseFX21GSin;

  /// No description provided for @uiEvaluateCustomFunction.
  ///
  /// In en, this message translates to:
  /// **'Evaluate custom function'**
  String get uiEvaluateCustomFunction;

  /// No description provided for @uiFunctionTable.
  ///
  /// In en, this message translates to:
  /// **'Function table'**
  String get uiFunctionTable;

  /// No description provided for @uiFX.
  ///
  /// In en, this message translates to:
  /// **'f(x)'**
  String get uiFX;

  /// No description provided for @uiGenerateACsvReadyNumericTableFor.
  ///
  /// In en, this message translates to:
  /// **'Generate a CSV-ready numeric table for plotting or export.'**
  String get uiGenerateACsvReadyNumericTableFor;

  /// No description provided for @uiGenerateTable.
  ///
  /// In en, this message translates to:
  /// **'Generate table'**
  String get uiGenerateTable;

  /// No description provided for @uiCsvCopied.
  ///
  /// In en, this message translates to:
  /// **'CSV copied.'**
  String get uiCsvCopied;

  /// No description provided for @uiHighPrecisionArithmeticBaseConversion13Physical.
  ///
  /// In en, this message translates to:
  /// **'High-precision arithmetic, base conversion, 13 physical unit categories and scientific constants.'**
  String get uiHighPrecisionArithmeticBaseConversion13Physical;

  /// No description provided for @uiHighPrecisionExactCalculator.
  ///
  /// In en, this message translates to:
  /// **'High-precision exact calculator'**
  String get uiHighPrecisionExactCalculator;

  /// No description provided for @uiDecimalOrScientificExpression.
  ///
  /// In en, this message translates to:
  /// **'Decimal or scientific expression'**
  String get uiDecimalOrScientificExpression;

  /// No description provided for @uiComputeExact.
  ///
  /// In en, this message translates to:
  /// **'Compute exact'**
  String get uiComputeExact;

  /// No description provided for @uiExactResult.
  ///
  /// In en, this message translates to:
  /// **'Exact result'**
  String get uiExactResult;

  /// No description provided for @uiBaseConverter.
  ///
  /// In en, this message translates to:
  /// **'Base converter'**
  String get uiBaseConverter;

  /// No description provided for @uiInput.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get uiInput;

  /// No description provided for @uiFromBase.
  ///
  /// In en, this message translates to:
  /// **'From base'**
  String get uiFromBase;

  /// No description provided for @uiToBase.
  ///
  /// In en, this message translates to:
  /// **'To base'**
  String get uiToBase;

  /// No description provided for @uiConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get uiConvert;

  /// No description provided for @uiConverted.
  ///
  /// In en, this message translates to:
  /// **'Converted'**
  String get uiConverted;

  /// No description provided for @uiUnitConverter.
  ///
  /// In en, this message translates to:
  /// **'Unit converter'**
  String get uiUnitConverter;

  /// No description provided for @uiCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get uiCategory;

  /// No description provided for @uiValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get uiValue;

  /// No description provided for @uiFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get uiFrom;

  /// No description provided for @uiTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get uiTo;

  /// No description provided for @uiConvertUnit.
  ///
  /// In en, this message translates to:
  /// **'Convert unit'**
  String get uiConvertUnit;

  /// No description provided for @uiSwapUnits.
  ///
  /// In en, this message translates to:
  /// **'Swap units'**
  String get uiSwapUnits;

  /// No description provided for @uiResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get uiResult;

  /// No description provided for @uiScientificConstantsLibrary.
  ///
  /// In en, this message translates to:
  /// **'Scientific constants library'**
  String get uiScientificConstantsLibrary;

  /// No description provided for @uiEnterAnExpression.
  ///
  /// In en, this message translates to:
  /// **'Enter an expression.'**
  String get uiEnterAnExpression;

  /// No description provided for @uiResultIsNotFinite.
  ///
  /// In en, this message translates to:
  /// **'Result is not finite.'**
  String get uiResultIsNotFinite;

  /// No description provided for @uiBasesMustBeIntegers.
  ///
  /// In en, this message translates to:
  /// **'Bases must be integers.'**
  String get uiBasesMustBeIntegers;

  /// No description provided for @uiEnterANumericValue.
  ///
  /// In en, this message translates to:
  /// **'Enter a numeric value.'**
  String get uiEnterANumericValue;

  /// No description provided for @uiUseARadix2FftForFast.
  ///
  /// In en, this message translates to:
  /// **'Use a radix-2 FFT for fast spectrum inspection and dominant-frequency detection.'**
  String get uiUseARadix2FftForFast;

  /// No description provided for @uiSpectrumAnalyzer.
  ///
  /// In en, this message translates to:
  /// **'Spectrum analyzer'**
  String get uiSpectrumAnalyzer;

  /// No description provided for @uiSignalFT.
  ///
  /// In en, this message translates to:
  /// **'Signal f(t)'**
  String get uiSignalFT;

  /// No description provided for @uiUseXAsTheTimeVariable.
  ///
  /// In en, this message translates to:
  /// **'Use x as the time variable.'**
  String get uiUseXAsTheTimeVariable;

  /// No description provided for @uiStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get uiStart;

  /// No description provided for @uiEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get uiEnd;

  /// No description provided for @uiSamples.
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get uiSamples;

  /// No description provided for @uiAnalyzeSpectrum.
  ///
  /// In en, this message translates to:
  /// **'Analyze spectrum'**
  String get uiAnalyzeSpectrum;

  /// No description provided for @uiDiscreteConvolution.
  ///
  /// In en, this message translates to:
  /// **'Discrete convolution'**
  String get uiDiscreteConvolution;

  /// No description provided for @uiKernelValues.
  ///
  /// In en, this message translates to:
  /// **'Kernel values'**
  String get uiKernelValues;

  /// No description provided for @uiCommaOrSpaceSeparated.
  ///
  /// In en, this message translates to:
  /// **'Comma or space separated.'**
  String get uiCommaOrSpaceSeparated;

  /// No description provided for @uiConvolveSampledSignal.
  ///
  /// In en, this message translates to:
  /// **'Convolve sampled signal'**
  String get uiConvolveSampledSignal;

  /// No description provided for @uiNoSpectrumComputedYet.
  ///
  /// In en, this message translates to:
  /// **'No spectrum computed yet.'**
  String get uiNoSpectrumComputedYet;

  /// No description provided for @uiCopySpectrumCsv.
  ///
  /// In en, this message translates to:
  /// **'Copy spectrum CSV'**
  String get uiCopySpectrumCsv;

  /// No description provided for @uiAmplitudeSpectrum.
  ///
  /// In en, this message translates to:
  /// **'Amplitude spectrum'**
  String get uiAmplitudeSpectrum;

  /// No description provided for @uiKernelValuesMustBeNumeric.
  ///
  /// In en, this message translates to:
  /// **'Kernel values must be numeric.'**
  String get uiKernelValuesMustBeNumeric;

  /// No description provided for @uiEnterAValidSignalIntervalFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid signal interval first.'**
  String get uiEnterAValidSignalIntervalFirst;

  /// No description provided for @uiEnterAValidIntervalAndSampleCount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid interval and sample count.'**
  String get uiEnterAValidIntervalAndSampleCount;

  /// No description provided for @uiTheSignalCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The signal could not be evaluated.'**
  String get uiTheSignalCouldNotBeEvaluated;

  /// No description provided for @uiDescriptiveStatisticsQuartilesAndSampleVarianceAre.
  ///
  /// In en, this message translates to:
  /// **'Descriptive statistics, quartiles and sample variance are computed without a UI-blocking dependency.'**
  String get uiDescriptiveStatisticsQuartilesAndSampleVarianceAre;

  /// No description provided for @uiDataSet.
  ///
  /// In en, this message translates to:
  /// **'Data set'**
  String get uiDataSet;

  /// No description provided for @uiSeparateValuesWithCommasSpacesOrNew.
  ///
  /// In en, this message translates to:
  /// **'Separate values with commas, spaces or new lines.'**
  String get uiSeparateValuesWithCommasSpacesOrNew;

  /// No description provided for @uiCalculateStatistics.
  ///
  /// In en, this message translates to:
  /// **'Calculate statistics'**
  String get uiCalculateStatistics;

  /// No description provided for @uiHistogram.
  ///
  /// In en, this message translates to:
  /// **'Histogram'**
  String get uiHistogram;

  /// No description provided for @uiCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get uiCount;

  /// No description provided for @uiMinimumMaximum.
  ///
  /// In en, this message translates to:
  /// **'Minimum / maximum'**
  String get uiMinimumMaximum;

  /// No description provided for @uiRange.
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get uiRange;

  /// No description provided for @uiVariance.
  ///
  /// In en, this message translates to:
  /// **'Variance'**
  String get uiVariance;

  /// No description provided for @uiStdDeviation.
  ///
  /// In en, this message translates to:
  /// **'Std. deviation'**
  String get uiStdDeviation;

  /// No description provided for @uiQ1Q3Iqr.
  ///
  /// In en, this message translates to:
  /// **'Q1 / Q3 / IQR'**
  String get uiQ1Q3Iqr;

  /// No description provided for @uiMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get uiMode;

  /// No description provided for @uiMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get uiMetric;

  /// No description provided for @uiNoValidNumbersWereFound.
  ///
  /// In en, this message translates to:
  /// **'No valid numbers were found.'**
  String get uiNoValidNumbersWereFound;

  /// No description provided for @uiSolveDyDxFXYWith.
  ///
  /// In en, this message translates to:
  /// **'Solve dy/dx = f(x,y) with fourth-order Runge–Kutta and inspect the solution curve.'**
  String get uiSolveDyDxFXYWith;

  /// No description provided for @uiInitialValueProblem.
  ///
  /// In en, this message translates to:
  /// **'Initial value problem'**
  String get uiInitialValueProblem;

  /// No description provided for @uiFXY.
  ///
  /// In en, this message translates to:
  /// **'f(x,y)'**
  String get uiFXY;

  /// No description provided for @uiExampleYX21.
  ///
  /// In en, this message translates to:
  /// **'Example: y - x^2 + 1'**
  String get uiExampleYX21;

  /// No description provided for @uiX.
  ///
  /// In en, this message translates to:
  /// **'x₀'**
  String get uiX;

  /// No description provided for @uiY.
  ///
  /// In en, this message translates to:
  /// **'y₀'**
  String get uiY;

  /// No description provided for @uiXEnd.
  ///
  /// In en, this message translates to:
  /// **'x end'**
  String get uiXEnd;

  /// No description provided for @uiSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get uiSteps;

  /// No description provided for @uiMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get uiMethod;

  /// No description provided for @uiCompareAllFiveMethods.
  ///
  /// In en, this message translates to:
  /// **'Compare all five methods'**
  String get uiCompareAllFiveMethods;

  /// No description provided for @uiOverlayEulerHeunMidpointRk4AndRkf45.
  ///
  /// In en, this message translates to:
  /// **'Overlay Euler, Heun, Midpoint, RK4 and RKF45.'**
  String get uiOverlayEulerHeunMidpointRk4AndRkf45;

  /// No description provided for @uiSolveAndCompare.
  ///
  /// In en, this message translates to:
  /// **'Solve and compare'**
  String get uiSolveAndCompare;

  /// No description provided for @uiRunTheSolverToSeeTheCurve.
  ///
  /// In en, this message translates to:
  /// **'Run the solver to see the curve.'**
  String get uiRunTheSolverToSeeTheCurve;

  /// No description provided for @uiSolutionCurve.
  ///
  /// In en, this message translates to:
  /// **'Solution curve'**
  String get uiSolutionCurve;

  /// No description provided for @uiEnterValidInitialValues.
  ///
  /// In en, this message translates to:
  /// **'Enter valid initial values.'**
  String get uiEnterValidInitialValues;

  /// No description provided for @uiTheOdeCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The ODE could not be evaluated.'**
  String get uiTheOdeCouldNotBeEvaluated;

  /// No description provided for @uiSourceChangesAndLicenses.
  ///
  /// In en, this message translates to:
  /// **'Source, changes and licenses'**
  String get uiSourceChangesAndLicenses;

  /// No description provided for @uiEveryOptionAppliesImmediatelyAndIsStored.
  ///
  /// In en, this message translates to:
  /// **'Every option applies immediately and is stored on this device.'**
  String get uiEveryOptionAppliesImmediatelyAndIsStored;

  /// No description provided for @prefColorShapeAndTypeForTheWhole.
  ///
  /// In en, this message translates to:
  /// **'Color, shape and type for the whole app'**
  String get prefColorShapeAndTypeForTheWhole;

  /// No description provided for @prefThemeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme mode'**
  String get prefThemeMode;

  /// No description provided for @prefFollowTheSystemOrPinLightDark.
  ///
  /// In en, this message translates to:
  /// **'Follow the system or pin light / dark'**
  String get prefFollowTheSystemOrPinLightDark;

  /// No description provided for @prefSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get prefSystem;

  /// No description provided for @prefMaterialYouDynamicColor.
  ///
  /// In en, this message translates to:
  /// **'Material You dynamic color'**
  String get prefMaterialYouDynamicColor;

  /// No description provided for @prefOffUsingTheSeedPalette.
  ///
  /// In en, this message translates to:
  /// **'Off — using the seed palette'**
  String get prefOffUsingTheSeedPalette;

  /// No description provided for @prefWallpaperPaletteDetectedAndroid12.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper palette detected (Android 12+)'**
  String get prefWallpaperPaletteDetectedAndroid12;

  /// No description provided for @prefUsingTheSystemAccentColor.
  ///
  /// In en, this message translates to:
  /// **'Using the system accent color'**
  String get prefUsingTheSystemAccentColor;

  /// No description provided for @prefNoSystemPaletteHereUsingTheSeed.
  ///
  /// In en, this message translates to:
  /// **'No system palette here — using the seed color'**
  String get prefNoSystemPaletteHereUsingTheSeed;

  /// No description provided for @prefReadingSystemColors.
  ///
  /// In en, this message translates to:
  /// **'Reading system colors…'**
  String get prefReadingSystemColors;

  /// No description provided for @prefSeedPalette.
  ///
  /// In en, this message translates to:
  /// **'Seed palette'**
  String get prefSeedPalette;

  /// No description provided for @prefPaletteStyle.
  ///
  /// In en, this message translates to:
  /// **'Palette style'**
  String get prefPaletteStyle;

  /// No description provided for @prefAffectsHueSpreadAndContainerChroma.
  ///
  /// In en, this message translates to:
  /// **'Affects hue spread and container chroma'**
  String get prefAffectsHueSpreadAndContainerChroma;

  /// No description provided for @prefTonalContrast.
  ///
  /// In en, this message translates to:
  /// **'Tonal contrast'**
  String get prefTonalContrast;

  /// No description provided for @prefExpressiveIntensity.
  ///
  /// In en, this message translates to:
  /// **'Expressive intensity'**
  String get prefExpressiveIntensity;

  /// No description provided for @prefCornerShape.
  ///
  /// In en, this message translates to:
  /// **'Corner shape'**
  String get prefCornerShape;

  /// No description provided for @prefRounded.
  ///
  /// In en, this message translates to:
  /// **'Rounded'**
  String get prefRounded;

  /// No description provided for @prefSquircle.
  ///
  /// In en, this message translates to:
  /// **'Squircle'**
  String get prefSquircle;

  /// No description provided for @prefTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get prefTextSize;

  /// No description provided for @prefScalesOnTopOfTheSystemSetting.
  ///
  /// In en, this message translates to:
  /// **'Scales on top of the system setting'**
  String get prefScalesOnTopOfTheSystemSetting;

  /// No description provided for @prefBolderText.
  ///
  /// In en, this message translates to:
  /// **'Bolder text'**
  String get prefBolderText;

  /// No description provided for @prefHighContrast.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get prefHighContrast;

  /// No description provided for @prefUsesTheStrongestAccessiblePalette.
  ///
  /// In en, this message translates to:
  /// **'Uses the strongest accessible palette'**
  String get prefUsesTheStrongestAccessiblePalette;

  /// No description provided for @prefLargerTouchTargets.
  ///
  /// In en, this message translates to:
  /// **'Larger touch targets'**
  String get prefLargerTouchTargets;

  /// No description provided for @prefTooltips.
  ///
  /// In en, this message translates to:
  /// **'Tooltips'**
  String get prefTooltips;

  /// No description provided for @prefMotion.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get prefMotion;

  /// No description provided for @prefSpringsPageTransitionsAndPlotAnimation.
  ///
  /// In en, this message translates to:
  /// **'Springs, page transitions and plot animation'**
  String get prefSpringsPageTransitionsAndPlotAnimation;

  /// No description provided for @prefMotionSpeed.
  ///
  /// In en, this message translates to:
  /// **'Motion speed'**
  String get prefMotionSpeed;

  /// No description provided for @prefCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get prefCalm;

  /// No description provided for @prefStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get prefStandard;

  /// No description provided for @prefBrisk.
  ///
  /// In en, this message translates to:
  /// **'Brisk'**
  String get prefBrisk;

  /// No description provided for @prefLively.
  ///
  /// In en, this message translates to:
  /// **'Lively'**
  String get prefLively;

  /// No description provided for @prefReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get prefReduceMotion;

  /// No description provided for @prefOverridesAndroidIosDesktopSettings.
  ///
  /// In en, this message translates to:
  /// **'Overrides Android / iOS / desktop settings'**
  String get prefOverridesAndroidIosDesktopSettings;

  /// No description provided for @prefAlways.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get prefAlways;

  /// No description provided for @prefNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get prefNever;

  /// No description provided for @prefAnimatePlotDrawing.
  ///
  /// In en, this message translates to:
  /// **'Animate plot drawing'**
  String get prefAnimatePlotDrawing;

  /// No description provided for @prefCurvesAreDrawnInWhenAResult.
  ///
  /// In en, this message translates to:
  /// **'Curves are drawn in when a result arrives'**
  String get prefCurvesAreDrawnInWhenAResult;

  /// No description provided for @prefSamplingCurveStyleAndMeshQuality.
  ///
  /// In en, this message translates to:
  /// **'Sampling, curve style and mesh quality'**
  String get prefSamplingCurveStyleAndMeshQuality;

  /// No description provided for @prefSamplingBudget.
  ///
  /// In en, this message translates to:
  /// **'Sampling budget'**
  String get prefSamplingBudget;

  /// No description provided for @prefHigherBudgetsResolveFastOscillations.
  ///
  /// In en, this message translates to:
  /// **'Higher budgets resolve fast oscillations'**
  String get prefHigherBudgetsResolveFastOscillations;

  /// No description provided for @prefAdaptive.
  ///
  /// In en, this message translates to:
  /// **'Adaptive'**
  String get prefAdaptive;

  /// No description provided for @prefCurvatureAwareSampling.
  ///
  /// In en, this message translates to:
  /// **'Curvature-aware sampling'**
  String get prefCurvatureAwareSampling;

  /// No description provided for @prefAddsSamplesWhereTheCurveBendsOr.
  ///
  /// In en, this message translates to:
  /// **'Adds samples where the curve bends or spikes'**
  String get prefAddsSamplesWhereTheCurveBendsOr;

  /// No description provided for @prefResampleWhilePanning.
  ///
  /// In en, this message translates to:
  /// **'Resample while panning'**
  String get prefResampleWhilePanning;

  /// No description provided for @prefKeepsTheWholeCurveVisibleAfterZooming.
  ///
  /// In en, this message translates to:
  /// **'Keeps the whole curve visible after zooming or dragging'**
  String get prefKeepsTheWholeCurveVisibleAfterZooming;

  /// No description provided for @prefCurveThickness.
  ///
  /// In en, this message translates to:
  /// **'Curve thickness'**
  String get prefCurveThickness;

  /// No description provided for @prefShowGrid.
  ///
  /// In en, this message translates to:
  /// **'Show grid'**
  String get prefShowGrid;

  /// No description provided for @prefShowAxisLabels.
  ///
  /// In en, this message translates to:
  /// **'Show axis labels'**
  String get prefShowAxisLabels;

  /// No description provided for @prefTapToPlaceAMarker.
  ///
  /// In en, this message translates to:
  /// **'Tap to place a marker'**
  String get prefTapToPlaceAMarker;

  /// No description provided for @prefDoubleTapToZoom.
  ///
  /// In en, this message translates to:
  /// **'Double tap to zoom'**
  String get prefDoubleTapToZoom;

  /// No description provided for @prefPlotBackground.
  ///
  /// In en, this message translates to:
  /// **'Plot background'**
  String get prefPlotBackground;

  /// No description provided for @prefSurface.
  ///
  /// In en, this message translates to:
  /// **'Surface'**
  String get prefSurface;

  /// No description provided for @prefContainer.
  ///
  /// In en, this message translates to:
  /// **'Container'**
  String get prefContainer;

  /// No description provided for @prefHighContrast1.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get prefHighContrast1;

  /// No description provided for @pref3dMeshDensity.
  ///
  /// In en, this message translates to:
  /// **'3D mesh density'**
  String get pref3dMeshDensity;

  /// No description provided for @prefLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get prefLow;

  /// No description provided for @prefMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get prefMedium;

  /// No description provided for @prefHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get prefHigh;

  /// No description provided for @prefInputBehaviour.
  ///
  /// In en, this message translates to:
  /// **'Input & behaviour'**
  String get prefInputBehaviour;

  /// No description provided for @prefQuickInputKeyboardAndHistory.
  ///
  /// In en, this message translates to:
  /// **'Quick input, keyboard and history'**
  String get prefQuickInputKeyboardAndHistory;

  /// No description provided for @prefQuickInputLayout.
  ///
  /// In en, this message translates to:
  /// **'Quick input layout'**
  String get prefQuickInputLayout;

  /// No description provided for @prefAutomaticAdaptsToTheWindowSize.
  ///
  /// In en, this message translates to:
  /// **'Automatic adapts to the window size'**
  String get prefAutomaticAdaptsToTheWindowSize;

  /// No description provided for @prefAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get prefAutomatic;

  /// No description provided for @prefBottomSheet.
  ///
  /// In en, this message translates to:
  /// **'Bottom sheet'**
  String get prefBottomSheet;

  /// No description provided for @prefSidePanel.
  ///
  /// In en, this message translates to:
  /// **'Side panel'**
  String get prefSidePanel;

  /// No description provided for @prefDialog.
  ///
  /// In en, this message translates to:
  /// **'Dialog'**
  String get prefDialog;

  /// No description provided for @prefHapticFeedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get prefHapticFeedback;

  /// No description provided for @prefEvaluateWhileTyping.
  ///
  /// In en, this message translates to:
  /// **'Evaluate while typing'**
  String get prefEvaluateWhileTyping;

  /// No description provided for @prefDebouncedCheaperResultsAppearInstantly.
  ///
  /// In en, this message translates to:
  /// **'Debounced; cheaper results appear instantly'**
  String get prefDebouncedCheaperResultsAppearInstantly;

  /// No description provided for @prefConfirmDestructiveActions.
  ///
  /// In en, this message translates to:
  /// **'Confirm destructive actions'**
  String get prefConfirmDestructiveActions;

  /// No description provided for @prefFixedResultPrecision.
  ///
  /// In en, this message translates to:
  /// **'Fixed result precision'**
  String get prefFixedResultPrecision;

  /// No description provided for @prefOffKeepsAdaptiveSignificantDigits.
  ///
  /// In en, this message translates to:
  /// **'Off keeps adaptive significant digits'**
  String get prefOffKeepsAdaptiveSignificantDigits;

  /// No description provided for @prefDigits.
  ///
  /// In en, this message translates to:
  /// **'digits'**
  String get prefDigits;

  /// No description provided for @prefStartPage.
  ///
  /// In en, this message translates to:
  /// **'Start page'**
  String get prefStartPage;

  /// No description provided for @prefHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get prefHome;

  /// No description provided for @prefHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get prefHistory;

  /// No description provided for @prefDataLanguage.
  ///
  /// In en, this message translates to:
  /// **'Data & language'**
  String get prefDataLanguage;

  /// No description provided for @prefHistorySizeStorageAndLocale.
  ///
  /// In en, this message translates to:
  /// **'History size, storage and locale'**
  String get prefHistorySizeStorageAndLocale;

  /// No description provided for @prefHistoryEntriesKept.
  ///
  /// In en, this message translates to:
  /// **'History entries kept'**
  String get prefHistoryEntriesKept;

  /// No description provided for @prefSaveCalculationsAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Save calculations automatically'**
  String get prefSaveCalculationsAutomatically;

  /// No description provided for @prefLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get prefLanguage;

  /// No description provided for @prefSearchSettings.
  ///
  /// In en, this message translates to:
  /// **'Search settings'**
  String get prefSearchSettings;

  /// No description provided for @prefSearchSettings1.
  ///
  /// In en, this message translates to:
  /// **'Search settings…'**
  String get prefSearchSettings1;

  /// No description provided for @prefResetAllSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset all settings'**
  String get prefResetAllSettings;

  /// No description provided for @prefThemePlotMotionAndInputPreferencesReturn.
  ///
  /// In en, this message translates to:
  /// **'Theme, plot, motion and input preferences return to their defaults. History is kept.'**
  String get prefThemePlotMotionAndInputPreferencesReturn;

  /// No description provided for @prefNoSettingsMatchThatSearch.
  ///
  /// In en, this message translates to:
  /// **'No settings match that search'**
  String get prefNoSettingsMatchThatSearch;

  /// No description provided for @prefLivePreview.
  ///
  /// In en, this message translates to:
  /// **'Live preview'**
  String get prefLivePreview;

  /// No description provided for @prefThisCardUsesTheSameComponentsAs.
  ///
  /// In en, this message translates to:
  /// **'This card uses the same components as the rest of the app'**
  String get prefThisCardUsesTheSameComponentsAs;

  /// No description provided for @prefPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get prefPrimary;

  /// No description provided for @prefSecondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary'**
  String get prefSecondary;

  /// No description provided for @prefSelectedChip.
  ///
  /// In en, this message translates to:
  /// **'Selected chip'**
  String get prefSelectedChip;

  /// No description provided for @prefDynamic.
  ///
  /// In en, this message translates to:
  /// **'Dynamic'**
  String get prefDynamic;

  /// No description provided for @prefSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get prefSeed;

  /// No description provided for @prefIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get prefIndigo;

  /// No description provided for @prefTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get prefTeal;

  /// No description provided for @prefGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get prefGreen;

  /// No description provided for @prefAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get prefAmber;

  /// No description provided for @prefRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get prefRose;

  /// No description provided for @prefViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get prefViolet;

  /// No description provided for @prefCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get prefCyan;

  /// No description provided for @prefSlate.
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get prefSlate;

  /// No description provided for @prefTonalSpot.
  ///
  /// In en, this message translates to:
  /// **'Tonal spot'**
  String get prefTonalSpot;

  /// No description provided for @prefVibrant.
  ///
  /// In en, this message translates to:
  /// **'Vibrant'**
  String get prefVibrant;

  /// No description provided for @prefExpressive.
  ///
  /// In en, this message translates to:
  /// **'Expressive'**
  String get prefExpressive;

  /// No description provided for @prefNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get prefNeutral;

  /// No description provided for @prefMonochrome.
  ///
  /// In en, this message translates to:
  /// **'Monochrome'**
  String get prefMonochrome;

  /// No description provided for @uiPasteCsvOrTsvPointsToFit.
  ///
  /// In en, this message translates to:
  /// **'Paste CSV or TSV points to fit a line and inspect residual quality.'**
  String get uiPasteCsvOrTsvPointsToFit;

  /// No description provided for @uiDataAndRegression.
  ///
  /// In en, this message translates to:
  /// **'Data and regression'**
  String get uiDataAndRegression;

  /// No description provided for @uiXYData.
  ///
  /// In en, this message translates to:
  /// **'x,y data'**
  String get uiXYData;

  /// No description provided for @uiOnePairPerLineCommaTabOr.
  ///
  /// In en, this message translates to:
  /// **'One pair per line; comma, tab or semicolon is accepted.'**
  String get uiOnePairPerLineCommaTabOr;

  /// No description provided for @uiFitModel.
  ///
  /// In en, this message translates to:
  /// **'Fit model'**
  String get uiFitModel;

  /// No description provided for @uiDegree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get uiDegree;

  /// No description provided for @uiFit.
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get uiFit;

  /// No description provided for @uiInterpolation.
  ///
  /// In en, this message translates to:
  /// **'Interpolation'**
  String get uiInterpolation;

  /// No description provided for @uiXToInterpolate.
  ///
  /// In en, this message translates to:
  /// **'x to interpolate'**
  String get uiXToInterpolate;

  /// No description provided for @uiInterpolate.
  ///
  /// In en, this message translates to:
  /// **'Interpolate'**
  String get uiInterpolate;

  /// No description provided for @uiEnterDataToFitAModel.
  ///
  /// In en, this message translates to:
  /// **'Enter data to fit a model.'**
  String get uiEnterDataToFitAModel;

  /// No description provided for @uiCopyFittedCsv.
  ///
  /// In en, this message translates to:
  /// **'Copy fitted CSV'**
  String get uiCopyFittedCsv;

  /// No description provided for @uiObservedAndFittedData.
  ///
  /// In en, this message translates to:
  /// **'Observed and fitted data'**
  String get uiObservedAndFittedData;

  /// No description provided for @uiObservedAndFittedDataPreview.
  ///
  /// In en, this message translates to:
  /// **'Observed and fitted data preview.'**
  String get uiObservedAndFittedDataPreview;

  /// No description provided for @uiAtLeastTwoValidPointsAreRequired.
  ///
  /// In en, this message translates to:
  /// **'At least two valid points are required.'**
  String get uiAtLeastTwoValidPointsAreRequired;

  /// No description provided for @uiTheModelCouldNotBeFitted.
  ///
  /// In en, this message translates to:
  /// **'The model could not be fitted.'**
  String get uiTheModelCouldNotBeFitted;

  /// No description provided for @uiEnterValidPointsAndAnInterpolationX.
  ///
  /// In en, this message translates to:
  /// **'Enter valid points and an interpolation x.'**
  String get uiEnterValidPointsAndAnInterpolationX;

  /// No description provided for @uiInterpolationFailed.
  ///
  /// In en, this message translates to:
  /// **'Interpolation failed.'**
  String get uiInterpolationFailed;

  /// No description provided for @uiUseBoundedNewtonIterationsAndScanAn.
  ///
  /// In en, this message translates to:
  /// **'Use bounded Newton iterations and scan an interval for every sign-changing root.'**
  String get uiUseBoundedNewtonIterationsAndScanAn;

  /// No description provided for @uiRootFinder.
  ///
  /// In en, this message translates to:
  /// **'Root finder'**
  String get uiRootFinder;

  /// No description provided for @uiFX0.
  ///
  /// In en, this message translates to:
  /// **'f(x) = 0'**
  String get uiFX0;

  /// No description provided for @uiGXOrGXY.
  ///
  /// In en, this message translates to:
  /// **'g(x) or g(x,y)'**
  String get uiGXOrGXY;

  /// No description provided for @uiUsedForIntersectionsAnd2dSystems.
  ///
  /// In en, this message translates to:
  /// **'Used for intersections and 2D systems.'**
  String get uiUsedForIntersectionsAnd2dSystems;

  /// No description provided for @uiInitialGuess.
  ///
  /// In en, this message translates to:
  /// **'Initial guess'**
  String get uiInitialGuess;

  /// No description provided for @uiSystemY.
  ///
  /// In en, this message translates to:
  /// **'System y₀'**
  String get uiSystemY;

  /// No description provided for @uiSolve.
  ///
  /// In en, this message translates to:
  /// **'Solve'**
  String get uiSolve;

  /// No description provided for @uiScanRoots.
  ///
  /// In en, this message translates to:
  /// **'Scan roots'**
  String get uiScanRoots;

  /// No description provided for @uiIntersections.
  ///
  /// In en, this message translates to:
  /// **'Intersections'**
  String get uiIntersections;

  /// No description provided for @uiSolve2dSystem.
  ///
  /// In en, this message translates to:
  /// **'Solve 2D system'**
  String get uiSolve2dSystem;

  /// No description provided for @uiTangentNormal.
  ///
  /// In en, this message translates to:
  /// **'Tangent / normal'**
  String get uiTangentNormal;

  /// No description provided for @uiNoRootComputedYet.
  ///
  /// In en, this message translates to:
  /// **'No root computed yet.'**
  String get uiNoRootComputedYet;

  /// No description provided for @uiNoRootsFoundInTheInterval.
  ///
  /// In en, this message translates to:
  /// **'No roots found in the interval.'**
  String get uiNoRootsFoundInTheInterval;

  /// No description provided for @uiNoIntersectionsFound.
  ///
  /// In en, this message translates to:
  /// **'No intersections found.'**
  String get uiNoIntersectionsFound;

  /// No description provided for @uiThe2dSystemDidNotConverge.
  ///
  /// In en, this message translates to:
  /// **'The 2D system did not converge.'**
  String get uiThe2dSystemDidNotConverge;

  /// No description provided for @uiTheTangentCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The tangent could not be evaluated.'**
  String get uiTheTangentCouldNotBeEvaluated;

  /// No description provided for @uiEnterAValidIntervalAndNumericGuess.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid interval and numeric guess.'**
  String get uiEnterAValidIntervalAndNumericGuess;

  /// No description provided for @uiRecentExpressions.
  ///
  /// In en, this message translates to:
  /// **'Recent expressions'**
  String get uiRecentExpressions;

  /// No description provided for @uiSearch90SymbolsTemplatesCtrlF.
  ///
  /// In en, this message translates to:
  /// **'Search 90+ symbols & templates (Ctrl+F)'**
  String get uiSearch90SymbolsTemplatesCtrlF;

  /// No description provided for @uiPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get uiPinned;

  /// No description provided for @uiRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get uiRecent;

  /// No description provided for @uiFrequent.
  ///
  /// In en, this message translates to:
  /// **'Frequent'**
  String get uiFrequent;

  /// No description provided for @uiNoSymbolMatchesThatSearch.
  ///
  /// In en, this message translates to:
  /// **'No symbol matches that search'**
  String get uiNoSymbolMatchesThatSearch;

  /// No description provided for @uiLongPressAKeyToPinIt.
  ///
  /// In en, this message translates to:
  /// **'Long-press a key to pin it here'**
  String get uiLongPressAKeyToPinIt;

  /// No description provided for @uiKeysYouUseWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Keys you use will appear here'**
  String get uiKeysYouUseWillAppearHere;

  /// No description provided for @uiExpressionsYouPlotWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Expressions you plot will appear here'**
  String get uiExpressionsYouPlotWillAppearHere;

  /// No description provided for @uiBackspaceHoldToRepeat.
  ///
  /// In en, this message translates to:
  /// **'Backspace (hold to repeat)'**
  String get uiBackspaceHoldToRepeat;

  /// No description provided for @uiPlot.
  ///
  /// In en, this message translates to:
  /// **'Plot'**
  String get uiPlot;

  /// No description provided for @uiInsertPlot.
  ///
  /// In en, this message translates to:
  /// **'Insert & plot'**
  String get uiInsertPlot;

  /// No description provided for @uiLongPressToPin.
  ///
  /// In en, this message translates to:
  /// **'Long-press to pin'**
  String get uiLongPressToPin;

  /// No description provided for @uiClearThePlot.
  ///
  /// In en, this message translates to:
  /// **'Clear the plot?'**
  String get uiClearThePlot;

  /// No description provided for @uiTheCurrentExpressionCurvesAndMarkersWill.
  ///
  /// In en, this message translates to:
  /// **'The current expression, curves and markers will be reset.'**
  String get uiTheCurrentExpressionCurvesAndMarkersWill;

  /// No description provided for @uiReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get uiReset;

  /// No description provided for @uiKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get uiKeep;

  /// No description provided for @uiXT.
  ///
  /// In en, this message translates to:
  /// **'x(t)'**
  String get uiXT;

  /// No description provided for @uiRT.
  ///
  /// In en, this message translates to:
  /// **'r(t)'**
  String get uiRT;

  /// No description provided for @uiFXY1.
  ///
  /// In en, this message translates to:
  /// **'f(x, y)'**
  String get uiFXY1;

  /// No description provided for @uiPXY.
  ///
  /// In en, this message translates to:
  /// **'P(x, y)'**
  String get uiPXY;

  /// No description provided for @uiAddCurve.
  ///
  /// In en, this message translates to:
  /// **'Add curve'**
  String get uiAddCurve;

  /// No description provided for @uiYT.
  ///
  /// In en, this message translates to:
  /// **'y(t)'**
  String get uiYT;

  /// No description provided for @uiFreeParameters.
  ///
  /// In en, this message translates to:
  /// **'Free parameters'**
  String get uiFreeParameters;

  /// No description provided for @uiParameterStart.
  ///
  /// In en, this message translates to:
  /// **'Parameter start'**
  String get uiParameterStart;

  /// No description provided for @uiParameterEnd.
  ///
  /// In en, this message translates to:
  /// **'Parameter end'**
  String get uiParameterEnd;

  /// No description provided for @uiLevels.
  ///
  /// In en, this message translates to:
  /// **'levels'**
  String get uiLevels;

  /// No description provided for @uiIntersections1.
  ///
  /// In en, this message translates to:
  /// **'Intersections'**
  String get uiIntersections1;

  /// No description provided for @uiZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get uiZoomOut;

  /// No description provided for @uiZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get uiZoomIn;

  /// No description provided for @uiFitToCurve.
  ///
  /// In en, this message translates to:
  /// **'Fit to curve'**
  String get uiFitToCurve;

  /// No description provided for @uiResetView.
  ///
  /// In en, this message translates to:
  /// **'Reset view'**
  String get uiResetView;

  /// No description provided for @uiFullScreen.
  ///
  /// In en, this message translates to:
  /// **'Full screen'**
  String get uiFullScreen;

  /// No description provided for @uiFindIntersections.
  ///
  /// In en, this message translates to:
  /// **'Find intersections'**
  String get uiFindIntersections;

  /// No description provided for @uiPresets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get uiPresets;

  /// No description provided for @uiMarkers.
  ///
  /// In en, this message translates to:
  /// **'Markers'**
  String get uiMarkers;

  /// No description provided for @uiNinePlotModesWithAdaptiveSamplingSmart.
  ///
  /// In en, this message translates to:
  /// **'Nine plot modes with adaptive sampling, smart auto-fix and unified touch/mouse/keyboard controls.'**
  String get uiNinePlotModesWithAdaptiveSamplingSmart;

  /// No description provided for @uiYFX.
  ///
  /// In en, this message translates to:
  /// **'y = f(x)'**
  String get uiYFX;

  /// No description provided for @uiMultiCurve.
  ///
  /// In en, this message translates to:
  /// **'Multi-curve'**
  String get uiMultiCurve;

  /// No description provided for @uiParametric.
  ///
  /// In en, this message translates to:
  /// **'Parametric'**
  String get uiParametric;

  /// No description provided for @uiPolar.
  ///
  /// In en, this message translates to:
  /// **'Polar'**
  String get uiPolar;

  /// No description provided for @uiImplicit.
  ///
  /// In en, this message translates to:
  /// **'Implicit'**
  String get uiImplicit;

  /// No description provided for @ui3dSurface.
  ///
  /// In en, this message translates to:
  /// **'3D surface'**
  String get ui3dSurface;

  /// No description provided for @uiContour.
  ///
  /// In en, this message translates to:
  /// **'Contour'**
  String get uiContour;

  /// No description provided for @uiDirectionField.
  ///
  /// In en, this message translates to:
  /// **'Direction field'**
  String get uiDirectionField;

  /// No description provided for @uiVectorField.
  ///
  /// In en, this message translates to:
  /// **'Vector field'**
  String get uiVectorField;

  /// No description provided for @uiQuickInput.
  ///
  /// In en, this message translates to:
  /// **'Quick input'**
  String get uiQuickInput;

  /// No description provided for @uiLivePreview.
  ///
  /// In en, this message translates to:
  /// **'Live preview'**
  String get uiLivePreview;

  /// No description provided for @uiFullScreenPlot.
  ///
  /// In en, this message translates to:
  /// **'Full-screen plot'**
  String get uiFullScreenPlot;

  /// No description provided for @uiSupercalculator.
  ///
  /// In en, this message translates to:
  /// **'SuperCalculator'**
  String get uiSupercalculator;

  /// No description provided for @uiWorkbenches.
  ///
  /// In en, this message translates to:
  /// **'Workbenches'**
  String get uiWorkbenches;

  /// No description provided for @uiFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get uiFind;

  /// No description provided for @uiCtrlIIQuickInputInPlotting.
  ///
  /// In en, this message translates to:
  /// **'Ctrl+I / ⌘I · Quick input in Plotting'**
  String get uiCtrlIIQuickInputInPlotting;

  /// No description provided for @ui2d3dPolar.
  ///
  /// In en, this message translates to:
  /// **'2D · 3D · Polar'**
  String get ui2d3dPolar;

  /// No description provided for @uiOpenLastExpression.
  ///
  /// In en, this message translates to:
  /// **'Open last expression'**
  String get uiOpenLastExpression;

  /// No description provided for @uiFunctionsPolarImplicit3d.
  ///
  /// In en, this message translates to:
  /// **'Functions, polar, implicit, 3D'**
  String get uiFunctionsPolarImplicit3d;

  /// No description provided for @uiDerivativesAndDefiniteIntegrals.
  ///
  /// In en, this message translates to:
  /// **'Derivatives and definite integrals'**
  String get uiDerivativesAndDefiniteIntegrals;

  /// No description provided for @uiPolynomialAndLinearSystems.
  ///
  /// In en, this message translates to:
  /// **'Polynomial and linear systems'**
  String get uiPolynomialAndLinearSystems;

  /// No description provided for @uiEulerHeunRk4Rkf45.
  ///
  /// In en, this message translates to:
  /// **'Euler, Heun, RK4, RKF45'**
  String get uiEulerHeunRk4Rkf45;

  /// No description provided for @uiFftConvolutionSpectra.
  ///
  /// In en, this message translates to:
  /// **'FFT, convolution, spectra'**
  String get uiFftConvolutionSpectra;

  /// No description provided for @uiRegressionAndInterpolation.
  ///
  /// In en, this message translates to:
  /// **'Regression and interpolation'**
  String get uiRegressionAndInterpolation;

  /// No description provided for @uiDescriptiveStatsAndHistograms.
  ///
  /// In en, this message translates to:
  /// **'Descriptive stats and histograms'**
  String get uiDescriptiveStatsAndHistograms;

  /// No description provided for @uiDeterminantsInverseEigenvalues.
  ///
  /// In en, this message translates to:
  /// **'Determinants, inverse, eigenvalues'**
  String get uiDeterminantsInverseEigenvalues;

  /// No description provided for @uiUnitsBasesFinance.
  ///
  /// In en, this message translates to:
  /// **'Units, bases, finance'**
  String get uiUnitsBasesFinance;

  /// No description provided for @uiComplexNumbersAndDistributions.
  ///
  /// In en, this message translates to:
  /// **'Complex numbers and distributions'**
  String get uiComplexNumbersAndDistributions;

  /// No description provided for @uiQuickCalculation.
  ///
  /// In en, this message translates to:
  /// **'Quick calculation'**
  String get uiQuickCalculation;

  /// No description provided for @uiTry0102.
  ///
  /// In en, this message translates to:
  /// **'Try 0.1 + 0.2'**
  String get uiTry0102;

  /// No description provided for @uiQuickInput1.
  ///
  /// In en, this message translates to:
  /// **'Quick input'**
  String get uiQuickInput1;

  /// No description provided for @uiPlotExpression.
  ///
  /// In en, this message translates to:
  /// **'Plot expression'**
  String get uiPlotExpression;

  /// No description provided for @uiExactDecimal.
  ///
  /// In en, this message translates to:
  /// **'Exact decimal'**
  String get uiExactDecimal;

  /// No description provided for @uiResult1.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get uiResult1;

  /// No description provided for @uiDerivativesIntegralsAndNumericalLimitsUseThe.
  ///
  /// In en, this message translates to:
  /// **'Derivatives, integrals and numerical limits use the shared computation port.'**
  String get uiDerivativesIntegralsAndNumericalLimitsUseThe;

  /// No description provided for @uiCalculusWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Calculus workspace'**
  String get uiCalculusWorkspace;

  /// No description provided for @uiGXForAreaBetweenCurves.
  ///
  /// In en, this message translates to:
  /// **'g(x) for area between curves'**
  String get uiGXForAreaBetweenCurves;

  /// No description provided for @uiPointX.
  ///
  /// In en, this message translates to:
  /// **'Point x'**
  String get uiPointX;

  /// No description provided for @uiIntervalA.
  ///
  /// In en, this message translates to:
  /// **'Interval a'**
  String get uiIntervalA;

  /// No description provided for @uiIntervalB.
  ///
  /// In en, this message translates to:
  /// **'Interval b'**
  String get uiIntervalB;

  /// No description provided for @uiTaylorOrder.
  ///
  /// In en, this message translates to:
  /// **'Taylor order'**
  String get uiTaylorOrder;

  /// No description provided for @uiDerivative.
  ///
  /// In en, this message translates to:
  /// **'Derivative'**
  String get uiDerivative;

  /// No description provided for @uiSecondDerivative.
  ///
  /// In en, this message translates to:
  /// **'Second derivative'**
  String get uiSecondDerivative;

  /// No description provided for @uiAdaptiveIntegral.
  ///
  /// In en, this message translates to:
  /// **'Adaptive integral'**
  String get uiAdaptiveIntegral;

  /// No description provided for @uiLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get uiLimit;

  /// No description provided for @uiMinimumX.
  ///
  /// In en, this message translates to:
  /// **'Minimum x'**
  String get uiMinimumX;

  /// No description provided for @uiMaximumX.
  ///
  /// In en, this message translates to:
  /// **'Maximum x'**
  String get uiMaximumX;

  /// No description provided for @uiAreaBetween.
  ///
  /// In en, this message translates to:
  /// **'Area between'**
  String get uiAreaBetween;

  /// No description provided for @uiTaylorSeries.
  ///
  /// In en, this message translates to:
  /// **'Taylor series'**
  String get uiTaylorSeries;

  /// No description provided for @uiArcLength.
  ///
  /// In en, this message translates to:
  /// **'Arc length'**
  String get uiArcLength;

  /// No description provided for @uiDiskVolume.
  ///
  /// In en, this message translates to:
  /// **'Disk volume'**
  String get uiDiskVolume;

  /// No description provided for @uiWasherVolume.
  ///
  /// In en, this message translates to:
  /// **'Washer volume'**
  String get uiWasherVolume;

  /// No description provided for @uiShellVolume.
  ///
  /// In en, this message translates to:
  /// **'Shell volume'**
  String get uiShellVolume;

  /// No description provided for @uiChooseAnOperation.
  ///
  /// In en, this message translates to:
  /// **'Choose an operation.'**
  String get uiChooseAnOperation;

  /// No description provided for @uiEnterValidNumericValuesUsePiWhen.
  ///
  /// In en, this message translates to:
  /// **'Enter valid numeric values. Use pi when needed.'**
  String get uiEnterValidNumericValuesUsePiWhen;

  /// No description provided for @uiTaylorOrderMustBeBetween0And.
  ///
  /// In en, this message translates to:
  /// **'Taylor order must be between 0 and 12.'**
  String get uiTaylorOrderMustBeBetween0And;

  /// No description provided for @uiTaylorSeriesFailed.
  ///
  /// In en, this message translates to:
  /// **'Taylor series failed.'**
  String get uiTaylorSeriesFailed;

  /// No description provided for @uiTheCalculusOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The calculus operation failed.'**
  String get uiTheCalculusOperationFailed;

  /// No description provided for @uiMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get uiMore;

  /// No description provided for @uiAllSections.
  ///
  /// In en, this message translates to:
  /// **'All sections'**
  String get uiAllSections;

  /// No description provided for @uiFindATool.
  ///
  /// In en, this message translates to:
  /// **'Find a tool'**
  String get uiFindATool;

  /// No description provided for @uiOverviewAndShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Overview and shortcuts'**
  String get uiOverviewAndShortcuts;

  /// No description provided for @uiFunctionsPolar3d.
  ///
  /// In en, this message translates to:
  /// **'Functions, polar, 3D'**
  String get uiFunctionsPolar3d;

  /// No description provided for @uiDerivativesAndIntegrals.
  ///
  /// In en, this message translates to:
  /// **'Derivatives and integrals'**
  String get uiDerivativesAndIntegrals;

  /// No description provided for @uiSolveAndFactor.
  ///
  /// In en, this message translates to:
  /// **'Solve and factor'**
  String get uiSolveAndFactor;

  /// No description provided for @uiNumericalOdeSolvers.
  ///
  /// In en, this message translates to:
  /// **'Numerical ODE solvers'**
  String get uiNumericalOdeSolvers;

  /// No description provided for @uiFftAndConvolution.
  ///
  /// In en, this message translates to:
  /// **'FFT and convolution'**
  String get uiFftAndConvolution;

  /// No description provided for @uiRegressionAndFitting.
  ///
  /// In en, this message translates to:
  /// **'Regression and fitting'**
  String get uiRegressionAndFitting;

  /// No description provided for @uiDistributionsAndTests.
  ///
  /// In en, this message translates to:
  /// **'Distributions and tests'**
  String get uiDistributionsAndTests;

  /// No description provided for @uiMatricesAndVectors.
  ///
  /// In en, this message translates to:
  /// **'Matrices and vectors'**
  String get uiMatricesAndVectors;

  /// No description provided for @uiConvertersAndFinance.
  ///
  /// In en, this message translates to:
  /// **'Converters and finance'**
  String get uiConvertersAndFinance;

  /// No description provided for @uiAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get uiAdvanced;

  /// No description provided for @uiComplexNumbersAndMore.
  ///
  /// In en, this message translates to:
  /// **'Complex numbers and more'**
  String get uiComplexNumbersAndMore;

  /// No description provided for @uiRecentResultsAndExport.
  ///
  /// In en, this message translates to:
  /// **'Recent results and export'**
  String get uiRecentResultsAndExport;

  /// No description provided for @uiThemePlotAndBehaviour.
  ///
  /// In en, this message translates to:
  /// **'Theme, plot and behaviour'**
  String get uiThemePlotAndBehaviour;

  /// No description provided for @uiCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get uiCopy;

  /// No description provided for @uiCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get uiCopiedToClipboard;

  /// No description provided for @infoBackend.
  ///
  /// In en, this message translates to:
  /// **'Calculator · {mode} · {angle}'**
  String infoBackend(Object angle, Object mode);

  /// No description provided for @historyLimitText.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} results are kept on this device.'**
  String historyLimitText(Object count);

  /// No description provided for @prefCountText.
  ///
  /// In en, this message translates to:
  /// **'{count} entries'**
  String prefCountText(Object count);

  /// No description provided for @prefMotionNote.
  ///
  /// In en, this message translates to:
  /// **'Motion ×{factor}'**
  String prefMotionNote(Object factor);

  /// No description provided for @fullChart.
  ///
  /// In en, this message translates to:
  /// **'Full screen: {title}'**
  String fullChart(Object title);

  /// No description provided for @histFit.
  ///
  /// In en, this message translates to:
  /// **'{model} fit: {value}'**
  String histFit(Object model, Object value);

  /// No description provided for @histInterpolate.
  ///
  /// In en, this message translates to:
  /// **'{method} interpolation at x={x}'**
  String histInterpolate(Object method, Object x);

  /// No description provided for @histDistribution.
  ///
  /// In en, this message translates to:
  /// **'{distribution} distribution at x={x}'**
  String histDistribution(Object distribution, Object x);

  /// No description provided for @histSparse.
  ///
  /// In en, this message translates to:
  /// **'{operation} sparse matrix'**
  String histSparse(Object operation);

  /// No description provided for @histExtremum.
  ///
  /// In en, this message translates to:
  /// **'{operation} at x={x}'**
  String histExtremum(Object operation, Object x);

  /// No description provided for @histTaylor.
  ///
  /// In en, this message translates to:
  /// **'Taylor({value}, x={x}, order={n})'**
  String histTaylor(Object n, Object value, Object x);

  /// No description provided for @histBase.
  ///
  /// In en, this message translates to:
  /// **'{source} (base {from} → base {to})'**
  String histBase(Object from, Object source, Object to);

  /// No description provided for @resultFraction.
  ///
  /// In en, this message translates to:
  /// **'= {decimal}  (fraction: {fraction})'**
  String resultFraction(Object decimal, Object fraction);

  /// No description provided for @resultLocation.
  ///
  /// In en, this message translates to:
  /// **'At character {position}: {message}'**
  String resultLocation(Object message, Object position);

  /// No description provided for @missingDecimal.
  ///
  /// In en, this message translates to:
  /// **'Expected a number or variable.'**
  String get missingDecimal;

  /// No description provided for @missingToken.
  ///
  /// In en, this message translates to:
  /// **'Missing “{token}”.'**
  String missingToken(Object token);

  /// No description provided for @unknownName.
  ///
  /// In en, this message translates to:
  /// **'Unknown function “{name}”.'**
  String unknownName(Object name);

  /// No description provided for @missingArg.
  ///
  /// In en, this message translates to:
  /// **'{name} expects {required} arguments; got {actual}.'**
  String missingArg(Object actual, Object name, Object required);

  /// No description provided for @domainBound.
  ///
  /// In en, this message translates to:
  /// **'{name} must be between 0 and 1.'**
  String domainBound(Object name);

  /// No description provided for @badCharacter.
  ///
  /// In en, this message translates to:
  /// **'Unrecognized input.'**
  String get badCharacter;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid number format.'**
  String get invalidNumber;

  /// No description provided for @invalidCall.
  ///
  /// In en, this message translates to:
  /// **'Check the function definition: {name}.'**
  String invalidCall(Object name);

  /// No description provided for @histCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom function: {name}'**
  String histCustom(Object name);

  /// No description provided for @fractionCounter.
  ///
  /// In en, this message translates to:
  /// **'{count}/{total} samples'**
  String fractionCounter(Object count, Object total);

  /// No description provided for @plotSampleLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} samples'**
  String plotSampleLabel(Object count);

  /// No description provided for @plotMesh.
  ///
  /// In en, this message translates to:
  /// **'{resolution} · {density} mesh'**
  String plotMesh(Object density, Object resolution);

  /// No description provided for @curveControl.
  ///
  /// In en, this message translates to:
  /// **'Drag to pan, pinch or scroll to zoom. {markers}The curve is re-sampled for the visible range when auto-resampling is on.'**
  String curveControl(Object markers);

  /// No description provided for @markerControl.
  ///
  /// In en, this message translates to:
  /// **'Tap to add a marker; long press to remove the nearest one. '**
  String get markerControl;

  /// No description provided for @hideDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide details'**
  String get hideDetails;

  /// No description provided for @showDetails.
  ///
  /// In en, this message translates to:
  /// **'Show details'**
  String get showDetails;

  /// No description provided for @odeCompare.
  ///
  /// In en, this message translates to:
  /// **'ODE comparison with {methods} methods and {points} samples.'**
  String odeCompare(Object methods, Object points);

  /// No description provided for @odeProfile.
  ///
  /// In en, this message translates to:
  /// **'ODE solution curve with {samples} samples.'**
  String odeProfile(Object samples);

  /// No description provided for @odeMethods.
  ///
  /// In en, this message translates to:
  /// **'Compared {count} numerical methods.'**
  String odeMethods(Object count);

  /// No description provided for @odeSamples.
  ///
  /// In en, this message translates to:
  /// **'{method}: {count} points'**
  String odeSamples(Object count, Object method);

  /// No description provided for @spectrumBins.
  ///
  /// In en, this message translates to:
  /// **'Amplitude spectrum with {count} frequency bins.'**
  String spectrumBins(Object count);

  /// No description provided for @convolutionLength.
  ///
  /// In en, this message translates to:
  /// **'Convolution length: {count}\nFirst values: {values}'**
  String convolutionLength(Object count, Object values);

  /// No description provided for @frequencyResult.
  ///
  /// In en, this message translates to:
  /// **'Dominant frequency: {frequency} Hz'**
  String frequencyResult(Object frequency);

  /// No description provided for @histogramCount.
  ///
  /// In en, this message translates to:
  /// **'Bin {label}, {count} values'**
  String histogramCount(Object count, Object label);

  /// No description provided for @calendarAdd.
  ///
  /// In en, this message translates to:
  /// **'Add days'**
  String get calendarAdd;

  /// No description provided for @numberRatio.
  ///
  /// In en, this message translates to:
  /// **'Numerator and denominator'**
  String get numberRatio;

  /// No description provided for @pocketTextShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Type numbers, select a range, or tap below.'**
  String get pocketTextShortcuts;

  /// No description provided for @pocketEditOriginal.
  ///
  /// In en, this message translates to:
  /// **'Edit the original expression'**
  String get pocketEditOriginal;

  /// No description provided for @pocketOpenHistory.
  ///
  /// In en, this message translates to:
  /// **'All history'**
  String get pocketOpenHistory;

  /// No description provided for @pocketFixLabel.
  ///
  /// In en, this message translates to:
  /// **'Select {span} to review this issue'**
  String pocketFixLabel(Object span);

  /// No description provided for @pocketTipHistory.
  ///
  /// In en, this message translates to:
  /// **'Tap a calculation to edit it, or use its result.'**
  String get pocketTipHistory;

  /// No description provided for @pocketDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date {index} (YYYY-MM-DD)'**
  String pocketDateLabel(Object index);

  /// No description provided for @pocketSecond.
  ///
  /// In en, this message translates to:
  /// **'Integer B for AND, OR or XOR'**
  String get pocketSecond;

  /// No description provided for @pocketLong.
  ///
  /// In en, this message translates to:
  /// **'Showing decimal digits rounded to fit. Copy or use a fraction for the exact value.'**
  String get pocketLong;

  /// No description provided for @pocketTruncated.
  ///
  /// In en, this message translates to:
  /// **'No exact fraction is available for this expression.'**
  String get pocketTruncated;

  /// No description provided for @pocketManual.
  ///
  /// In en, this message translates to:
  /// **'Use the numeric keypad'**
  String get pocketManual;

  /// No description provided for @pocketCopyIssue.
  ///
  /// In en, this message translates to:
  /// **'Cannot write to the clipboard.'**
  String get pocketCopyIssue;

  /// No description provided for @pocketMoreSteps.
  ///
  /// In en, this message translates to:
  /// **'Next function group'**
  String get pocketMoreSteps;

  /// No description provided for @tapeClear.
  ///
  /// In en, this message translates to:
  /// **'Clear local calculation history'**
  String get tapeClear;

  /// No description provided for @operatorHelper.
  ///
  /// In en, this message translates to:
  /// **'Operators in scientific mode use standard precedence.'**
  String get operatorHelper;

  /// No description provided for @keyPanel.
  ///
  /// In en, this message translates to:
  /// **'Numeric keypad and smart suggestions'**
  String get keyPanel;

  /// No description provided for @smartSeries.
  ///
  /// In en, this message translates to:
  /// **'{group}: {example}'**
  String smartSeries(Object example, Object group);

  /// No description provided for @assistSelect.
  ///
  /// In en, this message translates to:
  /// **'Choose a replacement'**
  String get assistSelect;

  /// No description provided for @assistFixRemainder.
  ///
  /// In en, this message translates to:
  /// **'Here % means divide by 100. Use mod(a,b) for a remainder.'**
  String get assistFixRemainder;

  /// No description provided for @assistFixFused.
  ///
  /// In en, this message translates to:
  /// **'The function name and argument appear joined. Insert parentheses?'**
  String get assistFixFused;

  /// No description provided for @assistFixUnclear.
  ///
  /// In en, this message translates to:
  /// **'No definite correction. Check this part of your expression.'**
  String get assistFixUnclear;

  /// No description provided for @assistPlotTrial.
  ///
  /// In en, this message translates to:
  /// **'Preview at x={x}: {value}'**
  String assistPlotTrial(Object value, Object x);

  /// No description provided for @menuInterrupt.
  ///
  /// In en, this message translates to:
  /// **'Discard these inputs?'**
  String get menuInterrupt;

  /// No description provided for @menuInterruptDetail.
  ///
  /// In en, this message translates to:
  /// **'The values edited on this page will be lost.'**
  String get menuInterruptDetail;

  /// No description provided for @menuDrop.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get menuDrop;

  /// No description provided for @menuKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get menuKeep;

  /// No description provided for @mathAdd.
  ///
  /// In en, this message translates to:
  /// **'add'**
  String get mathAdd;

  /// No description provided for @mathSubtract.
  ///
  /// In en, this message translates to:
  /// **'subtract'**
  String get mathSubtract;

  /// No description provided for @mathMultiply.
  ///
  /// In en, this message translates to:
  /// **'multiply'**
  String get mathMultiply;

  /// No description provided for @mathDivide.
  ///
  /// In en, this message translates to:
  /// **'divide'**
  String get mathDivide;

  /// No description provided for @mathPower.
  ///
  /// In en, this message translates to:
  /// **'power'**
  String get mathPower;

  /// No description provided for @mathSin.
  ///
  /// In en, this message translates to:
  /// **'sin'**
  String get mathSin;

  /// No description provided for @mathCos.
  ///
  /// In en, this message translates to:
  /// **'cos'**
  String get mathCos;

  /// No description provided for @mathTan.
  ///
  /// In en, this message translates to:
  /// **'tan'**
  String get mathTan;

  /// No description provided for @mathAsin.
  ///
  /// In en, this message translates to:
  /// **'asin'**
  String get mathAsin;

  /// No description provided for @mathAcos.
  ///
  /// In en, this message translates to:
  /// **'acos'**
  String get mathAcos;

  /// No description provided for @mathAtan.
  ///
  /// In en, this message translates to:
  /// **'atan'**
  String get mathAtan;

  /// No description provided for @mathAtan2.
  ///
  /// In en, this message translates to:
  /// **'atan2'**
  String get mathAtan2;

  /// No description provided for @mathAcot.
  ///
  /// In en, this message translates to:
  /// **'acot'**
  String get mathAcot;

  /// No description provided for @mathCot.
  ///
  /// In en, this message translates to:
  /// **'cot'**
  String get mathCot;

  /// No description provided for @mathSec.
  ///
  /// In en, this message translates to:
  /// **'sec'**
  String get mathSec;

  /// No description provided for @mathCsc.
  ///
  /// In en, this message translates to:
  /// **'csc'**
  String get mathCsc;

  /// No description provided for @mathSinh.
  ///
  /// In en, this message translates to:
  /// **'sinh'**
  String get mathSinh;

  /// No description provided for @mathCosh.
  ///
  /// In en, this message translates to:
  /// **'cosh'**
  String get mathCosh;

  /// No description provided for @mathTanh.
  ///
  /// In en, this message translates to:
  /// **'tanh'**
  String get mathTanh;

  /// No description provided for @mathAsinh.
  ///
  /// In en, this message translates to:
  /// **'asinh'**
  String get mathAsinh;

  /// No description provided for @mathAcosh.
  ///
  /// In en, this message translates to:
  /// **'acosh'**
  String get mathAcosh;

  /// No description provided for @mathAtanh.
  ///
  /// In en, this message translates to:
  /// **'atanh'**
  String get mathAtanh;

  /// No description provided for @mathExp.
  ///
  /// In en, this message translates to:
  /// **'exp'**
  String get mathExp;

  /// No description provided for @mathLog.
  ///
  /// In en, this message translates to:
  /// **'log'**
  String get mathLog;

  /// No description provided for @mathLn.
  ///
  /// In en, this message translates to:
  /// **'ln'**
  String get mathLn;

  /// No description provided for @mathLog2.
  ///
  /// In en, this message translates to:
  /// **'log2'**
  String get mathLog2;

  /// No description provided for @mathLog10.
  ///
  /// In en, this message translates to:
  /// **'log10'**
  String get mathLog10;

  /// No description provided for @mathLog1p.
  ///
  /// In en, this message translates to:
  /// **'log1p'**
  String get mathLog1p;

  /// No description provided for @mathExp2.
  ///
  /// In en, this message translates to:
  /// **'exp2'**
  String get mathExp2;

  /// No description provided for @mathExpm1.
  ///
  /// In en, this message translates to:
  /// **'expm1'**
  String get mathExpm1;

  /// No description provided for @mathSqrt.
  ///
  /// In en, this message translates to:
  /// **'sqrt'**
  String get mathSqrt;

  /// No description provided for @mathRoot.
  ///
  /// In en, this message translates to:
  /// **'root'**
  String get mathRoot;

  /// No description provided for @mathCbrt.
  ///
  /// In en, this message translates to:
  /// **'cbrt'**
  String get mathCbrt;

  /// No description provided for @mathAbs.
  ///
  /// In en, this message translates to:
  /// **'abs'**
  String get mathAbs;

  /// No description provided for @mathConjugate.
  ///
  /// In en, this message translates to:
  /// **'conjugate'**
  String get mathConjugate;

  /// No description provided for @mathFactor.
  ///
  /// In en, this message translates to:
  /// **'factor'**
  String get mathFactor;

  /// No description provided for @mathPrime.
  ///
  /// In en, this message translates to:
  /// **'prime'**
  String get mathPrime;

  /// No description provided for @mathNotPrime.
  ///
  /// In en, this message translates to:
  /// **'not prime'**
  String get mathNotPrime;

  /// No description provided for @mathGcd.
  ///
  /// In en, this message translates to:
  /// **'gcd'**
  String get mathGcd;

  /// No description provided for @mathLcm.
  ///
  /// In en, this message translates to:
  /// **'lcm'**
  String get mathLcm;

  /// No description provided for @mathFibonacci.
  ///
  /// In en, this message translates to:
  /// **'fibonacci'**
  String get mathFibonacci;

  /// No description provided for @mathModpow.
  ///
  /// In en, this message translates to:
  /// **'modPow'**
  String get mathModpow;

  /// No description provided for @mathTotient.
  ///
  /// In en, this message translates to:
  /// **'totient'**
  String get mathTotient;

  /// No description provided for @mathBitwiseAnd.
  ///
  /// In en, this message translates to:
  /// **'bitwise and'**
  String get mathBitwiseAnd;

  /// No description provided for @mathBitwiseOr.
  ///
  /// In en, this message translates to:
  /// **'bitwise or'**
  String get mathBitwiseOr;

  /// No description provided for @mathBitwiseXor.
  ///
  /// In en, this message translates to:
  /// **'bitwise xor'**
  String get mathBitwiseXor;

  /// No description provided for @mathBitwiseNot.
  ///
  /// In en, this message translates to:
  /// **'bitwise not'**
  String get mathBitwiseNot;

  /// No description provided for @mathBitwiseShl.
  ///
  /// In en, this message translates to:
  /// **'bitwise shl'**
  String get mathBitwiseShl;

  /// No description provided for @mathBitwiseShr.
  ///
  /// In en, this message translates to:
  /// **'bitwise shr'**
  String get mathBitwiseShr;

  /// No description provided for @mathNormal.
  ///
  /// In en, this message translates to:
  /// **'normal'**
  String get mathNormal;

  /// No description provided for @mathT.
  ///
  /// In en, this message translates to:
  /// **'t'**
  String get mathT;

  /// No description provided for @mathChi2.
  ///
  /// In en, this message translates to:
  /// **'chi2'**
  String get mathChi2;

  /// No description provided for @mathF.
  ///
  /// In en, this message translates to:
  /// **'f'**
  String get mathF;

  /// No description provided for @mathBinomial.
  ///
  /// In en, this message translates to:
  /// **'binomial'**
  String get mathBinomial;

  /// No description provided for @mathPoisson.
  ///
  /// In en, this message translates to:
  /// **'poisson'**
  String get mathPoisson;

  /// No description provided for @mathLoan.
  ///
  /// In en, this message translates to:
  /// **'loan'**
  String get mathLoan;

  /// No description provided for @mathCompound.
  ///
  /// In en, this message translates to:
  /// **'compound'**
  String get mathCompound;

  /// No description provided for @mathNpv.
  ///
  /// In en, this message translates to:
  /// **'npv'**
  String get mathNpv;

  /// No description provided for @mathIrr.
  ///
  /// In en, this message translates to:
  /// **'irr'**
  String get mathIrr;

  /// No description provided for @mathDepreciation.
  ///
  /// In en, this message translates to:
  /// **'depreciation'**
  String get mathDepreciation;

  /// No description provided for @mathBond.
  ///
  /// In en, this message translates to:
  /// **'bond'**
  String get mathBond;

  /// No description provided for @mathRetirement.
  ///
  /// In en, this message translates to:
  /// **'retirement'**
  String get mathRetirement;

  /// No description provided for @mathCombination.
  ///
  /// In en, this message translates to:
  /// **'combination'**
  String get mathCombination;

  /// No description provided for @mathPermutation.
  ///
  /// In en, this message translates to:
  /// **'permutation'**
  String get mathPermutation;

  /// No description provided for @mathComplement.
  ///
  /// In en, this message translates to:
  /// **'complement'**
  String get mathComplement;

  /// No description provided for @mathUnion.
  ///
  /// In en, this message translates to:
  /// **'union'**
  String get mathUnion;

  /// No description provided for @mathConditional.
  ///
  /// In en, this message translates to:
  /// **'conditional'**
  String get mathConditional;

  /// No description provided for @mathBayes.
  ///
  /// In en, this message translates to:
  /// **'bayes'**
  String get mathBayes;

  /// No description provided for @mathWeekday.
  ///
  /// In en, this message translates to:
  /// **'weekday'**
  String get mathWeekday;

  /// No description provided for @mathDifference.
  ///
  /// In en, this message translates to:
  /// **'difference'**
  String get mathDifference;

  /// No description provided for @mathSpmv.
  ///
  /// In en, this message translates to:
  /// **'spmv'**
  String get mathSpmv;

  /// No description provided for @mathConjugateGradient.
  ///
  /// In en, this message translates to:
  /// **'conjugate-gradient'**
  String get mathConjugateGradient;

  /// No description provided for @mathRk4.
  ///
  /// In en, this message translates to:
  /// **'RK4'**
  String get mathRk4;

  /// No description provided for @mathEuler.
  ///
  /// In en, this message translates to:
  /// **'Euler'**
  String get mathEuler;

  /// No description provided for @mathImprovedEuler.
  ///
  /// In en, this message translates to:
  /// **'Improved-Euler'**
  String get mathImprovedEuler;

  /// No description provided for @mathMidpoint.
  ///
  /// In en, this message translates to:
  /// **'Midpoint'**
  String get mathMidpoint;

  /// No description provided for @mathRkf45.
  ///
  /// In en, this message translates to:
  /// **'RKF45'**
  String get mathRkf45;

  /// No description provided for @mathLinear.
  ///
  /// In en, this message translates to:
  /// **'linear'**
  String get mathLinear;

  /// No description provided for @mathPolynomial.
  ///
  /// In en, this message translates to:
  /// **'polynomial'**
  String get mathPolynomial;

  /// No description provided for @mathExponential.
  ///
  /// In en, this message translates to:
  /// **'exponential'**
  String get mathExponential;

  /// No description provided for @mathLogarithmic.
  ///
  /// In en, this message translates to:
  /// **'logarithmic'**
  String get mathLogarithmic;

  /// No description provided for @mathNearest.
  ///
  /// In en, this message translates to:
  /// **'nearest'**
  String get mathNearest;

  /// No description provided for @mathLagrange.
  ///
  /// In en, this message translates to:
  /// **'lagrange'**
  String get mathLagrange;

  /// No description provided for @mathNewton.
  ///
  /// In en, this message translates to:
  /// **'newton'**
  String get mathNewton;

  /// No description provided for @mathCubicSpline.
  ///
  /// In en, this message translates to:
  /// **'cubic-spline'**
  String get mathCubicSpline;

  /// No description provided for @mathHermite.
  ///
  /// In en, this message translates to:
  /// **'hermite'**
  String get mathHermite;

  /// No description provided for @mathMatrix.
  ///
  /// In en, this message translates to:
  /// **'matrix'**
  String get mathMatrix;

  /// No description provided for @mathDeterminant.
  ///
  /// In en, this message translates to:
  /// **'determinant'**
  String get mathDeterminant;

  /// No description provided for @mathInverse.
  ///
  /// In en, this message translates to:
  /// **'inverse'**
  String get mathInverse;

  /// No description provided for @mathTranspose.
  ///
  /// In en, this message translates to:
  /// **'transpose'**
  String get mathTranspose;

  /// No description provided for @mathRref.
  ///
  /// In en, this message translates to:
  /// **'rref'**
  String get mathRref;

  /// No description provided for @mathRank.
  ///
  /// In en, this message translates to:
  /// **'rank'**
  String get mathRank;

  /// No description provided for @mathEigenvalues.
  ///
  /// In en, this message translates to:
  /// **'eigenvalues'**
  String get mathEigenvalues;

  /// No description provided for @mathFunction.
  ///
  /// In en, this message translates to:
  /// **'function'**
  String get mathFunction;

  /// No description provided for @mathMulti.
  ///
  /// In en, this message translates to:
  /// **'multi'**
  String get mathMulti;

  /// No description provided for @mathParametric.
  ///
  /// In en, this message translates to:
  /// **'parametric'**
  String get mathParametric;

  /// No description provided for @mathPolar.
  ///
  /// In en, this message translates to:
  /// **'polar'**
  String get mathPolar;

  /// No description provided for @mathImplicit.
  ///
  /// In en, this message translates to:
  /// **'implicit'**
  String get mathImplicit;

  /// No description provided for @mathSurface.
  ///
  /// In en, this message translates to:
  /// **'surface'**
  String get mathSurface;

  /// No description provided for @mathContour.
  ///
  /// In en, this message translates to:
  /// **'contour'**
  String get mathContour;

  /// No description provided for @mathDirection.
  ///
  /// In en, this message translates to:
  /// **'direction'**
  String get mathDirection;

  /// No description provided for @mathField.
  ///
  /// In en, this message translates to:
  /// **'field'**
  String get mathField;

  /// No description provided for @mathVector.
  ///
  /// In en, this message translates to:
  /// **'vector'**
  String get mathVector;

  /// No description provided for @mathFft.
  ///
  /// In en, this message translates to:
  /// **'fft'**
  String get mathFft;

  /// No description provided for @mathStatistics.
  ///
  /// In en, this message translates to:
  /// **'statistics'**
  String get mathStatistics;

  /// No description provided for @mathConvolution.
  ///
  /// In en, this message translates to:
  /// **'convolution'**
  String get mathConvolution;

  /// No description provided for @mathComplex.
  ///
  /// In en, this message translates to:
  /// **'complex'**
  String get mathComplex;

  /// No description provided for @mathCalendar.
  ///
  /// In en, this message translates to:
  /// **'calendar'**
  String get mathCalendar;

  /// No description provided for @mathFinance.
  ///
  /// In en, this message translates to:
  /// **'finance'**
  String get mathFinance;

  /// No description provided for @mathProbability.
  ///
  /// In en, this message translates to:
  /// **'probability'**
  String get mathProbability;

  /// No description provided for @mathTable.
  ///
  /// In en, this message translates to:
  /// **'table'**
  String get mathTable;

  /// No description provided for @mathDerivative.
  ///
  /// In en, this message translates to:
  /// **'DERIVATIVE'**
  String get mathDerivative;

  /// No description provided for @mathIntegral.
  ///
  /// In en, this message translates to:
  /// **'INTEGRAL'**
  String get mathIntegral;

  /// No description provided for @mathLimit.
  ///
  /// In en, this message translates to:
  /// **'LIMIT'**
  String get mathLimit;

  /// No description provided for @mathArea.
  ///
  /// In en, this message translates to:
  /// **'AREA'**
  String get mathArea;

  /// No description provided for @mathVolume.
  ///
  /// In en, this message translates to:
  /// **'VOLUME'**
  String get mathVolume;

  /// No description provided for @mathMinimum.
  ///
  /// In en, this message translates to:
  /// **'minimum'**
  String get mathMinimum;

  /// No description provided for @mathMaximum.
  ///
  /// In en, this message translates to:
  /// **'maximum'**
  String get mathMaximum;

  /// No description provided for @mathScanRoots.
  ///
  /// In en, this message translates to:
  /// **'scan roots'**
  String get mathScanRoots;

  /// No description provided for @mathTangentNormal.
  ///
  /// In en, this message translates to:
  /// **'tangent/normal'**
  String get mathTangentNormal;

  /// No description provided for @mathBin.
  ///
  /// In en, this message translates to:
  /// **'bin'**
  String get mathBin;

  /// No description provided for @mathOct.
  ///
  /// In en, this message translates to:
  /// **'oct'**
  String get mathOct;

  /// No description provided for @mathDec.
  ///
  /// In en, this message translates to:
  /// **'dec'**
  String get mathDec;

  /// No description provided for @mathHex.
  ///
  /// In en, this message translates to:
  /// **'hex'**
  String get mathHex;

  /// No description provided for @mathPdf.
  ///
  /// In en, this message translates to:
  /// **'pdf'**
  String get mathPdf;

  /// No description provided for @mathCdf.
  ///
  /// In en, this message translates to:
  /// **'cdf'**
  String get mathCdf;

  /// No description provided for @mathPpf.
  ///
  /// In en, this message translates to:
  /// **'ppf'**
  String get mathPpf;

  /// No description provided for @mathPpfInput.
  ///
  /// In en, this message translates to:
  /// **'ppf(input)'**
  String get mathPpfInput;

  /// No description provided for @mathMean.
  ///
  /// In en, this message translates to:
  /// **'mean'**
  String get mathMean;

  /// No description provided for @mathVariance.
  ///
  /// In en, this message translates to:
  /// **'variance'**
  String get mathVariance;

  /// No description provided for @mathMedian.
  ///
  /// In en, this message translates to:
  /// **'median'**
  String get mathMedian;

  /// No description provided for @mathSd.
  ///
  /// In en, this message translates to:
  /// **'sd'**
  String get mathSd;

  /// No description provided for @mathPoint.
  ///
  /// In en, this message translates to:
  /// **'point'**
  String get mathPoint;

  /// No description provided for @mathTangentSlope.
  ///
  /// In en, this message translates to:
  /// **'tangent slope'**
  String get mathTangentSlope;

  /// No description provided for @mathNormalSlope.
  ///
  /// In en, this message translates to:
  /// **'normal slope'**
  String get mathNormalSlope;

  /// No description provided for @mathVertical.
  ///
  /// In en, this message translates to:
  /// **'vertical'**
  String get mathVertical;

  /// No description provided for @mathFutureValue.
  ///
  /// In en, this message translates to:
  /// **'future value'**
  String get mathFutureValue;

  /// No description provided for @mathNpv1.
  ///
  /// In en, this message translates to:
  /// **'NPV'**
  String get mathNpv1;

  /// No description provided for @mathIrr1.
  ///
  /// In en, this message translates to:
  /// **'IRR'**
  String get mathIrr1;

  /// No description provided for @mathAnnualDepreciation.
  ///
  /// In en, this message translates to:
  /// **'annual depreciation'**
  String get mathAnnualDepreciation;

  /// No description provided for @mathBondPrice.
  ///
  /// In en, this message translates to:
  /// **'bond price'**
  String get mathBondPrice;

  /// No description provided for @mathPaymentMonth.
  ///
  /// In en, this message translates to:
  /// **'payment / month'**
  String get mathPaymentMonth;

  /// No description provided for @mathTotalPaid.
  ///
  /// In en, this message translates to:
  /// **'total paid'**
  String get mathTotalPaid;

  /// No description provided for @mathNotFound.
  ///
  /// In en, this message translates to:
  /// **'not found'**
  String get mathNotFound;

  /// No description provided for @mathNativeFfi.
  ///
  /// In en, this message translates to:
  /// **'Native FFI'**
  String get mathNativeFfi;

  /// No description provided for @mathDartFallback.
  ///
  /// In en, this message translates to:
  /// **'Dart fallback'**
  String get mathDartFallback;

  /// No description provided for @mathDartNative.
  ///
  /// In en, this message translates to:
  /// **'Dart native'**
  String get mathDartNative;

  /// No description provided for @mathDartWeb.
  ///
  /// In en, this message translates to:
  /// **'Dart Web'**
  String get mathDartWeb;

  /// No description provided for @mathDartEngine.
  ///
  /// In en, this message translates to:
  /// **'Dart engine'**
  String get mathDartEngine;

  /// No description provided for @mathHighPrecisionDecimal.
  ///
  /// In en, this message translates to:
  /// **'High-precision decimal'**
  String get mathHighPrecisionDecimal;

  /// No description provided for @mathHighPrecisionEngine.
  ///
  /// In en, this message translates to:
  /// **'High-precision engine'**
  String get mathHighPrecisionEngine;

  /// No description provided for @mathStd.
  ///
  /// In en, this message translates to:
  /// **'STD'**
  String get mathStd;

  /// No description provided for @mathSci.
  ///
  /// In en, this message translates to:
  /// **'SCI'**
  String get mathSci;

  /// No description provided for @mathDeg.
  ///
  /// In en, this message translates to:
  /// **'DEG'**
  String get mathDeg;

  /// No description provided for @mathRad.
  ///
  /// In en, this message translates to:
  /// **'RAD'**
  String get mathRad;

  /// No description provided for @mathNcr.
  ///
  /// In en, this message translates to:
  /// **'ncr'**
  String get mathNcr;

  /// No description provided for @mathNpr.
  ///
  /// In en, this message translates to:
  /// **'npr'**
  String get mathNpr;

  /// No description provided for @mathMod.
  ///
  /// In en, this message translates to:
  /// **'mod'**
  String get mathMod;

  /// No description provided for @mathHypot.
  ///
  /// In en, this message translates to:
  /// **'hypot'**
  String get mathHypot;

  /// No description provided for @mathSqrt2.
  ///
  /// In en, this message translates to:
  /// **'sqrt2'**
  String get mathSqrt2;

  /// No description provided for @mathPi.
  ///
  /// In en, this message translates to:
  /// **'pi'**
  String get mathPi;

  /// No description provided for @mathPhi.
  ///
  /// In en, this message translates to:
  /// **'phi'**
  String get mathPhi;

  /// No description provided for @mathTau.
  ///
  /// In en, this message translates to:
  /// **'tau'**
  String get mathTau;

  /// No description provided for @mathE.
  ///
  /// In en, this message translates to:
  /// **'e'**
  String get mathE;

  /// No description provided for @math10.
  ///
  /// In en, this message translates to:
  /// **'10ˣ'**
  String get math10;

  /// No description provided for @mathE1.
  ///
  /// In en, this message translates to:
  /// **'eˣ'**
  String get mathE1;

  /// No description provided for @mathPNotA.
  ///
  /// In en, this message translates to:
  /// **'P(not A)'**
  String get mathPNotA;

  /// No description provided for @mathPAOrB.
  ///
  /// In en, this message translates to:
  /// **'P(A or B)'**
  String get mathPAOrB;

  /// No description provided for @mathPAEvidence.
  ///
  /// In en, this message translates to:
  /// **'P(A | evidence)'**
  String get mathPAEvidence;

  /// No description provided for @mathPAB.
  ///
  /// In en, this message translates to:
  /// **'P(A | B)'**
  String get mathPAB;

  /// No description provided for @mathAnd.
  ///
  /// In en, this message translates to:
  /// **'AND'**
  String get mathAnd;

  /// No description provided for @mathOr.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get mathOr;

  /// No description provided for @mathXor.
  ///
  /// In en, this message translates to:
  /// **'XOR'**
  String get mathXor;

  /// No description provided for @mathNan.
  ///
  /// In en, this message translates to:
  /// **'NaN'**
  String get mathNan;

  /// No description provided for @mathInfinity.
  ///
  /// In en, this message translates to:
  /// **'Infinity'**
  String get mathInfinity;

  /// No description provided for @mathInfinity1.
  ///
  /// In en, this message translates to:
  /// **'-Infinity'**
  String get mathInfinity1;

  /// No description provided for @problemAdaptiveAreaComputationDidNotConverge.
  ///
  /// In en, this message translates to:
  /// **'Adaptive area computation did not converge'**
  String get problemAdaptiveAreaComputationDidNotConverge;

  /// No description provided for @problemAdaptiveIntegrationDidNotConverge.
  ///
  /// In en, this message translates to:
  /// **'Adaptive integration did not converge'**
  String get problemAdaptiveIntegrationDidNotConverge;

  /// No description provided for @problemAdaptiveVolumeComputationDidNotConverge.
  ///
  /// In en, this message translates to:
  /// **'Adaptive volume computation did not converge'**
  String get problemAdaptiveVolumeComputationDidNotConverge;

  /// No description provided for @problemBaseMustBeBetween2And36.
  ///
  /// In en, this message translates to:
  /// **'Base must be between 2 and 36'**
  String get problemBaseMustBeBetween2And36;

  /// No description provided for @problemBisectionDidNotConvergeToARoot.
  ///
  /// In en, this message translates to:
  /// **'Bisection did not converge to a root'**
  String get problemBisectionDidNotConvergeToARoot;

  /// No description provided for @problemCgBreakdownPTAP0.
  ///
  /// In en, this message translates to:
  /// **'CG breakdown: p^T A p ≈ 0'**
  String get problemCgBreakdownPTAP0;

  /// No description provided for @problemCgDidNotConvergeWithinMaxIter.
  ///
  /// In en, this message translates to:
  /// **'CG did not converge within max_iter iterations'**
  String get problemCgDidNotConvergeWithinMaxIter;

  /// No description provided for @problemComplexDivisionByZero.
  ///
  /// In en, this message translates to:
  /// **'Complex division by zero'**
  String get problemComplexDivisionByZero;

  /// No description provided for @problemConvolutionWorkloadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Convolution workload too large'**
  String get problemConvolutionWorkloadTooLarge;

  /// No description provided for @problemCouldNotInvertThisLaplaceTransform.
  ///
  /// In en, this message translates to:
  /// **'Could not invert this Laplace transform'**
  String get problemCouldNotInvertThisLaplaceTransform;

  /// No description provided for @problemCustomFunctionRecursionOrEvaluationLimitExceeded.
  ///
  /// In en, this message translates to:
  /// **'Custom function recursion or evaluation limit exceeded'**
  String get problemCustomFunctionRecursionOrEvaluationLimitExceeded;

  /// No description provided for @problemDerivativeOrderMustBeNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Derivative order must be non-negative'**
  String get problemDerivativeOrderMustBeNonNegative;

  /// No description provided for @problemDerivativeOrderTooLargeMax1000.
  ///
  /// In en, this message translates to:
  /// **'Derivative order too large (max 1000)'**
  String get problemDerivativeOrderTooLargeMax1000;

  /// No description provided for @problemDerivativeOrderTooLargeForNumericalStability.
  ///
  /// In en, this message translates to:
  /// **'Derivative order too large for numerical stability (max 400)'**
  String get problemDerivativeOrderTooLargeForNumericalStability;

  /// No description provided for @problemDivisionByZero.
  ///
  /// In en, this message translates to:
  /// **'Division by zero'**
  String get problemDivisionByZero;

  /// No description provided for @problemDivisionByZero0Negative.
  ///
  /// In en, this message translates to:
  /// **'Division by zero (0^negative)'**
  String get problemDivisionByZero0Negative;

  /// No description provided for @problemEquationSolverDidNotConverge.
  ///
  /// In en, this message translates to:
  /// **'Equation solver did not converge'**
  String get problemEquationSolverDidNotConverge;

  /// No description provided for @problemErrorEvaluatingFXY.
  ///
  /// In en, this message translates to:
  /// **'Error evaluating f(x,y)'**
  String get problemErrorEvaluatingFXY;

  /// No description provided for @problemErrorEvaluatingGXY.
  ///
  /// In en, this message translates to:
  /// **'Error evaluating g(x,y)'**
  String get problemErrorEvaluatingGXY;

  /// No description provided for @problemExpectedAtLeastOneDigit.
  ///
  /// In en, this message translates to:
  /// **'Expected at least one digit'**
  String get problemExpectedAtLeastOneDigit;

  /// No description provided for @problemExpressionHasTooManyTokens.
  ///
  /// In en, this message translates to:
  /// **'Expression has too many tokens'**
  String get problemExpressionHasTooManyTokens;

  /// No description provided for @problemExpressionTooLong.
  ///
  /// In en, this message translates to:
  /// **'Expression too long'**
  String get problemExpressionTooLong;

  /// No description provided for @problemExpressionTooLongMax799.
  ///
  /// In en, this message translates to:
  /// **'Expression too long (max 799)'**
  String get problemExpressionTooLongMax799;

  /// No description provided for @problemExtremumInputsMustBeFiniteAndTolerance.
  ///
  /// In en, this message translates to:
  /// **'Extremum inputs must be finite and tolerance must be > 0'**
  String get problemExtremumInputsMustBeFiniteAndTolerance;

  /// No description provided for @problemFactorialOverflowMax170.
  ///
  /// In en, this message translates to:
  /// **'Factorial overflow (max 170!)'**
  String get problemFactorialOverflowMax170;

  /// No description provided for @problemFactorialRequiresNonNegativeInteger.
  ///
  /// In en, this message translates to:
  /// **'Factorial requires non-negative integer'**
  String get problemFactorialRequiresNonNegativeInteger;

  /// No description provided for @problemFunctionBodyTooLongMax511.
  ///
  /// In en, this message translates to:
  /// **'Function body too long (max 511)'**
  String get problemFunctionBodyTooLongMax511;

  /// No description provided for @problemFunctionNameMustBeAlphanumericOrUnderscore.
  ///
  /// In en, this message translates to:
  /// **'Function name must be alphanumeric or underscore'**
  String get problemFunctionNameMustBeAlphanumericOrUnderscore;

  /// No description provided for @problemFunctionNameMustStartWithALetter.
  ///
  /// In en, this message translates to:
  /// **'Function name must start with a letter or underscore'**
  String get problemFunctionNameMustStartWithALetter;

  /// No description provided for @problemFunctionNameTooLongMax31.
  ///
  /// In en, this message translates to:
  /// **'Function name too long (max 31)'**
  String get problemFunctionNameTooLongMax31;

  /// No description provided for @problemFunctionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Function not found'**
  String get problemFunctionNotFound;

  /// No description provided for @problemFunctionRequiresParenthesesAndOneArgument.
  ///
  /// In en, this message translates to:
  /// **'Function requires parentheses and one argument'**
  String get problemFunctionRequiresParenthesesAndOneArgument;

  /// No description provided for @problemFunctionReturnedNanDuringExtremumSearch.
  ///
  /// In en, this message translates to:
  /// **'Function returned NaN during extremum search'**
  String get problemFunctionReturnedNanDuringExtremumSearch;

  /// No description provided for @problemFunctionReturnedANonFiniteValueDuring.
  ///
  /// In en, this message translates to:
  /// **'Function returned a non-finite value during integration'**
  String get problemFunctionReturnedANonFiniteValueDuring;

  /// No description provided for @problemFunctionsInTheNativeEngineTakeOne.
  ///
  /// In en, this message translates to:
  /// **'Functions in the native engine take one argument'**
  String get problemFunctionsInTheNativeEngineTakeOne;

  /// No description provided for @problemIdentifierIsTooLong.
  ///
  /// In en, this message translates to:
  /// **'Identifier is too long'**
  String get problemIdentifierIsTooLong;

  /// No description provided for @problemIncompleteComplexNumber.
  ///
  /// In en, this message translates to:
  /// **'Incomplete complex number'**
  String get problemIncompleteComplexNumber;

  /// No description provided for @problemIntegerOverflowInBaseConversion.
  ///
  /// In en, this message translates to:
  /// **'Integer overflow in base conversion'**
  String get problemIntegerOverflowInBaseConversion;

  /// No description provided for @problemIntegrationBoundsMustBeFinite.
  ///
  /// In en, this message translates to:
  /// **'Integration bounds must be finite'**
  String get problemIntegrationBoundsMustBeFinite;

  /// No description provided for @problemInternalCompiledExpressionBufferIsMissing.
  ///
  /// In en, this message translates to:
  /// **'Internal compiled-expression buffer is missing'**
  String get problemInternalCompiledExpressionBufferIsMissing;

  /// No description provided for @problemInvalidCgTolerance.
  ///
  /// In en, this message translates to:
  /// **'Invalid CG tolerance'**
  String get problemInvalidCgTolerance;

  /// No description provided for @problemInvalidBaseConversionArguments.
  ///
  /// In en, this message translates to:
  /// **'Invalid base conversion arguments'**
  String get problemInvalidBaseConversionArguments;

  /// No description provided for @problemInvalidBisectionInputs.
  ///
  /// In en, this message translates to:
  /// **'Invalid bisection inputs'**
  String get problemInvalidBisectionInputs;

  /// No description provided for @problemInvalidComplexNumberFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid complex number format'**
  String get problemInvalidComplexNumberFormat;

  /// No description provided for @problemInvalidDerivativePointOrStepSize.
  ///
  /// In en, this message translates to:
  /// **'Invalid derivative point or step size'**
  String get problemInvalidDerivativePointOrStepSize;

  /// No description provided for @problemInvalidDigitForTheGivenBase.
  ///
  /// In en, this message translates to:
  /// **'Invalid digit for the given base'**
  String get problemInvalidDigitForTheGivenBase;

  /// No description provided for @problemInvalidExpression.
  ///
  /// In en, this message translates to:
  /// **'Invalid expression'**
  String get problemInvalidExpression;

  /// No description provided for @problemInvalidExpressionCacheArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid expression cache argument'**
  String get problemInvalidExpressionCacheArgument;

  /// No description provided for @problemInvalidExpressionCompilerArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid expression compiler argument'**
  String get problemInvalidExpressionCompilerArgument;

  /// No description provided for @problemInvalidExpressionExpectedOperandOrOperator.
  ///
  /// In en, this message translates to:
  /// **'Invalid expression: expected operand or operator'**
  String get problemInvalidExpressionExpectedOperandOrOperator;

  /// No description provided for @problemInvalidIntervalAMustBeB.
  ///
  /// In en, this message translates to:
  /// **'Invalid interval: a must be < b'**
  String get problemInvalidIntervalAMustBeB;

  /// No description provided for @problemInvalidIntervalAMustBeB1.
  ///
  /// In en, this message translates to:
  /// **'Invalid interval: a must be <= b'**
  String get problemInvalidIntervalAMustBeB1;

  /// No description provided for @problemInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get problemInvalidNumber;

  /// No description provided for @problemInvalidSolverInputs.
  ///
  /// In en, this message translates to:
  /// **'Invalid solver inputs'**
  String get problemInvalidSolverInputs;

  /// No description provided for @problemJacobianEvaluationFailed.
  ///
  /// In en, this message translates to:
  /// **'Jacobian evaluation failed'**
  String get problemJacobianEvaluationFailed;

  /// No description provided for @problemJacobianEvaluationReturnedNan.
  ///
  /// In en, this message translates to:
  /// **'Jacobian evaluation returned NaN'**
  String get problemJacobianEvaluationReturnedNan;

  /// No description provided for @problemJacobianIsSingularDet0TryA.
  ///
  /// In en, this message translates to:
  /// **'Jacobian is singular (det=0). Try a different initial guess.'**
  String get problemJacobianIsSingularDet0TryA;

  /// No description provided for @problemLeftAndRightLimitsDifferLimitDoes.
  ///
  /// In en, this message translates to:
  /// **'Left and right limits differ (limit does not exist)'**
  String get problemLeftAndRightLimitsDifferLimitDoes;

  /// No description provided for @problemLimitPointAndToleranceMustBeFinite.
  ///
  /// In en, this message translates to:
  /// **'Limit point and tolerance must be finite, with tolerance > 0'**
  String get problemLimitPointAndToleranceMustBeFinite;

  /// No description provided for @problemLimitPointMustBeFinite.
  ///
  /// In en, this message translates to:
  /// **'Limit point must be finite'**
  String get problemLimitPointMustBeFinite;

  /// No description provided for @problemMemoryAllocationFailed.
  ///
  /// In en, this message translates to:
  /// **'Memory allocation failed'**
  String get problemMemoryAllocationFailed;

  /// No description provided for @problemMismatchedParentheses.
  ///
  /// In en, this message translates to:
  /// **'Mismatched parentheses'**
  String get problemMismatchedParentheses;

  /// No description provided for @problemMissingIInComplexNumber.
  ///
  /// In en, this message translates to:
  /// **'Missing \'i\' in complex number'**
  String get problemMissingIInComplexNumber;

  /// No description provided for @problemMissingOperatorBetweenNumbers.
  ///
  /// In en, this message translates to:
  /// **'Missing operator between numbers'**
  String get problemMissingOperatorBetweenNumbers;

  /// No description provided for @problemModuloByZero.
  ///
  /// In en, this message translates to:
  /// **'Modulo by zero'**
  String get problemModuloByZero;

  /// No description provided for @problemNullArgumentInCustomFuncDefine.
  ///
  /// In en, this message translates to:
  /// **'NULL argument in custom_func_define'**
  String get problemNullArgumentInCustomFuncDefine;

  /// No description provided for @problemNullExpression.
  ///
  /// In en, this message translates to:
  /// **'NULL expression'**
  String get problemNullExpression;

  /// No description provided for @problemNullParameterInSolveSystem2d.
  ///
  /// In en, this message translates to:
  /// **'NULL parameter in solve_system_2d'**
  String get problemNullParameterInSolveSystem2d;

  /// No description provided for @problemNullPointerArgument.
  ///
  /// In en, this message translates to:
  /// **'NULL pointer argument'**
  String get problemNullPointerArgument;

  /// No description provided for @problemNegativeBaseWithNonIntegerExponent.
  ///
  /// In en, this message translates to:
  /// **'Negative base with non-integer exponent'**
  String get problemNegativeBaseWithNonIntegerExponent;

  /// No description provided for @problemNonFiniteCalculationResult.
  ///
  /// In en, this message translates to:
  /// **'Non-finite calculation result'**
  String get problemNonFiniteCalculationResult;

  /// No description provided for @problemNonFiniteVectorElement.
  ///
  /// In en, this message translates to:
  /// **'Non-finite vector element'**
  String get problemNonFiniteVectorElement;

  /// No description provided for @problemOdeInitialConditionsAndEndpointMustBe.
  ///
  /// In en, this message translates to:
  /// **'ODE initial conditions and endpoint must be finite'**
  String get problemOdeInitialConditionsAndEndpointMustBe;

  /// No description provided for @problemOrderMustBeNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Order must be non-negative'**
  String get problemOrderMustBeNonNegative;

  /// No description provided for @problemOrderTooLargeMax1000.
  ///
  /// In en, this message translates to:
  /// **'Order too large (max 1000)'**
  String get problemOrderTooLargeMax1000;

  /// No description provided for @problemOutOfMemory.
  ///
  /// In en, this message translates to:
  /// **'Out of memory'**
  String get problemOutOfMemory;

  /// No description provided for @problemOutputBufferTooSmall.
  ///
  /// In en, this message translates to:
  /// **'Output buffer too small'**
  String get problemOutputBufferTooSmall;

  /// No description provided for @problemOutputBufferTooSmallForNegativeSign.
  ///
  /// In en, this message translates to:
  /// **'Output buffer too small for negative sign'**
  String get problemOutputBufferTooSmallForNegativeSign;

  /// No description provided for @problemRk4SolutionOverflow.
  ///
  /// In en, this message translates to:
  /// **'RK4 solution overflow'**
  String get problemRk4SolutionOverflow;

  /// No description provided for @problemSequenceLengthMustBe1.
  ///
  /// In en, this message translates to:
  /// **'Sequence length must be >= 1'**
  String get problemSequenceLengthMustBe1;

  /// No description provided for @problemSequenceLengthTooLargeMax1000000.
  ///
  /// In en, this message translates to:
  /// **'Sequence length too large (max 1000000)'**
  String get problemSequenceLengthTooLargeMax1000000;

  /// No description provided for @problemSimpsonSRuleRequiresEvenN2.
  ///
  /// In en, this message translates to:
  /// **'Simpson\'s rule requires even n >= 2'**
  String get problemSimpsonSRuleRequiresEvenN2;

  /// No description provided for @problemSomeEvaluationsFailedInComplexArrayEvaluate.
  ///
  /// In en, this message translates to:
  /// **'Some evaluations failed in complex_array_evaluate'**
  String get problemSomeEvaluationsFailedInComplexArrayEvaluate;

  /// No description provided for @problemSparseMatrixDuplicateSumOverflow.
  ///
  /// In en, this message translates to:
  /// **'Sparse matrix duplicate sum overflow'**
  String get problemSparseMatrixDuplicateSumOverflow;

  /// No description provided for @problemSparseMatrixProductOverflow.
  ///
  /// In en, this message translates to:
  /// **'Sparse matrix product overflow'**
  String get problemSparseMatrixProductOverflow;

  /// No description provided for @problemStackOverflowExpressionTooComplex.
  ///
  /// In en, this message translates to:
  /// **'Stack overflow (expression too complex)'**
  String get problemStackOverflowExpressionTooComplex;

  /// No description provided for @problemStepSizeTooSmallDenominatorUnderflow.
  ///
  /// In en, this message translates to:
  /// **'Step size too small, denominator underflow'**
  String get problemStepSizeTooSmallDenominatorUnderflow;

  /// No description provided for @problemTooManyCustomFunctionsMax64.
  ///
  /// In en, this message translates to:
  /// **'Too many custom functions (max 64)'**
  String get problemTooManyCustomFunctionsMax64;

  /// No description provided for @problemUnexpectedCharacter.
  ///
  /// In en, this message translates to:
  /// **'Unexpected character'**
  String get problemUnexpectedCharacter;

  /// No description provided for @problemUnexpectedTrailingCharacters.
  ///
  /// In en, this message translates to:
  /// **'Unexpected trailing characters'**
  String get problemUnexpectedTrailingCharacters;

  /// No description provided for @problemUnknownFunctionOrIdentifier.
  ///
  /// In en, this message translates to:
  /// **'Unknown function or identifier'**
  String get problemUnknownFunctionOrIdentifier;

  /// No description provided for @problemUnknownOperator.
  ///
  /// In en, this message translates to:
  /// **'Unknown operator'**
  String get problemUnknownOperator;

  /// No description provided for @problemVariablesMustBeFinite.
  ///
  /// In en, this message translates to:
  /// **'Variables must be finite'**
  String get problemVariablesMustBeFinite;

  /// No description provided for @problemAcosDomainErrorArgumentMustBeIn.
  ///
  /// In en, this message translates to:
  /// **'acos() domain error: argument must be in [-1, 1]'**
  String get problemAcosDomainErrorArgumentMustBeIn;

  /// No description provided for @problemAsinDomainErrorArgumentMustBeIn.
  ///
  /// In en, this message translates to:
  /// **'asin() domain error: argument must be in [-1, 1]'**
  String get problemAsinDomainErrorArgumentMustBeIn;

  /// No description provided for @problemContourGridEvalInvalidParameters.
  ///
  /// In en, this message translates to:
  /// **'contour_grid_eval: invalid parameters'**
  String get problemContourGridEvalInvalidParameters;

  /// No description provided for @problemContourGridEvalInvalidRange.
  ///
  /// In en, this message translates to:
  /// **'contour_grid_eval: invalid range'**
  String get problemContourGridEvalInvalidRange;

  /// No description provided for @problemFAAndFBMustHave.
  ///
  /// In en, this message translates to:
  /// **'f(a) and f(b) must have opposite signs'**
  String get problemFAAndFBMustHave;

  /// No description provided for @problemFXYReturnedNanAtEuler.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at Euler'**
  String get problemFXYReturnedNanAtEuler;

  /// No description provided for @problemFXYReturnedNanAtImproved.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at Improved Euler k1'**
  String get problemFXYReturnedNanAtImproved;

  /// No description provided for @problemFXYReturnedNanAtImproved1.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at Improved Euler k2'**
  String get problemFXYReturnedNanAtImproved1;

  /// No description provided for @problemFXYReturnedNanAtMidpoint.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at Midpoint k1'**
  String get problemFXYReturnedNanAtMidpoint;

  /// No description provided for @problemFXYReturnedNanAtMidpoint1.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at Midpoint k2'**
  String get problemFXYReturnedNanAtMidpoint1;

  /// No description provided for @problemFXYReturnedNanAtRk4.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at RK4 k1'**
  String get problemFXYReturnedNanAtRk4;

  /// No description provided for @problemFXYReturnedNanAtRk41.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at RK4 k2'**
  String get problemFXYReturnedNanAtRk41;

  /// No description provided for @problemFXYReturnedNanAtRk42.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at RK4 k3'**
  String get problemFXYReturnedNanAtRk42;

  /// No description provided for @problemFXYReturnedNanAtRk43.
  ///
  /// In en, this message translates to:
  /// **'f(x,y) returned NaN at RK4 k4'**
  String get problemFXYReturnedNanAtRk43;

  /// No description provided for @problemInterpAkimaDuplicateOrTooCloseX.
  ///
  /// In en, this message translates to:
  /// **'interp_akima: duplicate or too close x values'**
  String get problemInterpAkimaDuplicateOrTooCloseX;

  /// No description provided for @problemInterpAkimaNeedAtLeast2Data.
  ///
  /// In en, this message translates to:
  /// **'interp_akima: need at least 2 data points'**
  String get problemInterpAkimaNeedAtLeast2Data;

  /// No description provided for @problemInterpAkimaOutOfMemory.
  ///
  /// In en, this message translates to:
  /// **'interp_akima: out of memory'**
  String get problemInterpAkimaOutOfMemory;

  /// No description provided for @problemInterpNaturalSplineDuplicateOrTooClose.
  ///
  /// In en, this message translates to:
  /// **'interp_natural_spline: duplicate or too close x values'**
  String get problemInterpNaturalSplineDuplicateOrTooClose;

  /// No description provided for @problemInterpNaturalSplineNeedAtLeast2.
  ///
  /// In en, this message translates to:
  /// **'interp_natural_spline: need at least 2 data points'**
  String get problemInterpNaturalSplineNeedAtLeast2;

  /// No description provided for @problemInterpNaturalSplineOutOfMemory.
  ///
  /// In en, this message translates to:
  /// **'interp_natural_spline: out of memory'**
  String get problemInterpNaturalSplineOutOfMemory;

  /// No description provided for @problemInterpNaturalSplineSingularTridiagonalSystem.
  ///
  /// In en, this message translates to:
  /// **'interp_natural_spline: singular tridiagonal system'**
  String get problemInterpNaturalSplineSingularTridiagonalSystem;

  /// No description provided for @problemLnDomainErrorArgumentMustBe0.
  ///
  /// In en, this message translates to:
  /// **'ln() domain error: argument must be > 0'**
  String get problemLnDomainErrorArgumentMustBe0;

  /// No description provided for @problemLnDomainErrorZMustBe0.
  ///
  /// In en, this message translates to:
  /// **'ln() domain error: |z| must be > 0'**
  String get problemLnDomainErrorZMustBe0;

  /// No description provided for @problemLogDomainErrorArgumentMustBe0.
  ///
  /// In en, this message translates to:
  /// **'log() domain error: argument must be > 0'**
  String get problemLogDomainErrorArgumentMustBe0;

  /// No description provided for @problemNMustBeEvenAnd2.
  ///
  /// In en, this message translates to:
  /// **'n must be even and >= 2'**
  String get problemNMustBeEvenAnd2;

  /// No description provided for @problemNTooLargeMax1000000.
  ///
  /// In en, this message translates to:
  /// **'n too large (max 1000000)'**
  String get problemNTooLargeMax1000000;

  /// No description provided for @problemNStepsMustBe1.
  ///
  /// In en, this message translates to:
  /// **'n_steps must be >= 1'**
  String get problemNStepsMustBe1;

  /// No description provided for @problemNStepsTooLargeMax10000000.
  ///
  /// In en, this message translates to:
  /// **'n_steps too large (max 10000000)'**
  String get problemNStepsTooLargeMax10000000;

  /// No description provided for @problemSMustBe0ForLaplaceTransform.
  ///
  /// In en, this message translates to:
  /// **'s must be > 0 for Laplace transform of stable signals'**
  String get problemSMustBe0ForLaplaceTransform;

  /// No description provided for @problemSolveSystem2dDidNotConvergeWithin.
  ///
  /// In en, this message translates to:
  /// **'solve_system_2d did not converge within max_iter iterations'**
  String get problemSolveSystem2dDidNotConvergeWithin;

  /// No description provided for @problemSparseFromTripletsInvalidDimensionsOrEntry.
  ///
  /// In en, this message translates to:
  /// **'sparse_from_triplets: invalid dimensions or entry count'**
  String get problemSparseFromTripletsInvalidDimensionsOrEntry;

  /// No description provided for @problemSparseFromTripletsInvalidIndexOrValue.
  ///
  /// In en, this message translates to:
  /// **'sparse_from_triplets: invalid index or value'**
  String get problemSparseFromTripletsInvalidIndexOrValue;

  /// No description provided for @problemSparseSolveCgDimensionMismatch.
  ///
  /// In en, this message translates to:
  /// **'sparse_solve_cg: dimension mismatch'**
  String get problemSparseSolveCgDimensionMismatch;

  /// No description provided for @problemSparseSpmvDimensionMismatch.
  ///
  /// In en, this message translates to:
  /// **'sparse_spmv: dimension mismatch'**
  String get problemSparseSpmvDimensionMismatch;

  /// No description provided for @problemSqrtDomainErrorArgumentMustBe0.
  ///
  /// In en, this message translates to:
  /// **'sqrt() domain error: argument must be >= 0'**
  String get problemSqrtDomainErrorArgumentMustBe0;

  /// No description provided for @problemTMustBe0ForInverseLaplace.
  ///
  /// In en, this message translates to:
  /// **'t must be > 0 for inverse Laplace transform'**
  String get problemTMustBe0ForInverseLaplace;

  /// No description provided for @problemTanUndefinedAtAnOddMultipleOf.
  ///
  /// In en, this message translates to:
  /// **'tan() undefined at an odd multiple of pi/2'**
  String get problemTanUndefinedAtAnOddMultipleOf;

  /// No description provided for @problemTolMustBeFiniteAnd0.
  ///
  /// In en, this message translates to:
  /// **'tol must be finite and > 0'**
  String get problemTolMustBeFiniteAnd0;

  /// No description provided for @problemVectorFieldGridEvalInvalidParameters.
  ///
  /// In en, this message translates to:
  /// **'vector_field_grid_eval: invalid parameters'**
  String get problemVectorFieldGridEvalInvalidParameters;

  /// No description provided for @problemVectorFieldGridEvalInvalidRange.
  ///
  /// In en, this message translates to:
  /// **'vector_field_grid_eval: invalid range'**
  String get problemVectorFieldGridEvalInvalidRange;

  /// No description provided for @problemAddAtLeastOneDefinitionSuchAs.
  ///
  /// In en, this message translates to:
  /// **'Add at least one definition such as f=x^2+1.'**
  String get problemAddAtLeastOneDefinitionSuchAs;

  /// No description provided for @problemBackendIsClosed.
  ///
  /// In en, this message translates to:
  /// **'Backend is closed.'**
  String get problemBackendIsClosed;

  /// No description provided for @problemCustomFunctionReturnedANonFiniteValue.
  ///
  /// In en, this message translates to:
  /// **'Custom function returned a non-finite value.'**
  String get problemCustomFunctionReturnedANonFiniteValue;

  /// No description provided for @problemDerivativeCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'Derivative could not be evaluated.'**
  String get problemDerivativeCouldNotBeEvaluated;

  /// No description provided for @problemDiscountRateAndCashFlowsMustBe.
  ///
  /// In en, this message translates to:
  /// **'Discount rate and cash flows must be finite and valid.'**
  String get problemDiscountRateAndCashFlowsMustBe;

  /// No description provided for @problemEnterAValidRangeAndAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid range and at least two rows.'**
  String get problemEnterAValidRangeAndAtLeast;

  /// No description provided for @problemEnterFourFiniteComplexComponents.
  ///
  /// In en, this message translates to:
  /// **'Enter four finite complex components.'**
  String get problemEnterFourFiniteComplexComponents;

  /// No description provided for @problemEnterIntegerInputs.
  ///
  /// In en, this message translates to:
  /// **'Enter integer inputs.'**
  String get problemEnterIntegerInputs;

  /// No description provided for @problemEnterValidFinanceInputs.
  ///
  /// In en, this message translates to:
  /// **'Enter valid finance inputs.'**
  String get problemEnterValidFinanceInputs;

  /// No description provided for @problemEnterValidProbabilityInputs.
  ///
  /// In en, this message translates to:
  /// **'Enter valid probability inputs.'**
  String get problemEnterValidProbabilityInputs;

  /// No description provided for @problemEnterValidSparseDimensionsAndVectors.
  ///
  /// In en, this message translates to:
  /// **'Enter valid sparse dimensions and vectors.'**
  String get problemEnterValidSparseDimensionsAndVectors;

  /// No description provided for @problemEnterXOrAProbability.
  ///
  /// In en, this message translates to:
  /// **'Enter x or a probability.'**
  String get problemEnterXOrAProbability;

  /// No description provided for @problemIntegralCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'Integral could not be evaluated.'**
  String get problemIntegralCouldNotBeEvaluated;

  /// No description provided for @problemNoFiniteExtremumWasFoundInThe.
  ///
  /// In en, this message translates to:
  /// **'No finite extremum was found in the interval.'**
  String get problemNoFiniteExtremumWasFoundInThe;

  /// No description provided for @problemPBMustBePositiveAndBound.
  ///
  /// In en, this message translates to:
  /// **'P(B) must be positive and bound the intersection.'**
  String get problemPBMustBePositiveAndBound;

  /// No description provided for @problemParametersMustBeNumeric.
  ///
  /// In en, this message translates to:
  /// **'Parameters must be numeric.'**
  String get problemParametersMustBeNumeric;

  /// No description provided for @problemPresetCatalogMustBeAJsonObject.
  ///
  /// In en, this message translates to:
  /// **'Preset catalog must be a JSON object.'**
  String get problemPresetCatalogMustBeAJsonObject;

  /// No description provided for @problemPresetEntriesRequireLabelAndExpression.
  ///
  /// In en, this message translates to:
  /// **'Preset entries require label and expression.'**
  String get problemPresetEntriesRequireLabelAndExpression;

  /// No description provided for @problemPresetParameterRangesMustIncrease.
  ///
  /// In en, this message translates to:
  /// **'Preset parameter ranges must increase.'**
  String get problemPresetParameterRangesMustIncrease;

  /// No description provided for @problemPresetSecondaryExpressionsMustBeStrings.
  ///
  /// In en, this message translates to:
  /// **'Preset secondary expressions must be strings.'**
  String get problemPresetSecondaryExpressionsMustBeStrings;

  /// No description provided for @problemSparseMatrixDimensionsMustBeBetween1.
  ///
  /// In en, this message translates to:
  /// **'Sparse matrix dimensions must be between 1 and 10000.'**
  String get problemSparseMatrixDimensionsMustBeBetween1;

  /// No description provided for @problemTheAreaCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The area could not be evaluated.'**
  String get problemTheAreaCouldNotBeEvaluated;

  /// No description provided for @problemTheDerivativeCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The derivative could not be evaluated.'**
  String get problemTheDerivativeCouldNotBeEvaluated;

  /// No description provided for @problemTheEquationSolverDidNotConverge.
  ///
  /// In en, this message translates to:
  /// **'The equation solver did not converge.'**
  String get problemTheEquationSolverDidNotConverge;

  /// No description provided for @problemTheExpressionCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The expression could not be evaluated.'**
  String get problemTheExpressionCouldNotBeEvaluated;

  /// No description provided for @problemTheExpressionProducedANonFiniteValue.
  ///
  /// In en, this message translates to:
  /// **'The expression produced a non-finite value.'**
  String get problemTheExpressionProducedANonFiniteValue;

  /// No description provided for @problemTheIntersectionsCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The intersections could not be evaluated.'**
  String get problemTheIntersectionsCouldNotBeEvaluated;

  /// No description provided for @problemTheLimitDoesNotExistOrIs.
  ///
  /// In en, this message translates to:
  /// **'The limit does not exist or is not finite.'**
  String get problemTheLimitDoesNotExistOrIs;

  /// No description provided for @problemTheOperationCouldNotBeCompleted.
  ///
  /// In en, this message translates to:
  /// **'The operation could not be completed.'**
  String get problemTheOperationCouldNotBeCompleted;

  /// No description provided for @problemTheSignalContainsANonFiniteSample.
  ///
  /// In en, this message translates to:
  /// **'The signal contains a non-finite sample; convolution was cancelled.'**
  String get problemTheSignalContainsANonFiniteSample;

  /// No description provided for @problemThisEigenvalueHelperRequiresA22.
  ///
  /// In en, this message translates to:
  /// **'This eigenvalue helper requires a 2×2 matrix.'**
  String get problemThisEigenvalueHelperRequiresA22;

  /// No description provided for @problemVectorDimensionOrFiniteValuesDoNot.
  ///
  /// In en, this message translates to:
  /// **'Vector dimension or finite values do not match matrix.'**
  String get problemVectorDimensionOrFiniteValuesDoNot;

  /// No description provided for @problemEnterAFiniteXValueForExample.
  ///
  /// In en, this message translates to:
  /// **'Enter a finite x value, for example pi/2.'**
  String get problemEnterAFiniteXValueForExample;

  /// No description provided for @problemInvalidBinomialDistributionParameters.
  ///
  /// In en, this message translates to:
  /// **'Invalid binomial distribution parameters.'**
  String get problemInvalidBinomialDistributionParameters;

  /// No description provided for @problemTheIntersectionProbabilityIsInconsistentWithThe.
  ///
  /// In en, this message translates to:
  /// **'The intersection probability is inconsistent with the two events.'**
  String get problemTheIntersectionProbabilityIsInconsistentWithThe;

  /// No description provided for @problemUseAn816Or32Bit.
  ///
  /// In en, this message translates to:
  /// **'Use an 8-, 16- or 32-bit word.'**
  String get problemUseAn816Or32Bit;

  /// No description provided for @problemInvalidBondInputs.
  ///
  /// In en, this message translates to:
  /// **'Invalid bond inputs.'**
  String get problemInvalidBondInputs;

  /// No description provided for @problemInvalidFunctionTableParameters.
  ///
  /// In en, this message translates to:
  /// **'Invalid function table parameters.'**
  String get problemInvalidFunctionTableParameters;

  /// No description provided for @problemConvolutionWorkloadTooLarge1.
  ///
  /// In en, this message translates to:
  /// **'Convolution workload too large.'**
  String get problemConvolutionWorkloadTooLarge1;

  /// No description provided for @problemConvolutionInputsMustBeFinite.
  ///
  /// In en, this message translates to:
  /// **'Convolution inputs must be finite.'**
  String get problemConvolutionInputsMustBeFinite;

  /// No description provided for @problemUseFiniteEndpointsInIncreasingOrder.
  ///
  /// In en, this message translates to:
  /// **'Use finite endpoints in increasing order.'**
  String get problemUseFiniteEndpointsInIncreasingOrder;

  /// No description provided for @problemInvalidCompoundInterestInputs.
  ///
  /// In en, this message translates to:
  /// **'Invalid compound interest inputs.'**
  String get problemInvalidCompoundInterestInputs;

  /// No description provided for @problemCannotDivideAComplexNumberByZero.
  ///
  /// In en, this message translates to:
  /// **'Cannot divide a complex number by zero.'**
  String get problemCannotDivideAComplexNumberByZero;

  /// No description provided for @problemInvalidDepreciationInputs.
  ///
  /// In en, this message translates to:
  /// **'Invalid depreciation inputs.'**
  String get problemInvalidDepreciationInputs;

  /// No description provided for @problemMismatchedBrackets.
  ///
  /// In en, this message translates to:
  /// **'Mismatched brackets.'**
  String get problemMismatchedBrackets;

  /// No description provided for @problemTheFibonacciIndexMustBeBetween0.
  ///
  /// In en, this message translates to:
  /// **'The Fibonacci index must be between 0 and 100000.'**
  String get problemTheFibonacciIndexMustBeBetween0;

  /// No description provided for @problemCannotEvaluateThisExpressionCheckTheSyntax.
  ///
  /// In en, this message translates to:
  /// **'Cannot evaluate this expression. Check the syntax and brackets.'**
  String get problemCannotEvaluateThisExpressionCheckTheSyntax;

  /// No description provided for @problemUnknownBitwiseOperation.
  ///
  /// In en, this message translates to:
  /// **'Unknown bitwise operation.'**
  String get problemUnknownBitwiseOperation;

  /// No description provided for @problemUnknownRegressionModel.
  ///
  /// In en, this message translates to:
  /// **'Unknown regression model.'**
  String get problemUnknownRegressionModel;

  /// No description provided for @problemUnknownComplexOperation.
  ///
  /// In en, this message translates to:
  /// **'Unknown complex operation.'**
  String get problemUnknownComplexOperation;

  /// No description provided for @problemUnknownTemperatureUnit.
  ///
  /// In en, this message translates to:
  /// **'Unknown temperature unit.'**
  String get problemUnknownTemperatureUnit;

  /// No description provided for @problemUnknownPhysicalUnit.
  ///
  /// In en, this message translates to:
  /// **'Unknown physical unit.'**
  String get problemUnknownPhysicalUnit;

  /// No description provided for @problemInvalidPrincipalRateOrNumberOfPeriods.
  ///
  /// In en, this message translates to:
  /// **'Invalid principal, rate or number of periods.'**
  String get problemInvalidPrincipalRateOrNumberOfPeriods;

  /// No description provided for @problemTheModulusMustBePositiveAndThe.
  ///
  /// In en, this message translates to:
  /// **'The modulus must be positive and the exponent non-negative.'**
  String get problemTheModulusMustBePositiveAndThe;

  /// No description provided for @problemTheTotientNeedsAPositiveInteger.
  ///
  /// In en, this message translates to:
  /// **'The totient needs a positive integer.'**
  String get problemTheTotientNeedsAPositiveInteger;

  /// No description provided for @problemOnlySquareMatricesCanBeInverted.
  ///
  /// In en, this message translates to:
  /// **'Only square matrices can be inverted.'**
  String get problemOnlySquareMatricesCanBeInverted;

  /// No description provided for @problemMatrixEntriesMustBeFinite.
  ///
  /// In en, this message translates to:
  /// **'Matrix entries must be finite.'**
  String get problemMatrixEntriesMustBeFinite;

  /// No description provided for @problemThisMatrixIsSingularAndHasNo.
  ///
  /// In en, this message translates to:
  /// **'This matrix is singular and has no inverse.'**
  String get problemThisMatrixIsSingularAndHasNo;

  /// No description provided for @problemMatrixRowsMustHaveTheSameNumber.
  ///
  /// In en, this message translates to:
  /// **'Matrix rows must have the same number of columns.'**
  String get problemMatrixRowsMustHaveTheSameNumber;

  /// No description provided for @problemMatrixDimensionsCannotExceed256.
  ///
  /// In en, this message translates to:
  /// **'Matrix dimensions cannot exceed 256.'**
  String get problemMatrixDimensionsCannotExceed256;

  /// No description provided for @problemMatrixDimensionsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Matrix dimensions do not match.'**
  String get problemMatrixDimensionsDoNotMatch;

  /// No description provided for @problemMatrixRowsCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Matrix rows cannot be empty.'**
  String get problemMatrixRowsCannotBeEmpty;

  /// No description provided for @problemEnterSparseEntriesAsRowColumnValue.
  ///
  /// In en, this message translates to:
  /// **'Enter sparse entries as row,column,value.'**
  String get problemEnterSparseEntriesAsRowColumnValue;

  /// No description provided for @problemSparseMatrixIndexOutOfBounds.
  ///
  /// In en, this message translates to:
  /// **'Sparse matrix index out of bounds.'**
  String get problemSparseMatrixIndexOutOfBounds;

  /// No description provided for @problemAtMost64FunctionsCanBeDefined.
  ///
  /// In en, this message translates to:
  /// **'At most 64 functions can be defined.'**
  String get problemAtMost64FunctionsCanBeDefined;

  /// No description provided for @problemTheDeterminantRequiresASquareMatrix.
  ///
  /// In en, this message translates to:
  /// **'The determinant requires a square matrix.'**
  String get problemTheDeterminantRequiresASquareMatrix;

  /// No description provided for @problemEnterAnExpression.
  ///
  /// In en, this message translates to:
  /// **'Enter an expression.'**
  String get problemEnterAnExpression;

  /// No description provided for @problemTheExpressionIsTooDeeplyNested.
  ///
  /// In en, this message translates to:
  /// **'The expression is too deeply nested.'**
  String get problemTheExpressionIsTooDeeplyNested;

  /// No description provided for @problemTheExpressionExceeds2048Characters.
  ///
  /// In en, this message translates to:
  /// **'The expression exceeds 2048 characters.'**
  String get problemTheExpressionExceeds2048Characters;

  /// No description provided for @problemTooManyNestedOperations.
  ///
  /// In en, this message translates to:
  /// **'Too many nested operations.'**
  String get problemTooManyNestedOperations;

  /// No description provided for @problemTheEvidenceProbabilityPBMustBe.
  ///
  /// In en, this message translates to:
  /// **'The evidence probability P(B) must be positive.'**
  String get problemTheEvidenceProbabilityPBMustBe;

  /// No description provided for @problemEnterADateAsYyyyMmDd.
  ///
  /// In en, this message translates to:
  /// **'Enter a date as YYYY-MM-DD.'**
  String get problemEnterADateAsYyyyMmDd;

  /// No description provided for @problemChooseMultipleCurvesBeforeFindingIntersections.
  ///
  /// In en, this message translates to:
  /// **'Choose multiple curves before finding intersections.'**
  String get problemChooseMultipleCurvesBeforeFindingIntersections;

  /// No description provided for @problemUse0RN.
  ///
  /// In en, this message translates to:
  /// **'Use 0 ≤ r ≤ n.'**
  String get problemUse0RN;

  /// No description provided for @problemEnterAtLeastOneConvolutionKernelValue.
  ///
  /// In en, this message translates to:
  /// **'Enter at least one convolution kernel value.'**
  String get problemEnterAtLeastOneConvolutionKernelValue;

  /// No description provided for @problemEnterAValueToConvert.
  ///
  /// In en, this message translates to:
  /// **'Enter a value to convert.'**
  String get problemEnterAValueToConvert;

  /// No description provided for @problemEnterANonemptyMatrix.
  ///
  /// In en, this message translates to:
  /// **'Enter a nonempty matrix.'**
  String get problemEnterANonemptyMatrix;

  /// No description provided for @problemThisDigitIsNotValidInThe.
  ///
  /// In en, this message translates to:
  /// **'This digit is not valid in the source base.'**
  String get problemThisDigitIsNotValidInThe;

  /// No description provided for @problemTheInputsDoNotGiveAValid.
  ///
  /// In en, this message translates to:
  /// **'The inputs do not give a valid posterior probability.'**
  String get problemTheInputsDoNotGiveAValid;

  /// No description provided for @problemInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Invalid date.'**
  String get problemInvalidDate;

  /// No description provided for @problemChooseABaseBetween2And36.
  ///
  /// In en, this message translates to:
  /// **'Choose a base between 2 and 36.'**
  String get problemChooseABaseBetween2And36;

  /// No description provided for @problemInvalidRetirementSavingsInputs.
  ///
  /// In en, this message translates to:
  /// **'Invalid retirement savings inputs.'**
  String get problemInvalidRetirementSavingsInputs;

  /// No description provided for @problemCannotDivideByZero.
  ///
  /// In en, this message translates to:
  /// **'Cannot divide by zero.'**
  String get problemCannotDivideByZero;

  /// No description provided for @problemZeroCannotBeRaisedToThisPower.
  ///
  /// In en, this message translates to:
  /// **'Zero cannot be raised to this power.'**
  String get problemZeroCannotBeRaisedToThisPower;

  /// No description provided for @problemZeroHasNoFinitePrimeFactorization.
  ///
  /// In en, this message translates to:
  /// **'Zero has no finite prime factorization.'**
  String get problemZeroHasNoFinitePrimeFactorization;

  /// No description provided for @problemTheLogarithmOfZeroIsUndefined.
  ///
  /// In en, this message translates to:
  /// **'The logarithm of zero is undefined.'**
  String get problemTheLogarithmOfZeroIsUndefined;

  /// No description provided for @problemNoFiniteIntersectionsWereFound.
  ///
  /// In en, this message translates to:
  /// **'No finite intersections were found.'**
  String get problemNoFiniteIntersectionsWereFound;

  /// No description provided for @inputZReal.
  ///
  /// In en, this message translates to:
  /// **'z₁ real'**
  String get inputZReal;

  /// No description provided for @inputZImag.
  ///
  /// In en, this message translates to:
  /// **'z₁ imag'**
  String get inputZImag;

  /// No description provided for @inputZReal1.
  ///
  /// In en, this message translates to:
  /// **'z₂ real'**
  String get inputZReal1;

  /// No description provided for @inputZImag1.
  ///
  /// In en, this message translates to:
  /// **'z₂ imag'**
  String get inputZImag1;

  /// No description provided for @inputN.
  ///
  /// In en, this message translates to:
  /// **'n'**
  String get inputN;

  /// No description provided for @inputM.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get inputM;

  /// No description provided for @inputModulus.
  ///
  /// In en, this message translates to:
  /// **'modulus'**
  String get inputModulus;

  /// No description provided for @inputXProbability.
  ///
  /// In en, this message translates to:
  /// **'x / probability'**
  String get inputXProbability;

  /// No description provided for @inputPrincipalFace.
  ///
  /// In en, this message translates to:
  /// **'Principal / face'**
  String get inputPrincipalFace;

  /// No description provided for @inputAnnualMarketRate.
  ///
  /// In en, this message translates to:
  /// **'Annual / market rate'**
  String get inputAnnualMarketRate;

  /// No description provided for @inputPeriodsLife.
  ///
  /// In en, this message translates to:
  /// **'Periods / life'**
  String get inputPeriodsLife;

  /// No description provided for @inputCompoundsYear.
  ///
  /// In en, this message translates to:
  /// **'Compounds/year'**
  String get inputCompoundsYear;

  /// No description provided for @inputYears.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get inputYears;

  /// No description provided for @inputCashFlows.
  ///
  /// In en, this message translates to:
  /// **'Cash flows'**
  String get inputCashFlows;

  /// No description provided for @inputSalvageValue.
  ///
  /// In en, this message translates to:
  /// **'Salvage value'**
  String get inputSalvageValue;

  /// No description provided for @inputYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get inputYear;

  /// No description provided for @inputCouponRate.
  ///
  /// In en, this message translates to:
  /// **'Coupon rate'**
  String get inputCouponRate;

  /// No description provided for @inputBondMarketRate.
  ///
  /// In en, this message translates to:
  /// **'Bond market rate'**
  String get inputBondMarketRate;

  /// No description provided for @inputMonthlyContribution.
  ///
  /// In en, this message translates to:
  /// **'Monthly contribution'**
  String get inputMonthlyContribution;

  /// No description provided for @inputRK.
  ///
  /// In en, this message translates to:
  /// **'r / k'**
  String get inputRK;

  /// No description provided for @inputPAPrior.
  ///
  /// In en, this message translates to:
  /// **'P(A) / prior'**
  String get inputPAPrior;

  /// No description provided for @inputPBLikelihood.
  ///
  /// In en, this message translates to:
  /// **'P(B) / likelihood'**
  String get inputPBLikelihood;

  /// No description provided for @inputPAAndBEvidence.
  ///
  /// In en, this message translates to:
  /// **'P(A and B) / evidence'**
  String get inputPAAndBEvidence;

  /// No description provided for @inputDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get inputDays;

  /// No description provided for @inputRows.
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get inputRows;

  /// No description provided for @inputColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get inputColumns;

  /// No description provided for @inputVectorB.
  ///
  /// In en, this message translates to:
  /// **'Vector b'**
  String get inputVectorB;

  /// No description provided for @inputInitialX.
  ///
  /// In en, this message translates to:
  /// **'Initial x'**
  String get inputInitialX;

  /// No description provided for @symbolPowerXN.
  ///
  /// In en, this message translates to:
  /// **'Power: x^n'**
  String get symbolPowerXN;

  /// No description provided for @symbolAbsoluteValue.
  ///
  /// In en, this message translates to:
  /// **'Absolute value'**
  String get symbolAbsoluteValue;

  /// No description provided for @symbolNegateOrSubtract.
  ///
  /// In en, this message translates to:
  /// **'Negate or subtract'**
  String get symbolNegateOrSubtract;

  /// No description provided for @symbolExponentialFunction.
  ///
  /// In en, this message translates to:
  /// **'Exponential function'**
  String get symbolExponentialFunction;

  /// No description provided for @symbolRoundDown.
  ///
  /// In en, this message translates to:
  /// **'Round down'**
  String get symbolRoundDown;

  /// No description provided for @symbolRoundUp.
  ///
  /// In en, this message translates to:
  /// **'Round up'**
  String get symbolRoundUp;

  /// No description provided for @symbolRoundToNearestInteger.
  ///
  /// In en, this message translates to:
  /// **'Round to nearest integer'**
  String get symbolRoundToNearestInteger;

  /// No description provided for @symbolDropTheFractionalPart.
  ///
  /// In en, this message translates to:
  /// **'Drop the fractional part'**
  String get symbolDropTheFractionalPart;

  /// No description provided for @symbolSmallerOfTwoValues.
  ///
  /// In en, this message translates to:
  /// **'Smaller of two values'**
  String get symbolSmallerOfTwoValues;

  /// No description provided for @symbolLargerOfTwoValues.
  ///
  /// In en, this message translates to:
  /// **'Larger of two values'**
  String get symbolLargerOfTwoValues;

  /// No description provided for @symbolSineRadians.
  ///
  /// In en, this message translates to:
  /// **'Sine (radians)'**
  String get symbolSineRadians;

  /// No description provided for @symbolCosineRadians.
  ///
  /// In en, this message translates to:
  /// **'Cosine (radians)'**
  String get symbolCosineRadians;

  /// No description provided for @symbolTangentRadians.
  ///
  /// In en, this message translates to:
  /// **'Tangent (radians)'**
  String get symbolTangentRadians;

  /// No description provided for @symbolInverseSine.
  ///
  /// In en, this message translates to:
  /// **'Inverse sine'**
  String get symbolInverseSine;

  /// No description provided for @symbolInverseCosine.
  ///
  /// In en, this message translates to:
  /// **'Inverse cosine'**
  String get symbolInverseCosine;

  /// No description provided for @symbolInverseTangent.
  ///
  /// In en, this message translates to:
  /// **'Inverse tangent'**
  String get symbolInverseTangent;

  /// No description provided for @symbolHyperbolicSine.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic sine'**
  String get symbolHyperbolicSine;

  /// No description provided for @symbolHyperbolicCosine.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic cosine'**
  String get symbolHyperbolicCosine;

  /// No description provided for @symbolHyperbolicTangent.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic tangent'**
  String get symbolHyperbolicTangent;

  /// No description provided for @symbolInverseHyperbolicSine.
  ///
  /// In en, this message translates to:
  /// **'Inverse hyperbolic sine'**
  String get symbolInverseHyperbolicSine;

  /// No description provided for @symbolInverseHyperbolicCosine.
  ///
  /// In en, this message translates to:
  /// **'Inverse hyperbolic cosine'**
  String get symbolInverseHyperbolicCosine;

  /// No description provided for @symbolInverseHyperbolicTangent.
  ///
  /// In en, this message translates to:
  /// **'Inverse hyperbolic tangent'**
  String get symbolInverseHyperbolicTangent;

  /// No description provided for @symbolDegreesToRadians.
  ///
  /// In en, this message translates to:
  /// **'Degrees to radians'**
  String get symbolDegreesToRadians;

  /// No description provided for @symbolNaturalLogarithm.
  ///
  /// In en, this message translates to:
  /// **'Natural logarithm'**
  String get symbolNaturalLogarithm;

  /// No description provided for @symbolBase10Logarithm.
  ///
  /// In en, this message translates to:
  /// **'Base-10 logarithm'**
  String get symbolBase10Logarithm;

  /// No description provided for @symbolTenToAPower.
  ///
  /// In en, this message translates to:
  /// **'Ten to a power'**
  String get symbolTenToAPower;

  /// No description provided for @symbolAddition.
  ///
  /// In en, this message translates to:
  /// **'Addition'**
  String get symbolAddition;

  /// No description provided for @symbolSubtraction.
  ///
  /// In en, this message translates to:
  /// **'Subtraction'**
  String get symbolSubtraction;

  /// No description provided for @symbolMultiplication.
  ///
  /// In en, this message translates to:
  /// **'Multiplication'**
  String get symbolMultiplication;

  /// No description provided for @symbolDivision.
  ///
  /// In en, this message translates to:
  /// **'Division'**
  String get symbolDivision;

  /// No description provided for @symbolPowerOperator.
  ///
  /// In en, this message translates to:
  /// **'Power operator'**
  String get symbolPowerOperator;

  /// No description provided for @symbolRemainder.
  ///
  /// In en, this message translates to:
  /// **'Remainder'**
  String get symbolRemainder;

  /// No description provided for @symbolSpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get symbolSpace;

  /// No description provided for @symbolLessThan.
  ///
  /// In en, this message translates to:
  /// **'Less than'**
  String get symbolLessThan;

  /// No description provided for @symbolGreaterThan.
  ///
  /// In en, this message translates to:
  /// **'Greater than'**
  String get symbolGreaterThan;

  /// No description provided for @symbolLessThanOrEqual.
  ///
  /// In en, this message translates to:
  /// **'Less than or equal'**
  String get symbolLessThanOrEqual;

  /// No description provided for @symbolGreaterThanOrEqual.
  ///
  /// In en, this message translates to:
  /// **'Greater than or equal'**
  String get symbolGreaterThanOrEqual;

  /// No description provided for @symbolNotEqual.
  ///
  /// In en, this message translates to:
  /// **'Not equal'**
  String get symbolNotEqual;

  /// No description provided for @symbolFloor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get symbolFloor;

  /// No description provided for @symbolCeiling.
  ///
  /// In en, this message translates to:
  /// **'Ceiling'**
  String get symbolCeiling;

  /// No description provided for @symbolRound.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get symbolRound;

  /// No description provided for @symbolOpenParenthesisAutoCloses.
  ///
  /// In en, this message translates to:
  /// **'Open parenthesis (auto-closes)'**
  String get symbolOpenParenthesisAutoCloses;

  /// No description provided for @symbolOpenBracketAutoCloses.
  ///
  /// In en, this message translates to:
  /// **'Open bracket (auto-closes)'**
  String get symbolOpenBracketAutoCloses;

  /// No description provided for @symbolCloseBracket.
  ///
  /// In en, this message translates to:
  /// **'Close bracket'**
  String get symbolCloseBracket;

  /// No description provided for @symbolOpenBraceAutoCloses.
  ///
  /// In en, this message translates to:
  /// **'Open brace (auto-closes)'**
  String get symbolOpenBraceAutoCloses;

  /// No description provided for @symbolCloseBrace.
  ///
  /// In en, this message translates to:
  /// **'Close brace'**
  String get symbolCloseBrace;

  /// No description provided for @symbolArgumentSeparator.
  ///
  /// In en, this message translates to:
  /// **'Argument separator'**
  String get symbolArgumentSeparator;

  /// No description provided for @symbolPi.
  ///
  /// In en, this message translates to:
  /// **'Pi'**
  String get symbolPi;

  /// No description provided for @symbolGoldenRatio.
  ///
  /// In en, this message translates to:
  /// **'Golden ratio'**
  String get symbolGoldenRatio;

  /// No description provided for @symbolTau2.
  ///
  /// In en, this message translates to:
  /// **'Tau (2π)'**
  String get symbolTau2;

  /// No description provided for @symbolPiOverTwo.
  ///
  /// In en, this message translates to:
  /// **'Pi over two'**
  String get symbolPiOverTwo;

  /// No description provided for @symbolPiOverThree.
  ///
  /// In en, this message translates to:
  /// **'Pi over three'**
  String get symbolPiOverThree;

  /// No description provided for @symbolPiOverFour.
  ///
  /// In en, this message translates to:
  /// **'Pi over four'**
  String get symbolPiOverFour;

  /// No description provided for @symbolPiOverSix.
  ///
  /// In en, this message translates to:
  /// **'Pi over six'**
  String get symbolPiOverSix;

  /// No description provided for @symbolTwoPi.
  ///
  /// In en, this message translates to:
  /// **'Two pi'**
  String get symbolTwoPi;

  /// No description provided for @symbolPlotVariableX.
  ///
  /// In en, this message translates to:
  /// **'Plot variable x'**
  String get symbolPlotVariableX;

  /// No description provided for @symbolPlotVariableY.
  ///
  /// In en, this message translates to:
  /// **'Plot variable y'**
  String get symbolPlotVariableY;

  /// No description provided for @symbolParameterTMapsToX.
  ///
  /// In en, this message translates to:
  /// **'Parameter t (maps to x)'**
  String get symbolParameterTMapsToX;

  /// No description provided for @symbolBase2Logarithm.
  ///
  /// In en, this message translates to:
  /// **'Base-2 logarithm'**
  String get symbolBase2Logarithm;

  /// No description provided for @symbolCustomBaseLogarithmLogXBase.
  ///
  /// In en, this message translates to:
  /// **'Custom-base logarithm log(x, base)'**
  String get symbolCustomBaseLogarithmLogXBase;

  /// No description provided for @symbolCotangent.
  ///
  /// In en, this message translates to:
  /// **'Cotangent'**
  String get symbolCotangent;

  /// No description provided for @symbolSecant.
  ///
  /// In en, this message translates to:
  /// **'Secant'**
  String get symbolSecant;

  /// No description provided for @symbolCosecant.
  ///
  /// In en, this message translates to:
  /// **'Cosecant'**
  String get symbolCosecant;

  /// No description provided for @symbolEqualTo1Or0.
  ///
  /// In en, this message translates to:
  /// **'Equal to (1 or 0)'**
  String get symbolEqualTo1Or0;

  /// No description provided for @symbolGammaFunction.
  ///
  /// In en, this message translates to:
  /// **'Gamma function'**
  String get symbolGammaFunction;

  /// No description provided for @symbolErrorFunction.
  ///
  /// In en, this message translates to:
  /// **'Error function'**
  String get symbolErrorFunction;

  /// No description provided for @symbolSincFunctionSinXX.
  ///
  /// In en, this message translates to:
  /// **'Sinc function sin(x)/x'**
  String get symbolSincFunctionSinXX;

  /// No description provided for @symbolSigmoid11EX.
  ///
  /// In en, this message translates to:
  /// **'Sigmoid 1/(1+e^-x)'**
  String get symbolSigmoid11EX;

  /// No description provided for @symbolUnitStepFunction.
  ///
  /// In en, this message translates to:
  /// **'Unit step function'**
  String get symbolUnitStepFunction;

  /// No description provided for @symbolSignFunction.
  ///
  /// In en, this message translates to:
  /// **'Sign function'**
  String get symbolSignFunction;

  /// No description provided for @symbolClampValueToLoHi.
  ///
  /// In en, this message translates to:
  /// **'Clamp value to [lo, hi]'**
  String get symbolClampValueToLoHi;

  /// No description provided for @symbolHypotenuseAB.
  ///
  /// In en, this message translates to:
  /// **'Hypotenuse √(a²+b²)'**
  String get symbolHypotenuseAB;

  /// No description provided for @symbolCombinationCNR.
  ///
  /// In en, this message translates to:
  /// **'Combination C(n, r)'**
  String get symbolCombinationCNR;

  /// No description provided for @symbolPermutationPNR.
  ///
  /// In en, this message translates to:
  /// **'Permutation P(n, r)'**
  String get symbolPermutationPNR;

  /// No description provided for @symbolGreatestCommonDivisor.
  ///
  /// In en, this message translates to:
  /// **'Greatest common divisor'**
  String get symbolGreatestCommonDivisor;

  /// No description provided for @symbolLeastCommonMultiple.
  ///
  /// In en, this message translates to:
  /// **'Least common multiple'**
  String get symbolLeastCommonMultiple;

  /// No description provided for @symbolGaussianBellCurve.
  ///
  /// In en, this message translates to:
  /// **'Gaussian bell curve'**
  String get symbolGaussianBellCurve;

  /// No description provided for @symbolDampedOscillation.
  ///
  /// In en, this message translates to:
  /// **'Damped oscillation'**
  String get symbolDampedOscillation;

  /// No description provided for @symbolPiecewiseExpression.
  ///
  /// In en, this message translates to:
  /// **'Piecewise expression'**
  String get symbolPiecewiseExpression;

  /// No description provided for @symbolImplicitCircleR2.
  ///
  /// In en, this message translates to:
  /// **'Implicit circle r=2'**
  String get symbolImplicitCircleR2;

  /// No description provided for @symbol3dRadialWave.
  ///
  /// In en, this message translates to:
  /// **'3D radial wave'**
  String get symbol3dRadialWave;

  /// No description provided for @symbolLogisticSCurve.
  ///
  /// In en, this message translates to:
  /// **'Logistic S-curve'**
  String get symbolLogisticSCurve;

  /// No description provided for @symbolBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get symbolBasic;

  /// No description provided for @symbolFunctions.
  ///
  /// In en, this message translates to:
  /// **'Functions'**
  String get symbolFunctions;

  /// No description provided for @symbolTrig.
  ///
  /// In en, this message translates to:
  /// **'Trig'**
  String get symbolTrig;

  /// No description provided for @symbolLogExp.
  ///
  /// In en, this message translates to:
  /// **'Log / Exp'**
  String get symbolLogExp;

  /// No description provided for @symbolOperators.
  ///
  /// In en, this message translates to:
  /// **'Operators'**
  String get symbolOperators;

  /// No description provided for @symbolCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get symbolCompare;

  /// No description provided for @symbolRounding.
  ///
  /// In en, this message translates to:
  /// **'Rounding'**
  String get symbolRounding;

  /// No description provided for @symbolBrackets.
  ///
  /// In en, this message translates to:
  /// **'Brackets'**
  String get symbolBrackets;

  /// No description provided for @symbolConstants.
  ///
  /// In en, this message translates to:
  /// **'Constants'**
  String get symbolConstants;

  /// No description provided for @symbolVariables.
  ///
  /// In en, this message translates to:
  /// **'Variables'**
  String get symbolVariables;

  /// No description provided for @symbolAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get symbolAdvanced;

  /// No description provided for @symbolTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get symbolTemplates;

  /// No description provided for @plotPresetDampedSine.
  ///
  /// In en, this message translates to:
  /// **'damped sine'**
  String get plotPresetDampedSine;

  /// No description provided for @plotPresetFactorial.
  ///
  /// In en, this message translates to:
  /// **'factorial'**
  String get plotPresetFactorial;

  /// No description provided for @plotPreset3dParaboloid.
  ///
  /// In en, this message translates to:
  /// **'3D paraboloid'**
  String get plotPreset3dParaboloid;

  /// No description provided for @plotPreset3dWave.
  ///
  /// In en, this message translates to:
  /// **'3D wave'**
  String get plotPreset3dWave;

  /// No description provided for @plotPreset3dRadialWave.
  ///
  /// In en, this message translates to:
  /// **'3D radial wave'**
  String get plotPreset3dRadialWave;

  /// No description provided for @plotPresetFftTwoTones.
  ///
  /// In en, this message translates to:
  /// **'FFT two tones'**
  String get plotPresetFftTwoTones;

  /// No description provided for @plotPresetFftMixedTones.
  ///
  /// In en, this message translates to:
  /// **'FFT mixed tones'**
  String get plotPresetFftMixedTones;

  /// No description provided for @plotPresetCircle.
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get plotPresetCircle;

  /// No description provided for @plotPresetEllipse.
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get plotPresetEllipse;

  /// No description provided for @plotPresetLissajous.
  ///
  /// In en, this message translates to:
  /// **'Lissajous'**
  String get plotPresetLissajous;

  /// No description provided for @plotPresetSpiral.
  ///
  /// In en, this message translates to:
  /// **'Spiral'**
  String get plotPresetSpiral;

  /// No description provided for @plotPresetCardioid.
  ///
  /// In en, this message translates to:
  /// **'Cardioid'**
  String get plotPresetCardioid;

  /// No description provided for @plotPresetHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get plotPresetHeart;

  /// No description provided for @plotPresetAstroid.
  ///
  /// In en, this message translates to:
  /// **'Astroid'**
  String get plotPresetAstroid;

  /// No description provided for @plotPresetHypotrochoid.
  ///
  /// In en, this message translates to:
  /// **'Hypotrochoid'**
  String get plotPresetHypotrochoid;

  /// No description provided for @plotPresetButterflySeed.
  ///
  /// In en, this message translates to:
  /// **'Butterfly seed'**
  String get plotPresetButterflySeed;

  /// No description provided for @plotPresetButterfly.
  ///
  /// In en, this message translates to:
  /// **'Butterfly'**
  String get plotPresetButterfly;

  /// No description provided for @plotPresetRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get plotPresetRose;

  /// No description provided for @plotPresetRose3.
  ///
  /// In en, this message translates to:
  /// **'Rose 3'**
  String get plotPresetRose3;

  /// No description provided for @plotPresetRose4.
  ///
  /// In en, this message translates to:
  /// **'Rose 4'**
  String get plotPresetRose4;

  /// No description provided for @plotPresetClover.
  ///
  /// In en, this message translates to:
  /// **'Clover'**
  String get plotPresetClover;

  /// No description provided for @plotPresetStar.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get plotPresetStar;

  /// No description provided for @plotPresetArchimedeanSpiral.
  ///
  /// In en, this message translates to:
  /// **'Archimedean spiral'**
  String get plotPresetArchimedeanSpiral;

  /// No description provided for @plotPresetLemniscate.
  ///
  /// In en, this message translates to:
  /// **'Lemniscate'**
  String get plotPresetLemniscate;

  /// No description provided for @plotPresetLimacon.
  ///
  /// In en, this message translates to:
  /// **'Limacon'**
  String get plotPresetLimacon;

  /// No description provided for @plotPresetConchoidSeed.
  ///
  /// In en, this message translates to:
  /// **'Conchoid seed'**
  String get plotPresetConchoidSeed;

  /// No description provided for @plotPresetConchoid.
  ///
  /// In en, this message translates to:
  /// **'Conchoid'**
  String get plotPresetConchoid;

  /// No description provided for @plotPresetFermatSpiral.
  ///
  /// In en, this message translates to:
  /// **'Fermat spiral'**
  String get plotPresetFermatSpiral;

  /// No description provided for @plotPresetHyperbola.
  ///
  /// In en, this message translates to:
  /// **'Hyperbola'**
  String get plotPresetHyperbola;

  /// No description provided for @plotPresetParabola.
  ///
  /// In en, this message translates to:
  /// **'Parabola'**
  String get plotPresetParabola;

  /// No description provided for @plotPresetSaddle.
  ///
  /// In en, this message translates to:
  /// **'Saddle'**
  String get plotPresetSaddle;

  /// No description provided for @plotPresetFoliumSeed.
  ///
  /// In en, this message translates to:
  /// **'Folium seed'**
  String get plotPresetFoliumSeed;

  /// No description provided for @plotPresetFolium.
  ///
  /// In en, this message translates to:
  /// **'Folium'**
  String get plotPresetFolium;

  /// No description provided for @plotPresetParaboloid.
  ///
  /// In en, this message translates to:
  /// **'Paraboloid'**
  String get plotPresetParaboloid;

  /// No description provided for @plotPresetGaussian.
  ///
  /// In en, this message translates to:
  /// **'Gaussian'**
  String get plotPresetGaussian;

  /// No description provided for @plotPresetCircleLevels.
  ///
  /// In en, this message translates to:
  /// **'Circle levels'**
  String get plotPresetCircleLevels;

  /// No description provided for @plotPresetPeaksSeed.
  ///
  /// In en, this message translates to:
  /// **'Peaks seed'**
  String get plotPresetPeaksSeed;

  /// No description provided for @plotPresetPeaks.
  ///
  /// In en, this message translates to:
  /// **'Peaks'**
  String get plotPresetPeaks;

  /// No description provided for @plotPresetExponentialGrowth.
  ///
  /// In en, this message translates to:
  /// **'Exponential growth'**
  String get plotPresetExponentialGrowth;

  /// No description provided for @plotPresetLogistic.
  ///
  /// In en, this message translates to:
  /// **'Logistic'**
  String get plotPresetLogistic;

  /// No description provided for @plotPresetDampedOscillator.
  ///
  /// In en, this message translates to:
  /// **'Damped oscillator'**
  String get plotPresetDampedOscillator;

  /// No description provided for @plotPresetLotkaSeed.
  ///
  /// In en, this message translates to:
  /// **'Lotka seed'**
  String get plotPresetLotkaSeed;

  /// No description provided for @plotPresetSlopeField.
  ///
  /// In en, this message translates to:
  /// **'Slope field'**
  String get plotPresetSlopeField;

  /// No description provided for @plotPresetLinearField.
  ///
  /// In en, this message translates to:
  /// **'Linear field'**
  String get plotPresetLinearField;

  /// No description provided for @plotPresetCubicField.
  ///
  /// In en, this message translates to:
  /// **'Cubic field'**
  String get plotPresetCubicField;

  /// No description provided for @plotPresetVanDerPolSeed.
  ///
  /// In en, this message translates to:
  /// **'Van der Pol seed'**
  String get plotPresetVanDerPolSeed;

  /// No description provided for @plotPresetRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotation'**
  String get plotPresetRotation;

  /// No description provided for @plotPresetSink.
  ///
  /// In en, this message translates to:
  /// **'Sink'**
  String get plotPresetSink;

  /// No description provided for @plotPresetSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get plotPresetSource;

  /// No description provided for @plotPresetNonlinearSwirl.
  ///
  /// In en, this message translates to:
  /// **'Nonlinear swirl'**
  String get plotPresetNonlinearSwirl;

  /// No description provided for @plotPresetX2Square.
  ///
  /// In en, this message translates to:
  /// **'x^2 (square)'**
  String get plotPresetX2Square;

  /// No description provided for @plotPresetX3Cube.
  ///
  /// In en, this message translates to:
  /// **'x^3 (cube)'**
  String get plotPresetX3Cube;

  /// No description provided for @plotPresetXFactorial.
  ///
  /// In en, this message translates to:
  /// **'x! (factorial)'**
  String get plotPresetXFactorial;

  /// No description provided for @plotPresetFloorXStaircase.
  ///
  /// In en, this message translates to:
  /// **'floor(x) (staircase)'**
  String get plotPresetFloorXStaircase;

  /// No description provided for @plotPresetCeilXStaircase.
  ///
  /// In en, this message translates to:
  /// **'ceil(x) (staircase)'**
  String get plotPresetCeilXStaircase;

  /// No description provided for @plotPresetXMod1Sawtooth.
  ///
  /// In en, this message translates to:
  /// **'x mod 1 (sawtooth)'**
  String get plotPresetXMod1Sawtooth;

  /// No description provided for @symbolEulerSNumber.
  ///
  /// In en, this message translates to:
  /// **'Euler\'s number'**
  String get symbolEulerSNumber;

  /// No description provided for @symbolBase10OrCustomBaseLogarithm.
  ///
  /// In en, this message translates to:
  /// **'Base-10 or custom-base logarithm'**
  String get symbolBase10OrCustomBaseLogarithm;

  /// No description provided for @calendarToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calendarToday;

  /// No description provided for @calendarPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get calendarPrevious;

  /// No description provided for @calendarNext.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get calendarNext;

  /// No description provided for @calendarInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the date or day count (years 1–9999).'**
  String get calendarInvalid;

  /// No description provided for @calendarShift.
  ///
  /// In en, this message translates to:
  /// **'Days from date 1, e.g. +30 or -7'**
  String get calendarShift;

  /// No description provided for @calendarUse.
  ///
  /// In en, this message translates to:
  /// **'{date} · use as date 2'**
  String calendarUse(Object date);

  /// No description provided for @historyDeletePrompt.
  ///
  /// In en, this message translates to:
  /// **'Delete all {count} entries? This cannot be undone.'**
  String historyDeletePrompt(Object count);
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
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
