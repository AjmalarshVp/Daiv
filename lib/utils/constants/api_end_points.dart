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
  static const getQuiz = "quiz/question/quizzes";
  static const postQuizAnswer = "quiz/question/answer";
  static const getAllVideoCategory = "video/category";
  static const getAllTrendingVideo = "video/trending-videos";
  static const postRecent = "video/recentlyPlayed";
  static const putFavVideo = "video/favourite";
  static const getRecentlyPlayed = "video/recentlyPlayed";
  static String getCategoryVideos(String id) => "video/$id/category";
  static String getGameByID(String id) => "memory/match/level/$id";
  static String postGameCompleted(String id) =>
      "memory/match/level/$id/complete";
  static String getMemoryGameLevel = "memory/match/all/level";
}
