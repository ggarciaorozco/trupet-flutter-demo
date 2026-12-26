import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/modern.dart';

const _ink = Color(0xFF121212);
const _orange = Color(0xFFEC6208);

/// Acceso de demostración: guarda nombre y correo en el equipo, nunca la contraseña.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _register = false;
  bool _hidden = true;
  Offset _tilt = Offset.zero;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final prefs = await SharedPreferences.getInstance();
    final email = _email.text.trim().toLowerCase();
    if (_register) await prefs.setString('trupet_name_$email', _name.text.trim());
    final name = prefs.getString('trupet_name_$email') ?? email.split('@').first;
    await prefs.setString('trupet_session', name);
    if (mounted) Navigator.pop(context, name);
  }

  Widget _field(TextEditingController c, String label, IconData icon,
      String? Function(String) check,
      {bool password = false, TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: neu(18),
        child: TextFormField(
        controller: c,
        keyboardType: type,
        obscureText: password && _hidden,
        validator: (v) => check(v ?? ''),
        onFieldSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: password
              ? IconButton(
                  tooltip: _hidden ? 'Mostrar contraseña' : 'Ocultar contraseña',
                  icon: Icon(_hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                  onPressed: () => setState(() => _hidden = !_hidden),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: MouseRegion(
        onHover: (e) {
          if (MediaQuery.disableAnimationsOf(context)) return;
          final size = MediaQuery.sizeOf(context);
          setState(() => _tilt = Offset(
              e.position.dx / size.width - 0.5, e.position.dy / size.height - 0.5));
        },
        child: Stack(children: [
          const Positioned.fill(child: Mesh()),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(children: [
                      Transform.translate(
                        offset: Offset(_tilt.dx * 24, _tilt.dy * 10),
                        child: Image.asset('assets/images/hero.png', height: 170),
                      ),
                      Glass(
                        padding: const EdgeInsets.all(24),
                child: Form(
                  key: _form,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(_register ? 'Crea tu cuenta' : 'Hola de nuevo',
                        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 16),
                    SegmentedButton<bool>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: false, label: Text('Iniciar sesión')),
                        ButtonSegment(value: true, label: Text('Registrarme')),
                      ],
                      selected: {_register},
                      onSelectionChanged: (v) => setState(() => _register = v.first),
                    ),
                    const SizedBox(height: 18),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      child: _register
                          ? Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: _field(_name, 'Nombre', Icons.person_outline,
                                  (v) => v.trim().isEmpty ? 'Escribe tu nombre' : null),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                    _field(
                        _email,
                        'Correo electrónico',
                        Icons.mail_outline,
                        (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())
                            ? null
                            : 'Escribe un correo válido',
                        type: TextInputType.emailAddress),
                    _field(_password, 'Contraseña', Icons.lock_outline,
                        (v) => v.length < 8 ? 'Usa al menos 8 caracteres' : null,
                        password: true),
                    const SizedBox(height: 6),
                    Bento(
                      height: 56,
                      colors: const [_orange, Color(0xFF9C3FB5)],
                      onTap: _submit,
                      child: Center(
                        child: Text(_register ? 'Crear cuenta' : 'Entrar',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Versión demo: no uses una contraseña real.',
                        textAlign: TextAlign.center, style: TextStyle(color: _ink, fontSize: 13)),
                  ]),
                ),
              ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
