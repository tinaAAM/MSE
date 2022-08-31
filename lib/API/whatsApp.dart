import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsApp {
  launchWhatsapp() async {
    var whatsapp = "+249123246987";
    var whatsappAndroid = Uri.parse(
        "whatsapp://send?phone=$whatsapp&text=Hi, from MSE mobile app");
    if (await canLaunchUrl(whatsappAndroid)) {
      await launchUrl(whatsappAndroid);
    } else {}
  }
  /* static Future<void> openWhatSapChat() async {
    String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      platformVersion = await FlutterOpenWhatsapp.platformVersion;
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    FlutterOpenWhatsapp.sendSingleMessage(
        "249918032245", "Hi, from MSE mopile app");
  }*/
}
