class ConstantUri {
  static const baseUri = "https://dummyjson.com";
  static const postPath = "$baseUri/posts";

  static const baseLocalUri = "http://10.30.1.157:30033";
  static const loginPath = "$baseLocalUri/api/oauth/token";
  static const refreshTokenPath = "$baseLocalUri/api/oauth/refresh";
  static const postAllPath = "$baseLocalUri/api/app/post";
}