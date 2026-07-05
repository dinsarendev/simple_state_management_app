import 'package:simple_state_management_app/app/models/post/PostResponse.dart';
import 'package:simple_state_management_app/app/network/api_client_impl.dart';
import 'package:simple_state_management_app/constants/constant_uri.dart';

import '../../../app/models/post/Content.dart';

class PostService {
  var apiClient = ApiClientImpl();

  Future<List<Content>> getAllPost({int? page, int? limit}) async {
    List<Content> list = [];
    var response = await apiClient.get(
      "${ConstantUri.postAllPath}?page=${page ?? 0}&size=${limit ?? 10}&status=ACT",
    );
    if (response != null) {
      print("${response.toString()}");
      var postResponse = PostResponse.fromJson(response);
      if(postResponse.data != null) {
        if (postResponse.data!.content!.isNotEmpty) {
          list.addAll(postResponse.data!.content!);
        }
      }

    }
    return list;
  }
}
