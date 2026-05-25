import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../results/analysis_report_screen.dart';

class SelectModelScreen extends StatefulWidget {
  final String fileName;
  final String fileFormat;
  final String fileSize;
  final String fileDuration;
  final VoidCallback onBack;
  final Function(ThemeMode) onThemeChanged;

  const SelectModelScreen({
    Key? key,
    required this.fileName,
    required this.fileFormat,
    required this.fileSize,
    required this.fileDuration,
    required this.onBack,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<SelectModelScreen> createState() => _SelectModelScreenState();
}

class _SelectModelScreenState extends State<SelectModelScreen> with TickerProviderStateMixin {
  String _selectedModel = 'fawwas';
  bool _isAnalyzing = false;
  double _analysisProgress = 0.0;
  String _currentLog = 'Menginisialisasi mesin forensik...';
  Timer? _analysisTimer;
  int _logIndex = 0;
  
  late AnimationController _neuralsyncScanController;
  late AnimationController _waveguardScanController;

  final List<String> _forensicLogs = [
    'Menginisialisasi mesin forensik...',
    'Memuat bobot jaringan syaraf tiruan Model Fawwas...',
    'Mengekstrak tanda vokal dan amplitudo frekuensi...',
    'Menganalisis noise floor dan latar belakang...',
    'Memeriksa jeda pernapasan tidak wajar...',
    'Menjalankan komparator model kloning suara Model Alvin...',
    'Menghitung skor probabilitas sintetis AI...',
    'Menyusun laporan forensik klinis tingkat lanjut...'
  ];

  @override
  void initState() {
    super.initState();
    _neuralsyncScanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _waveguardScanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _analysisTimer?.cancel();
    _neuralsyncScanController.dispose();
    _waveguardScanController.dispose();
    super.dispose();
  }

  void _startAnalysis() {
    setState(() {
      _isAnalyzing = true;
      _analysisProgress = 0.0;
      _logIndex = 0;
      _currentLog = _forensicLogs[0];
    });

    // Simulated progress incrementing
    _analysisTimer = Timer.periodic(const Duration(milliseconds: 60), (timer) {
      setState(() {
        if (_analysisProgress < 1.0) {
          _analysisProgress += 0.015;
          if (_analysisProgress > 1.0) _analysisProgress = 1.0;
          
          // Rotate forensic log statements based on progress
          int targetLogIdx = (_analysisProgress * _forensicLogs.length).floor();
          if (targetLogIdx < _forensicLogs.length && targetLogIdx != _logIndex) {
            _logIndex = targetLogIdx;
            _currentLog = _forensicLogs[_logIndex];
          }
        } else {
          _analysisTimer?.cancel();
          _finishAnalysis();
        }
      });
    });
  }

  void _finishAnalysis() {
    // Navigate to the analysis report page upon scan completion
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => AnalysisReportScreen(
          fileName: widget.fileName,
          fileFormat: widget.fileFormat,
          fileSize: widget.fileSize,
          fileDuration: widget.fileDuration,
          aiModel: _selectedModel == 'fawwas' ? 'Model Fawwas' : 'Model Alvin',
          onBackToDashboard: () {
            // Simply pops back to root dashboard shell
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          onThemeChanged: widget.onThemeChanged,
        ),
      ),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (_isAnalyzing) {
      return _buildAnalysisLoaderScreen(theme, isDark);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          onPressed: widget.onBack,
        ),
        title: Text(
          'Pilih Model Analisis',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background decorations
          if (isDark)
            Positioned(
              top: 150,
              left: MediaQuery.of(context).size.width / 2 - 150,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.primaryColor.withValues(alpha: 0.04),
                ),
              ),
            ),
          
          // Main layout
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Screen Header explanation
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                child: Text(
                  'Pilih mesin deteksi yang paling sesuai dengan jenis media yang akan dianalisis untuk hasil optimal.',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),

              // Scrollable model selection list
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      children: [
                        // Model Fawwas Option Card
                        _buildModelCard(
                          theme: theme,
                          isDark: isDark,
                          value: 'fawwas',
                          title: 'Model Fawwas',
                          description: 'Representational neural network for high-fidelity vocal analysis. Highly accurate speech analysis with industry-leading precision.',
                          icon: Icons.psychology,
                          accentColor: theme.primaryColor,
                          scanController: _neuralsyncScanController,
                        ),
                        const SizedBox(height: 20),
                        
                        // Model Alvin Option Card
                        _buildModelCard(
                          theme: theme,
                          isDark: isDark,
                          value: 'alvin',
                          title: 'Model Alvin',
                          description: 'Advanced signal processing engine to isolate acoustic artifacts. Extracts synthesized speech patterns to detect synthetic overlays.',
                          icon: Icons.graphic_eq,
                          accentColor: isDark ? const Color(0xFF6FFBBE) : const Color(0xFF00A572),
                          scanController: _waveguardScanController,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom proceed area
              Container(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: ElevatedButton(
                      onPressed: _startAnalysis,
                      style: theme.elevatedButtonTheme.style?.copyWith(
                        minimumSize: MaterialStateProperty.all(const Size.fromHeight(56)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Lanjutkan Analisis',
                            style: GoogleFonts.geist(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: isDark ? const Color(0xFF0B1326) : Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            size: 18,
                            color: isDark ? const Color(0xFF0B1326) : Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModelCard({
    required ThemeData theme,
    required bool isDark,
    required String value,
    required String title,
    required String description,
    required IconData icon,
    required Color accentColor,
    required AnimationController scanController,
  }) {
    final isSelected = _selectedModel == value;
    final borderColor = isSelected ? accentColor : Colors.white.withOpacity(0.08);

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedModel = value;
        });
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          height: 160,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? accentColor : (isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.08)),
              width: isSelected ? 2.0 : 1.0,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: accentColor.withOpacity(0.12),
                      blurRadius: 20,
                      spreadRadius: 1,
                    )
                  ]
                : null,
          ),
          child: Stack(
            children: [
              // Translucent Card Background
              Positioned.fill(
                child: Container(
                  color: isDark
                      ? (isSelected ? accentColor.withOpacity(0.04) : const Color(0xFF171F33).withOpacity(0.6))
                      : (isSelected ? accentColor.withOpacity(0.08) : Colors.white),
                ),
              ),

              // Animated Scanning Line Overlay (Only when selected)
              if (isSelected)
                AnimatedBuilder(
                  animation: scanController,
                  builder: (context, child) {
                    return Positioned(
                      top: scanController.value * 160,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: accentColor,
                              blurRadius: 8,
                              spreadRadius: 1,
                            )
                          ],
                          color: accentColor,
                        ),
                      ),
                    );
                  },
                ),

              // Card content details
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Model Icon
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF222A3D) : const Color(0xFFEDEEEF),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? accentColor.withOpacity(0.3) : Colors.transparent,
                        ),
                      ),
                      child: Icon(
                        icon,
                        color: isSelected ? accentColor : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Model Title & Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? accentColor : theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            description,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 13,
                              color: isSelected && isDark ? Colors.white.withOpacity(0.8) : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Selection radio visual indicator
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? accentColor : theme.colorScheme.outlineVariant,
                          width: 2,
                        ),
                      ),
                      child: isSelected
                          ? Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accentColor,
                                ),
                              ),
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnalysisLoaderScreen(ThemeData theme, bool isDark) {
    final activeColor = theme.primaryColor;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0B1326) : Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top status indicator
                Text(
                  'ANALISIS LAB FORENSIK',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.primaryColor,
                    letterSpacing: 2.0,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),

                // Pulsing Scan Orb widget
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Ring 1 (Pulse)
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: activeColor.withOpacity(0.04),
                          border: Border.all(color: activeColor.withOpacity(0.1), width: 1),
                        ),
                      ).animate(onPlay: (controller) => controller.repeat()).scale(
                            begin: const Offset(0.8, 0.8),
                            end: const Offset(1.25, 1.25),
                            duration: 1.5.seconds,
                            curve: Curves.easeOut,
                          ).fade(begin: 1.0, end: 0.0),
                      
                      // Ring 2 (Orb base)
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: activeColor.withOpacity(0.08),
                          border: Border.all(color: activeColor.withOpacity(0.2), width: 1.5),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.radar,
                            color: activeColor,
                            size: 36,
                          ),
                        ),
                      ).animate(onPlay: (controller) => controller.repeat()).shimmer(duration: 2.seconds),
                    ],
                  ),
                ),
                const SizedBox(height: 48),

                // Numerical percentage reader
                Text(
                  '${(_analysisProgress * 100).toInt()}%',
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                
                // Tech progress loader bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: _analysisProgress,
                    minHeight: 6,
                    backgroundColor: isDark ? const Color(0xFF222A3D) : Colors.black12,
                    valueColor: AlwaysStoppedAnimation(activeColor),
                  ),
                ),
                const SizedBox(height: 36),

                // Running console debug statements
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF171F33) : const Color(0xFFEDEEEF),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withOpacity(0.3),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      _currentLog,
                      style: GoogleFonts.geist(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ).animate(key: ValueKey(_currentLog)).fade(duration: 200.ms).slideY(begin: 0.1, duration: 200.ms),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
