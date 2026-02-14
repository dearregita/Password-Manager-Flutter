import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/account.dart';
import '../providers/account_provider.dart';

class AddScreen extends StatefulWidget {
  final Account? account;
  final int? index;

  const AddScreen({super.key, this.account, this.index});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final siteController = TextEditingController();
  final userController = TextEditingController();
  final passController = TextEditingController();
  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();

//Kondisi Add atau Edit
    if (widget.account != null) {
      siteController.text = widget.account!.siteName;
      userController.text = widget.account!.username;
      passController.text = widget.account!.password;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AccountProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.account == null ? "Tambah Akun" : "Edit Akun"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildInput("Nama Website", siteController),
            const SizedBox(height: 16),
            buildInput("Username", userController),
            const SizedBox(height: 16),
            TextField(
              controller: passController,
              obscureText: obscurePassword,
              decoration: InputDecoration(
                labelText: "Password",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    obscurePassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final newAccount = Account(
                    siteName: siteController.text,
                    username: userController.text,
                    password: passController.text,
                  );

                  if (widget.account == null) {
                    provider.addAccount(newAccount);
                  } else {
                    provider.updateAccount(
                        widget.index!, newAccount);
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(widget.account == null
                          ? "Akun berhasil ditambahkan"
                          : "Akun berhasil diperbarui"),
                    ),
                  );

                  Navigator.pop(context);
                },
                child: Text(
                    widget.account == null ? "Simpan" : "Update"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildInput(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
