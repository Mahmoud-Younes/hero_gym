import 'package:flutter/material.dart';

import 'package:hero_gym/features/member/data/models/service.dart';

class ServiceList extends StatelessWidget {
  final List<Service> services;

  const ServiceList({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) {
      return const Text('لا توجد خدمات متاحة حالياً');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('الخدمات المتاحة', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        ...services.map(
          (service) => Card(
            child: ListTile(
              title: Text(service.name),
              subtitle: Text(service.description),
            ),
          ),
        ),
      ],
    );
  }
}
