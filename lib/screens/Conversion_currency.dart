// ignore_for_file: unnecessary_string_interpolations, file_names
import 'package:flutter/material.dart';
import 'package:mizanapp/Models/api_service.dart';
import 'package:mizanapp/Models/currency_model.dart';
import 'package:mizanapp/widgets/custom_dropdown_dialog_field.dart';

class ConversionCurrency extends StatefulWidget {
  final String userName;

  const ConversionCurrency({super.key, required this.userName});
  @override
  State<ConversionCurrency> createState() => _ConversionCurrencyState();
}

class _ConversionCurrencyState extends State<ConversionCurrency> {
  CurrencyModel? myCurrencyData;
  bool isLoading = true;
  String? fromCountry;
  String? toCountry;
  String result = "0.00";
  final TextEditingController _amountController = TextEditingController();

  static const List<String> _currencies = [
    "الدولار الأمريكي (USD)",
    "اليورو (EUR)",
    "الجنيه الإسترليني (GBP)",
    "الين الياباني (JPY)",
    "اليوان الصيني (CNY)",
    "الدولار الكندي (CAD)",
    "الدولار الأسترالي (AUD)",
    "الفرنك السويسري (CHF)",
    "الريال السعودي (SAR)",
    "الدرهم الإماراتي (AED)",
    "الدينار الكويتي (KWD)",
    "الريال القطري (QAR)",
    "الدينار البحريني (BHD)",
    "الريال العماني (OMR)",
    "الجنيه المصري (EGP)",
    "الليرة التركية (TRY)",
    "الروبل الروسي (RUB)",
    "البيزو المكسيكي (MXN)",
    "الروبية الهندية (INR)",
  ];

  @override
  void initState() {
    super.initState();
    getRatesFromApi();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> getRatesFromApi() async {
    ApiService api = ApiService();
    var data = await api.fetchExchangeRates();

    if (!mounted) return;
    setState(() {
      myCurrencyData = data;
      isLoading = false;
    });
  }

  void calculateConversion() {
    if (fromCountry == null ||
        toCountry == null ||
        _amountController.text.isEmpty) {
      return;
    }

    String fromCode = fromCountry!.split('(').last.replaceAll(')', '').trim();
    String toCode = toCountry!.split('(').last.replaceAll(')', '').trim();

    double? fromRate = myCurrencyData?.rates[fromCode]?.toDouble();
    double? toRate = myCurrencyData?.rates[toCode]?.toDouble();

    double amount = double.tryParse(_amountController.text) ?? 0.0;

    if (fromRate != null && toRate != null) {
      double finalResult = (amount / fromRate) * toRate;

      setState(() {
        result = "${finalResult.toStringAsFixed(2)} $toCode";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF1E0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFEF1E0),
        scrolledUnderElevation: 0,
        title: const Center(
          child: Text(
            "تحويل العملات",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              fontFamily: 'ReemKufi',
            ),
          ),
        ),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: getRatesFromApi,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      SizedBox(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(right: 40, top: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: const Color(0xFFB1BE94),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "مرحبًا بك في ميزان يا بشمهندس ${widget.userName}，في هذه الصفحة يمكنك تحويل العملات بسهولة والحصول على قيمتها بالدولار أو العملات الأخرى.",
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontFamily: 'ReemKufi',
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              top: -35,
                              child: Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.black,
                                ),
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  'assets/images/logo (2).png',
                                  height: 60,
                                  width: 30,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "اختر العمله المراد تحويلها:👇",
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: 'Lateef',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          CustomDropdownDialogField(
                            value: toCountry,
                            hintText: "أختر العمله المراد التحويل إليها ",
                            items: _currencies,
                            menuWidth: 190,
                            menuMargin: const EdgeInsets.only(
                              left: 15,
                              bottom: 15,
                            ),
                            onChanged: (selectedCurrency) {
                              setState(() {
                                toCountry = selectedCurrency;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(
                            width: 100,
                            child: Center(
                              child: Text(
                                "إلى:  👈",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontFamily: 'Lateef',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: CustomDropdownDialogField(
                              value: fromCountry,
                              hintText: "أختر العمله",
                              items: _currencies,
                              menuWidth: 190,
                              menuMargin: const EdgeInsets.only(
                                left: 15,
                                bottom: 15,
                              ),
                              onChanged: (selectedCurrency) {
                                setState(() {
                                  fromCountry = selectedCurrency;
                                });
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                      TextField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "أدخل المبلغ المراد تحويله",
                          alignLabelWithHint: true,
                        ),
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: () {
                          setState(() {
                            result = "تحويل";
                          });
                          calculateConversion();
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFB1BE94),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            "تحويل",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontFamily: 'Lateef',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        width: 200,
                        height: 130,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xFFB1BE94),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            result,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 20,
                              fontFamily: 'Lateef',
                              fontWeight: FontWeight.bold,
                            ),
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
