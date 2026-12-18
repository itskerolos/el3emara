import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:el3emara/core/theme/app_colors.dart';
import 'package:el3emara/core/widgets/app_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final form = GlobalKey<FormState>();

  String normalize(String value) {
    return value.replaceAllMapped(
      RegExp('[٠-٩]'),
          (match) => '٠١٢٣٤٥٦٧٨٩'
          .indexOf(match[0]!)
          .toString(),
    );
  }

  void submit() {
    if (!form.currentState!.validate()) return;

    FocusScope.of(context).unfocus();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('صيغة الرقم صحيحة'),
        content: const Text(
          'دي تجربة للواجهة. لم يتم إرسال كود أو حفظ الرقم.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('رجوع'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 430,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Brand(width: 108),
        
                  const SizedBox(height: 26),
        
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: AppColors.border,
                      ),
                    ),
                    child: Form(
                      key: form,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'تسجيل الدخول',
                            style: TextStyle(
                              color: AppColors.ink,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
        
                          const Text(
                            'اكتب رقم الموبايل المسجّل في عمارتك.',
                            style: TextStyle(
                              color: AppColors.subtitle,
                              fontSize: 15,
                            ),
                          ),
        
                          const SizedBox(height: 22),
        
                          TextFormField(
                            textDirection: TextDirection.ltr,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
        
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp('[0-9٠-٩]'),
                              ),
                              LengthLimitingTextInputFormatter(11),
                            ],
        
                            decoration: InputDecoration(
                              labelText: 'رقم الموبايل',
                              hintText: '01XXXXXXXXX',
        
                              prefixIcon: const Icon(
                                Icons.phone_outlined,
                                color: AppColors.blue,
                              ),
        
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
        
                            validator: (value) {
                              final phone = normalize(value ?? '');
        
                              if (!RegExp(r'^01[0125][0-9]{8}$')
                                  .hasMatch(phone)) {
                                return 'اكتب رقم موبايل مصري من ١١ رقم';
                              }
        
                              return null;
                            },
        
                            onFieldSubmitted: (_) => submit(),
                          ),
        
                          const SizedBox(height: 18),
        
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              minimumSize: const Size(0, 54),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
        
                            onPressed: submit,
        
                            child: const Text(
                              'متابعة',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 18),
        
                  const Text(
                    'نسخة تطوير · التحقق من صيغة الرقم فقط',
                    style: TextStyle(
                      color: AppColors.caption,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}