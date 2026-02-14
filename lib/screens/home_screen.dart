import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/account_provider.dart';
import 'add_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AccountProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Password Manager"),
        centerTitle: true,
      ),
      body: provider.accounts.isEmpty
          ? const Center(child: Text("Belum ada data"))
          : ListView.builder(
              itemCount: provider.accounts.length,
              itemBuilder: (context, index) {
                final account = provider.accounts[index];

                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Text(
                        account.siteName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(account.username),
                          const SizedBox(height: 4),
                          const Text(
                            "••••••••••",
                            style: TextStyle(letterSpacing: 2),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AddScreen(
                              account: account,
                              index: index,
                            ),
                          ),
                        );
                      },
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                            IconButton(
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: () {
                                Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => AddScreen(
                                    account: account,
                                    index: index,
                                    ),
                                ),
                                );
                            },
                            ),
                            IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => provider.deleteAccount(index),
                            ),
                        ],
                        ),

                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
    backgroundColor: const Color(0xFF2962FF),
    foregroundColor: Colors.white, // ✅ ini bikin icon & text putih
    icon: const Icon(Icons.add),
    label: const Text(
        "Tambah",
        style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        ),
    ),
    onPressed: () {
        Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AddScreen()),
    );
  },
),

    );
  }
}
