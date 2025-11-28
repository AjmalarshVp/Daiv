// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get enterValidName => 'Please enter valid name';

  @override
  String get enterValidEmail => 'Please enter valid email';

  @override
  String get enterValidMobileNumber => 'Please enter valid Number';

  @override
  String get enterValidPincode => 'Please enter valid PinCode';

  @override
  String get nowPlaying => 'Now playing';

  @override
  String get successful => 'Successful';

  @override
  String get templeTemplates =>
      '🌸 Create Your Temple Anytime, anywhere! 🌸 \nExperience peace and devotion with personalized features. Try it now! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#SpiritualJourney #CreateYourTemple';

  @override
  String get bhagyaChakraTemplates =>
      '🌟 Spin the Bhagyachakra! 🌟 \n\nTry your luck daily with the Bhagyachakra! Spin the Chakra to win rewards or uncover insightful messages for your day! 🌸 \n\n🔗 https://daiv-pro.web.app \n\nStart your step into Divine world now! 🙏 \n#BhagyaChakra #DailySpin';

  @override
  String get tarotCardTemplates =>
      '🌟 Receive Your Divine Message! 🌟 \n\nPick a card and uncover the divine guidance for your day. Let the messages inspire and enlighten your spiritual journey! 🙏 \n\n🔗 https://daiv-pro.web.app \n\nStart your day with wisdom! 🌸 \n#DivineMessage #DailyGuidance';

  @override
  String reelShareTemplates(Object id) {
    return '🌟 Share Divine Video Clips! 🌟 \n\nI just shared a spiritual moment on Clips—watch it and join the journey! Let’s connect, inspire, and spread positivity together. The more we share, the more we grow! 🙏 \n\n🔗 https://daiv-pro.web.app/reelsLandingScreen?index=2&id=$id \n\n#DivineClips #EngageAndInspire #SpreadPositivity';
  }

  @override
  String otherReelShare(Object id) {
    return '🌟 Boost Divine Clips! 🌟 \n\nI just watched an amazing spiritual moment on Clips—give it a watch, like, and share to help it reach more hearts! The more we engage, the more positivity we spread. 🙏 \n\n🔗 https://daiv-pro.web.app/reelsLandingScreen?index=2&id=$id \n\n#BoostDivineClips #SpreadPositivity #EngageAndInspire';
  }

  @override
  String get videoShareTemplates =>
      '🌟 Watch Divine Devotional Videos! 🌟 \n\nI just watched an inspiring devotional video on this app—join me and experience the divine connect. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#DivineVideos #SpiritualJourney #DevotionAndPeace';

  @override
  String get songShareTemplates =>
      '🎶 Listen to Divine Devotional Music! 🎶 \n\nI just tuned into a beautiful devotional song—join me and experience the divine connect. Stay tuned! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#DivineSongs #DevotionThroughMusic #SpiritualHarmony';

  @override
  String get bookShareTemplates =>
      '📚 Explore Spiritual Books! 📚 \n\nI just discovered some enlightening spiritual books on this app—join me on this path of learning. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#SpiritualBooks #WisdomAndPeace #DivineReading';

  @override
  String get communityChannelShare =>
      '📢 Join the Temple Community! 📢 \n\nStay connected with the temple! to get updted on important events, festivals, poojas and sevas. Stay connected! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#TempleCommunity #StayConnected #DivineUpdates';

  @override
  String get communityPostShare =>
      '📢 Check Out the Latest Community Post! 📢 \n\nStay updated with the latest temple news, events, festivals, poojas, sevas and other spiritual content shared by the [temple name]. Be part of the divine community! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#TempleUpdates #CommunityPost #StayInformed';

  @override
  String productAllItemShare(Object product_name) {
    return '🛍️ Explore this Sacred Pooja Item! 🛍️ \n\nDiscover a wide range of Pooja items and ritual essentials. Check out $product_name & bring divine blessings into your life with every offering. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#PujaItems #SacredRituals #DivineEssentials';
  }

  @override
  String poojaTypeShare(Object Pooja_Name) {
    return '🙏 Discover the Perfect Pooja for You! 🙏 \n\nCheck out this $Pooja_Name! \nExplore a wide range of Poojas available on this app. Choose the one that resonates with you and bring divine blessings into your life. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#PujaType #DivineBlessings #SpiritualJourney';
  }

  @override
  String purohitShare(Object purohit_name) {
    return '🙏 Find the Perfect Purohit for Your Rituals! 🙏 \n\nCheck Out Purohit $purohit_name! \nExplore detailed profiles of purohits who perform Poojas and more rituals. Book the right expert to perform the rituals as per the shastras. 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#PurohitServices #DivineRituals #SpiritualGuidance';
  }

  @override
  String get profileShare =>
      '🌟 Begin Your Spiritual Journey! 🌟 \n\nCreate your personalized Mandir, enjoy devotional contents, get daily divine messages, explore temples, Pooja essentials, and more—all in one app! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#DivineJourney #SpiritualBliss #PersonalizedExperience #DaivApp';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String get share => 'Share';

  @override
  String get notifications => 'Notifications';

  @override
  String get addressSettings => 'Address Settings';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get addAddress => 'Add Address';

  @override
  String get useMyCurrentlocation => 'Use my current location';

  @override
  String get pincode => 'Pincode*';

  @override
  String get city => 'City';

  @override
  String get songs => 'Songs';

  @override
  String get giveYourPlaylistName => 'Give Your Play List Name';

  @override
  String get flatNoBuildingName => 'Flat no / Building name*';

  @override
  String get localityStreetArea => 'Locality / Street / Area*';

  @override
  String get useasDefaultAddress => 'Use as default address';

  @override
  String get byDefault => 'Default';

  @override
  String get contactName => 'Contact Name*';

  @override
  String get saveAddress => 'Save Address';

  @override
  String get addNewAddress => 'Add New Address';

  @override
  String get failedToUpdateFavouriteStatus =>
      'Failed to update favourite status';

  @override
  String mobileNumber(Object number) {
    return 'Mob no $number';
  }

  @override
  String address(Object pinCode, Object place) {
    return '$place- $pinCode';
  }

  @override
  String get thelanguagenotavailable => 'The language not available';

  @override
  String get deleting => 'Deleting';

  @override
  String get accountDeletionNotice =>
      'Your account will be deleted after\n 1 week & you will be logged out permanently\n from your account';

  @override
  String get accountDeletion => 'Account Deletion';

  @override
  String get accountDeletedSuccess =>
      'Your account has been successfully deleted';

  @override
  String get error => 'Error';

  @override
  String get accountDeletionFailed =>
      'Failed to delete your account. Please try again';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get selectReason => 'Please select a reason';

  @override
  String get reason => 'Reason*';

  @override
  String get storageFull => 'Storage Full';

  @override
  String get submit => 'Submit';

  @override
  String get subText => 'sub text';

  @override
  String get selectReasonToDelete => 'Select a reason to delete your account';

  @override
  String get notification => 'Notification';

  @override
  String get channelNotifications => 'Channel Notifications';

  @override
  String get reelNotifications => 'Reel Notifications';

  @override
  String get horoscopeNotifications => 'Horoscope Notifications';

  @override
  String get noReasonsAvailable => 'No reasons available.';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get money => 'Money';

  @override
  String get aboutTemple => 'About Temple';

  @override
  String get timings => 'Timings';

  @override
  String get website => 'Website';

  @override
  String get love => 'Love';

  @override
  String get career => 'Career';

  @override
  String get astroDetails => 'Astro Details';

  @override
  String get pleaseWait => 'Please wait...';

  @override
  String get horoscope => 'Horoscope';

  @override
  String get panchang => 'Panchang';

  @override
  String get calendar => 'Calendar';

  @override
  String get hi => 'Namaste!';

  @override
  String get goodMorning => 'Good Morning!';

  @override
  String get goodAfternoon => 'Good Afternoon!';

  @override
  String get goodEvening => 'Good Evening!';

  @override
  String get sacredSolutions => 'Sacred Solutions';

  @override
  String get templeSeva => 'Temple Seva';

  @override
  String get prasadham => 'Prasadham';

  @override
  String get aarathi => 'Aarathi';

  @override
  String get puja => 'Puja';

  @override
  String get talkToAstrologer => 'Talk to Astrologer';

  @override
  String get typeToTalk => 'Type to talk';

  @override
  String get wantToChangeRashi => 'Change Rashi ';

  @override
  String get luckyColor => 'Lucky Color';

  @override
  String get luckyNumber => 'Lucky Number';

  @override
  String get luckyGem => 'Lucky Gem';

  @override
  String get selectRashi => 'Select a Rashi to view predictions.';

  @override
  String noPrediction(Object currAstroDetail) {
    return 'No prediction available for $currAstroDetail.';
  }

  @override
  String get shubhMuhurat => 'Shubh Muhurat';

  @override
  String get rahuKaal => 'Rahu Kaal';

  @override
  String get todaysEvents => 'Today’s Events';

  @override
  String get pastEvents => 'Past Events';

  @override
  String get upcomingEvents => 'Upcoming Events';

  @override
  String get noEvents => 'No events for this date';

  @override
  String get zodiac => 'Zodiac';

  @override
  String get selectYourRashi => 'Select your Rashi';

  @override
  String get viewDetails => 'View Details';

  @override
  String get spinBhagyaChakra => 'Spin the Bhagyachakra';

  @override
  String get loremIpsumDolor =>
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.';

  @override
  String get unlockRewards =>
      'Unlock Sri Mudras & Coupons or reveal what the day holds for you with divine guidance & blessings.';

  @override
  String get tryYourLuck => 'Try your luck!';

  @override
  String get getDivineMessage => 'Get a Divine Message';

  @override
  String get chooseCardOrNumber =>
      'Choose a card or number to uncover the guidance, blessings, or insights the universe has for you';

  @override
  String get auspiciousTiming => 'Auspicious Timing';

  @override
  String get amrithKaal => 'Amrith Kaal';

  @override
  String get to => 'To';

  @override
  String get bhramaMuhurat => 'Brahma Muhurth';

  @override
  String get inauspiciousTiming => 'Inauspicious Timing';

  @override
  String get congratulationsVerifiySucces => 'Verification Successful!';

  @override
  String get bookNow => 'Book Now';

  @override
  String get orLoginWith => '-Or Login with-';

  @override
  String get agreeToTerms => 'By continuing you agree to our';

  @override
  String get termsConditions => 'Terms & conditions';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get otpVerification => 'OTP Verification';

  @override
  String get enterOtp => 'Enter OTP received on';

  @override
  String get invalidOtp => 'Invalid OTP';

  @override
  String get resendOtpIn => 'Resend OTP in';

  @override
  String get sendOtp => 'Send OTP';

  @override
  String get sec => 'Sec';

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String get exploreTempleSeva => 'Book Temple Sevas';

  @override
  String get experienceArchanaPooja =>
      'From archanas to abhishekas \n at temples across India';

  @override
  String get findPurohit => 'Book Purohits Effortlessly';

  @override
  String get shareDetailsPurohit =>
      'Language, tradition, and trust \n all matched to your needs.';

  @override
  String get createDaivMandir => 'Create your Daiv Mandir';

  @override
  String get createYourPlayList => 'Create Your PlayList';

  @override
  String get myPlaylist => 'My PlayList';

  @override
  String get craftDevotionSpace =>
      'Build a digital pooja space of your favourite Gods & seek blessings.';

  @override
  String templeShare(Object temple_name) {
    return '📢 Discover Temple Services with Temple Share! 📢 \n\nExplore the $temple_name offerings, including prasad, seva, and donation opportunities. Join divine services and support the temple\'s growth! 🙏 \n\n🔗 https://daiv-pro.web.app \n\n#TempleServices #SupportTheTemple #DivineGiving';
  }

  @override
  String get getPujaSamagri => 'Order Puja Samagris';

  @override
  String get findPoojaNeeds =>
      'One stop shop for all your Pooja \nneeds, delivered with devotion';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get Started';

  @override
  String get welcomeNextScreen => 'Welcome to the next screen!';

  @override
  String get receiveSpiritualBliss =>
      'Perform rituals offer prayers and get the prasadam.';

  @override
  String get createTempleSeekBlessings =>
      'Create your temple and pray to your ishta Devatha.';

  @override
  String get resumeReading => 'Resume Reading';

  @override
  String get startReading => 'Start Reading';

  @override
  String get aboutBook => 'About Book';

  @override
  String get page => 'Page';

  @override
  String get chooseTextSize => 'Choose your desired text size';

  @override
  String get fontSize => 'Font Size:';

  @override
  String get small => 'Small';

  @override
  String get medium => 'Medium';

  @override
  String get large => 'Large';

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String get noBooksAvailable => 'No books available';

  @override
  String get tableOfContent => 'Table of Contents';

  @override
  String get chapter => 'Chapter';

  @override
  String get removedFromFavorites => 'Removed from Favorites';

  @override
  String get noPostsFound => 'No posts found';

  @override
  String uploadedOn(Object eventDate) {
    return 'Uploaded on $eventDate';
  }

  @override
  String eventDate(Object DateFormat) {
    return 'Event date: $DateFormat';
  }

  @override
  String get communityInfo => 'Temple Community Info';

  @override
  String get members => 'Members';

  @override
  String get muteNotification => 'Mute Notification';

  @override
  String get leaveChannel => 'Leave Community';

  @override
  String get community => 'Temple Community';

  @override
  String get communityChannels => 'Temple Community';

  @override
  String get exploreChannels => 'Explore Channels';

  @override
  String get seeMore => 'See More';

  @override
  String get books => 'Books';

  @override
  String get music => 'Music';

  @override
  String get product => 'Product';

  @override
  String get saved => 'Saved';

  @override
  String get videos => 'Videos';

  @override
  String get showMore => 'Show More';

  @override
  String get addToBag => 'Add to Bag';

  @override
  String get products => 'Products';

  @override
  String pujariExperience(Object pujariexperience, Object pujarilocation) {
    return 'Exp ${pujariexperience}yrs $pujarilocation';
  }

  @override
  String get onwards => 'Onwards';

  @override
  String get temples => 'Temples';

  @override
  String ratingsWITH(Object Ratings) {
    return '${Ratings}Ratings';
  }

  @override
  String get funZone => 'Mythology Games';

  @override
  String get memoryMatch => 'Memory Match';

  @override
  String get jumbleWords => 'Construct Mantra';

  @override
  String get mindfulArcade => 'Meditate Mindfully';

  @override
  String get findTheItems => 'Find the items';

  @override
  String get testYourSpiritualKnowledge => 'Spiritual Quotient';

  @override
  String get spinNow => 'Spin Now';

  @override
  String get wohooo => 'Great you did it!';

  @override
  String earnedMudras(Object val) {
    return 'Earned $val Sri Mudras!!';
  }

  @override
  String get ohNo => 'Oh no !';

  @override
  String get luckNotInFavour =>
      'Read your today’s Astro and try again tomorrow..';

  @override
  String get readAstro => 'Read Astro';

  @override
  String get keepItUp => 'Keep it up!!';

  @override
  String get samagri => 'Samagri';

  @override
  String get pujaKit => 'Pooja Kit';

  @override
  String get comingSoon => 'Coming Soon!';

  @override
  String get filterByCategory => 'Filter by Category';

  @override
  String get singerName => 'Singer name';

  @override
  String get helpCentre => 'Help Centre';

  @override
  String get search => 'Search';

  @override
  String get raiseAnIssue => 'Raise an issue';

  @override
  String get faqs => 'FAQs';

  @override
  String get paymentIssues => 'Payment Issues';

  @override
  String get orderRelatedIssues => 'Order related Issues';

  @override
  String get reportIssue => 'Report issue';

  @override
  String get thankYou => 'Thank you';

  @override
  String get issueReported =>
      'Your issue has been noted and will be\n resolved within 48 hours';

  @override
  String get failedToSaveReport =>
      'Failed to save your issue report. Please try again';

  @override
  String get pleaseSelectAnIssue => 'Please select an issue';

  @override
  String get reportAnIssue => 'Report an issue';

  @override
  String get pleaseSelectReason => 'Please select a reason';

  @override
  String get noAnswer => 'No Answer';

  @override
  String get noFaqsAvailable => 'No FAQs available.';

  @override
  String get noRaisedIssues => 'No Raised Issues available.';

  @override
  String get lookingForBlessings => 'Looking for blessings';

  @override
  String get bookASeva =>
      'Book a Seva at the temple of your choice, anytime anywhere!';

  @override
  String get exploreSevaBooking => 'Explore Seva Booking';

  @override
  String get dontLetDistanceStopDevotion =>
      'Don’t let distance stop your devotion – Start each day with pooja and blessings.';

  @override
  String get viewYourDaivMandir => 'View Your Daiv Mandir';

  @override
  String get createYourDaivMandir => 'Create Your Daiv Mandir';

  @override
  String get createPlayList => 'Create PlayList';

  @override
  String get tryNow => 'Try Now';

  @override
  String get divineMessage => 'sacred arcade';

  @override
  String get tapToUncoverDivineMessage => 'Tap to uncover your divine message';

  @override
  String get bhagyaChakra => 'Bhagyachakra';

  @override
  String get yourLuckySpin => 'Your lucky spin is just a click away!';

  @override
  String get readyToBePillar => 'Ready to Be a Seva Karyakarta?';

  @override
  String get bringTempleCloser =>
      'Get Sevas done on behalf of devotees with DAIV, join our spiritual platform as a Purohit or Seva Karyakarta and offer your services to devotees.';

  @override
  String get registerNow => 'Register Now!';

  @override
  String get continueText => 'Continue';

  @override
  String get pleaseSelectLanguage => 'Please select your preferred language';

  @override
  String get home => 'Home';

  @override
  String get astro => 'Astro';

  @override
  String get mesevadia => 'Media';

  @override
  String get seva => 'Seva';

  @override
  String get store => 'Store';

  @override
  String chapterNumber(Object ChapterNumber) {
    return 'Chapter $ChapterNumber';
  }

  @override
  String get dailyMix => 'Daily mix';

  @override
  String artist(Object singerName) {
    return 'Artist: $singerName';
  }

  @override
  String get all => 'All';

  @override
  String get orders => 'Orders';

  @override
  String get general => 'General';

  @override
  String get newLabel => 'New';

  @override
  String get past => 'Past';

  @override
  String get noNotification => 'No notification';

  @override
  String get emailSent => 'Email sent.';

  @override
  String get emailNotVerified => 'EMAIL_NOT_VERIFIED';

  @override
  String get emailVerified => 'EMAIL_VERIFIED';

  @override
  String get otpVerified => 'OTP Verified!';

  @override
  String get profile => 'Profile';

  @override
  String get name => 'Name';

  @override
  String get bio => 'Bio';

  @override
  String get phoneNumber => 'Phone Number*';

  @override
  String get changeNumber => 'Change Number';

  @override
  String get emailId => 'Email ID';

  @override
  String get verify => 'Verify';

  @override
  String get updated => 'Updated';

  @override
  String get profileUpdatedSuccessfully => 'Your profile updated successfully.';

  @override
  String get failedToUpdateProfile => 'Failed to update profile.';

  @override
  String get successfullyCaps => 'Successful';

  @override
  String get followers => 'Followers';

  @override
  String get following => 'Following';

  @override
  String get generalUsers => 'General Users';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get remove => 'Remove';

  @override
  String get follow => 'Follow';

  @override
  String get unFollow => 'Unfollow';

  @override
  String get experience => 'Experience';

  @override
  String get mudrasHistory => ' Sri Mudras History';

  @override
  String get noHistoryAvailable => 'No history available';

  @override
  String get myOrder => 'My Order';

  @override
  String get pending => 'Pending';

  @override
  String experienceYears(Object experience) {
    return 'Experience \$$experience';
  }

  @override
  String rating(Object rating) {
    return 'Rating \$$rating';
  }

  @override
  String orderId(Object orderid) {
    return 'Order ID \$$orderid';
  }

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get itemCancelledRefund => 'Item Cancelled - Refund Successful';

  @override
  String get rateUs => 'Rate us';

  @override
  String get chatWithUs => 'Chat with us';

  @override
  String get pujaPurpose => 'Pooja Purpose';

  @override
  String get pujaSamagri => 'Pooja Samagri';

  @override
  String get downloadSamagriList => 'Download Samagri List';

  @override
  String get bookedPoojari => 'Booked Poojari';

  @override
  String get sevaDetails => 'Seva Details';

  @override
  String get location => 'Location';

  @override
  String get pujariPrice => 'Pujari Remuneration';

  @override
  String get poojaItems => 'Pooja Items';

  @override
  String get tax => 'Tax';

  @override
  String get total => 'Total';

  @override
  String get downloadReceipt => 'Download Receipt.';

  @override
  String get addClips => 'Add Clips';

  @override
  String myMudras(Object coinsCount) {
    return 'My Daiv Mudras:$coinsCount';
  }

  @override
  String daivMudras(Object coinsCount) {
    return 'Daiv Mudras:$coinsCount';
  }

  @override
  String get myFollowers => 'Followers';

  @override
  String get myFollowing => 'Following';

  @override
  String get myDonations => 'My Donations';

  @override
  String get logout => 'Logout';

  @override
  String get areYouSureLogout => 'Are you sure you want to Logout?';

  @override
  String enterOtpReceived(Object countryCode, Object phoneNumber) {
    return 'Enter OTP received on $countryCode $phoneNumber';
  }

  @override
  String get invalidOtpPTA => 'Invalid OTP. Please try again.';

  @override
  String get addShan => 'Add Shan';

  @override
  String get pujari => 'Pujari';

  @override
  String get billing => 'Billing.';

  @override
  String get redeem50Mudras => 'Redeem 50 Sri Mudras';

  @override
  String get onlinePujaLinkDetails =>
      'Your online pooja link & pujari contact details will be shared post-checkout.';

  @override
  String get billSummary => 'Bill Summary';

  @override
  String get proceedToCheckout => 'Proceed to Checkout';

  @override
  String get selectPujaDateTime => 'Select pooja Date/Time';

  @override
  String get selectCaste => 'Select Caste';

  @override
  String get caste => 'Caste';

  @override
  String get selectState => 'Select State';

  @override
  String get state => 'State';

  @override
  String get selectPujaMode => 'Select Pooja Mode';

  @override
  String get onlineOffline => 'Online/Offline';

  @override
  String get selectPujari => 'Select Pujari';

  @override
  String get explorePujaTypes => 'Explore pooja types and book purohit';

  @override
  String get photosVideos => 'Photos & Videos';

  @override
  String get choosePreference => 'Choose Preference';

  @override
  String get recommendedPujaSamagri => 'Recommended pooja Samagri';

  @override
  String get youPay => 'You Pay';

  @override
  String get validateSelection => 'Validate Selection';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get keepANote => 'Keep a note:';

  @override
  String get bhaglamukhiPoojaHavan => 'Bhaglamukhi Pooja Havan';

  @override
  String get addSpecialPujaInstructions => 'Add special pooja instructions';

  @override
  String get totalAmount => 'Total Amount';

  @override
  String get price => 'Price';

  @override
  String get category => 'Category';

  @override
  String get rituals => 'Rituals';

  @override
  String get languages => 'Languages';

  @override
  String get religiousSpec => 'Religious Spec';

  @override
  String get pujaMode => 'Pooja Mode';

  @override
  String get discounts => 'Discounts';

  @override
  String get ratings => 'Ratings';

  @override
  String get wealth => 'Wealth';

  @override
  String get health => 'Health';

  @override
  String get rigveda => 'Rigveda';

  @override
  String get samaveda => 'Samaveda';

  @override
  String get yajurveda => 'Yajurveda';

  @override
  String get atharvaveda => 'Atharvaveda';

  @override
  String get percent50AndAbove => '50% & above';

  @override
  String get percent40AndAbove => '40% & above';

  @override
  String get percent30AndAbove => '30% & above';

  @override
  String get percent20AndAbove => '20% & above';

  @override
  String get percent10AndAbove => '10% & above';

  @override
  String get above10Years => 'Above 10 years';

  @override
  String get exp7To10Years => '7-10 years';

  @override
  String get exp5To7Years => '5-7 years';

  @override
  String get exp3To5Years => '3-5 years';

  @override
  String get exp1Year => '1 year';

  @override
  String get sandhyaVandanam => 'Sandhya Vandanam';

  @override
  String get festivalRelatedPuja => 'Festival Related Puja';

  @override
  String get lifeEventBirthNamingCeremonies =>
      'Life Event - Birth/Naming Ceremonies';

  @override
  String get lifeEventMarriageCeremonies => 'Life Event - Marriage Ceremonies';

  @override
  String get lifeEventDeathRituals => 'Life Event - Death Rituals';

  @override
  String get specialPujasHealthRelated => 'Special Poojas - Health Related';

  @override
  String get specialPujasWealthRelated => 'Special Poojas - Wealth Related';

  @override
  String get specialPujasCorporateEvents => 'Special Poojas - Corporate Events';

  @override
  String get ganeshPuja => 'Ganesh Poojas';

  @override
  String get navagrahaPuja => 'Navagraha Poojas';

  @override
  String get diwaliPuja => 'Diwali Poojas';

  @override
  String get holiPuja => 'Holi Poojas';

  @override
  String get dussehraPuja => 'Dussehra Poojas';

  @override
  String get namakaran => 'Namakaran';

  @override
  String get annaprashan => 'Annaprashan';

  @override
  String get vivahPuja => 'Vivah';

  @override
  String get saptapadi => 'Saptapadi';

  @override
  String get shraddha => 'Shraddha';

  @override
  String get tarpan => 'Tarpan';

  @override
  String get textCopiedToClipboard => 'Text copied to clipboard!';

  @override
  String get navagrahaShanti => 'Navagraha Shanti';

  @override
  String get dhanvantriPuja => 'Dhanvantri Poojas';

  @override
  String get apply => 'Apply';

  @override
  String get newArrivals => 'New Arrivals';

  @override
  String get customerRating => 'Customer Rating';

  @override
  String get seeProfile => 'See Profile';

  @override
  String get luckNotInYourFavour =>
      'Read your today’s Astro and try again tomorrow.';

  @override
  String get niceJob => 'Nice job';

  @override
  String get tryAgainE => 'Try Again';

  @override
  String get oopsTryAgain => 'Not the right time. Don\'t worry, try again!';

  @override
  String get tryAgainF => 'Try Again!!';

  @override
  String get wohoooo => 'Wohooo!';

  @override
  String get oopsText =>
      'Oops! Not quite right this time. Don\'t worry, try again!';

  @override
  String get noRewardsThisTime =>
      'No rewards this time! Read your astro of the day, Come back tomorrow and spin again';

  @override
  String get goodTry => 'Good try!';

  @override
  String get congratulationsLuckInYourFavour =>
      'Congratulations! Luck is in your favour today.';

  @override
  String get playGames => 'Play Games';

  @override
  String get quiz => 'Quiz';

  @override
  String get quizTheBrainBattle => ' Mythology Quiz: The Brain Battle';

  @override
  String get testYourKnowledge => 'Test your knowledge and win Sri Mudras!';

  @override
  String get comeBackForNextQuiz => 'Come back for your next Quiz in:';

  @override
  String get playNow => 'Play now !';

  @override
  String get noQuizForToday => 'No quiz for today!';

  @override
  String get uploading => 'Uploading...';

  @override
  String get uploadedSuccessfully => 'Uploaded Successfully!';

  @override
  String get chooseAartiSong => 'Choose Aarti Song';

  @override
  String get songAddedSuccessfully => 'Song Added Successfully';

  @override
  String get songAlreadyexist => 'Song Already Exist';

  @override
  String get recent => 'Recent';

  @override
  String get omJaiJagadhish => 'Om Jai Jagadish';

  @override
  String get newReel => 'New Reel';

  @override
  String get writeACaption => 'Write a Caption';

  @override
  String get recordingInProgress => 'Recording in progress...';

  @override
  String get upload => 'Upload.';

  @override
  String get clips => 'Clips';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get others => 'Others';

  @override
  String get pleaseEnterYourInformation => 'Please enter your information';

  @override
  String get enterName => 'Enter Name*';

  @override
  String get dateOfBirth => 'Date of Birth*';

  @override
  String get emailIdStar => 'Email ID*';

  @override
  String get selectGender => 'Select Gender*';

  @override
  String get exploreTemple => 'Explore Temple';

  @override
  String get hundiPetti => 'Hundi/Daan Pethi';

  @override
  String get goToHome => 'Go to Home';

  @override
  String get checkOut => 'Check Out';

  @override
  String get check => 'Check';

  @override
  String get review => 'Review';

  @override
  String get proceed => 'Proceed';

  @override
  String get donation => 'Donation';

  @override
  String minimumAmountDonation(Object minimumAmount) {
    return 'Minimum amount - ₹$minimumAmount';
  }

  @override
  String youEarnedMudras(Object coins, Object val) {
    return 'You earned $coins';
  }

  @override
  String get sevaOrderSuccess => 'Seva Order Success';

  @override
  String get mudrasOn => 'Sri Mudras on';

  @override
  String get description => 'Description';

  @override
  String get donateWithDevotion => 'Donate with Devotion';

  @override
  String get amount => 'Amount';

  @override
  String get downloadCertificate => 'Download Certificate';

  @override
  String get filteredTemples => 'Filtered Temples';

  @override
  String get enterDetails => 'Enter Details';

  @override
  String get grams => 'grams';

  @override
  String get selectDeity => 'Select Deity';

  @override
  String get selectDonation => 'Select Donation';

  @override
  String get donationCampaign => 'DONATION_CAMPAIGN';

  @override
  String get selectPrasadham => 'Select Prasada';

  @override
  String get selectSeva => 'Select Seva';

  @override
  String get chooseDate => 'Choose Date';

  @override
  String get selectSevaDate => 'Select Seva';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get leave => 'Leave Community';

  @override
  String get channelJoined => 'Channel Joined.';

  @override
  String get channelLeft => 'Channel Left';

  @override
  String get checkDelivery => 'Check Delivery';

  @override
  String get enterPincode => 'Enter Pincode';

  @override
  String get expectedDeliveryIn5to6Days => 'Expected delivery in 5-6 days';

  @override
  String get expectedDeliveryIn7to8Days => 'Expected delivery in 7-8 days';

  @override
  String get addMore => 'Add more';

  @override
  String get yourKindnessFuelsDevotion => 'Your Kindness Fuels Devotion';

  @override
  String get ashwini => 'Ashwini';

  @override
  String get bharani => 'Bharani';

  @override
  String get kritika => 'Krittika';

  @override
  String get rohini => 'Rohini';

  @override
  String get mrigashira => 'Mrigashira';

  @override
  String get ardra => 'Ardra';

  @override
  String get punarvasu => 'Punarvasu';

  @override
  String get pushya => 'Pushya';

  @override
  String get ashlesha => 'Ashlesha';

  @override
  String get magha => 'Magha';

  @override
  String get purvaPhalguni => 'Purva Phalguni';

  @override
  String get uttaraPhalguni => 'Uttara Phalguni';

  @override
  String get hasta => 'Hasta';

  @override
  String get chitra => 'Chitra';

  @override
  String get svati => 'Svati';

  @override
  String get vishakha => 'Vishakha';

  @override
  String get anuradha => 'Anuradha';

  @override
  String get jyeshtha => 'Jyeshtha';

  @override
  String get mula => 'Mula';

  @override
  String get purvaAshadha => 'Purva Ashadha';

  @override
  String get uttaraAshadha => 'Uttara Ashadha';

  @override
  String get sharavana => 'Sharavana';

  @override
  String get dhanishta => 'Dhanishta';

  @override
  String get shathabhisha => 'Shathabhisha';

  @override
  String get purvaBhadrapada => 'Purva Bhadrapada';

  @override
  String get uttaraBhadrapada => 'Uttara Bhadrapada';

  @override
  String get addressAddedSuccessfully => 'Address added successfully';

  @override
  String get addressUpdatedSuccessfully => 'Address updated successfully';

  @override
  String get somethingWentWrong => 'Something went wrong!';

  @override
  String get revati => 'Revati';

  @override
  String get enterPhoneNumber => 'Please enter your phone number';

  @override
  String get maximum5PeopleCanBeAdded => 'Maximum 5 people can be added';

  @override
  String get addedToFavorites => 'Added to Favorites';

  @override
  String get addMorePeople => '+add more';

  @override
  String get pleaseEnterYourAddressForPrasad =>
      'Please enter your address for the prasad';

  @override
  String get addressIsRequired => 'Address is required';

  @override
  String get videoOfTheSevaWillBeSentToThisWhatsappNumber =>
      'Video of the puja will be sent to this whatsApp number';

  @override
  String get paymentDetails => 'Payment Details';

  @override
  String get hundi => 'Hundi';

  @override
  String get add => 'Add';

  @override
  String get redeemMudras => 'Redeem Sri Mudras';

  @override
  String get subtotalInclusiveTax => 'Subtotal (inclusive of tax)';

  @override
  String get shippingCharges => 'Shipping Charges';

  @override
  String get oneKg => '1 Kg';

  @override
  String get minimumAmount800 => 'Minimum amount - ₹800';

  @override
  String get templeDescription =>
      'Description: The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too';

  @override
  String get donate => 'Donate';

  @override
  String get reviews => 'Reviews';

  @override
  String get join => 'Join Community';

  @override
  String get justjoin => 'Join';

  @override
  String get prasadam => 'Prasadam';

  @override
  String get daan => 'Daan';

  @override
  String get dosha => 'Dosha';

  @override
  String get states => 'States';

  @override
  String get purpose => 'Purpose';

  @override
  String get deity => 'Deity';

  @override
  String get ladoo => 'Ladoo';

  @override
  String get chakli => 'Chakli';

  @override
  String get tamarindRice => 'Tamarind Rice';

  @override
  String get pongal => 'Pongal';

  @override
  String get boondi => 'Boondi';

  @override
  String get education => 'Education';

  @override
  String get foodDonation => 'Food Donation';

  @override
  String get templeConstruction => 'Temple Construction';

  @override
  String get volunteer => 'Volunteer';

  @override
  String get cleaning => 'Cleaning';

  @override
  String get cooking => 'Cooking';

  @override
  String get nagaDosha => 'Naga Dosha';

  @override
  String get rahuDosha => 'Rahu Dosha';

  @override
  String get ketuDosha => 'Ketu Dosha';

  @override
  String get tamilNadu => 'Tamil Nadu';

  @override
  String get karnataka => 'Karnataka';

  @override
  String get kerala => 'Kerala';

  @override
  String get andhraPradesh => 'Andhra Pradesh';

  @override
  String get marriage => 'Marriage';

  @override
  String get lakshmi => 'Lakshmi';

  @override
  String get ganesh => 'Ganesh';

  @override
  String get shiva => 'Shiva';

  @override
  String get percent10Off => '10% off';

  @override
  String get percent20Off => '20% off';

  @override
  String get percent30Off => '30% off';

  @override
  String get ratting1Star => '1 Star';

  @override
  String get ratting2Stars => '2 Stars';

  @override
  String get ratting3Stars => '3 Stars';

  @override
  String get ratting4Stars => '4 Stars';

  @override
  String get ratting5Stars => '5 Stars';

  @override
  String get selectPriceRange => 'Select price range';

  @override
  String get above => '& above';

  @override
  String get clearAll => 'Clear All';

  @override
  String get starsAlignFavor =>
      'The stars align in your favor today, bringing opportunities for growth. Stay open to change, and you’ll find yourself closer to your personal goals.';

  @override
  String get nextSpinIn => 'Come back for your next spin in:';

  @override
  String get goodDay => 'You will have a good day';

  @override
  String get earned50Mudras => 'You’ve earned 50 Sri Mudras';

  @override
  String get betterLuckNextTime => 'Better Luck next time';

  @override
  String get earned15Mudras => 'You’ve earned 15 Sri Mudras';

  @override
  String get earned10Mudras => 'You’ve earned 10 Sri Mudras';

  @override
  String get luckyToday => 'You have the blessing of goddess Lakshmi.';

  @override
  String get noRewards =>
      'Read your astro of the day, Come back tomorrow and spin again.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get wellPlayed => 'Well Played';

  @override
  String get privacyPolicyData =>
      'We value your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, and protect your data when you use this application.\n\nWe collect personal information such as your name, contact details, and other data that you provide during the registration or use of the app. We use this information to enhance your user experience and provide you with relevant content and features.\n\nWe will not share your personal information with third parties without your consent, except as required by law. We implement appropriate security measures to safeguard your data and ensure its confidentiality.\n\nBy using this app, you consent to the collection and use of your personal data as outlined in this Privacy Policy. If you do not agree with this policy, please discontinue use of the application immediately.';

  @override
  String get termsAndConditionsData =>
      'By accessing and using this application, you agree to comply with and be bound by the following terms and conditions. The content provided within this app is for general informational purposes only and may be subject to change without prior notice. You acknowledge that you are responsible for maintaining the confidentiality of your account information and any activities that occur under your account.\n\nWe reserve the right to modify or discontinue the services at any time without liability. This app may contain links to third-party websites, and we are not responsible for the content or practices of those sites. By using this application, you agree to indemnify and hold harmless the developers from any claims, damages, or losses arising from your use of this app.\n\nThese terms are governed by the laws of the jurisdiction in which the app is operated. If you do not agree to these terms, you must discontinue use of the application immediately.';

  @override
  String get addresses => 'Addresses';

  @override
  String discountOff(Object off) {
    return '$off% OFF';
  }

  @override
  String get unknownItem => 'Unknown Item';

  @override
  String get shippingAddress => 'Shipping Address';

  @override
  String get categories => 'Categories';

  @override
  String get favourites => 'Favourites';

  @override
  String get more => 'More';

  @override
  String get expectedDelivery => 'Expected Delivery by 7 days';

  @override
  String get productDescription => 'Product Description';

  @override
  String get units => 'Units';

  @override
  String get descriptionAboutProduct => 'Description About Product';

  @override
  String get additionalInformation => 'Additional Information';

  @override
  String get outOfStock => 'Out of Stock';

  @override
  String get discount50Above => '50% & above';

  @override
  String get discount40Above => '40% & above';

  @override
  String get discount30Above => '30% & above';

  @override
  String get discount20Above => '20% & above';

  @override
  String get discount10Above => '10% & above';

  @override
  String get dailyPujaKit => 'Daily Pooja Kit';

  @override
  String get idolsComboKit => 'Idols Combo Kit';

  @override
  String get festivalKits => 'Festival Kits';

  @override
  String get pujaUtensils => 'Pooja Utensils';

  @override
  String get flowersKit => 'Flowers Kit';

  @override
  String get popularity => 'Popularity';

  @override
  String get popularAlbums => 'Popular Albums';

  @override
  String get aries => 'Mesha';

  @override
  String get taurus => 'Vrishabha';

  @override
  String get gemini => 'Mithuna';

  @override
  String get cancer => 'Karka';

  @override
  String get leo => 'Simha';

  @override
  String get virgo => 'Kanya';

  @override
  String get libra => 'Tula';

  @override
  String get scorpio => 'Vrishchika';

  @override
  String get sagittarius => 'Dhanu';

  @override
  String get capricorn => 'Makara';

  @override
  String get aquarius => 'Kumbha';

  @override
  String get pisces => 'Meena';

  @override
  String get exploreSacredSigns => 'Explore Sacred Signs';

  @override
  String get bookPrasadam => 'Book Prasadha';

  @override
  String get tithi => 'Tithi';

  @override
  String get nakshathra => 'Nakshathra';

  @override
  String get paksha => 'Paksha';

  @override
  String get karma => 'Karma';

  @override
  String get yoga => 'Yoga';

  @override
  String get sunPosition => 'Sun Position';

  @override
  String get sunRise => 'Sunrise';

  @override
  String get sunSet => 'Sunset';

  @override
  String get moonPosition => 'Moon Position';

  @override
  String get moonRise => 'Moonrise';

  @override
  String get moonSet => 'Moonset';

  @override
  String get gulikaKaal => 'Gulika Kaal';

  @override
  String get exploreBooks => 'Explore Books';

  @override
  String get letTheWordsOfSages =>
      'Let the words of the sages guide you—start reading and awaken your inner self!';

  @override
  String get levels => 'Levels';

  @override
  String get level => 'Level';

  @override
  String get sharpenMemoryWinAwards =>
      'Sharpen your memory, win\n exciting awards!';

  @override
  String get coins => 'Sri Mudras';

  @override
  String get trendingVideos => 'Trending Videos';

  @override
  String get coinsHistory => 'Sri Mudras History';

  @override
  String get credit => 'Credit';

  @override
  String get debit => 'Debit';

  @override
  String get comeBackForYourNextSpin => 'Come back for your next spin in:';

  @override
  String get pairTheDeities => 'Pair the deities with their vahanas!';

  @override
  String get congratsLevelledUp => 'Congratulations Levelled Up';

  @override
  String get goToLevels => 'Go to levels';

  @override
  String get reArrangeTheVerse => 'Rearrange the Mantra, earn Sri Mudras!';

  @override
  String get noLevelsFound => 'No levels found';

  @override
  String get timeIsUp => 'Time is up!';

  @override
  String get tryAgainMakeItCount => 'Try again make it count!';

  @override
  String get meditateForTheEntireTimeAndGainRewards =>
      'Watch your breath be Mindful and Meditate ';

  @override
  String get unlockSacredInsights => 'Unlock Sacred Insight';

  @override
  String get yourFutureIsHiddenInTheNumber =>
      'Your Future is Hidden in the Number!';

  @override
  String get signup => 'Signup';

  @override
  String get login => 'Login';

  @override
  String get enterYourPhoneNumber => 'Enter your Phone Number';

  @override
  String get generateOTP => 'Generate OTP';

  @override
  String get byContinuingYouAgreeToOur => 'By continuing you agree to our';

  @override
  String get update => 'Update';

  @override
  String get historyOfTemple => 'History of the temple';

  @override
  String get media => 'Media';

  @override
  String get tuneInFocus =>
      'Tune in, focus, and let the sound guide you to serenity';

  @override
  String get noAudio => 'No Audio';

  @override
  String get areYouSureDelete => 'Are you sure you want to delete?';

  @override
  String get delete => 'Delete';

  @override
  String get deleteClip => 'Delete Clip';

  @override
  String get showAll => 'Show All';

  @override
  String get popularArtist => 'Popular Artist';

  @override
  String get addToQueue => 'Add to Queue';

  @override
  String get addedToQueue => 'Added to Queue';

  @override
  String get addToPlaylist => 'Add to Playlist';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String get removeFromFav => 'Remove from Favorites';

  @override
  String get addToFav => 'Add to Favorites';

  @override
  String myCoins(Object coinsCount) {
    return 'My Sri Mudras $coinsCount';
  }

  @override
  String get ratingsLowToHigh => 'Ratings (Low to High)';

  @override
  String get ratingsHighToLow => 'Ratings (High to Low)';

  @override
  String get priceLowToHigh => 'Price (Low to High)';

  @override
  String get priceHighToLow => 'Price (High to Low)';

  @override
  String get sortBy => 'Sort by';

  @override
  String get proceedToCart => 'Proceed to cart';

  @override
  String get similarProducts => 'Similar Products';

  @override
  String get writeAReview => 'Write a Review';

  @override
  String get rateTheProduct => 'Rate the Product';

  @override
  String get writeYourReview => 'Write Your Review';

  @override
  String get shopNow => 'Shop Now';

  @override
  String get noDescriptionAvailable => 'No description available';

  @override
  String get addQuantity => 'Add Quantity';

  @override
  String get sacredCards => 'Sacred Cards';

  @override
  String get unfoldDestinyMessage =>
      'Unfold the message that destiny holds for you.';

  @override
  String get comeAgainToTryLuckAfter => 'Come again to try your luck after :';

  @override
  String get sacredNumbers => 'Sacred Numbers';

  @override
  String get pickNumberMeaning => 'Pick a number to unveil its divine meaning.';

  @override
  String get whatWillYouChoose => 'What Will You Choose ? Card or Number';

  @override
  String get everyCardHasStory => 'Every Card Has a Story, Waiting for You!';

  @override
  String get futureHiddenInNumber => 'Your Future is Hidden in the Number!';

  @override
  String get revealDivineMessage => 'Reveal your divine message.';

  @override
  String get tapToSelect => 'Tap to select';

  @override
  String get gallery => 'Gallery';

  @override
  String get doneProceedToTemple => 'Click on ‘done’ & proceed to your temple!';

  @override
  String get limitExceeded => 'Limit exceeded (maximum 5).';

  @override
  String get enterDeityName => 'Enter deity name';

  @override
  String get cancel => 'Cancel';

  @override
  String get daivMandir => 'Daiv Mandir';

  @override
  String get shloka => 'Shloka';

  @override
  String get beejMantra => 'Beej Mantra';

  @override
  String get topTemples => 'Top Temples';

  @override
  String get report => 'Report';

  @override
  String get thanksForYourFeedback => 'Thanks For Your Feedback';

  @override
  String get whyAreYouReportingThisPost => 'Why are you reporting this post?';

  @override
  String get irrelevant => 'Irrelevant';

  @override
  String get iJustDontLike => 'I just don t like';

  @override
  String get unwantedContent => 'Unwanted content,';

  @override
  String get scamFraudOrSpam => 'Scam, fraud or spam';

  @override
  String get areYouSureYouWantToUnfollow => 'Are you sure you want to unfollow';

  @override
  String get areYouSureLeaveCommunity =>
      'Are you sure you want to leave this Temple Community?';

  @override
  String get chooseyourdeity => 'Choose Your Deity';

  @override
  String get done => 'Done';

  @override
  String get luckySpin => 'Lucky Spin';

  @override
  String get noOrdersFound => 'No orders found';

  @override
  String get raisedIssues => 'Raised Issues';

  @override
  String get open => 'Open';

  @override
  String get close => 'Close';

  @override
  String get noQuestion => 'No Question';

  @override
  String get noIssues => 'No Issues available';

  @override
  String get start => 'Start';

  @override
  String get emailCopiedToClipBoard => 'Email copied to clipboard';

  @override
  String get revealYourDivineMessage => 'Reveal your divine message';

  @override
  String get create => 'Create';

  @override
  String get loading => 'Loading...';

  @override
  String get luckNotInFav =>
      'Luck not in your favour, read your today’s Astro and try again tomorrow..';

  @override
  String earned50Coins(Object val) {
    return 'Earned $val Coins !!';
  }

  @override
  String get noReelsMessage => 'No reels are there. Please come back later';

  @override
  String get createYourMandir => 'Create Your Daiv Mandir';

  @override
  String get createYourMandirTagline1 =>
      'Begin your day with devotion by building a space of your';

  @override
  String get createYourMandirTagline2 => 'favourite Gods and seek blessings';

  @override
  String get noClipsPosted => 'No Clips Posted';

  @override
  String get purohith => 'Purohit';

  @override
  String get games => 'Games';

  @override
  String get loginDialogText1 =>
      'You\'re just one step away,\nLog in to unlock this experience.';

  @override
  String get loginDialogText2 =>
      'Enjoy seamless access to all the features of Daiv';

  @override
  String get doItLater => 'I\'ll do it Later!';

  @override
  String get loginNow => 'Login Now';

  @override
  String get dailyDevotion => 'Daily Devotion';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get unfollowed => 'Unfollowed';

  @override
  String get proceedToPayment => 'Proceed to Payment';

  @override
  String get mythologyCaps => 'Mythology';
}
