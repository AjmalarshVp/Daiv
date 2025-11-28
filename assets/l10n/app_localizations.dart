import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';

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
    Locale('en'),
    Locale('hi'),
    Locale('kn')
  ];

  /// No description provided for @enterValidName.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid name'**
  String get enterValidName;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid email'**
  String get enterValidEmail;

  /// No description provided for @enterValidMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid Number'**
  String get enterValidMobileNumber;

  /// No description provided for @enterValidPincode.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid PinCode'**
  String get enterValidPincode;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlaying;

  /// No description provided for @successful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get successful;

  /// No description provided for @templeTemplates.
  ///
  /// In en, this message translates to:
  /// **'🌸 Create Your Temple Anytime, anywhere! 🌸 \nExperience peace and devotion with personalized features. Try it now! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#SpiritualJourney #CreateYourTemple'**
  String get templeTemplates;

  /// No description provided for @bhagyaChakraTemplates.
  ///
  /// In en, this message translates to:
  /// **'🌟 Spin the Bhagyachakra! 🌟 \n\nTry your luck daily with the Bhagyachakra! Spin the Chakra to win rewards or uncover insightful messages for your day! 🌸 \n\n🔗 https://daiv-pro.web.app \n\nStart your step into Divine world now! 🙏 \n#BhagyaChakra #DailySpin'**
  String get bhagyaChakraTemplates;

  /// No description provided for @tarotCardTemplates.
  ///
  /// In en, this message translates to:
  /// **'🌟 Receive Your Divine Message! 🌟 \n\nPick a card and uncover the divine guidance for your day. Let the messages inspire and enlighten your spiritual journey! 🙏 \n\n🔗 https://daiv-pro.web.app \n\nStart your day with wisdom! 🌸 \n#DivineMessage #DailyGuidance'**
  String get tarotCardTemplates;

  /// No description provided for @reelShareTemplates.
  ///
  /// In en, this message translates to:
  /// **'🌟 Share Divine Video Clips! 🌟 \n\nI just shared a spiritual moment on Clips—watch it and join the journey! Let’s connect, inspire, and spread positivity together. The more we share, the more we grow! 🙏 \n\n🔗 https://daiv-pro.web.app/reelsLandingScreen?index=2&id={id} \n\n#DivineClips #EngageAndInspire #SpreadPositivity'**
  String reelShareTemplates(Object id);

  /// No description provided for @otherReelShare.
  ///
  /// In en, this message translates to:
  /// **'🌟 Boost Divine Clips! 🌟 \n\nI just watched an amazing spiritual moment on Clips—give it a watch, like, and share to help it reach more hearts! The more we engage, the more positivity we spread. 🙏 \n\n🔗 https://daiv-pro.web.app/reelsLandingScreen?index=2&id={id} \n\n#BoostDivineClips #SpreadPositivity #EngageAndInspire'**
  String otherReelShare(Object id);

  /// No description provided for @videoShareTemplates.
  ///
  /// In en, this message translates to:
  /// **'🌟 Watch Divine Devotional Videos! 🌟 \n\nI just watched an inspiring devotional video on this app—join me and experience the divine connect. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#DivineVideos #SpiritualJourney #DevotionAndPeace'**
  String get videoShareTemplates;

  /// No description provided for @songShareTemplates.
  ///
  /// In en, this message translates to:
  /// **'🎶 Listen to Divine Devotional Music! 🎶 \n\nI just tuned into a beautiful devotional song—join me and experience the divine connect. Stay tuned! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#DivineSongs #DevotionThroughMusic #SpiritualHarmony'**
  String get songShareTemplates;

  /// No description provided for @bookShareTemplates.
  ///
  /// In en, this message translates to:
  /// **'📚 Explore Spiritual Books! 📚 \n\nI just discovered some enlightening spiritual books on this app—join me on this path of learning. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#SpiritualBooks #WisdomAndPeace #DivineReading'**
  String get bookShareTemplates;

  /// No description provided for @communityChannelShare.
  ///
  /// In en, this message translates to:
  /// **'📢 Join the Temple Community! 📢 \n\nStay connected with the temple! to get updted on important events, festivals, poojas and sevas. Stay connected! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#TempleCommunity #StayConnected #DivineUpdates'**
  String get communityChannelShare;

  /// No description provided for @communityPostShare.
  ///
  /// In en, this message translates to:
  /// **'📢 Check Out the Latest Community Post! 📢 \n\nStay updated with the latest temple news, events, festivals, poojas, sevas and other spiritual content shared by the [temple name]. Be part of the divine community! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#TempleUpdates #CommunityPost #StayInformed'**
  String get communityPostShare;

  /// No description provided for @productAllItemShare.
  ///
  /// In en, this message translates to:
  /// **'🛍️ Explore this Sacred Pooja Item! 🛍️ \n\nDiscover a wide range of Pooja items and ritual essentials. Check out {product_name} & bring divine blessings into your life with every offering. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#PujaItems #SacredRituals #DivineEssentials'**
  String productAllItemShare(Object product_name);

  /// No description provided for @poojaTypeShare.
  ///
  /// In en, this message translates to:
  /// **'🙏 Discover the Perfect Pooja for You! 🙏 \n\nCheck out this {Pooja_Name}! \nExplore a wide range of Poojas available on this app. Choose the one that resonates with you and bring divine blessings into your life. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#PujaType #DivineBlessings #SpiritualJourney'**
  String poojaTypeShare(Object Pooja_Name);

  /// No description provided for @purohitShare.
  ///
  /// In en, this message translates to:
  /// **'🙏 Find the Perfect Purohit for Your Rituals! 🙏 \n\nCheck Out Purohit {purohit_name}! \nExplore detailed profiles of purohits who perform Poojas and more rituals. Book the right expert to perform the rituals as per the shastras. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#PurohitServices #DivineRituals #SpiritualGuidance'**
  String purohitShare(Object purohit_name);

  /// No description provided for @profileShare.
  ///
  /// In en, this message translates to:
  /// **'🌟 Begin Your Spiritual Journey! 🌟 \n\nCreate your personalized Mandir, enjoy devotional contents, get daily divine messages, explore temples, Pooja essentials, and more—all in one app! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#DivineJourney #SpiritualBliss #PersonalizedExperience #DaivApp'**
  String get profileShare;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @addressSettings.
  ///
  /// In en, this message translates to:
  /// **'Address Settings'**
  String get addressSettings;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @addAddress.
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get addAddress;

  /// No description provided for @useMyCurrentlocation.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get useMyCurrentlocation;

  /// No description provided for @pincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode*'**
  String get pincode;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @songs.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get songs;

  /// No description provided for @giveYourPlaylistName.
  ///
  /// In en, this message translates to:
  /// **'Give Your Play List Name'**
  String get giveYourPlaylistName;

  /// No description provided for @flatNoBuildingName.
  ///
  /// In en, this message translates to:
  /// **'Flat no / Building name*'**
  String get flatNoBuildingName;

  /// No description provided for @localityStreetArea.
  ///
  /// In en, this message translates to:
  /// **'Locality / Street / Area*'**
  String get localityStreetArea;

  /// No description provided for @useasDefaultAddress.
  ///
  /// In en, this message translates to:
  /// **'Use as default address'**
  String get useasDefaultAddress;

  /// No description provided for @byDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get byDefault;

  /// No description provided for @contactName.
  ///
  /// In en, this message translates to:
  /// **'Contact Name*'**
  String get contactName;

  /// No description provided for @saveAddress.
  ///
  /// In en, this message translates to:
  /// **'Save Address'**
  String get saveAddress;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add New Address'**
  String get addNewAddress;

  /// No description provided for @failedToUpdateFavouriteStatus.
  ///
  /// In en, this message translates to:
  /// **'Failed to update favourite status'**
  String get failedToUpdateFavouriteStatus;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mob no {number}'**
  String mobileNumber(Object number);

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'{place}- {pinCode}'**
  String address(Object pinCode, Object place);

  /// No description provided for @thelanguagenotavailable.
  ///
  /// In en, this message translates to:
  /// **'The language not available'**
  String get thelanguagenotavailable;

  /// No description provided for @deleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting'**
  String get deleting;

  /// No description provided for @accountDeletionNotice.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted after\n 1 week & you will be logged out permanently\n from your account'**
  String get accountDeletionNotice;

  /// No description provided for @accountDeletion.
  ///
  /// In en, this message translates to:
  /// **'Account Deletion'**
  String get accountDeletion;

  /// No description provided for @accountDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has been successfully deleted'**
  String get accountDeletedSuccess;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @accountDeletionFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete your account. Please try again'**
  String get accountDeletionFailed;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @selectReason.
  ///
  /// In en, this message translates to:
  /// **'Please select a reason'**
  String get selectReason;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason*'**
  String get reason;

  /// No description provided for @storageFull.
  ///
  /// In en, this message translates to:
  /// **'Storage Full'**
  String get storageFull;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @subText.
  ///
  /// In en, this message translates to:
  /// **'sub text'**
  String get subText;

  /// No description provided for @selectReasonToDelete.
  ///
  /// In en, this message translates to:
  /// **'Select a reason to delete your account'**
  String get selectReasonToDelete;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @channelNotifications.
  ///
  /// In en, this message translates to:
  /// **'Channel Notifications'**
  String get channelNotifications;

  /// No description provided for @reelNotifications.
  ///
  /// In en, this message translates to:
  /// **'Reel Notifications'**
  String get reelNotifications;

  /// No description provided for @horoscopeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Horoscope Notifications'**
  String get horoscopeNotifications;

  /// No description provided for @noReasonsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No reasons available.'**
  String get noReasonsAvailable;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @money.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get money;

  /// No description provided for @aboutTemple.
  ///
  /// In en, this message translates to:
  /// **'About Temple'**
  String get aboutTemple;

  /// No description provided for @timings.
  ///
  /// In en, this message translates to:
  /// **'Timings'**
  String get timings;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @love.
  ///
  /// In en, this message translates to:
  /// **'Love'**
  String get love;

  /// No description provided for @career.
  ///
  /// In en, this message translates to:
  /// **'Career'**
  String get career;

  /// No description provided for @astroDetails.
  ///
  /// In en, this message translates to:
  /// **'Astro Details'**
  String get astroDetails;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get pleaseWait;

  /// No description provided for @horoscope.
  ///
  /// In en, this message translates to:
  /// **'Horoscope'**
  String get horoscope;

  /// No description provided for @panchang.
  ///
  /// In en, this message translates to:
  /// **'Panchang'**
  String get panchang;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Namaste!'**
  String get hi;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning!'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon!'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening!'**
  String get goodEvening;

  /// No description provided for @sacredSolutions.
  ///
  /// In en, this message translates to:
  /// **'Sacred Solutions'**
  String get sacredSolutions;

  /// No description provided for @templeSeva.
  ///
  /// In en, this message translates to:
  /// **'Temple Seva'**
  String get templeSeva;

  /// No description provided for @prasadham.
  ///
  /// In en, this message translates to:
  /// **'Prasadham'**
  String get prasadham;

  /// No description provided for @aarathi.
  ///
  /// In en, this message translates to:
  /// **'Aarathi'**
  String get aarathi;

  /// No description provided for @puja.
  ///
  /// In en, this message translates to:
  /// **'Puja'**
  String get puja;

  /// No description provided for @talkToAstrologer.
  ///
  /// In en, this message translates to:
  /// **'Talk to Astrologer'**
  String get talkToAstrologer;

  /// No description provided for @typeToTalk.
  ///
  /// In en, this message translates to:
  /// **'Type to talk'**
  String get typeToTalk;

  /// No description provided for @wantToChangeRashi.
  ///
  /// In en, this message translates to:
  /// **'Change Rashi '**
  String get wantToChangeRashi;

  /// No description provided for @luckyColor.
  ///
  /// In en, this message translates to:
  /// **'Lucky Color'**
  String get luckyColor;

  /// No description provided for @luckyNumber.
  ///
  /// In en, this message translates to:
  /// **'Lucky Number'**
  String get luckyNumber;

  /// No description provided for @luckyGem.
  ///
  /// In en, this message translates to:
  /// **'Lucky Gem'**
  String get luckyGem;

  /// No description provided for @selectRashi.
  ///
  /// In en, this message translates to:
  /// **'Select a Rashi to view predictions.'**
  String get selectRashi;

  /// No description provided for @noPrediction.
  ///
  /// In en, this message translates to:
  /// **'No prediction available for {currAstroDetail}.'**
  String noPrediction(Object currAstroDetail);

  /// No description provided for @shubhMuhurat.
  ///
  /// In en, this message translates to:
  /// **'Shubh Muhurat'**
  String get shubhMuhurat;

  /// No description provided for @rahuKaal.
  ///
  /// In en, this message translates to:
  /// **'Rahu Kaal'**
  String get rahuKaal;

  /// No description provided for @todaysEvents.
  ///
  /// In en, this message translates to:
  /// **'Today’s Events'**
  String get todaysEvents;

  /// No description provided for @pastEvents.
  ///
  /// In en, this message translates to:
  /// **'Past Events'**
  String get pastEvents;

  /// No description provided for @upcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Events'**
  String get upcomingEvents;

  /// No description provided for @noEvents.
  ///
  /// In en, this message translates to:
  /// **'No events for this date'**
  String get noEvents;

  /// No description provided for @zodiac.
  ///
  /// In en, this message translates to:
  /// **'Zodiac'**
  String get zodiac;

  /// No description provided for @selectYourRashi.
  ///
  /// In en, this message translates to:
  /// **'Select your Rashi'**
  String get selectYourRashi;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @spinBhagyaChakra.
  ///
  /// In en, this message translates to:
  /// **'Spin the Bhagyachakra'**
  String get spinBhagyaChakra;

  /// No description provided for @loremIpsumDolor.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.'**
  String get loremIpsumDolor;

  /// No description provided for @unlockRewards.
  ///
  /// In en, this message translates to:
  /// **'Unlock Sri Mudras & Coupons or reveal what the day holds for you with divine guidance & blessings.'**
  String get unlockRewards;

  /// No description provided for @tryYourLuck.
  ///
  /// In en, this message translates to:
  /// **'Try your luck!'**
  String get tryYourLuck;

  /// No description provided for @getDivineMessage.
  ///
  /// In en, this message translates to:
  /// **'Get a Divine Message'**
  String get getDivineMessage;

  /// No description provided for @chooseCardOrNumber.
  ///
  /// In en, this message translates to:
  /// **'Choose a card or number to uncover the guidance, blessings, or insights the universe has for you'**
  String get chooseCardOrNumber;

  /// No description provided for @auspiciousTiming.
  ///
  /// In en, this message translates to:
  /// **'Auspicious Timing'**
  String get auspiciousTiming;

  /// No description provided for @amrithKaal.
  ///
  /// In en, this message translates to:
  /// **'Amrith Kaal'**
  String get amrithKaal;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @bhramaMuhurat.
  ///
  /// In en, this message translates to:
  /// **'Brahma Muhurth'**
  String get bhramaMuhurat;

  /// No description provided for @inauspiciousTiming.
  ///
  /// In en, this message translates to:
  /// **'Inauspicious Timing'**
  String get inauspiciousTiming;

  /// No description provided for @congratulationsVerifiySucces.
  ///
  /// In en, this message translates to:
  /// **'Verification Successful!'**
  String get congratulationsVerifiySucces;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// No description provided for @orLoginWith.
  ///
  /// In en, this message translates to:
  /// **'-Or Login with-'**
  String get orLoginWith;

  /// No description provided for @agreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to our'**
  String get agreeToTerms;

  /// No description provided for @termsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & conditions'**
  String get termsConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP received on'**
  String get enterOtp;

  /// No description provided for @invalidOtp.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP'**
  String get invalidOtp;

  /// No description provided for @resendOtpIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in'**
  String get resendOtpIn;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtp;

  /// No description provided for @sec.
  ///
  /// In en, this message translates to:
  /// **'Sec'**
  String get sec;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @exploreTempleSeva.
  ///
  /// In en, this message translates to:
  /// **'Book Temple Sevas'**
  String get exploreTempleSeva;

  /// No description provided for @experienceArchanaPooja.
  ///
  /// In en, this message translates to:
  /// **'From archanas to abhishekas \n at temples across India'**
  String get experienceArchanaPooja;

  /// No description provided for @findPurohit.
  ///
  /// In en, this message translates to:
  /// **'Book Purohits Effortlessly'**
  String get findPurohit;

  /// No description provided for @shareDetailsPurohit.
  ///
  /// In en, this message translates to:
  /// **'Language, tradition, and trust \n all matched to your needs.'**
  String get shareDetailsPurohit;

  /// No description provided for @createDaivMandir.
  ///
  /// In en, this message translates to:
  /// **'Create your Daiv Mandir'**
  String get createDaivMandir;

  /// No description provided for @createYourPlayList.
  ///
  /// In en, this message translates to:
  /// **'Create Your PlayList'**
  String get createYourPlayList;

  /// No description provided for @myPlaylist.
  ///
  /// In en, this message translates to:
  /// **'My PlayList'**
  String get myPlaylist;

  /// No description provided for @craftDevotionSpace.
  ///
  /// In en, this message translates to:
  /// **'Build a digital pooja space of your favourite Gods & seek blessings.'**
  String get craftDevotionSpace;

  /// No description provided for @templeShare.
  ///
  /// In en, this message translates to:
  /// **'📢 Discover Temple Services with Temple Share! 📢 \n\nExplore the {temple_name} offerings, including prasad, seva, and donation opportunities. Join divine services and support the temple\'\'s growth! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#TempleServices #SupportTheTemple #DivineGiving'**
  String templeShare(Object temple_name);

  /// No description provided for @getPujaSamagri.
  ///
  /// In en, this message translates to:
  /// **'Order Puja Samagris'**
  String get getPujaSamagri;

  /// No description provided for @findPoojaNeeds.
  ///
  /// In en, this message translates to:
  /// **'One stop shop for all your Pooja \nneeds, delivered with devotion'**
  String get findPoojaNeeds;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @welcomeNextScreen.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the next screen!'**
  String get welcomeNextScreen;

  /// No description provided for @receiveSpiritualBliss.
  ///
  /// In en, this message translates to:
  /// **'Perform rituals offer prayers and get the prasadam.'**
  String get receiveSpiritualBliss;

  /// No description provided for @createTempleSeekBlessings.
  ///
  /// In en, this message translates to:
  /// **'Create your temple and pray to your ishta Devatha.'**
  String get createTempleSeekBlessings;

  /// No description provided for @resumeReading.
  ///
  /// In en, this message translates to:
  /// **'Resume Reading'**
  String get resumeReading;

  /// No description provided for @startReading.
  ///
  /// In en, this message translates to:
  /// **'Start Reading'**
  String get startReading;

  /// No description provided for @aboutBook.
  ///
  /// In en, this message translates to:
  /// **'About Book'**
  String get aboutBook;

  /// No description provided for @page.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get page;

  /// No description provided for @chooseTextSize.
  ///
  /// In en, this message translates to:
  /// **'Choose your desired text size'**
  String get chooseTextSize;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size:'**
  String get fontSize;

  /// No description provided for @small.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get small;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get large;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// No description provided for @continueWatching.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching'**
  String get continueWatching;

  /// No description provided for @noBooksAvailable.
  ///
  /// In en, this message translates to:
  /// **'No books available'**
  String get noBooksAvailable;

  /// No description provided for @tableOfContent.
  ///
  /// In en, this message translates to:
  /// **'Table of Contents'**
  String get tableOfContent;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @removedFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Removed from Favorites'**
  String get removedFromFavorites;

  /// No description provided for @noPostsFound.
  ///
  /// In en, this message translates to:
  /// **'No posts found'**
  String get noPostsFound;

  /// No description provided for @uploadedOn.
  ///
  /// In en, this message translates to:
  /// **'Uploaded on {eventDate}'**
  String uploadedOn(Object eventDate);

  /// No description provided for @eventDate.
  ///
  /// In en, this message translates to:
  /// **'Event date: {DateFormat}'**
  String eventDate(Object DateFormat);

  /// No description provided for @communityInfo.
  ///
  /// In en, this message translates to:
  /// **'Temple Community Info'**
  String get communityInfo;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @muteNotification.
  ///
  /// In en, this message translates to:
  /// **'Mute Notification'**
  String get muteNotification;

  /// No description provided for @leaveChannel.
  ///
  /// In en, this message translates to:
  /// **'Leave Community'**
  String get leaveChannel;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Temple Community'**
  String get community;

  /// No description provided for @communityChannels.
  ///
  /// In en, this message translates to:
  /// **'Temple Community'**
  String get communityChannels;

  /// No description provided for @exploreChannels.
  ///
  /// In en, this message translates to:
  /// **'Explore Channels'**
  String get exploreChannels;

  /// No description provided for @seeMore.
  ///
  /// In en, this message translates to:
  /// **'See More'**
  String get seeMore;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get books;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videos;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show More'**
  String get showMore;

  /// No description provided for @addToBag.
  ///
  /// In en, this message translates to:
  /// **'Add to Bag'**
  String get addToBag;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @pujariExperience.
  ///
  /// In en, this message translates to:
  /// **'Exp {pujariexperience}yrs {pujarilocation}'**
  String pujariExperience(Object pujariexperience, Object pujarilocation);

  /// No description provided for @onwards.
  ///
  /// In en, this message translates to:
  /// **'Onwards'**
  String get onwards;

  /// No description provided for @temples.
  ///
  /// In en, this message translates to:
  /// **'Temples'**
  String get temples;

  /// No description provided for @ratingsWITH.
  ///
  /// In en, this message translates to:
  /// **'{Ratings}Ratings'**
  String ratingsWITH(Object Ratings);

  /// No description provided for @funZone.
  ///
  /// In en, this message translates to:
  /// **'Mythology Games'**
  String get funZone;

  /// No description provided for @memoryMatch.
  ///
  /// In en, this message translates to:
  /// **'Memory Match'**
  String get memoryMatch;

  /// No description provided for @jumbleWords.
  ///
  /// In en, this message translates to:
  /// **'Construct Mantra'**
  String get jumbleWords;

  /// No description provided for @mindfulArcade.
  ///
  /// In en, this message translates to:
  /// **'Meditate Mindfully'**
  String get mindfulArcade;

  /// No description provided for @findTheItems.
  ///
  /// In en, this message translates to:
  /// **'Find the items'**
  String get findTheItems;

  /// No description provided for @testYourSpiritualKnowledge.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Quotient'**
  String get testYourSpiritualKnowledge;

  /// No description provided for @spinNow.
  ///
  /// In en, this message translates to:
  /// **'Spin Now'**
  String get spinNow;

  /// No description provided for @wohooo.
  ///
  /// In en, this message translates to:
  /// **'Great you did it!'**
  String get wohooo;

  /// No description provided for @earnedMudras.
  ///
  /// In en, this message translates to:
  /// **'Earned {val} Sri Mudras!!'**
  String earnedMudras(Object val);

  /// No description provided for @ohNo.
  ///
  /// In en, this message translates to:
  /// **'Oh no !'**
  String get ohNo;

  /// No description provided for @luckNotInFavour.
  ///
  /// In en, this message translates to:
  /// **'Read your today’s Astro and try again tomorrow..'**
  String get luckNotInFavour;

  /// No description provided for @readAstro.
  ///
  /// In en, this message translates to:
  /// **'Read Astro'**
  String get readAstro;

  /// No description provided for @keepItUp.
  ///
  /// In en, this message translates to:
  /// **'Keep it up!!'**
  String get keepItUp;

  /// No description provided for @samagri.
  ///
  /// In en, this message translates to:
  /// **'Samagri'**
  String get samagri;

  /// No description provided for @pujaKit.
  ///
  /// In en, this message translates to:
  /// **'Pooja Kit'**
  String get pujaKit;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon!'**
  String get comingSoon;

  /// No description provided for @filterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category'**
  String get filterByCategory;

  /// No description provided for @singerName.
  ///
  /// In en, this message translates to:
  /// **'Singer name'**
  String get singerName;

  /// No description provided for @helpCentre.
  ///
  /// In en, this message translates to:
  /// **'Help Centre'**
  String get helpCentre;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @raiseAnIssue.
  ///
  /// In en, this message translates to:
  /// **'Raise an issue'**
  String get raiseAnIssue;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'FAQs'**
  String get faqs;

  /// No description provided for @paymentIssues.
  ///
  /// In en, this message translates to:
  /// **'Payment Issues'**
  String get paymentIssues;

  /// No description provided for @orderRelatedIssues.
  ///
  /// In en, this message translates to:
  /// **'Order related Issues'**
  String get orderRelatedIssues;

  /// No description provided for @reportIssue.
  ///
  /// In en, this message translates to:
  /// **'Report issue'**
  String get reportIssue;

  /// No description provided for @thankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get thankYou;

  /// No description provided for @issueReported.
  ///
  /// In en, this message translates to:
  /// **'Your issue has been noted and will be\n resolved within 48 hours'**
  String get issueReported;

  /// No description provided for @failedToSaveReport.
  ///
  /// In en, this message translates to:
  /// **'Failed to save your issue report. Please try again'**
  String get failedToSaveReport;

  /// No description provided for @pleaseSelectAnIssue.
  ///
  /// In en, this message translates to:
  /// **'Please select an issue'**
  String get pleaseSelectAnIssue;

  /// No description provided for @reportAnIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get reportAnIssue;

  /// No description provided for @pleaseSelectReason.
  ///
  /// In en, this message translates to:
  /// **'Please select a reason'**
  String get pleaseSelectReason;

  /// No description provided for @noAnswer.
  ///
  /// In en, this message translates to:
  /// **'No Answer'**
  String get noAnswer;

  /// No description provided for @noFaqsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No FAQs available.'**
  String get noFaqsAvailable;

  /// No description provided for @noRaisedIssues.
  ///
  /// In en, this message translates to:
  /// **'No Raised Issues available.'**
  String get noRaisedIssues;

  /// No description provided for @lookingForBlessings.
  ///
  /// In en, this message translates to:
  /// **'Looking for blessings'**
  String get lookingForBlessings;

  /// No description provided for @bookASeva.
  ///
  /// In en, this message translates to:
  /// **'Book a Seva at the temple of your choice, anytime anywhere!'**
  String get bookASeva;

  /// No description provided for @exploreSevaBooking.
  ///
  /// In en, this message translates to:
  /// **'Explore Seva Booking'**
  String get exploreSevaBooking;

  /// No description provided for @dontLetDistanceStopDevotion.
  ///
  /// In en, this message translates to:
  /// **'Don’t let distance stop your devotion – Start each day with pooja and blessings.'**
  String get dontLetDistanceStopDevotion;

  /// No description provided for @viewYourDaivMandir.
  ///
  /// In en, this message translates to:
  /// **'View Your Daiv Mandir'**
  String get viewYourDaivMandir;

  /// No description provided for @createYourDaivMandir.
  ///
  /// In en, this message translates to:
  /// **'Create Your Daiv Mandir'**
  String get createYourDaivMandir;

  /// No description provided for @createPlayList.
  ///
  /// In en, this message translates to:
  /// **'Create PlayList'**
  String get createPlayList;

  /// No description provided for @tryNow.
  ///
  /// In en, this message translates to:
  /// **'Try Now'**
  String get tryNow;

  /// No description provided for @divineMessage.
  ///
  /// In en, this message translates to:
  /// **'sacred arcade'**
  String get divineMessage;

  /// No description provided for @tapToUncoverDivineMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap to uncover your divine message'**
  String get tapToUncoverDivineMessage;

  /// No description provided for @bhagyaChakra.
  ///
  /// In en, this message translates to:
  /// **'Bhagyachakra'**
  String get bhagyaChakra;

  /// No description provided for @yourLuckySpin.
  ///
  /// In en, this message translates to:
  /// **'Your lucky spin is just a click away!'**
  String get yourLuckySpin;

  /// No description provided for @readyToBePillar.
  ///
  /// In en, this message translates to:
  /// **'Ready to Be a Seva Karyakarta?'**
  String get readyToBePillar;

  /// No description provided for @bringTempleCloser.
  ///
  /// In en, this message translates to:
  /// **'Get Sevas done on behalf of devotees with DAIV, join our spiritual platform as a Purohit or Seva Karyakarta and offer your services to devotees.'**
  String get bringTempleCloser;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Register Now!'**
  String get registerNow;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @pleaseSelectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Please select your preferred language'**
  String get pleaseSelectLanguage;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @astro.
  ///
  /// In en, this message translates to:
  /// **'Astro'**
  String get astro;

  /// No description provided for @mesevadia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get mesevadia;

  /// No description provided for @seva.
  ///
  /// In en, this message translates to:
  /// **'Seva'**
  String get seva;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @chapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter {ChapterNumber}'**
  String chapterNumber(Object ChapterNumber);

  /// No description provided for @dailyMix.
  ///
  /// In en, this message translates to:
  /// **'Daily mix'**
  String get dailyMix;

  /// No description provided for @artist.
  ///
  /// In en, this message translates to:
  /// **'Artist: {singerName}'**
  String artist(Object singerName);

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @newLabel.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newLabel;

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @noNotification.
  ///
  /// In en, this message translates to:
  /// **'No notification'**
  String get noNotification;

  /// No description provided for @emailSent.
  ///
  /// In en, this message translates to:
  /// **'Email sent.'**
  String get emailSent;

  /// No description provided for @emailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'EMAIL_NOT_VERIFIED'**
  String get emailNotVerified;

  /// No description provided for @emailVerified.
  ///
  /// In en, this message translates to:
  /// **'EMAIL_VERIFIED'**
  String get emailVerified;

  /// No description provided for @otpVerified.
  ///
  /// In en, this message translates to:
  /// **'OTP Verified!'**
  String get otpVerified;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number*'**
  String get phoneNumber;

  /// No description provided for @changeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change Number'**
  String get changeNumber;

  /// No description provided for @emailId.
  ///
  /// In en, this message translates to:
  /// **'Email ID'**
  String get emailId;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @updated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updated;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Your profile updated successfully.'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @failedToUpdateProfile.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile.'**
  String get failedToUpdateProfile;

  /// No description provided for @successfullyCaps.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get successfullyCaps;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @generalUsers.
  ///
  /// In en, this message translates to:
  /// **'General Users'**
  String get generalUsers;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @unFollow.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unFollow;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @mudrasHistory.
  ///
  /// In en, this message translates to:
  /// **' Sri Mudras History'**
  String get mudrasHistory;

  /// No description provided for @noHistoryAvailable.
  ///
  /// In en, this message translates to:
  /// **'No history available'**
  String get noHistoryAvailable;

  /// No description provided for @myOrder.
  ///
  /// In en, this message translates to:
  /// **'My Order'**
  String get myOrder;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @experienceYears.
  ///
  /// In en, this message translates to:
  /// **'Experience \${experience}'**
  String experienceYears(Object experience);

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating \${rating}'**
  String rating(Object rating);

  /// No description provided for @orderId.
  ///
  /// In en, this message translates to:
  /// **'Order ID \${orderid}'**
  String orderId(Object orderid);

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @itemCancelledRefund.
  ///
  /// In en, this message translates to:
  /// **'Item Cancelled - Refund Successful'**
  String get itemCancelledRefund;

  /// No description provided for @rateUs.
  ///
  /// In en, this message translates to:
  /// **'Rate us'**
  String get rateUs;

  /// No description provided for @chatWithUs.
  ///
  /// In en, this message translates to:
  /// **'Chat with us'**
  String get chatWithUs;

  /// No description provided for @pujaPurpose.
  ///
  /// In en, this message translates to:
  /// **'Pooja Purpose'**
  String get pujaPurpose;

  /// No description provided for @pujaSamagri.
  ///
  /// In en, this message translates to:
  /// **'Pooja Samagri'**
  String get pujaSamagri;

  /// No description provided for @downloadSamagriList.
  ///
  /// In en, this message translates to:
  /// **'Download Samagri List'**
  String get downloadSamagriList;

  /// No description provided for @bookedPoojari.
  ///
  /// In en, this message translates to:
  /// **'Booked Poojari'**
  String get bookedPoojari;

  /// No description provided for @sevaDetails.
  ///
  /// In en, this message translates to:
  /// **'Seva Details'**
  String get sevaDetails;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @pujariPrice.
  ///
  /// In en, this message translates to:
  /// **'Pujari Remuneration'**
  String get pujariPrice;

  /// No description provided for @poojaItems.
  ///
  /// In en, this message translates to:
  /// **'Pooja Items'**
  String get poojaItems;

  /// No description provided for @tax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get tax;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @downloadReceipt.
  ///
  /// In en, this message translates to:
  /// **'Download Receipt.'**
  String get downloadReceipt;

  /// No description provided for @addClips.
  ///
  /// In en, this message translates to:
  /// **'Add Clips'**
  String get addClips;

  /// No description provided for @myMudras.
  ///
  /// In en, this message translates to:
  /// **'My Daiv Mudras:{coinsCount}'**
  String myMudras(Object coinsCount);

  /// No description provided for @daivMudras.
  ///
  /// In en, this message translates to:
  /// **'Daiv Mudras:{coinsCount}'**
  String daivMudras(Object coinsCount);

  /// No description provided for @myFollowers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get myFollowers;

  /// No description provided for @myFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get myFollowing;

  /// No description provided for @myDonations.
  ///
  /// In en, this message translates to:
  /// **'My Donations'**
  String get myDonations;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @areYouSureLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to Logout?'**
  String get areYouSureLogout;

  /// No description provided for @enterOtpReceived.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP received on {countryCode} {phoneNumber}'**
  String enterOtpReceived(Object countryCode, Object phoneNumber);

  /// No description provided for @invalidOtpPTA.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP. Please try again.'**
  String get invalidOtpPTA;

  /// No description provided for @addShan.
  ///
  /// In en, this message translates to:
  /// **'Add Shan'**
  String get addShan;

  /// No description provided for @pujari.
  ///
  /// In en, this message translates to:
  /// **'Pujari'**
  String get pujari;

  /// No description provided for @billing.
  ///
  /// In en, this message translates to:
  /// **'Billing.'**
  String get billing;

  /// No description provided for @redeem50Mudras.
  ///
  /// In en, this message translates to:
  /// **'Redeem 50 Sri Mudras'**
  String get redeem50Mudras;

  /// No description provided for @onlinePujaLinkDetails.
  ///
  /// In en, this message translates to:
  /// **'Your online pooja link & pujari contact details will be shared post-checkout.'**
  String get onlinePujaLinkDetails;

  /// No description provided for @billSummary.
  ///
  /// In en, this message translates to:
  /// **'Bill Summary'**
  String get billSummary;

  /// No description provided for @proceedToCheckout.
  ///
  /// In en, this message translates to:
  /// **'Proceed to Checkout'**
  String get proceedToCheckout;

  /// No description provided for @selectPujaDateTime.
  ///
  /// In en, this message translates to:
  /// **'Select pooja Date/Time'**
  String get selectPujaDateTime;

  /// No description provided for @selectCaste.
  ///
  /// In en, this message translates to:
  /// **'Select Caste'**
  String get selectCaste;

  /// No description provided for @caste.
  ///
  /// In en, this message translates to:
  /// **'Caste'**
  String get caste;

  /// No description provided for @selectState.
  ///
  /// In en, this message translates to:
  /// **'Select State'**
  String get selectState;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @selectPujaMode.
  ///
  /// In en, this message translates to:
  /// **'Select Pooja Mode'**
  String get selectPujaMode;

  /// No description provided for @onlineOffline.
  ///
  /// In en, this message translates to:
  /// **'Online/Offline'**
  String get onlineOffline;

  /// No description provided for @selectPujari.
  ///
  /// In en, this message translates to:
  /// **'Select Pujari'**
  String get selectPujari;

  /// No description provided for @explorePujaTypes.
  ///
  /// In en, this message translates to:
  /// **'Explore pooja types and book purohit'**
  String get explorePujaTypes;

  /// No description provided for @photosVideos.
  ///
  /// In en, this message translates to:
  /// **'Photos & Videos'**
  String get photosVideos;

  /// No description provided for @choosePreference.
  ///
  /// In en, this message translates to:
  /// **'Choose Preference'**
  String get choosePreference;

  /// No description provided for @recommendedPujaSamagri.
  ///
  /// In en, this message translates to:
  /// **'Recommended pooja Samagri'**
  String get recommendedPujaSamagri;

  /// No description provided for @youPay.
  ///
  /// In en, this message translates to:
  /// **'You Pay'**
  String get youPay;

  /// No description provided for @validateSelection.
  ///
  /// In en, this message translates to:
  /// **'Validate Selection'**
  String get validateSelection;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @keepANote.
  ///
  /// In en, this message translates to:
  /// **'Keep a note:'**
  String get keepANote;

  /// No description provided for @bhaglamukhiPoojaHavan.
  ///
  /// In en, this message translates to:
  /// **'Bhaglamukhi Pooja Havan'**
  String get bhaglamukhiPoojaHavan;

  /// No description provided for @addSpecialPujaInstructions.
  ///
  /// In en, this message translates to:
  /// **'Add special pooja instructions'**
  String get addSpecialPujaInstructions;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @rituals.
  ///
  /// In en, this message translates to:
  /// **'Rituals'**
  String get rituals;

  /// No description provided for @languages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languages;

  /// No description provided for @religiousSpec.
  ///
  /// In en, this message translates to:
  /// **'Religious Spec'**
  String get religiousSpec;

  /// No description provided for @pujaMode.
  ///
  /// In en, this message translates to:
  /// **'Pooja Mode'**
  String get pujaMode;

  /// No description provided for @discounts.
  ///
  /// In en, this message translates to:
  /// **'Discounts'**
  String get discounts;

  /// No description provided for @ratings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get ratings;

  /// No description provided for @wealth.
  ///
  /// In en, this message translates to:
  /// **'Wealth'**
  String get wealth;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @rigveda.
  ///
  /// In en, this message translates to:
  /// **'Rigveda'**
  String get rigveda;

  /// No description provided for @samaveda.
  ///
  /// In en, this message translates to:
  /// **'Samaveda'**
  String get samaveda;

  /// No description provided for @yajurveda.
  ///
  /// In en, this message translates to:
  /// **'Yajurveda'**
  String get yajurveda;

  /// No description provided for @atharvaveda.
  ///
  /// In en, this message translates to:
  /// **'Atharvaveda'**
  String get atharvaveda;

  /// No description provided for @percent50AndAbove.
  ///
  /// In en, this message translates to:
  /// **'50% & above'**
  String get percent50AndAbove;

  /// No description provided for @percent40AndAbove.
  ///
  /// In en, this message translates to:
  /// **'40% & above'**
  String get percent40AndAbove;

  /// No description provided for @percent30AndAbove.
  ///
  /// In en, this message translates to:
  /// **'30% & above'**
  String get percent30AndAbove;

  /// No description provided for @percent20AndAbove.
  ///
  /// In en, this message translates to:
  /// **'20% & above'**
  String get percent20AndAbove;

  /// No description provided for @percent10AndAbove.
  ///
  /// In en, this message translates to:
  /// **'10% & above'**
  String get percent10AndAbove;

  /// No description provided for @above10Years.
  ///
  /// In en, this message translates to:
  /// **'Above 10 years'**
  String get above10Years;

  /// No description provided for @exp7To10Years.
  ///
  /// In en, this message translates to:
  /// **'7-10 years'**
  String get exp7To10Years;

  /// No description provided for @exp5To7Years.
  ///
  /// In en, this message translates to:
  /// **'5-7 years'**
  String get exp5To7Years;

  /// No description provided for @exp3To5Years.
  ///
  /// In en, this message translates to:
  /// **'3-5 years'**
  String get exp3To5Years;

  /// No description provided for @exp1Year.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get exp1Year;

  /// No description provided for @sandhyaVandanam.
  ///
  /// In en, this message translates to:
  /// **'Sandhya Vandanam'**
  String get sandhyaVandanam;

  /// No description provided for @festivalRelatedPuja.
  ///
  /// In en, this message translates to:
  /// **'Festival Related Puja'**
  String get festivalRelatedPuja;

  /// No description provided for @lifeEventBirthNamingCeremonies.
  ///
  /// In en, this message translates to:
  /// **'Life Event - Birth/Naming Ceremonies'**
  String get lifeEventBirthNamingCeremonies;

  /// No description provided for @lifeEventMarriageCeremonies.
  ///
  /// In en, this message translates to:
  /// **'Life Event - Marriage Ceremonies'**
  String get lifeEventMarriageCeremonies;

  /// No description provided for @lifeEventDeathRituals.
  ///
  /// In en, this message translates to:
  /// **'Life Event - Death Rituals'**
  String get lifeEventDeathRituals;

  /// No description provided for @specialPujasHealthRelated.
  ///
  /// In en, this message translates to:
  /// **'Special Poojas - Health Related'**
  String get specialPujasHealthRelated;

  /// No description provided for @specialPujasWealthRelated.
  ///
  /// In en, this message translates to:
  /// **'Special Poojas - Wealth Related'**
  String get specialPujasWealthRelated;

  /// No description provided for @specialPujasCorporateEvents.
  ///
  /// In en, this message translates to:
  /// **'Special Poojas - Corporate Events'**
  String get specialPujasCorporateEvents;

  /// No description provided for @ganeshPuja.
  ///
  /// In en, this message translates to:
  /// **'Ganesh Poojas'**
  String get ganeshPuja;

  /// No description provided for @navagrahaPuja.
  ///
  /// In en, this message translates to:
  /// **'Navagraha Poojas'**
  String get navagrahaPuja;

  /// No description provided for @diwaliPuja.
  ///
  /// In en, this message translates to:
  /// **'Diwali Poojas'**
  String get diwaliPuja;

  /// No description provided for @holiPuja.
  ///
  /// In en, this message translates to:
  /// **'Holi Poojas'**
  String get holiPuja;

  /// No description provided for @dussehraPuja.
  ///
  /// In en, this message translates to:
  /// **'Dussehra Poojas'**
  String get dussehraPuja;

  /// No description provided for @namakaran.
  ///
  /// In en, this message translates to:
  /// **'Namakaran'**
  String get namakaran;

  /// No description provided for @annaprashan.
  ///
  /// In en, this message translates to:
  /// **'Annaprashan'**
  String get annaprashan;

  /// No description provided for @vivahPuja.
  ///
  /// In en, this message translates to:
  /// **'Vivah'**
  String get vivahPuja;

  /// No description provided for @saptapadi.
  ///
  /// In en, this message translates to:
  /// **'Saptapadi'**
  String get saptapadi;

  /// No description provided for @shraddha.
  ///
  /// In en, this message translates to:
  /// **'Shraddha'**
  String get shraddha;

  /// No description provided for @tarpan.
  ///
  /// In en, this message translates to:
  /// **'Tarpan'**
  String get tarpan;

  /// No description provided for @textCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Text copied to clipboard!'**
  String get textCopiedToClipboard;

  /// No description provided for @navagrahaShanti.
  ///
  /// In en, this message translates to:
  /// **'Navagraha Shanti'**
  String get navagrahaShanti;

  /// No description provided for @dhanvantriPuja.
  ///
  /// In en, this message translates to:
  /// **'Dhanvantri Poojas'**
  String get dhanvantriPuja;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @newArrivals.
  ///
  /// In en, this message translates to:
  /// **'New Arrivals'**
  String get newArrivals;

  /// No description provided for @customerRating.
  ///
  /// In en, this message translates to:
  /// **'Customer Rating'**
  String get customerRating;

  /// No description provided for @seeProfile.
  ///
  /// In en, this message translates to:
  /// **'See Profile'**
  String get seeProfile;

  /// No description provided for @luckNotInYourFavour.
  ///
  /// In en, this message translates to:
  /// **'Read your today’s Astro and try again tomorrow.'**
  String get luckNotInYourFavour;

  /// No description provided for @niceJob.
  ///
  /// In en, this message translates to:
  /// **'Nice job'**
  String get niceJob;

  /// No description provided for @tryAgainE.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgainE;

  /// No description provided for @oopsTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Not the right time. Don\'\'t worry, try again!'**
  String get oopsTryAgain;

  /// No description provided for @tryAgainF.
  ///
  /// In en, this message translates to:
  /// **'Try Again!!'**
  String get tryAgainF;

  /// No description provided for @wohoooo.
  ///
  /// In en, this message translates to:
  /// **'Wohooo!'**
  String get wohoooo;

  /// No description provided for @oopsText.
  ///
  /// In en, this message translates to:
  /// **'Oops! Not quite right this time. Don\'\'t worry, try again!'**
  String get oopsText;

  /// No description provided for @noRewardsThisTime.
  ///
  /// In en, this message translates to:
  /// **'No rewards this time! Read your astro of the day, Come back tomorrow and spin again'**
  String get noRewardsThisTime;

  /// No description provided for @goodTry.
  ///
  /// In en, this message translates to:
  /// **'Good try!'**
  String get goodTry;

  /// No description provided for @congratulationsLuckInYourFavour.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Luck is in your favour today.'**
  String get congratulationsLuckInYourFavour;

  /// No description provided for @playGames.
  ///
  /// In en, this message translates to:
  /// **'Play Games'**
  String get playGames;

  /// No description provided for @quiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// No description provided for @quizTheBrainBattle.
  ///
  /// In en, this message translates to:
  /// **' Mythology Quiz: The Brain Battle'**
  String get quizTheBrainBattle;

  /// No description provided for @testYourKnowledge.
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge and win Sri Mudras!'**
  String get testYourKnowledge;

  /// No description provided for @comeBackForNextQuiz.
  ///
  /// In en, this message translates to:
  /// **'Come back for your next Quiz in:'**
  String get comeBackForNextQuiz;

  /// No description provided for @playNow.
  ///
  /// In en, this message translates to:
  /// **'Play now !'**
  String get playNow;

  /// No description provided for @noQuizForToday.
  ///
  /// In en, this message translates to:
  /// **'No quiz for today!'**
  String get noQuizForToday;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @uploadedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Uploaded Successfully!'**
  String get uploadedSuccessfully;

  /// No description provided for @chooseAartiSong.
  ///
  /// In en, this message translates to:
  /// **'Choose Aarti Song'**
  String get chooseAartiSong;

  /// No description provided for @songAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Song Added Successfully'**
  String get songAddedSuccessfully;

  /// No description provided for @songAlreadyexist.
  ///
  /// In en, this message translates to:
  /// **'Song Already Exist'**
  String get songAlreadyexist;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// No description provided for @omJaiJagadhish.
  ///
  /// In en, this message translates to:
  /// **'Om Jai Jagadish'**
  String get omJaiJagadhish;

  /// No description provided for @newReel.
  ///
  /// In en, this message translates to:
  /// **'New Reel'**
  String get newReel;

  /// No description provided for @writeACaption.
  ///
  /// In en, this message translates to:
  /// **'Write a Caption'**
  String get writeACaption;

  /// No description provided for @recordingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Recording in progress...'**
  String get recordingInProgress;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload.'**
  String get upload;

  /// No description provided for @clips.
  ///
  /// In en, this message translates to:
  /// **'Clips'**
  String get clips;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @pleaseEnterYourInformation.
  ///
  /// In en, this message translates to:
  /// **'Please enter your information'**
  String get pleaseEnterYourInformation;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter Name*'**
  String get enterName;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth*'**
  String get dateOfBirth;

  /// No description provided for @emailIdStar.
  ///
  /// In en, this message translates to:
  /// **'Email ID*'**
  String get emailIdStar;

  /// No description provided for @selectGender.
  ///
  /// In en, this message translates to:
  /// **'Select Gender*'**
  String get selectGender;

  /// No description provided for @exploreTemple.
  ///
  /// In en, this message translates to:
  /// **'Explore Temple'**
  String get exploreTemple;

  /// No description provided for @hundiPetti.
  ///
  /// In en, this message translates to:
  /// **'Hundi/Daan Pethi'**
  String get hundiPetti;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goToHome;

  /// No description provided for @checkOut.
  ///
  /// In en, this message translates to:
  /// **'Check Out'**
  String get checkOut;

  /// No description provided for @check.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get check;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @donation.
  ///
  /// In en, this message translates to:
  /// **'Donation'**
  String get donation;

  /// No description provided for @minimumAmountDonation.
  ///
  /// In en, this message translates to:
  /// **'Minimum amount - ₹{minimumAmount}'**
  String minimumAmountDonation(Object minimumAmount);

  /// No description provided for @youEarnedMudras.
  ///
  /// In en, this message translates to:
  /// **'You earned {coins}'**
  String youEarnedMudras(Object coins, Object val);

  /// No description provided for @sevaOrderSuccess.
  ///
  /// In en, this message translates to:
  /// **'Seva Order Success'**
  String get sevaOrderSuccess;

  /// No description provided for @mudrasOn.
  ///
  /// In en, this message translates to:
  /// **'Sri Mudras on'**
  String get mudrasOn;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @donateWithDevotion.
  ///
  /// In en, this message translates to:
  /// **'Donate with Devotion'**
  String get donateWithDevotion;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @downloadCertificate.
  ///
  /// In en, this message translates to:
  /// **'Download Certificate'**
  String get downloadCertificate;

  /// No description provided for @filteredTemples.
  ///
  /// In en, this message translates to:
  /// **'Filtered Temples'**
  String get filteredTemples;

  /// No description provided for @enterDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter Details'**
  String get enterDetails;

  /// No description provided for @grams.
  ///
  /// In en, this message translates to:
  /// **'grams'**
  String get grams;

  /// No description provided for @selectDeity.
  ///
  /// In en, this message translates to:
  /// **'Select Deity'**
  String get selectDeity;

  /// No description provided for @selectDonation.
  ///
  /// In en, this message translates to:
  /// **'Select Donation'**
  String get selectDonation;

  /// No description provided for @donationCampaign.
  ///
  /// In en, this message translates to:
  /// **'DONATION_CAMPAIGN'**
  String get donationCampaign;

  /// No description provided for @selectPrasadham.
  ///
  /// In en, this message translates to:
  /// **'Select Prasada'**
  String get selectPrasadham;

  /// No description provided for @selectSeva.
  ///
  /// In en, this message translates to:
  /// **'Select Seva'**
  String get selectSeva;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose Date'**
  String get chooseDate;

  /// No description provided for @selectSevaDate.
  ///
  /// In en, this message translates to:
  /// **'Select Seva'**
  String get selectSevaDate;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave Community'**
  String get leave;

  /// No description provided for @channelJoined.
  ///
  /// In en, this message translates to:
  /// **'Channel Joined.'**
  String get channelJoined;

  /// No description provided for @channelLeft.
  ///
  /// In en, this message translates to:
  /// **'Channel Left'**
  String get channelLeft;

  /// No description provided for @checkDelivery.
  ///
  /// In en, this message translates to:
  /// **'Check Delivery'**
  String get checkDelivery;

  /// No description provided for @enterPincode.
  ///
  /// In en, this message translates to:
  /// **'Enter Pincode'**
  String get enterPincode;

  /// No description provided for @expectedDeliveryIn5to6Days.
  ///
  /// In en, this message translates to:
  /// **'Expected delivery in 5-6 days'**
  String get expectedDeliveryIn5to6Days;

  /// No description provided for @expectedDeliveryIn7to8Days.
  ///
  /// In en, this message translates to:
  /// **'Expected delivery in 7-8 days'**
  String get expectedDeliveryIn7to8Days;

  /// No description provided for @addMore.
  ///
  /// In en, this message translates to:
  /// **'Add more'**
  String get addMore;

  /// No description provided for @yourKindnessFuelsDevotion.
  ///
  /// In en, this message translates to:
  /// **'Your Kindness Fuels Devotion'**
  String get yourKindnessFuelsDevotion;

  /// No description provided for @ashwini.
  ///
  /// In en, this message translates to:
  /// **'Ashwini'**
  String get ashwini;

  /// No description provided for @bharani.
  ///
  /// In en, this message translates to:
  /// **'Bharani'**
  String get bharani;

  /// No description provided for @kritika.
  ///
  /// In en, this message translates to:
  /// **'Krittika'**
  String get kritika;

  /// No description provided for @rohini.
  ///
  /// In en, this message translates to:
  /// **'Rohini'**
  String get rohini;

  /// No description provided for @mrigashira.
  ///
  /// In en, this message translates to:
  /// **'Mrigashira'**
  String get mrigashira;

  /// No description provided for @ardra.
  ///
  /// In en, this message translates to:
  /// **'Ardra'**
  String get ardra;

  /// No description provided for @punarvasu.
  ///
  /// In en, this message translates to:
  /// **'Punarvasu'**
  String get punarvasu;

  /// No description provided for @pushya.
  ///
  /// In en, this message translates to:
  /// **'Pushya'**
  String get pushya;

  /// No description provided for @ashlesha.
  ///
  /// In en, this message translates to:
  /// **'Ashlesha'**
  String get ashlesha;

  /// No description provided for @magha.
  ///
  /// In en, this message translates to:
  /// **'Magha'**
  String get magha;

  /// No description provided for @purvaPhalguni.
  ///
  /// In en, this message translates to:
  /// **'Purva Phalguni'**
  String get purvaPhalguni;

  /// No description provided for @uttaraPhalguni.
  ///
  /// In en, this message translates to:
  /// **'Uttara Phalguni'**
  String get uttaraPhalguni;

  /// No description provided for @hasta.
  ///
  /// In en, this message translates to:
  /// **'Hasta'**
  String get hasta;

  /// No description provided for @chitra.
  ///
  /// In en, this message translates to:
  /// **'Chitra'**
  String get chitra;

  /// No description provided for @svati.
  ///
  /// In en, this message translates to:
  /// **'Svati'**
  String get svati;

  /// No description provided for @vishakha.
  ///
  /// In en, this message translates to:
  /// **'Vishakha'**
  String get vishakha;

  /// No description provided for @anuradha.
  ///
  /// In en, this message translates to:
  /// **'Anuradha'**
  String get anuradha;

  /// No description provided for @jyeshtha.
  ///
  /// In en, this message translates to:
  /// **'Jyeshtha'**
  String get jyeshtha;

  /// No description provided for @mula.
  ///
  /// In en, this message translates to:
  /// **'Mula'**
  String get mula;

  /// No description provided for @purvaAshadha.
  ///
  /// In en, this message translates to:
  /// **'Purva Ashadha'**
  String get purvaAshadha;

  /// No description provided for @uttaraAshadha.
  ///
  /// In en, this message translates to:
  /// **'Uttara Ashadha'**
  String get uttaraAshadha;

  /// No description provided for @sharavana.
  ///
  /// In en, this message translates to:
  /// **'Sharavana'**
  String get sharavana;

  /// No description provided for @dhanishta.
  ///
  /// In en, this message translates to:
  /// **'Dhanishta'**
  String get dhanishta;

  /// No description provided for @shathabhisha.
  ///
  /// In en, this message translates to:
  /// **'Shathabhisha'**
  String get shathabhisha;

  /// No description provided for @purvaBhadrapada.
  ///
  /// In en, this message translates to:
  /// **'Purva Bhadrapada'**
  String get purvaBhadrapada;

  /// No description provided for @uttaraBhadrapada.
  ///
  /// In en, this message translates to:
  /// **'Uttara Bhadrapada'**
  String get uttaraBhadrapada;

  /// No description provided for @addressAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Address added successfully'**
  String get addressAddedSuccessfully;

  /// No description provided for @addressUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Address updated successfully'**
  String get addressUpdatedSuccessfully;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong!'**
  String get somethingWentWrong;

  /// No description provided for @revati.
  ///
  /// In en, this message translates to:
  /// **'Revati'**
  String get revati;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get enterPhoneNumber;

  /// No description provided for @maximum5PeopleCanBeAdded.
  ///
  /// In en, this message translates to:
  /// **'Maximum 5 people can be added'**
  String get maximum5PeopleCanBeAdded;

  /// No description provided for @addedToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Added to Favorites'**
  String get addedToFavorites;

  /// No description provided for @addMorePeople.
  ///
  /// In en, this message translates to:
  /// **'+add more'**
  String get addMorePeople;

  /// No description provided for @pleaseEnterYourAddressForPrasad.
  ///
  /// In en, this message translates to:
  /// **'Please enter your address for the prasad'**
  String get pleaseEnterYourAddressForPrasad;

  /// No description provided for @addressIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Address is required'**
  String get addressIsRequired;

  /// No description provided for @videoOfTheSevaWillBeSentToThisWhatsappNumber.
  ///
  /// In en, this message translates to:
  /// **'Video of the puja will be sent to this whatsApp number'**
  String get videoOfTheSevaWillBeSentToThisWhatsappNumber;

  /// No description provided for @paymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Payment Details'**
  String get paymentDetails;

  /// No description provided for @hundi.
  ///
  /// In en, this message translates to:
  /// **'Hundi'**
  String get hundi;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @redeemMudras.
  ///
  /// In en, this message translates to:
  /// **'Redeem Sri Mudras'**
  String get redeemMudras;

  /// No description provided for @subtotalInclusiveTax.
  ///
  /// In en, this message translates to:
  /// **'Subtotal (inclusive of tax)'**
  String get subtotalInclusiveTax;

  /// No description provided for @shippingCharges.
  ///
  /// In en, this message translates to:
  /// **'Shipping Charges'**
  String get shippingCharges;

  /// No description provided for @oneKg.
  ///
  /// In en, this message translates to:
  /// **'1 Kg'**
  String get oneKg;

  /// No description provided for @minimumAmount800.
  ///
  /// In en, this message translates to:
  /// **'Minimum amount - ₹800'**
  String get minimumAmount800;

  /// No description provided for @templeDescription.
  ///
  /// In en, this message translates to:
  /// **'Description: The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too'**
  String get templeDescription;

  /// No description provided for @donate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get donate;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join Community'**
  String get join;

  /// No description provided for @justjoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get justjoin;

  /// No description provided for @prasadam.
  ///
  /// In en, this message translates to:
  /// **'Prasadam'**
  String get prasadam;

  /// No description provided for @daan.
  ///
  /// In en, this message translates to:
  /// **'Daan'**
  String get daan;

  /// No description provided for @dosha.
  ///
  /// In en, this message translates to:
  /// **'Dosha'**
  String get dosha;

  /// No description provided for @states.
  ///
  /// In en, this message translates to:
  /// **'States'**
  String get states;

  /// No description provided for @purpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get purpose;

  /// No description provided for @deity.
  ///
  /// In en, this message translates to:
  /// **'Deity'**
  String get deity;

  /// No description provided for @ladoo.
  ///
  /// In en, this message translates to:
  /// **'Ladoo'**
  String get ladoo;

  /// No description provided for @chakli.
  ///
  /// In en, this message translates to:
  /// **'Chakli'**
  String get chakli;

  /// No description provided for @tamarindRice.
  ///
  /// In en, this message translates to:
  /// **'Tamarind Rice'**
  String get tamarindRice;

  /// No description provided for @pongal.
  ///
  /// In en, this message translates to:
  /// **'Pongal'**
  String get pongal;

  /// No description provided for @boondi.
  ///
  /// In en, this message translates to:
  /// **'Boondi'**
  String get boondi;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// No description provided for @foodDonation.
  ///
  /// In en, this message translates to:
  /// **'Food Donation'**
  String get foodDonation;

  /// No description provided for @templeConstruction.
  ///
  /// In en, this message translates to:
  /// **'Temple Construction'**
  String get templeConstruction;

  /// No description provided for @volunteer.
  ///
  /// In en, this message translates to:
  /// **'Volunteer'**
  String get volunteer;

  /// No description provided for @cleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get cleaning;

  /// No description provided for @cooking.
  ///
  /// In en, this message translates to:
  /// **'Cooking'**
  String get cooking;

  /// No description provided for @nagaDosha.
  ///
  /// In en, this message translates to:
  /// **'Naga Dosha'**
  String get nagaDosha;

  /// No description provided for @rahuDosha.
  ///
  /// In en, this message translates to:
  /// **'Rahu Dosha'**
  String get rahuDosha;

  /// No description provided for @ketuDosha.
  ///
  /// In en, this message translates to:
  /// **'Ketu Dosha'**
  String get ketuDosha;

  /// No description provided for @tamilNadu.
  ///
  /// In en, this message translates to:
  /// **'Tamil Nadu'**
  String get tamilNadu;

  /// No description provided for @karnataka.
  ///
  /// In en, this message translates to:
  /// **'Karnataka'**
  String get karnataka;

  /// No description provided for @kerala.
  ///
  /// In en, this message translates to:
  /// **'Kerala'**
  String get kerala;

  /// No description provided for @andhraPradesh.
  ///
  /// In en, this message translates to:
  /// **'Andhra Pradesh'**
  String get andhraPradesh;

  /// No description provided for @marriage.
  ///
  /// In en, this message translates to:
  /// **'Marriage'**
  String get marriage;

  /// No description provided for @lakshmi.
  ///
  /// In en, this message translates to:
  /// **'Lakshmi'**
  String get lakshmi;

  /// No description provided for @ganesh.
  ///
  /// In en, this message translates to:
  /// **'Ganesh'**
  String get ganesh;

  /// No description provided for @shiva.
  ///
  /// In en, this message translates to:
  /// **'Shiva'**
  String get shiva;

  /// No description provided for @percent10Off.
  ///
  /// In en, this message translates to:
  /// **'10% off'**
  String get percent10Off;

  /// No description provided for @percent20Off.
  ///
  /// In en, this message translates to:
  /// **'20% off'**
  String get percent20Off;

  /// No description provided for @percent30Off.
  ///
  /// In en, this message translates to:
  /// **'30% off'**
  String get percent30Off;

  /// No description provided for @ratting1Star.
  ///
  /// In en, this message translates to:
  /// **'1 Star'**
  String get ratting1Star;

  /// No description provided for @ratting2Stars.
  ///
  /// In en, this message translates to:
  /// **'2 Stars'**
  String get ratting2Stars;

  /// No description provided for @ratting3Stars.
  ///
  /// In en, this message translates to:
  /// **'3 Stars'**
  String get ratting3Stars;

  /// No description provided for @ratting4Stars.
  ///
  /// In en, this message translates to:
  /// **'4 Stars'**
  String get ratting4Stars;

  /// No description provided for @ratting5Stars.
  ///
  /// In en, this message translates to:
  /// **'5 Stars'**
  String get ratting5Stars;

  /// No description provided for @selectPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Select price range'**
  String get selectPriceRange;

  /// No description provided for @above.
  ///
  /// In en, this message translates to:
  /// **'& above'**
  String get above;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @starsAlignFavor.
  ///
  /// In en, this message translates to:
  /// **'The stars align in your favor today, bringing opportunities for growth. Stay open to change, and you’ll find yourself closer to your personal goals.'**
  String get starsAlignFavor;

  /// No description provided for @nextSpinIn.
  ///
  /// In en, this message translates to:
  /// **'Come back for your next spin in:'**
  String get nextSpinIn;

  /// No description provided for @goodDay.
  ///
  /// In en, this message translates to:
  /// **'You will have a good day'**
  String get goodDay;

  /// No description provided for @earned50Mudras.
  ///
  /// In en, this message translates to:
  /// **'You’ve earned 50 Sri Mudras'**
  String get earned50Mudras;

  /// No description provided for @betterLuckNextTime.
  ///
  /// In en, this message translates to:
  /// **'Better Luck next time'**
  String get betterLuckNextTime;

  /// No description provided for @earned15Mudras.
  ///
  /// In en, this message translates to:
  /// **'You’ve earned 15 Sri Mudras'**
  String get earned15Mudras;

  /// No description provided for @earned10Mudras.
  ///
  /// In en, this message translates to:
  /// **'You’ve earned 10 Sri Mudras'**
  String get earned10Mudras;

  /// No description provided for @luckyToday.
  ///
  /// In en, this message translates to:
  /// **'You have the blessing of goddess Lakshmi.'**
  String get luckyToday;

  /// No description provided for @noRewards.
  ///
  /// In en, this message translates to:
  /// **'Read your astro of the day, Come back tomorrow and spin again.'**
  String get noRewards;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @wellPlayed.
  ///
  /// In en, this message translates to:
  /// **'Well Played'**
  String get wellPlayed;

  /// No description provided for @privacyPolicyData.
  ///
  /// In en, this message translates to:
  /// **'We value your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, and protect your data when you use this application.\n\nWe collect personal information such as your name, contact details, and other data that you provide during the registration or use of the app. We use this information to enhance your user experience and provide you with relevant content and features.\n\nWe will not share your personal information with third parties without your consent, except as required by law. We implement appropriate security measures to safeguard your data and ensure its confidentiality.\n\nBy using this app, you consent to the collection and use of your personal data as outlined in this Privacy Policy. If you do not agree with this policy, please discontinue use of the application immediately.'**
  String get privacyPolicyData;

  /// No description provided for @termsAndConditionsData.
  ///
  /// In en, this message translates to:
  /// **'By accessing and using this application, you agree to comply with and be bound by the following terms and conditions. The content provided within this app is for general informational purposes only and may be subject to change without prior notice. You acknowledge that you are responsible for maintaining the confidentiality of your account information and any activities that occur under your account.\n\nWe reserve the right to modify or discontinue the services at any time without liability. This app may contain links to third-party websites, and we are not responsible for the content or practices of those sites. By using this application, you agree to indemnify and hold harmless the developers from any claims, damages, or losses arising from your use of this app.\n\nThese terms are governed by the laws of the jurisdiction in which the app is operated. If you do not agree to these terms, you must discontinue use of the application immediately.'**
  String get termsAndConditionsData;

  /// No description provided for @addresses.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get addresses;

  /// No description provided for @discountOff.
  ///
  /// In en, this message translates to:
  /// **'{off}% OFF'**
  String discountOff(Object off);

  /// No description provided for @unknownItem.
  ///
  /// In en, this message translates to:
  /// **'Unknown Item'**
  String get unknownItem;

  /// No description provided for @shippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get shippingAddress;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @favourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favourites;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @expectedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Expected Delivery by 7 days'**
  String get expectedDelivery;

  /// No description provided for @productDescription.
  ///
  /// In en, this message translates to:
  /// **'Product Description'**
  String get productDescription;

  /// No description provided for @units.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get units;

  /// No description provided for @descriptionAboutProduct.
  ///
  /// In en, this message translates to:
  /// **'Description About Product'**
  String get descriptionAboutProduct;

  /// No description provided for @additionalInformation.
  ///
  /// In en, this message translates to:
  /// **'Additional Information'**
  String get additionalInformation;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get outOfStock;

  /// No description provided for @discount50Above.
  ///
  /// In en, this message translates to:
  /// **'50% & above'**
  String get discount50Above;

  /// No description provided for @discount40Above.
  ///
  /// In en, this message translates to:
  /// **'40% & above'**
  String get discount40Above;

  /// No description provided for @discount30Above.
  ///
  /// In en, this message translates to:
  /// **'30% & above'**
  String get discount30Above;

  /// No description provided for @discount20Above.
  ///
  /// In en, this message translates to:
  /// **'20% & above'**
  String get discount20Above;

  /// No description provided for @discount10Above.
  ///
  /// In en, this message translates to:
  /// **'10% & above'**
  String get discount10Above;

  /// No description provided for @dailyPujaKit.
  ///
  /// In en, this message translates to:
  /// **'Daily Pooja Kit'**
  String get dailyPujaKit;

  /// No description provided for @idolsComboKit.
  ///
  /// In en, this message translates to:
  /// **'Idols Combo Kit'**
  String get idolsComboKit;

  /// No description provided for @festivalKits.
  ///
  /// In en, this message translates to:
  /// **'Festival Kits'**
  String get festivalKits;

  /// No description provided for @pujaUtensils.
  ///
  /// In en, this message translates to:
  /// **'Pooja Utensils'**
  String get pujaUtensils;

  /// No description provided for @flowersKit.
  ///
  /// In en, this message translates to:
  /// **'Flowers Kit'**
  String get flowersKit;

  /// No description provided for @popularity.
  ///
  /// In en, this message translates to:
  /// **'Popularity'**
  String get popularity;

  /// No description provided for @popularAlbums.
  ///
  /// In en, this message translates to:
  /// **'Popular Albums'**
  String get popularAlbums;

  /// No description provided for @aries.
  ///
  /// In en, this message translates to:
  /// **'Mesha'**
  String get aries;

  /// No description provided for @taurus.
  ///
  /// In en, this message translates to:
  /// **'Vrishabha'**
  String get taurus;

  /// No description provided for @gemini.
  ///
  /// In en, this message translates to:
  /// **'Mithuna'**
  String get gemini;

  /// No description provided for @cancer.
  ///
  /// In en, this message translates to:
  /// **'Karka'**
  String get cancer;

  /// No description provided for @leo.
  ///
  /// In en, this message translates to:
  /// **'Simha'**
  String get leo;

  /// No description provided for @virgo.
  ///
  /// In en, this message translates to:
  /// **'Kanya'**
  String get virgo;

  /// No description provided for @libra.
  ///
  /// In en, this message translates to:
  /// **'Tula'**
  String get libra;

  /// No description provided for @scorpio.
  ///
  /// In en, this message translates to:
  /// **'Vrishchika'**
  String get scorpio;

  /// No description provided for @sagittarius.
  ///
  /// In en, this message translates to:
  /// **'Dhanu'**
  String get sagittarius;

  /// No description provided for @capricorn.
  ///
  /// In en, this message translates to:
  /// **'Makara'**
  String get capricorn;

  /// No description provided for @aquarius.
  ///
  /// In en, this message translates to:
  /// **'Kumbha'**
  String get aquarius;

  /// No description provided for @pisces.
  ///
  /// In en, this message translates to:
  /// **'Meena'**
  String get pisces;

  /// No description provided for @exploreSacredSigns.
  ///
  /// In en, this message translates to:
  /// **'Explore Sacred Signs'**
  String get exploreSacredSigns;

  /// No description provided for @bookPrasadam.
  ///
  /// In en, this message translates to:
  /// **'Book Prasadha'**
  String get bookPrasadam;

  /// No description provided for @tithi.
  ///
  /// In en, this message translates to:
  /// **'Tithi'**
  String get tithi;

  /// No description provided for @nakshathra.
  ///
  /// In en, this message translates to:
  /// **'Nakshathra'**
  String get nakshathra;

  /// No description provided for @paksha.
  ///
  /// In en, this message translates to:
  /// **'Paksha'**
  String get paksha;

  /// No description provided for @karma.
  ///
  /// In en, this message translates to:
  /// **'Karma'**
  String get karma;

  /// No description provided for @yoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get yoga;

  /// No description provided for @sunPosition.
  ///
  /// In en, this message translates to:
  /// **'Sun Position'**
  String get sunPosition;

  /// No description provided for @sunRise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunRise;

  /// No description provided for @sunSet.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get sunSet;

  /// No description provided for @moonPosition.
  ///
  /// In en, this message translates to:
  /// **'Moon Position'**
  String get moonPosition;

  /// No description provided for @moonRise.
  ///
  /// In en, this message translates to:
  /// **'Moonrise'**
  String get moonRise;

  /// No description provided for @moonSet.
  ///
  /// In en, this message translates to:
  /// **'Moonset'**
  String get moonSet;

  /// No description provided for @gulikaKaal.
  ///
  /// In en, this message translates to:
  /// **'Gulika Kaal'**
  String get gulikaKaal;

  /// No description provided for @exploreBooks.
  ///
  /// In en, this message translates to:
  /// **'Explore Books'**
  String get exploreBooks;

  /// No description provided for @letTheWordsOfSages.
  ///
  /// In en, this message translates to:
  /// **'Let the words of the sages guide you—start reading and awaken your inner self!'**
  String get letTheWordsOfSages;

  /// No description provided for @levels.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get levels;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @sharpenMemoryWinAwards.
  ///
  /// In en, this message translates to:
  /// **'Sharpen your memory, win\n exciting awards!'**
  String get sharpenMemoryWinAwards;

  /// No description provided for @coins.
  ///
  /// In en, this message translates to:
  /// **'Sri Mudras'**
  String get coins;

  /// No description provided for @trendingVideos.
  ///
  /// In en, this message translates to:
  /// **'Trending Videos'**
  String get trendingVideos;

  /// No description provided for @coinsHistory.
  ///
  /// In en, this message translates to:
  /// **'Sri Mudras History'**
  String get coinsHistory;

  /// No description provided for @credit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get credit;

  /// No description provided for @debit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get debit;

  /// No description provided for @comeBackForYourNextSpin.
  ///
  /// In en, this message translates to:
  /// **'Come back for your next spin in:'**
  String get comeBackForYourNextSpin;

  /// No description provided for @pairTheDeities.
  ///
  /// In en, this message translates to:
  /// **'Pair the deities with their vahanas!'**
  String get pairTheDeities;

  /// No description provided for @congratsLevelledUp.
  ///
  /// In en, this message translates to:
  /// **'Congratulations Levelled Up'**
  String get congratsLevelledUp;

  /// No description provided for @goToLevels.
  ///
  /// In en, this message translates to:
  /// **'Go to levels'**
  String get goToLevels;

  /// No description provided for @reArrangeTheVerse.
  ///
  /// In en, this message translates to:
  /// **'Rearrange the Mantra, earn Sri Mudras!'**
  String get reArrangeTheVerse;

  /// No description provided for @noLevelsFound.
  ///
  /// In en, this message translates to:
  /// **'No levels found'**
  String get noLevelsFound;

  /// No description provided for @timeIsUp.
  ///
  /// In en, this message translates to:
  /// **'Time is up!'**
  String get timeIsUp;

  /// No description provided for @tryAgainMakeItCount.
  ///
  /// In en, this message translates to:
  /// **'Try again make it count!'**
  String get tryAgainMakeItCount;

  /// No description provided for @meditateForTheEntireTimeAndGainRewards.
  ///
  /// In en, this message translates to:
  /// **'Watch your breath be Mindful and Meditate '**
  String get meditateForTheEntireTimeAndGainRewards;

  /// No description provided for @unlockSacredInsights.
  ///
  /// In en, this message translates to:
  /// **'Unlock Sacred Insight'**
  String get unlockSacredInsights;

  /// No description provided for @yourFutureIsHiddenInTheNumber.
  ///
  /// In en, this message translates to:
  /// **'Your Future is Hidden in the Number!'**
  String get yourFutureIsHiddenInTheNumber;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Signup'**
  String get signup;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your Phone Number'**
  String get enterYourPhoneNumber;

  /// No description provided for @generateOTP.
  ///
  /// In en, this message translates to:
  /// **'Generate OTP'**
  String get generateOTP;

  /// No description provided for @byContinuingYouAgreeToOur.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to our'**
  String get byContinuingYouAgreeToOur;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @historyOfTemple.
  ///
  /// In en, this message translates to:
  /// **'History of the temple'**
  String get historyOfTemple;

  /// No description provided for @media.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get media;

  /// No description provided for @tuneInFocus.
  ///
  /// In en, this message translates to:
  /// **'Tune in, focus, and let the sound guide you to serenity'**
  String get tuneInFocus;

  /// No description provided for @noAudio.
  ///
  /// In en, this message translates to:
  /// **'No Audio'**
  String get noAudio;

  /// No description provided for @areYouSureDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete?'**
  String get areYouSureDelete;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteClip.
  ///
  /// In en, this message translates to:
  /// **'Delete Clip'**
  String get deleteClip;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show All'**
  String get showAll;

  /// No description provided for @popularArtist.
  ///
  /// In en, this message translates to:
  /// **'Popular Artist'**
  String get popularArtist;

  /// No description provided for @addToQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to Queue'**
  String get addToQueue;

  /// No description provided for @addedToQueue.
  ///
  /// In en, this message translates to:
  /// **'Added to Queue'**
  String get addedToQueue;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to Playlist'**
  String get addToPlaylist;

  /// No description provided for @removeFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Remove from Playlist'**
  String get removeFromPlaylist;

  /// No description provided for @removeFromFav.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get removeFromFav;

  /// No description provided for @addToFav.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get addToFav;

  /// No description provided for @myCoins.
  ///
  /// In en, this message translates to:
  /// **'My Sri Mudras {coinsCount}'**
  String myCoins(Object coinsCount);

  /// No description provided for @ratingsLowToHigh.
  ///
  /// In en, this message translates to:
  /// **'Ratings (Low to High)'**
  String get ratingsLowToHigh;

  /// No description provided for @ratingsHighToLow.
  ///
  /// In en, this message translates to:
  /// **'Ratings (High to Low)'**
  String get ratingsHighToLow;

  /// No description provided for @priceLowToHigh.
  ///
  /// In en, this message translates to:
  /// **'Price (Low to High)'**
  String get priceLowToHigh;

  /// No description provided for @priceHighToLow.
  ///
  /// In en, this message translates to:
  /// **'Price (High to Low)'**
  String get priceHighToLow;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @proceedToCart.
  ///
  /// In en, this message translates to:
  /// **'Proceed to cart'**
  String get proceedToCart;

  /// No description provided for @similarProducts.
  ///
  /// In en, this message translates to:
  /// **'Similar Products'**
  String get similarProducts;

  /// No description provided for @writeAReview.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeAReview;

  /// No description provided for @rateTheProduct.
  ///
  /// In en, this message translates to:
  /// **'Rate the Product'**
  String get rateTheProduct;

  /// No description provided for @writeYourReview.
  ///
  /// In en, this message translates to:
  /// **'Write Your Review'**
  String get writeYourReview;

  /// No description provided for @shopNow.
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shopNow;

  /// No description provided for @noDescriptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'No description available'**
  String get noDescriptionAvailable;

  /// No description provided for @addQuantity.
  ///
  /// In en, this message translates to:
  /// **'Add Quantity'**
  String get addQuantity;

  /// No description provided for @sacredCards.
  ///
  /// In en, this message translates to:
  /// **'Sacred Cards'**
  String get sacredCards;

  /// No description provided for @unfoldDestinyMessage.
  ///
  /// In en, this message translates to:
  /// **'Unfold the message that destiny holds for you.'**
  String get unfoldDestinyMessage;

  /// No description provided for @comeAgainToTryLuckAfter.
  ///
  /// In en, this message translates to:
  /// **'Come again to try your luck after :'**
  String get comeAgainToTryLuckAfter;

  /// No description provided for @sacredNumbers.
  ///
  /// In en, this message translates to:
  /// **'Sacred Numbers'**
  String get sacredNumbers;

  /// No description provided for @pickNumberMeaning.
  ///
  /// In en, this message translates to:
  /// **'Pick a number to unveil its divine meaning.'**
  String get pickNumberMeaning;

  /// No description provided for @whatWillYouChoose.
  ///
  /// In en, this message translates to:
  /// **'What Will You Choose ? Card or Number'**
  String get whatWillYouChoose;

  /// No description provided for @everyCardHasStory.
  ///
  /// In en, this message translates to:
  /// **'Every Card Has a Story, Waiting for You!'**
  String get everyCardHasStory;

  /// No description provided for @futureHiddenInNumber.
  ///
  /// In en, this message translates to:
  /// **'Your Future is Hidden in the Number!'**
  String get futureHiddenInNumber;

  /// No description provided for @revealDivineMessage.
  ///
  /// In en, this message translates to:
  /// **'Reveal your divine message.'**
  String get revealDivineMessage;

  /// No description provided for @tapToSelect.
  ///
  /// In en, this message translates to:
  /// **'Tap to select'**
  String get tapToSelect;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @doneProceedToTemple.
  ///
  /// In en, this message translates to:
  /// **'Click on ‘done’ & proceed to your temple!'**
  String get doneProceedToTemple;

  /// No description provided for @limitExceeded.
  ///
  /// In en, this message translates to:
  /// **'Limit exceeded (maximum 5).'**
  String get limitExceeded;

  /// No description provided for @enterDeityName.
  ///
  /// In en, this message translates to:
  /// **'Enter deity name'**
  String get enterDeityName;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @daivMandir.
  ///
  /// In en, this message translates to:
  /// **'Daiv Mandir'**
  String get daivMandir;

  /// No description provided for @shloka.
  ///
  /// In en, this message translates to:
  /// **'Shloka'**
  String get shloka;

  /// No description provided for @beejMantra.
  ///
  /// In en, this message translates to:
  /// **'Beej Mantra'**
  String get beejMantra;

  /// No description provided for @topTemples.
  ///
  /// In en, this message translates to:
  /// **'Top Temples'**
  String get topTemples;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @thanksForYourFeedback.
  ///
  /// In en, this message translates to:
  /// **'Thanks For Your Feedback'**
  String get thanksForYourFeedback;

  /// No description provided for @whyAreYouReportingThisPost.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this post?'**
  String get whyAreYouReportingThisPost;

  /// No description provided for @irrelevant.
  ///
  /// In en, this message translates to:
  /// **'Irrelevant'**
  String get irrelevant;

  /// No description provided for @iJustDontLike.
  ///
  /// In en, this message translates to:
  /// **'I just don\' \'t like'**
  String get iJustDontLike;

  /// No description provided for @unwantedContent.
  ///
  /// In en, this message translates to:
  /// **'Unwanted content,'**
  String get unwantedContent;

  /// No description provided for @scamFraudOrSpam.
  ///
  /// In en, this message translates to:
  /// **'Scam, fraud or spam'**
  String get scamFraudOrSpam;

  /// No description provided for @areYouSureYouWantToUnfollow.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to unfollow'**
  String get areYouSureYouWantToUnfollow;

  /// No description provided for @areYouSureLeaveCommunity.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave this Temple Community?'**
  String get areYouSureLeaveCommunity;

  /// No description provided for @chooseyourdeity.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Deity'**
  String get chooseyourdeity;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @luckySpin.
  ///
  /// In en, this message translates to:
  /// **'Lucky Spin'**
  String get luckySpin;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No orders found'**
  String get noOrdersFound;

  /// No description provided for @raisedIssues.
  ///
  /// In en, this message translates to:
  /// **'Raised Issues'**
  String get raisedIssues;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @noQuestion.
  ///
  /// In en, this message translates to:
  /// **'No Question'**
  String get noQuestion;

  /// No description provided for @noIssues.
  ///
  /// In en, this message translates to:
  /// **'No Issues available'**
  String get noIssues;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @emailCopiedToClipBoard.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get emailCopiedToClipBoard;

  /// No description provided for @revealYourDivineMessage.
  ///
  /// In en, this message translates to:
  /// **'Reveal your divine message'**
  String get revealYourDivineMessage;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @luckNotInFav.
  ///
  /// In en, this message translates to:
  /// **'Luck not in your favour, read your today’s Astro and try again tomorrow..'**
  String get luckNotInFav;

  /// No description provided for @earned50Coins.
  ///
  /// In en, this message translates to:
  /// **'Earned {val} Coins !!'**
  String earned50Coins(Object val);

  /// No description provided for @noReelsMessage.
  ///
  /// In en, this message translates to:
  /// **'No reels are there. Please come back later'**
  String get noReelsMessage;

  /// No description provided for @createYourMandir.
  ///
  /// In en, this message translates to:
  /// **'Create Your Daiv Mandir'**
  String get createYourMandir;

  /// No description provided for @createYourMandirTagline1.
  ///
  /// In en, this message translates to:
  /// **'Begin your day with devotion by building a space of your'**
  String get createYourMandirTagline1;

  /// No description provided for @createYourMandirTagline2.
  ///
  /// In en, this message translates to:
  /// **'favourite Gods and seek blessings'**
  String get createYourMandirTagline2;

  /// No description provided for @noClipsPosted.
  ///
  /// In en, this message translates to:
  /// **'No Clips Posted'**
  String get noClipsPosted;

  /// No description provided for @purohith.
  ///
  /// In en, this message translates to:
  /// **'Purohit'**
  String get purohith;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// No description provided for @loginDialogText1.
  ///
  /// In en, this message translates to:
  /// **'You\'\'re just one step away,\nLog in to unlock this experience.'**
  String get loginDialogText1;

  /// No description provided for @loginDialogText2.
  ///
  /// In en, this message translates to:
  /// **'Enjoy seamless access to all the features of Daiv'**
  String get loginDialogText2;

  /// No description provided for @doItLater.
  ///
  /// In en, this message translates to:
  /// **'I\'\'ll do it Later!'**
  String get doItLater;

  /// No description provided for @loginNow.
  ///
  /// In en, this message translates to:
  /// **'Login Now'**
  String get loginNow;

  /// No description provided for @dailyDevotion.
  ///
  /// In en, this message translates to:
  /// **'Daily Devotion'**
  String get dailyDevotion;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @unfollowed.
  ///
  /// In en, this message translates to:
  /// **'Unfollowed'**
  String get unfollowed;

  /// No description provided for @proceedToPayment.
  ///
  /// In en, this message translates to:
  /// **'Proceed to Payment'**
  String get proceedToPayment;

  /// No description provided for @mythologyCaps.
  ///
  /// In en, this message translates to:
  /// **'Mythology'**
  String get mythologyCaps;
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
      <String>['en', 'hi', 'kn'].contains(locale.languageCode);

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
    case 'kn':
      return AppLocalizationsKn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
