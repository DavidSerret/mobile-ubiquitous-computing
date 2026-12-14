part of 'registration_page.dart';

class _RegistrationPageState extends State<RegistrationPage> {
  // Controllers for registration input.
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true; // Hide the password by default.

  void showMessage(String message) {
    // Display an error message.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  void registerStudent() {
    // Validate registration information.
    String name = nameController.text.trim(); // Read user input.
    String email = emailController.text.trim();
    String ageText = ageController.text.trim();
    String password = passwordController.text;

    if (name.isEmpty || // Check for empty fields.
        email.isEmpty ||
        ageText.isEmpty ||
        password.trim().isEmpty) {
      showMessage('Please fill in all fields.');
      return;
    }

    int? age = int.tryParse(ageText); // Convert age from String to integer.

    if (age == null || age <= 0) {
      showMessage('Please enter a valid age.');
      return;
    }

    Navigator.push(
      // Open Login Page and pass student data.
      context,
      MaterialPageRoute(
        builder: (context) {
          return LoginPage(
            registeredName: name,
            registeredEmail: email,
            registeredAge: age,
            registeredPassword: password,
          );
        },
      ),
    );
  }

  void clearForm() {
    // Clear all input fields.
    nameController.clear();
    emailController.clear();
    ageController.clear();
    passwordController.clear();

    setState(() {
      hidePassword = true;
    });
  }

  @override
  void dispose() {
    nameController.dispose(); // Release controller resources.
    emailController.dispose();
    ageController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Registration'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Create Your Profile',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'Enter your name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  hintText: 'Enter your age',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Enter your password',
                  border: const OutlineInputBorder(),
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
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: clearForm,
                      child: const Text('Clear'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: registerStudent,
                      child: const Text('Register'),
                    ),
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
