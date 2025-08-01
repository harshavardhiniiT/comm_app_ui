import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String password = '';
  String userType = 'Normal'; // Default user type
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade50,
              Colors.blue.shade100,
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo or App Icon
                  const Icon(
                    Icons.person_add,
                    size: 100,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 20),
                  // Title
                  const Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Fill in your details to get started',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Form
                  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            // Full Name
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Full Name',
                                prefixIcon: const Icon(Icons.person),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              keyboardType: TextInputType.name,
                              onChanged: (val) => name = val,
                              validator: (val) => 
                                val!.isEmpty ? 'Please enter your name' : null,
                            ),
                            const SizedBox(height: 20),
                            
                            // Email
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Email',
                                prefixIcon: const Icon(Icons.email),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              onChanged: (val) => email = val,
                              validator: (val) => 
                                val!.isEmpty ? 'Please enter your email' : 
                                !val.contains('@') ? 'Please enter a valid email' : null,
                            ),
                            const SizedBox(height: 20),
                            
                            // Password
                            TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword 
                                      ? Icons.visibility 
                                      : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              obscureText: _obscurePassword,
                              onChanged: (val) => password = val,
                              validator: (val) => 
                                val!.isEmpty ? 'Please enter a password' : 
                                val.length < 6 ? 'Password must be at least 6 characters' : null,
                            ),
                            const SizedBox(height: 20),
                            
                            // User Type Selection
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'User Type:',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: ChoiceChip(
                                    label: const Text('Normal'),
                                    selected: userType == 'Normal',
                                    onSelected: (selected) {
                                      if (selected) {
                                        setState(() {
                                          userType = 'Normal';
                                        });
                                      }
                                    },
                                    selectedColor: Colors.blue,
                                    labelStyle: TextStyle(
                                      color: userType == 'Normal' 
                                        ? Colors.white 
                                        : Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: ChoiceChip(
                                    label: const Text('Deaf'),
                                    selected: userType == 'Deaf',
                                    onSelected: (selected) {
                                      if (selected) {
                                        setState(() {
                                          userType = 'Deaf';
                                        });
                                      }
                                    },
                                    selectedColor: Colors.blue,
                                    labelStyle: TextStyle(
                                      color: userType == 'Deaf' 
                                        ? Colors.white 
                                        : Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: ChoiceChip(
                                    label: const Text('Mute'),
                                    selected: userType == 'Mute',
                                    onSelected: (selected) {
                                      if (selected) {
                                        setState(() {
                                          userType = 'Mute';
                                        });
                                      }
                                    },
                                    selectedColor: Colors.blue,
                                    labelStyle: TextStyle(
                                      color: userType == 'Mute' 
                                        ? Colors.white 
                                        : Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            
                            // Sign Up Button
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 5,
                                ),
                                onPressed: _isLoading 
                                    ? null 
                                    : () {
                                        if (_formKey.currentState!.validate()) {
                                          setState(() => _isLoading = true);
                                          // Simulate signup process
                                          Future.delayed(const Duration(seconds: 2), () {
                                            setState(() => _isLoading = false);
                                            print('Name: $name');
                                            print('Email: $email');
                                            print('User Type: $userType');
                                            // TODO: Handle actual signup
                                          });
                                        }
                                      },
                                child: _isLoading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Text(
                                        'SIGN UP',
                                        style: TextStyle(
                                          fontSize: 16,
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
                  const SizedBox(height: 20),
                  
                  // Login Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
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