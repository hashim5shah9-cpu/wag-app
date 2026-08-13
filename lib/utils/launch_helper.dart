import 'package:url_launcher/url_launcher.dart';

class LaunchHelper {
  static Future<void> callNumber(String number) async {
    final Uri uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  static Future<void> openWhatsApp(String phone, {String message = ''}) async {
    final cleanPhone = phone.replaceAll(RegExp(r'[\s\-\+]'), '');
    final Uri uri = Uri(
      scheme: 'https',
      host: 'wa.me',
      path: '/$cleanPhone',
      queryParameters: message.isNotEmpty ? {'text': message} : null,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openMaps(String address) async {
    final Uri uri = Uri(
      scheme: 'https',
      host: 'www.google.com',
      path: '/maps/search/',
      queryParameters: {'api': '1', 'query': address},
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
