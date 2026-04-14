import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';

class UserController extends GetxController {
  final _storge = GetStorage();
  String _nameKey = 'name';
  String _emailKey = 'email';
  var name = "Ibrahim".obs;
  var email = "hima@email.com".obs;

  @override
  void onInit() {
    // TODO: implement onInit

    String storgNameStuts = _storge.read(_nameKey) ?? 'Add Name';
    String storgEmailStuts = _storge.read(_emailKey) ?? 'Add Email';
    name.value = storgNameStuts;
    email.value = storgEmailStuts;
    super.onInit();

  }

  void updateUserData(String newName, String newEmail) {
    name.value = newName;
    email.value = newEmail;
    _storge.write(_nameKey, name.value);
    _storge.write(_emailKey, email.value);
  }
}
