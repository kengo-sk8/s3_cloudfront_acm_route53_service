function handler(event) {
  var request = event.request;
  var uri = request.uri;

  if (uri.startsWith("/html/") && uri.endsWith(".html")) {
    return request;
  }

  // 存在しないファイルへのリクエストがあった場合、すべて "/html/index.html" を配信する
  request.uri = "/html/index.html";
  return request;
}