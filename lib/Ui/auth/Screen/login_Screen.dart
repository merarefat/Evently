 import 'package:evently/Model/Users.dart';
import 'package:evently/Ui/auth/widght/custom_text_form_field.dart';
import 'package:evently/Ui/auth/widght/custome_Button.dart';
import 'package:evently/core/AppColor.dart';
import 'package:evently/core/AppRoute.dart';
import 'package:evently/core/utils/dialog_utils.dart';
import 'package:evently/core/utils/firebase_Utils.dart';
import 'package:evently/core/utils/toast_Utils.dart';
import 'package:evently/gen_l10n/app_localizations.dart';
import 'package:evently/providers/User_Provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
 import 'package:evently/generated/assets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/toast_UtilsWrong.dart';
class LoginScreen extends StatefulWidget {
   const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController =TextEditingController();
    _passwordController =TextEditingController();

  }
  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();
   @override
   Widget build(BuildContext context) {
    late TapGestureRecognizer _tapGstureRecognizer;
     final isDark =Theme.of(context).brightness ==Brightness.dark;
     final theme =Theme.of(context);
     return Scaffold(
       appBar: AppBar(
        title: Image.asset(isDark? Assets.Logodark:Assets.imageLogo),
       ),
       body: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 17),
         child: Form(
           key: _formKey,
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             spacing: 30,
             children: [
               SizedBox(height: 48,),
               Text(AppLocalizations.of(context)!.login_to_your_account,
               style: theme.textTheme.labelMedium,
               ),
             CustomTextFormField(
               prefixicon: Icons.email_outlined ,
               labelText:  AppLocalizations.of(context)!.enterYourEmail,
                 controller: _emailController,
                 validator: (String? text){
                   String pattern = r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
                   RegExp regex = RegExp(pattern);

                   if (text == null || text.isEmpty || !regex.hasMatch(text)) {
                     return AppLocalizations.of(context)!.pleaseEnterEmail;
                   }
                   return null;
                 }),
               CustomTextFormField(
                   sufficIcon: Icons.visibility ,
                   prefixicon: Icons.lock_outline,
                   labelText:  AppLocalizations.of(context)!.enterYourPassword,
                   controller: _passwordController,
                   validator: (String? text){
                     final RegExp passwordRegExp = RegExp(
                         r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$'
                     );
                     if (text == null || text.isEmpty || !passwordRegExp.hasMatch(text)) {
                       return AppLocalizations.of(context)!.pleaseEnterPassword;
                     }
                     return null;
                   }),
               Row(
                 mainAxisAlignment: MainAxisAlignment.end,
                 children: [
                   Text(AppLocalizations.of(context)!.forgetPassword,
                     style: theme.textTheme.headlineSmall!.copyWith(
                       color: theme.colorScheme.primary,
                       decoration: TextDecoration.underline,
                        decorationStyle: TextDecorationStyle.solid,
                       decorationColor: theme.colorScheme.primary,
                     ),
                   ),
                 ],
               ),
               CustomeButton(
                 label: Text(AppLocalizations.of(context)!.login,
                 style: TextStyle(color: theme.colorScheme.onPrimary),),
           
               onPressed: () async {

                   if(_formKey.currentState!.validate()) {
                     DialogUtils.showLoading(context: context);
                     try {
                       final credential = await FirebaseAuth.instance
                           .signInWithEmailAndPassword(
                         email: _emailController.text, //متنسيش .text
                         password: _passwordController.text,
                       );
                       final newUser = MyUser(
                           name:credential.user!.displayName ?? "",
                           email: credential.user!.email?? "",
                                Id: credential.user!.uid);
                       
                       Navigator.of(context).pop();
                       context.read<UserProvider>().updateUser(newUser );
                       ToastUtils.showSucces(
                           context, AppLocalizations.of(context)!.welcome_user_name );
                       Navigator.of(context).pushReplacementNamed(
                           AppRoute.routeMain_Layout);
                     } on FirebaseAuthException catch (e) {
                       Navigator.of(context).pop();
                       if (e.code == 'user-not-found') {
                         ToastUtilswrong.showWrong(
                             AppLocalizations.of(context)!.no_user_found, context);
                       } else if (e.code == 'wrong-password') {
                         ToastUtilswrong.showWrong(
                             AppLocalizations.of(context)!.wrong_password, context);
                       } else {
                         return null;
                       }
                     }
                   }
               },),
           
               Align(
                 alignment: Alignment.center,
                 child: RichText(
                   text: TextSpan(
                     children: [
                       TextSpan(
                           text: AppLocalizations.of(context)!.dontHaveAccount,
                           style: theme.textTheme.bodyMedium!.copyWith(
                             color: theme.colorScheme.secondary
                           )
                       ),
                       TextSpan(
                         text: AppLocalizations.of(context)!.signUp,
                         style:  theme.textTheme.bodyMedium!.copyWith(
                           color: theme.colorScheme.primary,
                           decoration: TextDecoration.underline,
                           decorationColor: theme.colorScheme.primary
                         ),
                         recognizer: TapGestureRecognizer()
                           ..onTap = () {
                           Navigator.of(context).pushNamed(AppRoute.register);
                           },
                       ),
                     ],
                   ),
                 ),
               ),
               Row(
                 children: [
                   Expanded(
                     child: Divider(
                       height: 2,
                       color: theme.colorScheme.outline,
                      endIndent: 16,
                     ),
                   ),
                   Text(AppLocalizations.of(context)!.or,
                   style: TextStyle(
                     color: theme.colorScheme.primary
                   ),),
                   Expanded(
                     child: Divider(
                       height: 2,
                       color: theme.colorScheme.outline,
                      indent: 16,
                     ),
                   ),
                 ],
               ),
              CustomeButton(
                onPressed: (){
                 SigninWithGoogle();
                },
                icon: Icon(FontAwesomeIcons.google,size: 24,) ,
                  backgroundColor:theme.colorScheme.onSurface,
                  label: Text(AppLocalizations.of(context)!.loginWithGoogle,
                      style: TextStyle(color: theme.colorScheme.primary))
              ),
           
             ],
           ),
         ),
       ),
     );
   }
 Future< void>  SigninWithGoogle() async {
final GoogleSignInAccount? googleUser =await GoogleSignIn.instance.authenticate();

final GoogleSignInAuthentication googleAuth = googleUser!.authentication;
final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);
await FirebaseAuth.instance.signInWithCredential(credential);
   }
}
