import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simple_state_management_app/data/local/user_data_local.dart';
import 'package:simple_state_management_app/modules/post/post_controller.dart';
import 'package:simple_state_management_app/modules/startup/splash_view.dart';

class PostView extends StatelessWidget {
  const PostView({super.key});

  @override
  Widget build(BuildContext context) {
    var postController = Get.put(PostController());
    return Obx(() {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("Posts", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.cyan,
          actions: [
            IconButton(
              onPressed: () {
                UserDataLocal.removeToken();
                Get.offAll(SplashView());
              },
              icon: Icon(Icons.logout),
            ),
          ],
        ),
        body: postController.loading.value
            ? Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: () async {
                  postController.getAllPosts();
                },
                child: ListView.builder(
                  itemCount: postController.list.length,
                  itemBuilder: (context, index) {
                    var data = postController.list[index];
                    return ListTile(title: Text("${data.title}"));
                  },
                ),
              ),
      );
    });
  }
}
