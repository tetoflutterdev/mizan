// ignore_for_file: avoid_print, unused_field, deprecated_member_use, camel_case_types, file_names
import 'package:flutter/material.dart';
import 'package:mizanapp/screens/MizanApp_Home.dart';
import 'package:mizanapp/widgets/custom_dropdown_dialog_field.dart';

class MizanApp_Login extends StatefulWidget {
  const MizanApp_Login({super.key});

  @override
  State<MizanApp_Login> createState() => _MizanApp_LoginState();
}

class _MizanApp_LoginState extends State<MizanApp_Login> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController balanceController = TextEditingController();

  String? selectedCountry;
  bool _isSalaryHidden = true;
  bool _isBalanceHidden = true;

  static const List<String> _countries = [
    "مصر",
    "السعودية",
    "الامارات",
    "البحرين",
    "الكويت",
    "قطر",
    "عمان",
    "اليمن",
    "العراق",
    "الأردن",
    "سوريا",
    "لبنان",
    "فلسطين",
    "السودان",
    "ليبيا",
    "تونس",
    "الجزائر",
    "المغرب",
  ];

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    salaryController.dispose();
    balanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: const Center(
          child: Text(
            "ميزان",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              fontFamily: 'ReemKufi',
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Center(
                  child: SizedBox(
                    width: 200,
                    child: Image.asset("assets/images/login.gif"),
                  ),
                ),

                TextFormField(
                  controller: userNameController,
                  decoration: const InputDecoration(
                    labelText: "اسم المستخدم",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'برجاء إدخال البيانات المطلوبة';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "الايميل",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'برجاء إدخال البيانات المطلوبة';
                    }
                    else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                        .hasMatch(value)) {
                      return 'برجاء إدخال ايميل صالح';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: salaryController,
                  obscureText: _isSalaryHidden,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "الراتب الشهري",
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isSalaryHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: _isSalaryHidden ? Colors.grey : Colors.blue,
                      ),
                      onPressed: () {
                        setState(() {
                          _isSalaryHidden = !_isSalaryHidden;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'برجاء إدخال البيانات المطلوبة';
                    } else if (double.tryParse(value) == null) {
                      return 'برجاء إدخال رقم صالح';
                    } else if (double.tryParse(value)! < 0) {
                      return 'برجاء إدخال رقم موجب';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: balanceController,
                  obscureText: _isBalanceHidden,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "الرصيد البنكي",
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isBalanceHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: _isBalanceHidden ? Colors.grey : Colors.blue,
                      ),
                      onPressed: () {
                        setState(() {
                          _isBalanceHidden = !_isBalanceHidden;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'برجاء إدخال البيانات المطلوبة';
                    } else if (double.tryParse(value) == null) {
                      return 'برجاء إدخال رقم صالح';
                    } else if (double.tryParse(value)! < 0) {
                      return 'برجاء إدخال رقم موجب';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                CustomDropdownDialogField(
                  value: selectedCountry,
                  hintText: "أختر بلدك",
                  items: _countries,
                  menuWidth: 150,
                  menuMargin: const EdgeInsets.only(left: 10, bottom: 80),
                  onChanged: (country) {
                    setState(() {
                      selectedCountry = country;
                    });
                  },
                ),
                const SizedBox(height: 20),

                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Colors.green),
                    padding: MaterialStateProperty.all(
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    ),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MizanappHome(
                            userName: userNameController.text,
                            email: emailController.text,
                            salary: salaryController.text,
                            balance: balanceController.text,
                            country: selectedCountry ?? "مصر",
                          ),
                        ),
                      );
                    } else {
                      print("فشل تسجيل الدخول، يرجى ملء جميع الحقول");
                    }
                  },
                  child: const Text(
                    "تسجيل",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'ReadexPro',
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
