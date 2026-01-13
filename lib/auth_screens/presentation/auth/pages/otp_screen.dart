
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice/auth_screens/presentation/auth/pages/login_view.dart';

import '../../../../core/utils/system_design/text_styles.dart';
import '../../../../core/utils/images/images.dart';
import '../../../../core/utils/system_design/text_styles.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/otp_input_screen.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key, required this.phoneNumber});
  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text('Go back',style: TextStyleUtils.h18Medium.copyWith(color: Colors.white),),
        leading: IconButton(onPressed: () {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
            return LoginView();
          },));

        }, icon: Icon(Icons.arrow_back_rounded,color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30,),
            Image.asset(Images.logo),
        
            Text('OTP verification',style: TextStyleUtils.h18Medium,),
        
            SizedBox(height: 30,),
            Text('Enter the OTP sent to - +91-$phoneNumber',style: TextStyleUtils.h18Medium,),
        
            SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: OtpInputField(
                length: 6,onCompleted: (otp) {
                  print("svagdvshc");
                  context.read<AuthBloc>().add(OtpVerified(phoneNumber,otp: otp));
        
        
              },),
            )
            // BlocBuilder<AuthBloc, AuthState>(
            //   builder: (context, state) {
            //     String? errorText;
            //
            //     if (state is AuthPhoneNumberInvalid) {
            //       errorText = state.message;
            //     }else{
            //       errorText = "";
            //     }
            //     return  TextFormField(
            //
            //       onChanged: (value) {
            //         context.read<AuthBloc>().add(PhoneNumberValidated(value));
            //       },
            //
            //       keyboardType: TextInputType.number, // Displays the numeric keyboard
            //       inputFormatters: <TextInputFormatter>[
            //         FilteringTextInputFormatter.digitsOnly // Allows only digits 0-9
            //       ]   ,
            //       controller: controller,
            //
            //       decoration: InputDecoration(
            //           errorText: errorText,
            //           prefixText: '+91-',prefixStyle: TextStyleUtils.h14Medium.copyWith(color: Colors.black)),
            //     );
            //   },
            // ),
        
        
            // ElevatedButton(onPressed: () {
            //   print('gsdhghdgehjdhw');
            //   context.read<AuthBloc>().add(PhoneSubmitted(controller.text));
            // }, child: Text('Sent OTP'))
        
        
        
        
        
          ],
        ),
      ),
    );
  }
}
