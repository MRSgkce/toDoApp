import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  // const CustomCard({super.key});
  final String title;
  final String subtitle;
  final String imageUrl;

  const CustomCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20,
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: imagePlace,
      ),
    );
  }

  Widget get imagePlace {
    return imageUrl.isEmpty
        ? SizedBox(height: 100, width: 100, child: Placeholder())
        : Image.network(imageUrl);
  }
}
