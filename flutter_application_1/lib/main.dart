import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: Color(0xFFFFF1F4),
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tema en tonos rosados (Material 3)
    const seed = Color(0xFFE91E63); // Rosa fuerte
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Rosa',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFFFF1F4), // fondo rosa claro
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  static const List<String> _keys = [
    'C','⌫','%','÷',
    '7','8','9','×',
    '4','5','6','−',
    '1','2','3','+',
    '±','0',',','='
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            children: [
              // Pantalla superior de la calculadora
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE6EF), // rosa pastel
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "24 × 36",
                        style: TextStyle(
                          color: cs.primary.withOpacity(0.75),
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "864",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                          color: cs.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Teclado de botones
              Expanded(
                flex: 5,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _keys.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, i) {
                    final label = _keys[i];
                    final scheme = _colorSchemeFor(label, cs);
                    return _CalcButton(
                      label: label,
                      bg: scheme.$1,
                      fg: scheme.$2,
                      shadow: scheme.$3,
                      onTap: () {
                        // Aquí podrías poner la lógica después
                        // debugPrint('Tocaste: $label');
                      },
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

  /// Colores según el tipo de botón
  (Color, Color, Color) _colorSchemeFor(String label, ColorScheme cs) {
    const operators = {'÷','×','−','+','%','='};
    if (label == '=') {
      return (cs.primary, cs.onPrimary, const Color(0x33E91E63));
    }
    if (operators.contains(label)) {
      return (const Color(0xFFF48FB1), const Color(0xFF3A0F1E), const Color(0x22F48FB1));
    }
    if (label == 'C' || label == '⌫' || label == '±') {
      return (const Color(0xFFFFC1E3), const Color(0xFF5A1241), const Color(0x22FFC1E3));
    }
    return (Colors.white, const Color(0xFF5A1241), const Color(0x22000000)); // Números
  }
}

class _CalcButton extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  final Color shadow;
  final VoidCallback? onTap;

  const _CalcButton({
    required this.label,
    required this.bg,
    required this.fg,
    required this.shadow,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: shadow,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: fg,
                fontSize: label == '=' ? 26 : 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
