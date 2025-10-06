import 'package:flutter/material.dart';
import 'package:hashnex/Model/register_model.dart';
import 'package:hashnex/Screen/login_screen.dart';
import 'package:hashnex/Service/api_service.dart';
import 'package:hashnex/Widget/my_button.dart';
import 'package:hashnex/Widget/my_custom_field.dart';
import 'package:hashnex/Widget/my_custom_toast.dart';
import 'package:hashnex/constant.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController    = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _register() async{
    if (_formKey.currentState!.validate()) {
      final api = ApiService();
      Register? response = await api.register(_usernameController.text.toString(), _emailController.text.toString(), _passwordController.text.toString());
      if (response != null) {
        if(response.status == 200){
          MyCustomToast.init(context).showToast(
            message: response.message,
            icon: Icons.info,
            backgroundColor: Colors.green,
          );
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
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
    _usernameController.dispose();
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
              SizedBox(height: 60),
              // Username Field
              MyCustomField(
                controller: _usernameController,
                labelText: 'Name',
                prefixIcon: Icons.account_circle_outlined,
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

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

              // Register Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: MyCustomButton(
                  text: 'Registration',
                  isLoading: false,
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    _register();
                  },
                ),
              ),

              SizedBox(height: 20),

              // Login link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Already have an account?',style: TextStyle(color: textColor),),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                    },
                    child: Text('Login',style: TextStyle(color: primaryColor),),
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
