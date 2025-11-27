class ApiEndPoints {
  static const refreshToken = 'auth/refreshToken';
  static const logIn = 'auth/check-phone-number/user';
  static const verifyOtp = 'auth/verifyotp';
  static const otpLogin = 'auth/otp/login';
  static const registerUser = 'auth/register/user';
  static const profile = 'user/profiles';
  static const addFCMToken = "fcm/notification/mapping";
  static const getNotification = "fcm/messaging/notifications";
  static const getAllDeity = "worship/user/diety";
  static const userTempleConfig = "worship/user/config";
  static const getTempleConfig = "worship/temple/config";
  static const searchDeity = "worship/dieties/search";
  static const getArti = "worship/artiSongs";
  static const searchArtiSong = "worship/artiSongs/search";
  static const postNewDeity = "worship/user/diety";
  static const getFaq = "user/profiles/faq";
  static const getAllRaisedIssue = "user/profiles/help-center/all";
  static const getAstroPredictions = "astro/predictions";
  static const getAstroPanchang = "astro/panchang";
  static const getUserProfile = "user/profiles";
  static const userPerformPuja = "worship/perform/puja";
  static const dietyReplace = "worship/user/diety/replace";

  // static const getCalendarEvents = "calendar/get/all";
  // static const getCalendarEventsdates = "calendar/get/by-month";

  static const getCalendarEvents = "calendar/get/by/date/user";
  static const getCalendarEventsdates = "calendar/user/get/all";

  static const postUpdateUserProfile = "user/profiles/update";
  static const postSendOtp = "user/profiles/send/otp";
  static const postVerifyOtp = "user/profiles/update/phone";
  static const postVerifyEmail = "user/profiles/verify/send-email";

  static const getQuiz = "quiz/question/quizzes";
  static const postQuizAnswer = "quiz/question/answer";
  static const addReels = "reels/upload";
  static const getMyReels = "reels/all";
  static const musicCategory = "song/category/all/user"; //"song/category/all";
  static const musicCategoryById = "song/category/songs";
  static const createPlayList = "song/playlist/create";
  static const getAllPlayList = "song/all/playlist";
  static const dailyMixMusic = "song/daily/mix";
  static const getAllArtist = "singer/all/songs";
  static const getAllAlbum = "album/all/songs";
  static const getdeleteAccReason = "user/profiles/all/delete/reason";
  static const getTarotData = "tarot/get/tarot/data";
  static const putTarotData = "tarot/update/card/index";

  static String addSongToPlayList(int songId, int playListId) {
    return 'song/playlist/add/$songId/$playListId';
  }

  static String removeSongFromPlayList(int songId, int playListId) {
    return 'song/playlist/remove/$songId/$playListId';
  }

  static String fetchPlayListSongById(int playListId) {
    return 'song/playlist/$playListId';
  }

  static const getAllVideoCategory = "video/category";
  static const getAllTrendingVideo = "video/trending-videos";
  static const postRecent = "video/recentlyPlayed";
  static const postDeleteAccount = "user/profiles/user/delete/request";
  static const postSaveReportAnIssue = "user/profiles/user-help";
  static const putFavVideo = "video/favourite";
  static const getRecentlyPlayed = "video/recentlyPlayed";

  static String getCategoryVideos(String id) => "video/$id/category";

  static String getGameByID(String id) => "memory/match/level/$id";

  static String postGameCompleted(String id) => "memory/match/$id/complete";
  static String getMemoryGameLevel = "memory/match/all/level";

  static String deleteReels(int id) => "reels/delete/$id";
  static const followUnFollow = "follower/toggle";
  static const getReels = "reels/personalized/reels";
  static const getBookCategories = "books/categories";
  static const getBookPreviewById = "books/category";
  static const getAboutBook = "books/";
  static const continueBookRead = "books/continue/reading";
  static const getBookContent = "books/chapters/";
  static const getCommunities = "temple/user/temple";
  static const joinCommunity = "temple/join/";
  static const getMeditationLevels = "meditation";
  static const meditationLevelCompleted = "meditation/add-user-level";
  static const addNewAddress = "e-commerce/user/address/add";
  static const deleteAddress = "e-commerce/user/address/delete";
  static const getAllAddress = "e-commerce/user/address/all";
  static const updateAddress = "e-commerce/user/address/update";
  static const addToCart = "e-commerce/cart/add-product";
  static const getCart = "e-commerce/cart";
  static const eCommFavourites = "e-commerce/favourites";
  static const eCommAddFavourite = "/e-commerce/favourites/add/";
  static const eCommDeleteFavourite = "e-commerce/favourites/delete";
  static const eCommProductDetails = "e-commerce/product/details";
  static const eCommCategories = "e-commerce/product/category";
  static const eCommGetSubCategories = "e-commerce/product/category/categories/dropdown";

  static String eCommSubCategories(int categoryId) =>
      'e-commerce/product/category/$categoryId/sub-categories';

  static String eCommProductsByCategory(int categoryId) =>
      'e-commerce/product/category/$categoryId';

  static String eCommProductsBySubCategory(int subCategoryId, int category) =>
      // 'e-commerce/product/sub-category/$subCategoryId';
      "e-commerce/product/category/$category";

  static String eCommProductReviews(int productId) =>
      'e-commerce/product/feedback/$productId';
  static const getTryLuck = "try/lock/all";
  static const postLuck = "try/lock/award";

  static String getCommunityPosts(String templeId) =>
      "community/post/$templeId/all";
  static const addBookFavorite = "books/favorite/create";
  static const removeBookFavorite = "books/favorites/";
  static const likeCommunity = "community/post/like/";
  static const addBookToContinueReading = "books/continue/reading/add";
  static const getJumbleWordsLevelsAndDetails = "game/jumble/level";
  static const getTryBhagya = "bhagya/chakra/all";
  static const postBhagya = "bhagya/chakra/spin/award";
  static const getJumbleWordsLevels = "game/levels/page";
  static const getSevaByItem = 'temple/get/seva/templates';
  static const getDonationByItem = 'temple/get/donation/templates';
  static const getStateByItem = 'temple/get/states';
  static const getAllUserDonations = "temple/user/order/my/donations";

  static const eCommerceBanner = 'e-commerce/banner';
  static const getTemplesByItem = 'temple/user/order/by-selected-item';
  static const getSevaByTemple = 'temple/user/order/items-list';
  static const getSingleTempleCommunityInfo = 'temple/user/temple';

  static const searchVideo = 'video/search';
  static const searchMusic = 'song/search';
  static const searchBook = 'books/search';
  static const getFavVideos = 'video/allFavourite';
  static const getFavMusic = 'song/favourite/all';
  static const getFavBook = 'books/favourites/all';
  static const getFavTemple = 'temple/favourite';
  static const addTempleFav = 'temple/favourite/toggle';
  static const likeMusic = 'song/favourite/';
  static const likeBook = 'books/favorite/create';

  static const orderSeva = 'temple/user/order/seva';
  static const getPujariCategory = 'purohit/puja/categories/all';
  static const getAllOptions = 'purohit/states/caste';
  static const getFilteredPujari = 'purohit/getAll';
  static const getPurohitCart = 'purohit/booking/cart';
  static const bookingPooja = 'purohit/booking';
  static const addToPujariFav = 'purohit/purohit/favourite/toggle';
  static const addToPujaFav = 'purohit/puja/favourite/toggle';

  static String getPujariSubCategory(int categoryId) =>
      'purohit/category/$categoryId/subcategories';

  static String getCategoryDetail(int categoryId) =>
      'purohit/subcategory/$categoryId';
  static const pujariPaymentVerification = 'purohit/booking/payment/status';
  static const orderPrasadham = 'temple/user/order/prasad';
  static const orderDonation = 'temple/user/order/donate/';
  static const getTotalCoins = 'game/user/totalPoints';
  static const getFollowersAndFollowing = 'follower/followerCount';
  static const getGeneralUsers = 'follower/profile/data';
  static const getExploreTemple = 'temple/explore';
  static const getMudrasHistory = 'game/user/earn/points';
  static const getAllMainDeities = 'temple/main-deity/list';
  static const toggleFollow = 'follower/toggle';
  static const getFollowers = 'follower/followers';
  static const getFollowing = 'follower/following';
  static const interactWithReel = 'reels/interact';
  static const communityPostSearch = 'community/post/search';
  static const homeBanner = 'home/banners/user/all';
  static const createYourMandirBanner = '/worship/temple/config';
  static const getOtherUsers = '/user/profiles/getprofile/{targetId}';
  static const getOtherUserReels = '/reels/{targetUserId}';
  static const musicCategoryByIdWithoutToken = "song/category/songs";
  static const getSamaGriLp = "e-commerce/product/categories/lp";
  static const getPurohitLp = "purohit/explore-puja";
  static const fetchTimeSLot = "temple/seva/available/slots/";
  static const bookSeva = "temple/user/order/seva";
  static String getOrderDetails = 'e-commerce/order/create';
  static String sevaListSearch = 'temple/search';
  static String verifyEmail = 'auth/email/verified';

  static String bookDonation(int id) => 'temple/user/order/donate/$id';

  static String removeSeva(int id) => 'temple/user/order/cart/$id';
  static String getSevaCart = 'temple/user/order/cart';
  static String detDeityById = 'temple/main-deity/list';

  static String sevaCheckout(int id) => '/temple/user/order/check-out/$id';
  static String verifySevaPayment = 'temple/user/order/order/payment/status';
  static String verifyMerchandisePayment = 'e-commerce/order/payment-status';
  static String howeScreenReel = 'reels/clips/mobile/all';
  static String howeScreenPujaList = 'specialPuja/user/discover';

  static String howeScreenPujaDetails(int id) => 'specialPuja/user/puja/$id';

  static String bookHomePuja(int id) => 'specialPuja/user/book/$id';

  // static String bookHomePuja = 'specialPuja/user/book';
  static String homePujaPaymentVerification = 'specialPuja/user/booking/status';
  static String fetchOrderList = 'e-commerce/order/orders';
  static String commonBanner = 'home/banners/user/all';
  static String rateAProduct ='e-commerce/product/feedback/add';

  static String fetchSevaOrderDetails(int id) =>
      'temple/user/order/seva/order/$id';

  static String fetchProductOrderDetails(int id) =>
      'e-commerce/order/user/order/$id';

  static String fetchPujaOrderDetails(int id) => 'specialPuja/user/booking/$id';

  static String fetchBookedPujariDetails(int id) =>
      'purohit/booking/booking/details/$id';

  static String cancelPuja(int id) => 'specialPuja/user/refund/$id';

}
