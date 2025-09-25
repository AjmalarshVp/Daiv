import 'package:flutter_svg/svg.dart';

import '../../common_import.dart';

class CustomSvgIcons extends StatefulWidget {
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final double? size;
  final double? width;
  final double? height;
  final double? containerWidth;
  final double? containerHeight;
  final String icon;
  final Color? color;
  final int count;
  final Key? countKey;
  final String? semanticsLabel;
  final bool expandTouchable;
  final double? touchableWidth;
  final double? touchableHeight;
  final MainAxisAlignment? mainAxisAlignment;

  const CustomSvgIcons(
      {super.key,
      this.onTap,
      this.size,
      required this.icon,
      this.color,
      this.padding,
      this.height = 20,
      this.width = 18,
      this.containerHeight = 30,
      this.containerWidth = 70,
      this.count = 0,
      this.countKey,
      this.semanticsLabel,
      this.expandTouchable = false,
      this.touchableWidth,
      this.mainAxisAlignment,
      this.touchableHeight});

  @override
  State<CustomSvgIcons> createState() => _CustomSvgIconsState();
}

class _CustomSvgIconsState extends State<CustomSvgIcons> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: buildTouchableIcons(context),
    );
  }

  Widget buildTouchableIcons(BuildContext context) {
    if (widget.expandTouchable) {
      return SizedBox(
        height: widget.touchableHeight ?? 40,
        width: widget.touchableWidth ?? 40,
        child: buildStack(context),
      );
    } else {
      return buildStack(context);
    }
  }

  Stack buildStack(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Padding(
          padding: widget.padding != null
              ? widget.padding!
              : const EdgeInsets.all(0),
          child: SvgPicture.asset(
            widget.icon,
            height: widget.height,
            width: widget.width,
            colorFilter: widget.color != null
                ? ColorFilter.mode(
                    widget.color != null
                        ? widget.color!
                        : Theme.of(context).primaryColor,
                    BlendMode.srcIn)
                : null,
          ),
        ),
      ],
    );
  }
}

class SvgIcons {
  static String layerIcon = "assets/svg/layer.svg";
  static String favIcon = "assets/svg/favIcon.svg";

  // static String starIcon = "assets/svg/star_iocnsvg.svg";
  static String starIcon = "assets/svg/star_filled.svg";
  static String backArrowIcon = "assets/svg/back_arrow.svg";
  static String rightArrowIcon = "assets/svg/right_arrow_icon.svg";
  static String appleIcon = "assets/svg/apple_icon.svg";
  static String googleIcon = "assets/svg/google_icon.svg";
  static String searchIcon = "assets/svg/search_icon.svg";
  static String galleryIcon = "assets/svg/gallery_icon.svg";
  static String thankYouIcon = "assets/svg/thank_you.svg";
  static String editIcon = "assets/svg/edit_icon.svg";
  static String musicIcon = "assets/svg/music_icon.svg";
  static String speakerIcon = "assets/svg/speaker_icon.svg";

  static String muteIcon = "assets/svg/mute_icon.svg";
  static String closeIcon = "assets/svg/close_icon.svg";
  static String playIcon = "assets/svg/play_sound.svg";
  static String aquariusIcon = "assets/svg/aquarius_icon.svg";
  static String ariesIcon = "assets/svg/aries_icon.svg";
  static String cancerIcon = "assets/svg/cancer_icon.svg";
  static String capricornIcon = "assets/svg/capricorn_icon.svg";
  static String geminiIcon = "assets/svg/gemini_icon.svg";
  static String leoIcon = "assets/svg/leo_icon.svg";
  static String libraIcon = "assets/svg/libra_icon.svg";
  static String piscesIcon = "assets/svg/pisces_icon.svg";
  static String sagittariusIcon = "assets/svg/sagittarius_icon.svg";
  static String scorpioIcon = "assets/svg/scorpio_icon.svg";
  static String taurusIcon = "assets/svg/taurus_icon.svg";
  static String virgoIcon = "assets/svg/virgo_icon.svg";
  static String sunriseIcon = "assets/svg/sunrise.svg";
  static String sunsetIcon = "assets/svg/sunset.svg";
  static String moonriseIcon = "assets/svg/moonrise.svg";
  static String moonsetIcon = "assets/svg/moonset.svg";
  static String levelUnlockIcon = "assets/svg/unlock_icon.svg";
  static String levelLockIcon = "assets/svg/lock_icon.svg";
  static String playVideoIcon = "assets/svg/play_icon.svg";
  static String pauseVideoIcon = "assets/svg/pause_icon.svg";
  static String happyEmojiIcon = "assets/svg/emoji-happy.svg";
  static String shareIcon = "assets/svg/share_icon.svg";
  static String shareIcon1 = "assets/svg/share_icon1.svg";
  static String wideIcon = "assets/svg/wide_icon.svg";
  static String astroIcon = "assets/svg/astro.svg";
  static String homeIcon = "assets/svg/home_icon.svg";
  static String samajIocn = "assets/svg/samaj.svg";
  static String sevaIcon = "assets/svg/seva_icon.svg";
  static String shanIocn = "assets/svg/shan.svg";
  static String storeIcon = "assets/svg/store_icon.svg";
  static String clockIcon = "assets/svg/clock_icon.svg";
  static String closeCircleIcon = "assets/svg/close_circle_icon.svg";
  static String unlockIcon = "assets/svg/unlock_icon.svg";
  static String lockIcon = "assets/svg/lock_icon.svg";
  static String thumbIcon = "assets/svg/thumb_icon.svg";
  static String notificationIcon = "assets/svg/notification_icon.svg";
  static String forwardIcon = "assets/svg/forward_button.svg";
  static String backWardIcon = "assets/svg/backward_button.svg";
  static String horizontalThreeDots = "assets/svg/three_dots_hor.svg";
  static String repeatIcon = "assets/svg/repeate-music.svg";
  static String shuffleIcon = "assets/svg/suffle_icon.svg";
  static String pauseIcon = "assets/svg/pause_music_icon.svg";
  static String forwardArrow = "assets/svg/forward_arrow.svg";
  static String plusIcon = "assets/svg/plus_icon.svg";
  static String menuThreeDot = "assets/svg/three_dot_menu.svg";
  static String categoryIcon = "assets/svg/category_icon.svg";
  static String backIcon = "assets/svg/back_icon.svg";
  static String heartIcon = "assets/svg/heart_icon.svg";
  static String favFilledIcon = "assets/svg/filled_heart.svg";
  static String backward10Second = "assets/svg/backward_10_seconds.svg";
  static String foreward10Second = "assets/svg/foreward_10_econds.svg";
  static String camera = 'assets/svg/camera_Icon.svg';
  static String drawerIcon = 'assets/svg/drawer_menu.svg';
  static String femaleIcon = 'assets/svg/female_avatar.svg';
  static String maleIcon = 'assets/svg/male_Avatar.svg';
  static String othersIcon = 'assets/svg/others_Avatar.svg';
  static String donations = 'assets/svg/Donations.svg';
  static String help = 'assets/svg/Help_center.svg';
  static String myorders = 'assets/svg/My_Orders.svg';
  static String community = 'assets/svg/Community_Channel.svg';
  static String languages = 'assets/svg/Languages.svg';
  static String languageIcon = 'assets/svg/language_icon.svg';
  static String coupons = 'assets/svg/Coupons_Referrals.svg';
  static String setting = 'assets/svg/Setting.svg';
  static String view_more = 'assets/svg/view_more.svg';
  static String location = 'assets/svg/location.svg';
  static String downloadicon = 'assets/svg/downloadicon.svg';
  static String calendar2 = 'assets/svg/calendar2.svg';
  static String cross = 'assets/svg/cross.svg';
  static String plus2 = 'assets/svg/plus.svg';
  static String mudra2 = 'assets/svg/mudrasvg.svg';
  static String checkbox2 = 'assets/svg/checkbox.svg';

  static String checkedIcon = "assets/svg/checked_icon.svg";
  static String uncheckedIcon = "assets/svg/unchecked_icon.svg";
  static String locationIcon = "assets/svg/location.svg";
  static String flashIcon = "assets/svg/flash_icon.svg";
  static String flashoffIcon = "assets/svg/flashoff.svg";
  static String camSwitch = "assets/svg/cam_switch.svg";
  static String musicOutlinedIcon = "assets/svg/music.svg";
  static String boxalphabet = "assets/svg/boxalphabet.svg";
  static String beejMantraIcon = "assets/svg/beej_mantra.svg";
  static String shlokaIcon = "assets/svg/shloka.svg";
  static String calender = "assets/svg/calender.svg";
  static String alphabet = "assets/svg/alphabet.svg";
  static String selectedImage = "assets/svg/selected_image.svg";
  static String unselectedImage = "assets/svg/unselected_image.svg";
  static String dropdownexpand = "assets/svg/expand_dropdown.svg";
  static String dropdowncollapse = "assets/svg/collapse_dropdown.svg";
  static String filterIcon = "assets/svg/filter_icon.svg";
  static String sortingIcon = "assets/svg/sorting_icon.svg";
  static String heart = "assets/svg/heart.svg";
  static String musicQueueIcon = "assets/svg/queue.svg";
  static String location_icon = "assets/svg/location_icon.svg";
  static String cart_icon = "assets/svg/cart_icon.svg";
  static String filter_icon = "assets/svg/filter_icon.svg";
  static String sort_icon = "assets/svg/sort_icon.svg";
  static String back_arrow = "assets/svg/back_arrow.svg";
  static String auth_backarrow = "assets/svg/auth_backIcon.svg";
  static String flagIndia = "assets/svg/india.svg";
  static String downwardArrow = "assets/svg/downwardArrow.svg";
  static String deleteIcon = "assets/svg/delete_icon.svg";
  static String fire = "assets/svg/fire.svg";
  static String vector = "assets/svg/star.svg";
  static String box = "assets/svg/box.svg";
  static String plus = "assets/svg/plus.svg";
  static String mudra = "assets/svg/mudra.svg";
  static String checkbox = "assets/svg/checkbox.svg";
  static String coupon = "assets/svg/coupon.svg";
  static String minus = "assets/svg/minus.svg";
  static String location1 = "assets/svg/location.svg";
  static String edit = "assets/svg/location.svg";
  static String delet = "assets/svg/location.svg";
  static String favoriteheart = "assets/svg/gold_heart.svg";

  static String bookIcon = "assets/svg/book_icon.svg";
  static String communityIcon = "assets/svg/community_icon.svg";
  static String donationIcon = "assets/svg/donation_icon.svg";
  static String poojaIcon = "assets/svg/pooja_kit.svg";
  static String prasadamIcon = "assets/svg/prasadam_icon.svg";
  static String pujariIcon = "assets/svg/pujari_icon.svg";
  static String samagriIcon = "assets/svg/samagri_icon.svg";
  static String sevaaIcon = "assets/svg/sevaa_icon.svg";
  static String songIcon = "assets/svg/song_icon.svg";
  static String videoIcon = "assets/svg/video_icon.svg";
  static String cutIcon = "assets/svg/cut_icon.svg";
  static String upwardArrow = "assets/svg/upwardArrow.svg";
  static String box1 = "assets/svg/box.svg";
  static String coin = "assets/svg/coin_icon.svg";
  static String filledFav = "assets/svg/filled_heart.svg";
  static String likeIcon = "assets/svg/Icon_set.svg";
  static String mudrasIcon = "assets/svg/mudras_icon.svg";

  static String whitethreedots = "assets/svg/whitethreedots.svg";
  static String notificationdot = 'assets/svg/notificationdot.svg';

  static String forward_arow = "assets/svg/forward_icon.svg";
  static String circleIcon = "assets/svg/circle_icon.svg";
  static String whiteHeart = "assets/svg/white_heart.svg";
  static String redHeart = "assets/svg/red_heart.svg";
  static String checkicon = "assets/svg/checkicon.svg";
  static String checkmarkCircle = "assets/svg/checkmarkCircle.svg";
  static String cancelCircle = "assets/svg/cancelCircle.svg";
  static String radioButton = "assets/svg/radio_icon.svg";
  static String filledRadioButton = "assets/svg/filled_radio.svg";
  static String tumbs_up = "assets/svg/tumbs_up.svg";

  static String call_icon = "assets/svg/call.svg";
  static String copy_icon = "assets/svg/copy.svg";
  static String mail_icon = "assets/svg/mail.svg";
  static String refreshIcon = "assets/svg/refresh.svg";
  static String cross_icon = "assets/svg/cross_icon.svg";

  static String levelsDisabledIcon = "assets/svg/level_disabled_icon.svg";
  static String homeTempIcon = "assets/svg/home_temp.svg";
  static String clipFavIcon = "assets/svg/clip_like_icon.svg";

  static String clipUnFavIcon = "assets/svg/clip_unlike_icon.svg";
  static String cancelIcon = "assets/svg/cancel_icon.svg";
  static String minusIcon = "assets/svg/minus_icon.svg";
  static String redeemCoinsContainer = "assets/svg/redeem_coins_container.svg";
  static String addToCartIcon = "assets/svg/add_to_cart.svg";
  static String addedToCart = "assets/svg/added_to_cart.svg";
}
