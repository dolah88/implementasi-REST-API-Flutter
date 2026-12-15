import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../services/user_service.dart';

class UserDirectoryPage extends StatefulWidget {
  const UserDirectoryPage({super.key});

  @override
  State<UserDirectoryPage> createState() => _UserDirectoryPageState();
}

class _UserDirectoryPageState extends State<UserDirectoryPage> {
  late Future<List<UserProfile>> usersFuture;
  String query = '';

  @override
  void initState() {
    super.initState();
    usersFuture = fetchUsers();
  }

  Future<void> reload() async {
    setState(() {
      usersFuture = fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Direktori Pengguna'),
        actions: [
          IconButton(onPressed: reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Cari nama atau negara...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (val) => setState(() => query = val.toLowerCase()),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<UserProfile>>(
              future: usersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Tidak dapat memuat data pengguna.'),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: reload,
                          child: const Text('Coba lagi'),
                        ),
                      ],
                    ),
                  );
                }

                final allUsers = snapshot.data ?? [];
                final filtered = allUsers
                    .where(
                      (u) =>
                          u.fullName.toLowerCase().contains(query) ||
                          u.country.toLowerCase().contains(query),
                    )
                    .toList();

                if (filtered.isEmpty) {
                  return const Center(child: Text('Data pengguna kosong'));
                }

                return RefreshIndicator(
                  onRefresh: reload,
                  child: ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final user = filtered[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(user.pictureThumb),
                        ),
                        title: Text(
                          user.fullName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('${user.country} • ${user.email}'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => Scaffold(
                                appBar: AppBar(title: Text(user.fullName)),
                                body: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CircleAvatar(
                                          radius: 60,
                                          backgroundImage: NetworkImage(
                                            user.pictureLarge,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          user.fullName,
                                          style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(user.email),
                                        const SizedBox(height: 4),
                                        Text('Telepon: ${user.phone}'),
                                        const SizedBox(height: 4),
                                        Text('Negara: ${user.country}'),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
