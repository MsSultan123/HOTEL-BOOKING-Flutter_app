import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/user_profile.dart';

class DocumentTile extends StatelessWidget {
  final UserDocument document;

  const DocumentTile({super.key, required this.document});

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('MMM d, yyyy').format(document.uploadedAt);
    return Card(
      child: ListTile(
        leading: const Icon(Icons.description_outlined),
        title: Text(document.title),
        subtitle: Text('${document.type} • $date'),
        trailing: IconButton(
          icon: const Icon(Icons.download_outlined),
          onPressed: () {},
        ),
      ),
    );
  }
}
