import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../widgets/hologram_background.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final TextEditingController _editTextController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  bool _showSuccess = false;
  bool _isLoading = false;

  void _sendData() async {
    final editText = _editTextController.text.trim();
    final pin = _pinController.text.trim();

    if (editText.isEmpty || pin.isEmpty) {
      _showSnackbar('Harap isi semua field!', isError: true);
      return;
    }

    setState(() {
      _isLoading = true;
      _showSuccess = false;
    });

    // Simulasi proses kirim
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _isLoading = false;
      _showSuccess = true;
    });
  }

  void _showSnackbar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.redAccent : const Color(0xFF00D4FF),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  void dispose() {
    _editTextController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF001428),
      body: Stack(
        children: [
          const HologramBackground(),
          SafeArea(
            child: Column(
              children: [
                // AppBar
                FadeInDown(
                  duration: const Duration(milliseconds: 500),
                  child: _buildAppBar(),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        // Success message (di atas)
                        if (_showSuccess)
                          FadeIn(
                            duration: const Duration(milliseconds: 500),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              margin: const EdgeInsets.only(bottom: 24),
                              decoration: BoxDecoration(
                                color:
                                    Colors.greenAccent.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color:
                                      Colors.greenAccent.withOpacity(0.4),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.greenAccent.withOpacity(0.1),
                                    blurRadius: 20,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.check_circle_outline,
                                      color: Colors.greenAccent, size: 24),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      'Berhasil, silahkan cek di menu chat',
                                      style: TextStyle(
                                        color: Colors.greenAccent,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        // Lock icon
                        FadeIn(
                          delay: const Duration(milliseconds: 200),
                          duration: const Duration(milliseconds: 600),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  const Color(0xFF7B61FF).withOpacity(0.15),
                              border: Border.all(
                                color: const Color(0xFF7B61FF).withOpacity(0.5),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF7B61FF).withOpacity(0.3),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.lock_outline_rounded,
                              color: Color(0xFF7B61FF),
                              size: 40,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        FadeInUp(
                          delay: const Duration(milliseconds: 300),
                          duration: const Duration(milliseconds: 600),
                          child: const Text(
                            'LOCK PANEL',
                            style: TextStyle(
                              color: Color(0xFF7B61FF),
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 3,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        FadeInUp(
                          delay: const Duration(milliseconds: 350),
                          child: Text(
                            'Masukkan teks dan PIN keamanan kamu',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.4),
                              fontSize: 13,
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Form Container
                        FadeInUp(
                          delay: const Duration(milliseconds: 400),
                          duration: const Duration(milliseconds: 600),
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              color: Colors.black.withOpacity(0.4),
                              border: Border.all(
                                color:
                                    const Color(0xFF7B61FF).withOpacity(0.3),
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF7B61FF).withOpacity(0.08),
                                  blurRadius: 30,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Edit Text field
                                _buildLabel('Edit Text'),
                                const SizedBox(height: 8),
                                _buildTextField(
                                  controller: _editTextController,
                                  hint: 'Masukkan teks...',
                                  icon: Icons.edit_outlined,
                                  maxLines: 4,
                                  color: const Color(0xFF7B61FF),
                                ),

                                const SizedBox(height: 20),

                                // PIN field
                                _buildLabel('Masukan Pin'),
                                const SizedBox(height: 8),
                                _buildTextField(
                                  controller: _pinController,
                                  hint: 'Masukkan PIN...',
                                  icon: Icons.pin_outlined,
                                  isPassword: true,
                                  keyboardType: TextInputType.number,
                                  color: const Color(0xFF7B61FF),
                                ),

                                const SizedBox(height: 28),

                                // Send Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 52,
                                  child: ElevatedButton(
                                    onPressed:
                                        _isLoading ? null : _sendData,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xFF7B61FF),
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(16),
                                      ),
                                      elevation: 8,
                                      shadowColor: const Color(0xFF7B61FF)
                                          .withOpacity(0.4),
                                    ),
                                    child: _isLoading
                                        ? const SizedBox(
                                            width: 22,
                                            height: 22,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2.5,
                                            ),
                                          )
                                        : const Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.send, size: 20),
                                              SizedBox(width: 8),
                                              Text(
                                                'SEND',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  letterSpacing: 2,
                                                ),
                                              ),
                                            ],
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF7B61FF).withOpacity(0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios,
                color: Color(0xFF7B61FF), size: 20),
          ),
          const Text(
            'LOCK',
            style: TextStyle(
              color: Color(0xFF7B61FF),
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF7B61FF),
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Color color,
    int maxLines = 1,
    bool isPassword = false,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      maxLines: isPassword ? 1 : maxLines,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
        prefixIcon: Icon(icon, color: color, size: 20),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              BorderSide(color: color.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
