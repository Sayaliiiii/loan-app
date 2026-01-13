import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice/core/utils/system_design/text_styles.dart';


import '../../../../core/utils/images/images.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      
      resizeToAvoidBottomInset: true,


      body: SafeArea(
        child: SingleChildScrollView(
          
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(Images.logo),
                Text('OTP Verification',style: TextStyleUtils.h18Medium,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: RichText(
                            textAlign: TextAlign.center,
        
                            text: TextSpan(children: [
                          TextSpan(text: "We will send you an ",style: TextStyleUtils.h14Regular.copyWith(color: Colors.black)),
                          TextSpan(text: "One Time Password ",style: TextStyleUtils.h14Medium.copyWith(color: Colors.black)),
                          TextSpan(text: "on this mobile number",style: TextStyleUtils.h14Regular.copyWith(color: Colors.black)),
                        ])),
                      ),
                    ],
                  ),
                ),
                // SizedBox(height: 30,),
                Text('Enter Mobile Number',style: TextStyleUtils.h18Medium,),
        
                SizedBox(height: 10,),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    String? errorText;
        
                    if (state is AuthPhoneNumberInvalid) {
                      errorText = state.message;
                    }else{
                      errorText = "";
                    }
                    return TextFormField(
                      controller: controller,
                      onChanged: (value) {
                        context.read<AuthBloc>().add(PhoneNumberValidated(value));
                      },
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      style: TextStyleUtils.h16Medium.copyWith(color: Colors.black),
                      cursorColor: Colors.black,

                      decoration: InputDecoration(
                        counterText: "",

                        // Use prefix instead of prefixIcon (VERY important)
                        prefix: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            "+91",
                            style: TextStyleUtils.h16Medium.copyWith(color: Colors.black),
                          ),
                        ),

                        hintText: "Enter mobile number",
                        hintStyle: TextStyleUtils.h14Regular.copyWith(color: Colors.grey),

                        errorText: errorText,

                        filled: true,
                        fillColor: Colors.grey.shade100,

                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.deepPurple, width: 1.5),
                        ),

                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.red.shade400, width: 1.2),
                        ),
                      ),
                    );


                  },
                ),
        
        
                ElevatedButton(onPressed: () {
                  print('gsdhghdgehjdhw');
                  context.read<AuthBloc>().add(PhoneSubmitted(controller.text));
                }, child: Text('Sent OTP'))
        
        
        
        
        
              ],
            ),
          ),
        ),
      ),
    );
  }
}
