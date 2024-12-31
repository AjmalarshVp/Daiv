class ApiEndPoints {
  static const refreshToken = 'auth/refreshToken';
  static const logIn = 'auth/check-phone-number';
  static const verifyOtp = 'auth/verifyotp';
  static const otpLogin = 'auth/otp/login';
  static const registerUser = 'auth/register/user';
  static const profile = 'user/profiles';
  static const addFCMToken = "addFCMToken";
  static const getAllDeity = "worship/dieties";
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
  static const getCalendarEvents = "calendar/get/all";
  static const postUpdateUserProfile = "/user/profiles/update";
  static const postSendOtp = "/user/profiles/send/otp";
  static const postVerifyOtp = "/user/profiles/update/phone";

  static const getQuiz = "quiz/question/quizzes";
  static const postQuizAnswer = "quiz/question/answer";
  static const musicCategory = "song/category/all";
  static const musicCategoryById = "song/category/songs";
  static const createPlayList = "song/playlist/create";
  static const getAllPlayList = "song/all/playlist";
  static const dailyMixMusic = "song/daily/mix";
  static const getAllArtist = "singer/all/songs";
  static const getAllAlbum = "album/all/songs";
  static const getdeleteAccReason = "user/profiles/all/delete/reason";

  static String addSongToPlayList(int songId, int playListId) {
    return 'song/playlist/toggle/$songId/$playListId';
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
  static const getBookCategories = "books/categories";
  static const getBookPreviewById = "books/category";
  static const getAboutBook = "books/";
  static const getBookContent = "books/chapters/";
}
