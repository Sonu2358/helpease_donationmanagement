import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() => runApp(const HelpEaseApp());

class HelpEaseApp extends StatelessWidget {
  const HelpEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HelpEase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto', useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}

// ==================== SPLASH SCREEN ====================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        _createRoute(const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFC1D9), Color(0xFFFFF5F7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.volunteer_activism, size: 100, color: Colors.pinkAccent),
            SizedBox(height: 20),
            Text("HelpEase 💗",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Spreading kindness made easy",
                style: TextStyle(fontSize: 16, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}

// ==================== LOGIN PAGE ====================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isPasswordVisible = false;

  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email == "sonu@gmail.com" && password == "09876") {
      Fluttertoast.showToast(msg: "Login successful 💖");
      Navigator.pushReplacement(context, _createRoute(const RoleSelectPage()));
    } else {
      Fluttertoast.showToast(msg: "Invalid email or password 😢");
    }
  }

  void navigateToRegister() {
    Navigator.push(context, _createRoute(const RegisterPage()));
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const SizedBox(height: 60),
              const Icon(Icons.volunteer_activism,
                  color: Colors.pinkAccent, size: 100),
              const SizedBox(height: 20),
              const Text("Welcome to HelpEase 💕",
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.pinkAccent)),
              const SizedBox(height: 40),
              TextField(
                controller: emailController,
                decoration: inputDecoration("Email", Icons.email),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: passwordController,
                obscureText: !isPasswordVisible,
                decoration: inputDecoration("Password", Icons.lock,
                    suffix: IconButton(
                      icon: Icon(isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    )),
              ),
              const SizedBox(height: 30),
              pinkButton("Login", login),
              const SizedBox(height: 20),
              TextButton(
                onPressed: navigateToRegister,
                child: const Text("Don't have an account? Register",
                    style: TextStyle(color: Colors.pinkAccent)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== REGISTER PAGE ====================
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void register() {
    Fluttertoast.showToast(msg: "Registered successfully 💗");
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: backButton(context),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const Icon(Icons.person_add,
                  color: Colors.pinkAccent, size: 90),
              const SizedBox(height: 20),
              const Text("Create Account 💖",
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.pinkAccent)),
              const SizedBox(height: 30),
              TextField(
                  controller: nameController,
                  decoration: inputDecoration("Name", Icons.person)),
              const SizedBox(height: 20),
              TextField(
                  controller: emailController,
                  decoration: inputDecoration("Email", Icons.email)),
              const SizedBox(height: 20),
              TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: inputDecoration("Password", Icons.lock)),
              const SizedBox(height: 30),
              pinkButton("Register", register),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== ROLE SELECT PAGE ====================
class RoleSelectPage extends StatelessWidget {
  const RoleSelectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: backButton(context),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Select your role 💫",
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.pinkAccent)),
              const SizedBox(height: 40),
              pinkButton("🎁 Donor", () {
                Navigator.push(context, _createRoute(const DonorHomePage()));
              }),
              const SizedBox(height: 20),
              pinkButton("💗 Receiver", () {
                Navigator.push(context, _createRoute(const ReceiverHomePage()));
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== DONOR PAGE ====================
class DonorHomePage extends StatefulWidget {
  const DonorHomePage({super.key});

  @override
  State<DonorHomePage> createState() => _DonorHomePageState();
}

class _DonorHomePageState extends State<DonorHomePage> {
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final qtyController = TextEditingController();
  static List<Map<String, dynamic>> donations = [];

  void addDonation() {
    if (titleController.text.isEmpty ||
        descController.text.isEmpty ||
        qtyController.text.isEmpty) {
      Fluttertoast.showToast(msg: "All fields are required!");
      return;
    }

    donations.add({
      "title": titleController.text,
      "description": descController.text,
      "quantity": qtyController.text,
      "status": "Available"
    });

    titleController.clear();
    descController.clear();
    qtyController.clear();

    setState(() {});
    Fluttertoast.showToast(msg: "Donation added successfully 🎁");
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      _createRoute(const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Donor Home 💖"),
          backgroundColor: Colors.transparent,
          leading: backButton(context),
          actions: [logoutIcon(logout)],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: inputDecoration("Donation Title", Icons.title),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descController,
                decoration: inputDecoration("Description", Icons.text_snippet),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: qtyController,
                decoration: inputDecoration("Quantity", Icons.numbers),
              ),
              const SizedBox(height: 15),
              pinkButton("Add Donation", addDonation),
              const SizedBox(height: 20),
              const Text("Your Donations:",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: donations.length,
                  itemBuilder: (context, i) {
                    final d = donations[i];
                    return Card(
                      child: ListTile(
                        title: Text(d["title"]),
                        subtitle: Text(
                            "${d["description"]} — Qty: ${d["quantity"]}"),
                        trailing: Text(d["status"],
                            style: TextStyle(
                                color: d["status"] == "Requested"
                                    ? Colors.orange
                                    : Colors.green)),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== RECEIVER PAGE ====================
class ReceiverHomePage extends StatefulWidget {
  const ReceiverHomePage({super.key});

  @override
  State<ReceiverHomePage> createState() => _ReceiverHomePageState();
}

class _ReceiverHomePageState extends State<ReceiverHomePage> {
  void requestDonation(int index) {
    if (_DonorHomePageState.donations[index]["status"] == "Available") {
      _DonorHomePageState.donations[index]["status"] = "Requested";
      setState(() {});
      Fluttertoast.showToast(msg: "Requested successfully 💗");
    }
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      _createRoute(const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Receiver Home 💝"),
          backgroundColor: Colors.transparent,
          leading: backButton(context),
          actions: [logoutIcon(logout)],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView.builder(
            itemCount: _DonorHomePageState.donations.length,
            itemBuilder: (context, i) {
              final d = _DonorHomePageState.donations[i];
              return Card(
                elevation: 3,
                child: ListTile(
                  title: Text(d["title"]),
                  subtitle:
                      Text("${d["description"]} — Qty: ${d["quantity"]}"),
                  trailing: ElevatedButton(
                    onPressed: d["status"] == "Available"
                        ? () => requestDonation(i)
                        : null,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent),
                    child: Text(d["status"] == "Available"
                        ? "Request"
                        : "Requested"),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ==================== COMMON WIDGETS ====================
Widget pinkButton(String text, VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pinkAccent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))),
      child: Text(text,
          style: const TextStyle(color: Colors.white, fontSize: 18)),
    ),
  );
}

InputDecoration inputDecoration(String label, IconData icon,
    {Widget? suffix}) {
  return InputDecoration(
    prefixIcon: Icon(icon, color: Colors.pinkAccent),
    labelText: label,
    suffixIcon: suffix,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
  );
}

Widget backButton(BuildContext context) => IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.pinkAccent),
      onPressed: () => Navigator.pop(context),
    );

Widget logoutIcon(VoidCallback logout) => IconButton(
      icon: const Icon(Icons.logout, color: Colors.pinkAccent),
      onPressed: logout,
    );

Widget GradientBackground({required Widget child}) => Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFC1D9), Color(0xFFFFF5F7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: child,
    );

Route _createRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(0.2, 0);
      const end = Offset.zero;
      var tween = Tween(begin: begin, end: end)
          .chain(CurveTween(curve: Curves.easeInOut));
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(position: animation.drive(tween), child: child),
      );
    },
  );
}
