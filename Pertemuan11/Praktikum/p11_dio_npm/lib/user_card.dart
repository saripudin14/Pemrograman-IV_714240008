import 'package:flutter/material.dart';
import 'user.dart';

// Baris label : nilai, dipakai kedua card
Widget _infoRow(String label, String? value) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 90,
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      Expanded(child: Text(': $value')),
    ],
  );
}

// Card biru: hasil POST
class UserCard extends StatelessWidget {
  final UserCreate usrCreate;
  const UserCard({super.key, required this.usrCreate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.lightBlue[200],
      ),
      child: Column(
        children: [
          _infoRow('ID', usrCreate.id),
          _infoRow('Name', usrCreate.name),
          _infoRow('Job', usrCreate.job),
          _infoRow('Created At', usrCreate.createdAt),
        ],
      ),
    );
  }
}

// CHALLENGE: Card oranye: hasil PUT
class UserUpdateCard extends StatelessWidget {
  final UserUpdate usrUpdate;
  const UserUpdateCard({super.key, required this.usrUpdate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.orange[200],
      ),
      child: Column(
        children: [
          _infoRow('Name', usrUpdate.name),
          _infoRow('Job', usrUpdate.job),
          _infoRow('Updated At', usrUpdate.updatedAt),
        ],
      ),
    );
  }
}