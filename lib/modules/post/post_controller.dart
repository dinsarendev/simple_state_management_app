import 'package:get/get.dart';
import 'package:simple_state_management_app/app/models/post/Content.dart';
import 'package:simple_state_management_app/app/network/api_client_impl.dart';
import 'package:simple_state_management_app/modules/post/services/post_service.dart';

class PostController extends GetxController{
  var loading = false.obs;
  var apiClient = ApiClientImpl();
  var postService = PostService();
  var list = <Content>[].obs;

  @override
  void onInit() {
    getAllPosts();
    super.onInit();
  }

  getAllPosts() async {
    list.value = [];
    loading.value = true;
    var response = await postService.getAllPost(page: 0, limit: 10);
    if(response.isNotEmpty){
      list.addAll(response);
    }
    loading.value =false;
  }
}