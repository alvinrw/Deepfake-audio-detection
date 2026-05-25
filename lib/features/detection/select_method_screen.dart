import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/widgets/glass_card.dart';
import 'select_model_screen.dart';

class SelectMethodScreen extends StatefulWidget {
  final VoidCallback onBack;
  final Function(ThemeMode) onThemeChanged;

  const SelectMethodScreen({
    Key? key,
    required this.onBack,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<SelectMethodScreen> createState() => _SelectMethodScreenState();
}

class _SelectMethodScreenState extends State<SelectMethodScreen> {
  bool _isRecording = false;
  int _recordSeconds = 0;
  Timer? _recordTimer;
  List<double> _waveAmplitudes = List.generate(30, (_) => Random().nextDouble() * 0.2);
  Timer? _waveTimer;

  void _startMockRecording() {
    setState(() {
      _isRecording = true;
      _recordSeconds = 0;
    });

    _recordTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _recordSeconds++;
      });
    });

    _waveTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _waveAmplitudes = List.generate(30, (_) => Random().nextDouble() * 0.8 + 0.1);
      });
    });
  }

  void _stopMockRecording() {
    _recordTimer?.cancel();
    _waveTimer?.cancel();
    setState(() {
      _isRecording = false;
    });

    // Go to select model screen with simulated recorded audio
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SelectModelScreen(
          fileName: 'rekaman_langsung_001.wav',
          fileFormat: 'WAV',
          fileSize: '1.4 MB',
          fileDuration: '${_recordSeconds ~/ 60}:${(_recordSeconds % 60).toString().padLeft(2, '0')}',
          onBack: () => Navigator.pop(context),
          onThemeChanged: widget.onThemeChanged,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _recordTimer?.cancel();
    _waveTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          onPressed: widget.onBack,
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.shield_outlined, color: theme.primaryColor, size: 22),
            const SizedBox(width: 8),
            Text(
              'DeepGuard',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: theme.primaryColor,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background ambient glows
          if (isDark) ...[
            Positioned(
              top: 50,
              left: -50,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.primaryColor.withOpacity(0.04),
                ),
              ),
            ),
            Positioned(
              bottom: 50,
              right: -50,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF6FFBBE).withOpacity(0.03),
                ),
              ),
            ),
          ],

          // Main contents
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header text
                    Text(
                      'Deteksi Audio',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Inisialisasi pemindaian forensik untuk mengidentifikasi sintesis suara atau manipulasi AI.',
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),

                    // Grid / List of options
                    _buildOptionTile(
                      theme: theme,
                      isDark: isDark,
                      title: 'Unggah File Audio',
                      subtitle: 'Pilih file dari penyimpanan internal perangkat',
                      icon: Icons.cloud_upload_outlined,
                      accentColor: theme.primaryColor,
                      onTap: () => _simulateFilePicker(theme, isDark),
                    ).animate().fade(duration: 400.ms).slideY(begin: 0.1),
                    const SizedBox(height: 16),
                    _buildOptionTile(
                      theme: theme,
                      isDark: isDark,
                      title: 'Rekam Audio Langsung',
                      subtitle: 'Gunakan mikrofon untuk menangkap sampel suara',
                      icon: Icons.mic_none_outlined,
                      accentColor: isDark ? const Color(0xFF6FFBBE) : const Color(0xFF00A572),
                      onTap: () {
                        // Open mock recording overlay
                        _showRecordingDialog(theme, isDark);
                      },
                    ).animate().fade(delay: 100.ms, duration: 400.ms).slideY(begin: 0.1),
                    
                    const SizedBox(height: 32),

                    // Supported Formats box
                    GlassCard(
                      blur: 8,
                      opacity: 0.3,
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.info_outline, size: 16, color: theme.colorScheme.onSurfaceVariant),
                              const SizedBox(width: 6),
                              Text(
                                'Format parameter yang didukung',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildFormatChip(theme, isDark, 'MP3'),
                              const SizedBox(width: 8),
                              _buildFormatChip(theme, isDark, 'WAV'),
                              const SizedBox(width: 8),
                              _buildFormatChip(theme, isDark, 'M4A'),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'MAKS. DURASI: 5 MENIT',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontSize: 10,
                              color: theme.colorScheme.onSurfaceVariant.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ).animate().fade(delay: 200.ms, duration: 400.ms),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required ThemeData theme,
    required bool isDark,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accentColor,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: GlassCard(
        blur: 15.0,
        opacity: 0.4,
        padding: const EdgeInsets.all(24.0),
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? const Color(0xFF222A3D) : const Color(0xFFEDEEEF),
                border: Border.all(
                  color: accentColor.withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withOpacity(0.1),
                    blurRadius: 10,
                  )
                ],
              ),
              child: Icon(icon, color: accentColor, size: 28),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormatChip(ThemeData theme, bool isDark, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF222A3D) : const Color(0xFFEDEEEF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withOpacity(0.5),
        ),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelLarge?.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }

  void _simulateFilePicker(ThemeData theme, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GlassCard(
          borderRadius: 24,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Pilih File Audio Forensik',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              _buildMockFileItem(theme, 'wawancara_presiden_terbaru.mp3', '3.2 MB', 'MP3'),
              const SizedBox(height: 10),
              _buildMockFileItem(theme, 'pidato_ceo_leaked.wav', '12.4 MB', 'WAV'),
              const SizedBox(height: 10),
              _buildMockFileItem(theme, 'rekaman_telepon_ancaman.m4a', '2.1 MB', 'M4A'),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'BATAL',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMockFileItem(ThemeData theme, String name, String size, String format) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Material(
        color: Colors.transparent,
        child: ListTile(
          leading: Icon(Icons.audio_file_outlined, color: theme.primaryColor),
          title: Text(
            name,
            style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          subtitle: Text('$format • $size'),
          trailing: Icon(Icons.arrow_forward_ios, size: 14, color: theme.colorScheme.onSurfaceVariant),
          onTap: () {
            Navigator.pop(context); // Close bottom sheet
            
            // Proceed to SelectModelScreen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SelectModelScreen(
                  fileName: name,
                  fileFormat: format,
                  fileSize: size,
                  fileDuration: '02:45',
                  onBack: () => Navigator.pop(context),
                  onThemeChanged: widget.onThemeChanged,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showRecordingDialog(ThemeData theme, bool isDark) {
    _startMockRecording();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final activeColor = isDark ? const Color(0xFF6FFBBE) : const Color(0xFF00A572);
            
            return WillPopScope(
              onWillPop: () async => false, // Prevent back button exit
              child: Dialog(
                backgroundColor: Colors.transparent,
                child: GlassCard(
                  blur: 20,
                  opacity: 0.6,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Perekam Audio Forensik',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Menangkap sampel suara langsung dari mikrofon...',
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),

                      // Moving audio waveform simulation
                      Container(
                        height: 60,
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_waveAmplitudes.length, (idx) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 100),
                              width: 3.5,
                              margin: const EdgeInsets.symmetric(horizontal: 1.5),
                              height: max(4.0, _waveAmplitudes[idx] * 60.0),
                              decoration: BoxDecoration(
                                color: activeColor.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Stopwatch timer
                      Text(
                        '${(_recordSeconds ~/ 60).toString().padLeft(2, '0')}:${(_recordSeconds % 60).toString().padLeft(2, '0')}',
                        style: theme.textTheme.displayLarge?.copyWith(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: activeColor,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Stop recording button
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context); // Close dialog
                          _stopMockRecording();
                        },
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red.withOpacity(0.15),
                            border: Border.all(color: Colors.red.withOpacity(0.5), width: 2),
                          ),
                          child: Center(
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ).animate(onPlay: (controller) => controller.repeat()).shimmer(duration: 2.seconds),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ).then((_) {
      // Clean up local timer states if closed in other ways
      _recordTimer?.cancel();
      _waveTimer?.cancel();
    });

    // We must ensure the modal UI timer keeps the parent dialog rendering updated!
    // So we run a timer that calls setState on the dialog state context.
    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!_isRecording) {
        timer.cancel();
        return;
      }
      try {
        if (mounted) {
          setState(() {
            // Keep waveforms and seconds ticking
          });
        }
      } catch (_) {}
    });
  }
}
