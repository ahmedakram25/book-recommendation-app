import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';

class AddressModel {
  final String title;
  final String city;
  final String street;
  final String phone;

  const AddressModel({
    required this.title,
    required this.city,
    required this.street,
    required this.phone,
  });
}

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  static const Color _green = Color(0xFF006B15);

  final List<AddressModel> _addresses = [
    const AddressModel(
      title: 'المنزل',
      city: 'القاهرة',
      street: 'شارع شبرا، عمارة 12',
      phone: '01000000000',
    ),
  ];
  int _selectedIndex = 0;

  void _showAddSheet() {
    final formKey = GlobalKey<FormState>();
    final titleC = TextEditingController();
    final cityC = TextEditingController();
    final streetC = TextEditingController();
    final phoneC = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
              16, 20, 16, MediaQuery.of(ctx).viewInsets.bottom + 16),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('إضافة عنوان جديد',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _field(titleC, 'اسم العنوان (المنزل، العمل...)',
                      Icons.label_outline),
                  const SizedBox(height: 12),
                  _field(cityC, 'المدينة', Icons.location_city),
                  const SizedBox(height: 12),
                  _field(streetC, 'الشارع / رقم العمارة', Icons.map_outlined),
                  const SizedBox(height: 12),
                  _field(phoneC, 'رقم الهاتف', Icons.phone_outlined,
                      keyboard: TextInputType.phone),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            _addresses.add(AddressModel(
                              title: titleC.text.trim(),
                              city: cityC.text.trim(),
                              street: streetC.text.trim(),
                              phone: phoneC.text.trim(),
                            ));
                          });
                          Navigator.pop(ctx);
                        }
                      },
                      child: const Text('حفظ العنوان',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _field(TextEditingController c, String label, IconData icon,
      {TextInputType keyboard = TextInputType.text}) {
    return TextFormField(
      controller: c,
      keyboardType: keyboard,
      validator: (v) =>
          (v == null || v.trim().isEmpty) ? 'هذا الحقل مطلوب' : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void _delete(int index) {
    setState(() {
      _addresses.removeAt(index);
      if (_selectedIndex >= _addresses.length) {
        _selectedIndex = _addresses.isEmpty ? 0 : _addresses.length - 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: const Text('العنوان'),
        centerTitle: true,
      ),
      body: _addresses.isEmpty
          ? const Center(
              child: Text(
                'لا توجد عناوين محفوظة',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _addresses.length,
              itemBuilder: (context, index) {
                final a = _addresses[index];
                final selected = index == _selectedIndex;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: selected ? _green : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Icon(
                        selected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: selected ? _green : Colors.grey,
                      ),
                      title: Text(a.title,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('${a.city} - ${a.street}\n${a.phone}'),
                      ),
                      isThreeLine: true,
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _delete(index),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _green,
        foregroundColor: Colors.white,
        onPressed: _showAddSheet,
        icon: const Icon(Icons.add),
        label: const Text('إضافة عنوان'),
      ),
    );
  }
}