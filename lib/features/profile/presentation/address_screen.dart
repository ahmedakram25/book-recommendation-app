import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/address_model.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_cubit.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  static const Color _green = Color(0xFF006B15);

  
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
            16,
            20,
            16,
            MediaQuery.of(ctx).viewInsets.bottom + 16,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if(state is AuthSuccess){ 
                    Navigator.pop(ctx);
                  }
                  if (state is AuthFailure) { // replace with your actual error state name
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.errorMessage)),
                  );
                }
                },
                builder: (context, state) {
                  final bool isLoading = state is AuthLoading;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'إضافة عنوان جديد',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _field(
                        titleC,
                        'اسم العنوان (المنزل، العمل...)',
                        Icons.label_outline,
                      ),
                      const SizedBox(height: 12),
                      _field(cityC, 'المدينة', Icons.location_city),
                      const SizedBox(height: 12),
                      _field(
                        streetC,
                        'الشارع / رقم العمارة',
                        Icons.map_outlined,
                      ),
                      const SizedBox(height: 12),
                      _field(
                        phoneC,
                        'رقم الهاتف',
                        Icons.phone_outlined,
                        keyboard: TextInputType.phone,
                      ),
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
                          onPressed: isLoading? null : () async {
                            if (formKey.currentState!.validate()) {
                              List<AddressModel> _currentAddresses = context.read<AuthCubit>().currentUser?.address ?? [];
                               
                              await context.read<AuthCubit>().updateUserData(
                                newAddress: [
                                  ..._currentAddresses,
                                  AddressModel(
                                          title: titleC.text.trim(),
                                          city: cityC.text.trim(),
                                          street: streetC.text.trim(),
                                          phone: phoneC.text.trim(),
                                        )
                                ],
                              );
                            }
                          },
                          child: isLoading? 
                          const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                          :
                          const Text(
                            'حفظ العنوان',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _field(
    TextEditingController c,
    String label,
    IconData icon, {
    TextInputType keyboard = TextInputType.text,
  }) {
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

 Future<void> _delete(int index) async {
  final current = context.read<AuthCubit>().currentUser?.address ?? [];
  final updated = List<AddressModel>.from(current)..removeAt(index);

  await context.read<AuthCubit>().updateUserData(newAddress: updated);

  if (_selectedIndex >= updated.length) {
    setState(() {
      _selectedIndex = updated.isEmpty ? 0 : updated.length - 1;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    List<AddressModel> currentAddresses = context.watch<AuthCubit>().currentUser?.address ?? [];
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: const Text('العنوان'),
        centerTitle: true,
      ),
      body: currentAddresses.isEmpty
          ? const Center(
              child: Text(
                'لا توجد عناوين محفوظة',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: currentAddresses.length,
              itemBuilder: (context, index) {
                final a = currentAddresses[index];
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
                      title: Text(
                        a.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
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
