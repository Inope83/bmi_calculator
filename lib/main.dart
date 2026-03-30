import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const BMICalculatorApp());
}

// ============================================================================
// APP CONFIGURATION
// ============================================================================

class BMICalculatorApp extends StatelessWidget {
  const BMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const BMICalculatorPage(),
    );
  }
}

// ============================================================================
// THEME CONFIGURATION
// ============================================================================

class AppTheme {
  static const Color primaryRed = Color(0xFFD32F2F);
  static const Color darkRed = Color(0xFFB71C1C);
  static const Color accentRed = Color(0xFFFF5252);
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF212121);
  static const Color textLight = Color(0xFF757575);
  static const Color borderLight = Color(0xFFE0E0E0);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryRed,
      scaffoldBackgroundColor: backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: primaryRed,
        secondary: darkRed,
        surface: cardWhite,
        error: Color(0xFFB00020),
      ),
      fontFamily: 'Poppins',
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: textDark,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryRed,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: primaryRed.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryRed,
          side: const BorderSide(color: primaryRed, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryRed, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFB00020), width: 2),
        ),
      ),
    );
  }
}

// ============================================================================
// BMI DATA MODELS
// ============================================================================

class BMIResult {
  final double value;
  final BMICategory category;
  final String message;
  final String advice;

  const BMIResult({
    required this.value,
    required this.category,
    required this.message,
    required this.advice,
  });

  factory BMIResult.calculate(double heightCm, double weightKg) {
    if (heightCm <= 0 || weightKg <= 0) {
      throw ArgumentError('Height and weight must be positive values');
    }

    final heightM = heightCm / 100;
    final bmiValue = weightKg / (heightM * heightM);
    final category = BMICategory.fromValue(bmiValue);

    return BMIResult(
      value: bmiValue,
      category: category,
      message: category.message,
      advice: category.advice,
    );
  }
}

enum BMICategory {
  underweight,
  normal,
  overweight,
  obese;

  static BMICategory fromValue(double bmi) {
    if (bmi < 18.5) return BMICategory.underweight;
    if (bmi < 25.0) return BMICategory.normal;
    if (bmi < 30.0) return BMICategory.overweight;
    return BMICategory.obese;
  }

  String get label {
    switch (this) {
      case BMICategory.underweight:
        return 'Underweight';
      case BMICategory.normal:
        return 'Normal Weight';
      case BMICategory.overweight:
        return 'Overweight';
      case BMICategory.obese:
        return 'Obese';
    }
  }

  String get message {
    switch (this) {
      case BMICategory.underweight:
        return 'You are underweight';
      case BMICategory.normal:
        return 'You are in a healthy range! 🎉';
      case BMICategory.overweight:
        return 'You are overweight';
      case BMICategory.obese:
        return 'You are in the obese range';
    }
  }

  String get advice {
    switch (this) {
      case BMICategory.underweight:
        return 'Focus on nutrient-rich foods and consider consulting a nutritionist for a healthy weight gain plan.';
      case BMICategory.normal:
        return 'Excellent! Maintain your healthy lifestyle with balanced nutrition and regular exercise.';
      case BMICategory.overweight:
        return 'Start a regular exercise routine, watch your calorie intake, and stay hydrated.';
      case BMICategory.obese:
        return 'Please consult a healthcare professional for a personalized weight management plan.';
    }
  }

  Color get color {
    switch (this) {
      case BMICategory.underweight:
        return const Color(0xFFFF9800);
      case BMICategory.normal:
        return const Color(0xFF4CAF50);
      case BMICategory.overweight:
        return const Color(0xFFFF9800);
      case BMICategory.obese:
        return const Color(0xFFF44336);
    }
  }

  IconData get icon {
    switch (this) {
      case BMICategory.underweight:
        return Icons.trending_down_rounded;
      case BMICategory.normal:
        return Icons.favorite_rounded;
      case BMICategory.overweight:
        return Icons.trending_up_rounded;
      case BMICategory.obese:
        return Icons.warning_amber_rounded;
    }
  }

  String get range {
    switch (this) {
      case BMICategory.underweight:
        return '< 18.5';
      case BMICategory.normal:
        return '18.5 - 24.9';
      case BMICategory.overweight:
        return '25.0 - 29.9';
      case BMICategory.obese:
        return '≥ 30.0';
    }
  }
}

// ============================================================================
// MAIN BMI CALCULATOR PAGE
// ============================================================================

class BMICalculatorPage extends StatefulWidget {
  const BMICalculatorPage({super.key});

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage>
    with SingleTickerProviderStateMixin {
  // Controllers
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  // State
  BMIResult? _result;
  bool _isCalculating = false;

  @override
  void initState() {
    super.initState();
    _heightController = TextEditingController();
    _weightController = TextEditingController();
    _setupAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutCubic,
      ),
    );
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _calculateBMI() async {
    // Hide keyboard
    FocusScope.of(context).unfocus();

    final heightText = _heightController.text.trim();
    final weightText = _weightController.text.trim();

    // Validation
    if (heightText.isEmpty || weightText.isEmpty) {
      _showSnackBar(
        'Please enter both height and weight',
        isError: true,
      );
      return;
    }

    final height = double.tryParse(heightText);
    final weight = double.tryParse(weightText);

    if (height == null || weight == null) {
      _showSnackBar(
        'Please enter valid numbers',
        isError: true,
      );
      return;
    }

    if (height <= 0 || weight <= 0) {
      _showSnackBar(
        'Height and weight must be positive values',
        isError: true,
      );
      return;
    }

    if (height < 50 || height > 300) {
      _showSnackBar(
        'Please enter a realistic height (50-300 cm)',
        isError: true,
      );
      return;
    }

    if (weight < 10 || weight > 500) {
      _showSnackBar(
        'Please enter a realistic weight (10-500 kg)',
        isError: true,
      );
      return;
    }

    // Calculate BMI with animation
    setState(() => _isCalculating = true);

    await Future.delayed(const Duration(milliseconds: 300));

    try {
      final result = BMIResult.calculate(height, weight);
      setState(() {
        _result = result;
        _isCalculating = false;
      });

      _animationController.reset();
      _animationController.forward();

      _showSnackBar(
        'BMI calculated successfully!',
        isError: false,
      );
    } catch (e) {
      setState(() => _isCalculating = false);
      _showSnackBar(
        'Error calculating BMI: ${e.toString()}',
        isError: true,
      );
    }
  }

  void _resetForm() {
    _heightController.clear();
    _weightController.clear();
    setState(() => _result = null);
    _animationController.reset();
    _showSnackBar('Form reset', isError: false);
  }

  void _showSnackBar(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor:
            isError ? const Color(0xFFD32F2F) : const Color(0xFF388E3C),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
        duration: Duration(milliseconds: isError ? 3000 : 2000),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey.shade50,
              Colors.grey.shade100,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _AppHeader(),
                      const SizedBox(height: 32),
                      _InputSection(
                        heightController: _heightController,
                        weightController: _weightController,
                      ),
                      const SizedBox(height: 24),
                      _ActionButtons(
                        onCalculate: _calculateBMI,
                        onReset: _resetForm,
                        isCalculating: _isCalculating,
                      ),
                      const SizedBox(height: 32),
                      if (_result != null)
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: SlideTransition(
                            position: _slideAnimation,
                            child: _ResultCard(result: _result!),
                          ),
                        ),
                      const SizedBox(height: 24),
                      const _BMICategoryReference(),
                      const SizedBox(height: 24),
                      if (_result != null)
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: const _HealthTipCard(),
                        ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// UI COMPONENTS
// ============================================================================

class _AppHeader extends StatelessWidget {
  const _AppHeader();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFB71C1C),
              Color(0xFF212121),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD32F2F).withOpacity(0.3),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.favorite_rounded,
                size: 32,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'BMI CALCULATOR',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Track your health metrics',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.8),
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InputSection extends StatelessWidget {
  final TextEditingController heightController;
  final TextEditingController weightController;

  const _InputSection({
    required this.heightController,
    required this.weightController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.straighten_rounded,
                size: 20,
                color: AppTheme.primaryRed,
              ),
              const SizedBox(width: 8),
              const Text(
                'Your Measurements',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _CustomTextField(
            controller: heightController,
            label: 'Height',
            hint: 'Enter your height',
            suffix: 'cm',
            icon: Icons.height_rounded,
          ),
          const SizedBox(height: 16),
          _CustomTextField(
            controller: weightController,
            label: 'Weight',
            hint: 'Enter your weight',
            suffix: 'kg',
            icon: Icons.monitor_weight_outlined,
          ),
        ],
      ),
    );
  }
}

class _CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String suffix;
  final IconData icon;

  const _CustomTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.suffix,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.textDark,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
          ],
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppTheme.textDark,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: AppTheme.primaryRed,
              size: 24,
            ),
            hintText: hint,
            hintStyle: TextStyle(
              color: AppTheme.textLight.withOpacity(0.5),
              fontSize: 14,
            ),
            suffixText: suffix,
            suffixStyle: const TextStyle(
              color: AppTheme.primaryRed,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final VoidCallback onCalculate;
  final VoidCallback onReset;
  final bool isCalculating;

  const _ActionButtons({
    required this.onCalculate,
    required this.onReset,
    required this.isCalculating,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: isCalculating ? null : onCalculate,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryRed,
              disabledBackgroundColor: AppTheme.primaryRed.withOpacity(0.6),
              padding: const EdgeInsets.symmetric(vertical: 18),
              elevation: isCalculating ? 0 : 4,
            ),
            child: isCalculating
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calculate_rounded, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'CALCULATE',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton(
            onPressed: isCalculating ? null : onReset,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 18),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.refresh_rounded, size: 20),
                SizedBox(width: 8),
                Text(
                  'RESET',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ResultCard extends StatelessWidget {
  final BMIResult result;

  const _ResultCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final category = result.category;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            category.color.withOpacity(0.1),
            Colors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: category.color.withOpacity(0.5),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: category.color.withOpacity(0.2),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'YOUR RESULT',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textLight,
                  letterSpacing: 1.5,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      category.color,
                      category.color.withOpacity(0.7),
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: category.color.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  category.icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: result.value),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return Text(
                value.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: category.color,
                  height: 1,
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            result.message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: category.color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  category.color,
                  category.color.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: category.color.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              category.label.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Divider(
            color: category.color.withOpacity(0.3),
            thickness: 1,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                size: 20,
                color: category.color,
              ),
              const SizedBox(width: 8),
              Text(
                'Health Advice',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: category.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            result.advice,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textLight,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _BMICategoryReference extends StatelessWidget {
  const _BMICategoryReference();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 20,
                color: AppTheme.primaryRed,
              ),
              const SizedBox(width: 8),
              const Text(
                'BMI Categories',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: BMICategory.values
                .map((category) => _CategoryChip(category: category))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final BMICategory category;

  const _CategoryChip({required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                category.color.withOpacity(0.8),
                category.color,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: category.color.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            category.icon,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          category.label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: category.color,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),
        Text(
          category.range,
          style: const TextStyle(
            fontSize: 9,
            color: AppTheme.textLight,
          ),
        ),
      ],
    );
  }
}

class _HealthTipCard extends StatelessWidget {
  const _HealthTipCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryRed.withOpacity(0.05),
            Colors.grey.shade50,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.primaryRed.withOpacity(0.2),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFD32F2F),
                  Color(0xFFB71C1C),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.tips_and_updates_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '💡 Health Insight',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryRed,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Regular exercise and balanced nutrition are key to maintaining optimal health. Stay consistent and track your progress over time!',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.textLight,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
