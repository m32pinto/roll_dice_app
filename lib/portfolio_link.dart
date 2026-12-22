import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

final Uri _url = Uri.parse('https://portfoliodomarcos.com.br/');

Widget portfolioLink() {
      return TextButton(onPressed: _launchUrl,child:
      Padding(
        padding: const EdgeInsets.only(top: 20),
        child: const
      Text('Ir para o meu portfólio')
          )
        );
      }


Future<void> _launchUrl() async {
  if (!await launchUrl(_url)) {
    throw Exception('Could not launch $_url');
  }
}
// https://pub.dev/documentation/url_launcher/latest/