import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/repositries.dart/authenication_repo.dart';
import 'package:get/get.dart';
class AppBindings implements Bindings {
  @override
  void dependencies() {
        Get.lazyPut(() => AuthRepo(apiClient: Get.find()));
    Get.lazyPut(() => AuthenticationController(authRepo: Get.find()));
   
  }
}
