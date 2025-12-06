import 'package:responsi_2_mobile_paket1_h1d023013/helpers/user_info.dart';

class LogoutBloc {
  static Future logout() async {
    await UserInfo().logout();
  }
}