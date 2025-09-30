import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class InformationScreen extends StatelessWidget {
  const InformationScreen({super.key});

  static const String phoneNumber = '0123456789'; // Số điện thoại mẫu

  Future<void> _makePhoneCall() async {
    final Uri url = Uri.parse('tel:$phoneNumber');
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> _openYouTube() async {
    final Uri url = Uri.parse('https://www.youtube.com/');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                'Thông tin cá nhân',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              const ListTile(
                leading: Icon(Icons.person_outline),
                title: Text('Họ và tên'),
                subtitle: Text('Trương Nguyễn Bảo Ngọc'),
              ),
              const ListTile(
                leading: Icon(Icons.school),
                title: Text('Trường'),
                subtitle: Text('Trường Đại học Công Nghệ TP.HCM - HUTECH'),
              ),
              const ListTile(
                leading: Icon(Icons.class_),
                title: Text('Lớp'),
                subtitle: Text('22DTHE4'),
              ),
              const ListTile(
                leading: Icon(Icons.numbers),
                title: Text('MSSV'),
                subtitle: Text('2280611873'),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _makePhoneCall,
                icon: const Icon(Icons.phone),
                label: Text('Gọi điện: $phoneNumber'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _openYouTube,
                icon: const Icon(Icons.play_circle_outline),
                label: const Text('Mở YouTube'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}