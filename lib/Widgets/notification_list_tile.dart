import 'package:flutter/material.dart';

class NotificationListTile extends StatelessWidget {
  final String image;
  final String title;
  final String text;

  const NotificationListTile({
    super.key,
    required this.image,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
      ),
      subtitle: Text(text),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration:
              BoxDecoration(color: Theme.of(context).colorScheme.onBackground),
          child: Image(
            height: 45,
            image: AssetImage(image),
          ),
        ),
      ),
    );
  }
}
