
import 'package:cc_budget/repositries.dart/authenication_repo.dart';
import 'package:cc_budget/repositries.dart/homerepo.dart';
import 'package:cc_budget/services/apiservices.dart';
import 'package:get/get.dart';

Future<void> init() async {
  Get.lazyPut(() => HttpApiClient());
  Get.lazyPut(() => AuthRepo(apiClient: Get.find()));
 Get.lazyPut(() => HomeRepo(apiClient: Get.find()));
}
