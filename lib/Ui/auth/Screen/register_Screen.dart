import 'package:evently/Model/Users.dart';
import 'package:evently/Ui/auth/Screen/login_Screen.dart';
import 'package:evently/Ui/auth/widght/custom_text_form_field.dart';
import 'package:evently/Ui/auth/widght/custome_Button.dart';
import 'package:evently/core/AppColor.dart';
import 'package:evently/core/AppRoute.dart';
import 'package:evently/core/utils/dialog_utils.dart';
import 'package:evently/core/utils/firebase_Utils.dart';
import 'package:evently/core/utils/toast_Utils.dart';
import 'package:evently/core/utils/toast_UtilsWrong.dart';
import 'package:evently/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:evently/generated/assets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegisterScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _nameController;
  late final TextEditingController _confirmpasswordController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController =TextEditingController(text:"test1@gmail.com" );
    _passwordController =TextEditingController(text: "Mera@123");
    _nameController =TextEditingController(text:  "Mera");
    _confirmpasswordController =TextEditingController(text: "Mera@123");

  }
  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _confirmpasswordController.dispose();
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
        backgroundColor: theme.colorScheme.background,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey ,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 30,
              children: [
                SizedBox(height: 48,),
                Text(AppLocalizations.of(context)!.createYourAccount,
                  style: theme.textTheme.labelMedium,
                ),
                CustomTextFormField(
                    prefixicon: Icons.person_2_outlined ,
                    labelText:  AppLocalizations.of(context)!.enterYourName,
                    controller: _nameController,
                    validator: (String? text){
                      if(text == null || text.isEmpty){
                         return AppLocalizations.of(context)!.pleaseEnterName ;
                      }
                      return null ;
                    }),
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
                CustomTextFormField(
                    sufficIcon: Icons.visibility ,
                    prefixicon: Icons.lock_outline,
                    labelText:  AppLocalizations.of(context)!.confirmYourPassword,
                    controller: _confirmpasswordController,
                    validator: (String? text){
                      if(text == null || text.isEmpty ){
                          return AppLocalizations.of(context)!.pleaseEnterConfirmPassword;
                      }if( text != _passwordController.text){
                        return AppLocalizations.of(context)!.re_password_validation;
                      }else{
                      return null ;}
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
                  label: Text(AppLocalizations.of(context)!.signUp,
                    style: TextStyle(color: theme.colorScheme.onPrimary),),

                  onPressed: () async {
                    DialogUtils.showLoading(context: context);
                    try {
                      if(_formKey.currentState!.validate()){
                        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                          email: _emailController.text,
                          password: _passwordController.text,
                        );
                      await    FirebaseUtils.addUsersToFirestore(
                             MyUser(
                            name: _nameController.text,
                            email: _emailController.text,
                            Id: credential.user?.uid??""));
                        Navigator.of(context).pop();
                      //    ScaffoldMessenger.of(context)!.showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.register_success)));
                       ToastUtils.showSucces(context,AppLocalizations.of(context)!.register_success);
                       Navigator.of(context).pushReplacementNamed(AppRoute.LoginScreen);
                       }

                    } on FirebaseAuthException catch (e) {
                      if (e.code == 'weak-password') {
                        ToastUtilswrong.showWrong(AppLocalizations.of(context)!.weak_password, context);
                      } else if (e.code == 'email-already-in-use') {
                        ToastUtilswrong.showWrong(AppLocalizations.of(context)!.email_already_exists, context);
                      }
                    } catch (e) {
                      ToastUtilswrong.showWrong(AppLocalizations.of(context)!.something_went_wrong, context);
                    }
                    finally {
                      Navigator.of(context, rootNavigator: true).pop();
                    }
                  },),

                Align(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                            text: AppLocalizations.of(context)!.alreadyHaveAccount,
                            style: theme.textTheme.bodyMedium!.copyWith(
                                color: theme.colorScheme.secondary
                            )
                        ),
                        TextSpan(
                          text: AppLocalizations.of(context)!.login,
                          style:  theme.textTheme.bodyMedium!.copyWith(
                              color: theme.colorScheme.primary,
                              decoration: TextDecoration.underline,
                              decorationColor: theme.colorScheme.primary
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              print("Clicked");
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
                    icon: Icon(FontAwesomeIcons.google,size: 24,) ,
                    backgroundColor:theme.colorScheme.onSurface,
                    label: Text(AppLocalizations.of(context)!.signUpWithGoogle,
                        style: TextStyle(color: theme.colorScheme.primary))
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
