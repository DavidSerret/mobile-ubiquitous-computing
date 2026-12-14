part of 'login_page.dart';

class _LoginPageState extends State<LoginPage> {
  // The underscore makes this class library-private.

  // Controllers for login input.
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Hide the password by default.
  bool hidePassword = true;

  // Display an error message.
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // Validate login information.
  void loginStudent() {
    // Read the login input.
    String email = emailController.text.trim();
    String password = passwordController.text;

    // Check for empty fields.
    if (email.isEmpty || password.trim().isEmpty) {
      showMessage('Please fill in all fields.');
      return;
    }

    // Compare input with registered information.
    if (email == widget.registeredEmail &&
        password == widget.registeredPassword) {
      // Open Home Page and replace Login Page.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return HomePage(
              studentName: widget.registeredName,
              studentEmail: widget.registeredEmail,
              studentAge: widget.registeredAge,
              studentPassword: widget.registeredPassword,
            );
          },
        ),
      );
    } else {
      showMessage('Invalid email or password.'); // Incorrect credentials.
    }
  }

  @override
  void dispose() {
    // Release controller resources when the State is removed.
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Login'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),

              // Login icon.
              const Icon(
                Icons.lock,
                size: 80,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              const Text(
                'Welcome Back',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Please log in to continue.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              // Email input.
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),

              const SizedBox(height: 16),

              // Password input.
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Enter your password',
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      hidePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Login button.
              ElevatedButton(
                onPressed: loginStudent,
                child: const Text('Login'),
              ),

              const SizedBox(height: 10),

              // Return to Registration Page.
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Back to Registration'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
