import 'package:flutter/material.dart';
import 'package:hashnex/Model/login_model.dart';
import 'package:hashnex/Screen/deal_screen.dart';
import 'package:hashnex/Screen/registration_screen.dart';
import 'package:hashnex/Service/api_service.dart';
import 'package:hashnex/Widget/my_button.dart';
import 'package:hashnex/Widget/my_custom_field.dart';
import 'package:hashnex/Widget/my_custom_toast.dart';
import 'package:hashnex/constant.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      final api = ApiService();
      Login? response = await api.login(_emailController.text.toString(), _passwordController.text.toString());
      if (response != null) {
        if(response.status == 200){
          MyCustomToast.init(context).showToast(
            message: response.message,
            icon: Icons.info,
            backgroundColor: Colors.green,
          );
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DealScreen(userId: response.id)),
          );
        }else{
          MyCustomToast.init(context).showToast(
            message: response.message,
            icon: Icons.clear,
            backgroundColor: Colors.pink,
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgMainColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 80),
              ClipOval(
                child: Image.asset(
                  "assets/images/logo.png",
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 32),
              // Email Field
              MyCustomField(
                controller: _emailController,
                labelText: 'Email',
                prefixIcon: Icons.alternate_email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  // খুব সাধারণ email validation
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              // Password Field
              MyCustomField(
                controller: _passwordController,
                labelText: 'Password',
                isPassword: true,
                prefixIcon: Icons.lock_open,
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),

              SizedBox(height: 30),

              // Login Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: MyCustomButton(
                  text: 'Login',
                  isLoading: false,
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    _login();
                  },
                ),
              ),

              SizedBox(height: 20),

              // Forget password & signup links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Doesn't have an account?",style: TextStyle(color: textColor),),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegistrationScreen(),
                        ),
                      );
                    },
                    child: Text('Registration',style: TextStyle(color: primaryColor),),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
