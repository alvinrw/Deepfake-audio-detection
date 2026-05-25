import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/widgets/glass_card.dart';

class AnalysisReportScreen extends StatefulWidget {
  final String fileName;
  final String fileFormat;
  final String fileSize;
  final String fileDuration;
  final String aiModel;
  final VoidCallback onBackToDashboard;
  final Function(ThemeMode) onThemeChanged;

  const AnalysisReportScreen({
    Key? key,
    required this.fileName,
    required this.fileFormat,
    required this.fileSize,
    required this.fileDuration,
    required this.aiModel,
    required this.onBackToDashboard,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<AnalysisReportScreen> createState() => _AnalysisReportScreenState();
}

class _AnalysisReportScreenState extends State<AnalysisReportScreen> with TickerProviderStateMixin {
  late AnimationController _gaugeController;
  late Animation<double> _gaugeAnimation;
  
  bool _isPlaying = false;
  double _playProgress = 0.0;
  int _currentSeconds = 0;
  Timer? _audioTimer;
  late int _totalDurationSeconds;

  // Pre-determined static waveform heights for visualization
  // Index 22 to 34 represent the deepfake anomaly region
  final List<double> _waveformHeights = [
    0.2, 0.4, 0.35, 0.5, 0.6, 0.4, 0.3, 0.5, 0.7, 0.8, 0.65, 0.4,
    0.3, 0.5, 0.6, 0.45, 0.55, 0.7, 0.6, 0.4, 0.3, 0.5,
    // Anomaly region starts here (higher, jittery amplitudes)
    0.85, 0.95, 0.9, 0.8, 0.75, 0.85, 0.9, 0.8, 0.7, 0.85, 0.95,
    // Anomaly region ends
    0.5, 0.4, 0.3, 0.45, 0.6, 0.5, 0.35, 0.4, 0.5, 0.65, 0.7, 0.55,
    0.4, 0.3, 0.45, 0.5, 0.3, 0.25, 0.4, 0.5, 0.4, 0.3, 0.2, 0.15
  ];

  @override
  void initState() {
    super.initState();
    
    // Parse duration string like "02:45" to total seconds
    final parts = widget.fileDuration.split(':');
    if (parts.length == 2) {
      _totalDurationSeconds = (int.tryParse(parts[0]) ?? 0) * 60 + (int.tryParse(parts[1]) ?? 0);
    } else {
      _totalDurationSeconds = 165; // Fallback
    }

    _gaugeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _gaugeAnimation = Tween<double>(begin: 0.0, end: 0.98).animate(
      CurvedAnimation(parent: _gaugeController, curve: Curves.easeOutCubic),
    )..addListener(() {
        setState(() {});
      });

    _gaugeController.forward();
  }

  @override
  void dispose() {
    _audioTimer?.cancel();
    _gaugeController.dispose();
    super.dispose();
  }

  void _togglePlayback() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    if (_isPlaying) {
      _audioTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
        setState(() {
          if (_currentSeconds < _totalDurationSeconds) {
            _currentSeconds++;
            _playProgress = _currentSeconds / _totalDurationSeconds;
          } else {
            // Reset on finished
            _currentSeconds = 0;
            _playProgress = 0.0;
            _isPlaying = false;
            _audioTimer?.cancel();
          }
        });
      });
    } else {
      _audioTimer?.cancel();
    }
  }

  String _formatTime(int totalSecs) {
    int m = totalSecs ~/ 60;
    int s = totalSecs % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Decide if it is classified as deepfake based on name/mock properties
    final isDeepfakeName = widget.fileName.contains('leaked') || widget.fileName.contains('ancaman') || widget.fileName.contains('langsung');
    final double trustScore = isDeepfakeName ? 0.98 : 0.02; // 98% deepfake vs 2% deepfake (98% authentic)
    final isAuthentic = !isDeepfakeName;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          onPressed: widget.onBackToDashboard,
        ),
        title: Text(
          'Laporan Analisis Forensik',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background ambient highlights
          if (isDark)
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (isAuthentic ? const Color(0xFF6FFBBE) : Colors.red).withOpacity(0.03),
                ),
              ),
            ),
          
          // Main layout content
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // File name header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.audio_file_outlined, color: theme.colorScheme.onSurfaceVariant, size: 16),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            widget.fileName,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Layout Bento Grid (Row on Desktop, Column on Mobile)
                    LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth > 650) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 3,
                                child: _buildPrimaryAnalysisCard(theme, isDark, isAuthentic, trustScore),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                flex: 2,
                                child: _buildMetadataAndRecommendationStack(theme, isDark, isAuthentic),
                              ),
                            ],
                          );
                        } else {
                          return Column(
                            children: [
                              _buildPrimaryAnalysisCard(theme, isDark, isAuthentic, trustScore),
                              const SizedBox(height: 20),
                              _buildMetadataAndRecommendationStack(theme, isDark, isAuthentic),
                            ],
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 32),

                    // Navigation Actions
                    _buildActionButtons(theme, isDark),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryAnalysisCard(ThemeData theme, bool isDark, bool isAuthentic, double targetTrustScore) {
    final statusColor = isAuthentic
        ? (isDark ? const Color(0xFF4EDEA3) : const Color(0xFF00A572))
        : Colors.red;
    final statusBgColor = statusColor.withValues(alpha: 0.08);
    final statusText = isAuthentic ? 'AUTENTIK' : 'SUSPECTED DEEPFAKE';
    
    // The animated counter matches the gauge's interpolation
    final displayedScore = (_gaugeAnimation.value * (targetTrustScore * 100)).toInt();

    return GlassCard(
      blur: 15,
      opacity: 0.5,
      borderColor: statusColor.withValues(alpha: 0.2),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Upper details (Badge & confidence number)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Icon(isAuthentic ? Icons.verified : Icons.warning, color: statusColor, size: 14),
                    const SizedBox(width: 6),
                    Text(
                      statusText,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$displayedScore%',
                    style: theme.textTheme.displayLarge?.copyWith(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                  Text(
                    'AI Confidence Score',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // High-Tech Circular Sweeper Gauge
          Center(
            child: SizedBox(
              width: 160,
              height: 160,
              child: CustomPaint(
                painter: CircularGaugePainter(
                  progress: _gaugeAnimation.value * targetTrustScore,
                  color: statusColor,
                  trackColor: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.04),
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Custom Waveform Audio Player Panel
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF131B2E) : const Color(0xFFEDEEEF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.3 : 0.6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Audio controls header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: _togglePlayback,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: theme.primaryColor,
                          boxShadow: [
                            BoxShadow(
                              color: theme.primaryColor.withValues(alpha: 0.2),
                              blurRadius: 10,
                            )
                          ],
                        ),
                        child: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: isDark ? const Color(0xFF0B1326) : Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    Text(
                      '${_formatTime(_currentSeconds)} / ${widget.fileDuration}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontSize: 11,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Core Custom Painted Audio Waveform Widget
                Stack(
                  children: [
                    SizedBox(
                      height: 80,
                      width: double.infinity,
                      child: CustomPaint(
                        painter: WaveformPainter(
                          heights: _waveformHeights,
                          progress: _playProgress,
                          isAuthentic: isAuthentic,
                          activeColor: theme.primaryColor,
                          anomalyColor: Colors.redAccent,
                          inactiveColor: isDark ? Colors.white.withValues(alpha: 0.12) : Colors.black.withValues(alpha: 0.12),
                        ),
                      ),
                    ),
                    // Floating Warning Tag on Anomaly zone
                    if (!isAuthentic)
                      Positioned(
                        top: 2,
                        left: MediaQuery.of(context).size.width * 0.15, // Aligns roughly over red segment
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Anomaly Detected @ 01:12',
                            style: GoogleFonts.geist(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Key Findings Details list
          if (!isAuthentic) ...[
            const Divider(height: 1, color: Colors.white10),
            const SizedBox(height: 20),
            Text(
              'Rincian Temuan Utama:',
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildFindingItem(
              theme,
              isAuthentic: isAuthentic,
              text: isAuthentic
                  ? 'Struktur resonansi pita suara alami konsisten di seluruh durasi file.'
                  : 'Pola pernapasan tidak wajar terdeteksi pada menit 01:12 - 01:25.',
            ),
            const SizedBox(height: 10),
            _buildFindingItem(
              theme,
              isAuthentic: isAuthentic,
              text: isAuthentic
                  ? 'Noise floor latar belakang seragam, menunjukkan tidak ada penyambungan audio kloning.'
                  : 'Jejak sintesis vokal dari model AI generasi ke-3 (kemungkinan ElevenLabs atau sejenisnya).',
            ),
            const SizedBox(height: 10),
            _buildFindingItem(
              theme,
              isAuthentic: isAuthentic,
              text: isAuthentic
                  ? 'Transisi frekuensi fonem vokal mulus tanpa jitter sintetis.'
                  : 'Noise floor inkonsisten di latar belakang, menunjukkan penyambungan audio kloning.',
            ),
          ],
        ],
      ),
    ).animate().fade(duration: 500.ms).slideY(begin: 0.05);
  }

  Widget _buildFindingItem(ThemeData theme, {required bool isAuthentic, required String text}) {
    final checkColor = isAuthentic
        ? (theme.brightness == Brightness.dark ? const Color(0xFF4EDEA3) : const Color(0xFF00A572))
        : Colors.red;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          isAuthentic ? Icons.check_circle : Icons.warning_amber_rounded,
          color: checkColor,
          size: 18,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetadataAndRecommendationStack(ThemeData theme, bool isDark, bool isAuthentic) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Metadata Card
        GlassCard(
          blur: 10,
          opacity: 0.4,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: theme.primaryColor),
                  const SizedBox(width: 8),
                  Text(
                    'Metadata File',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildMetaRow(theme, 'Format', widget.fileFormat == 'MP3' ? 'MPEG Audio (MP3)' : 'Waveform Audio (WAV)'),
              _buildMetaRow(theme, 'Ukuran', widget.fileSize),
              _buildMetaRow(theme, 'Durasi', widget.fileDuration),
              _buildMetaRow(theme, 'Bitrate', '192 kbps'),
              _buildMetaRow(theme, 'Model Deteksi', widget.aiModel),
              const SizedBox(height: 12),
              Text(
                'Hash SHA-256',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11),
              ),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF131B2E) : const Color(0xFFEDEEEF),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '8f4e2d8612140a1b9c8d7e6f5a4b3c2d1e0f9a8b7c6d5e4f3a2b1c0d9e8f7a6b',
                  style: GoogleFonts.geist(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        if (!isAuthentic) ...[
          const SizedBox(height: 20),

          // Recommendation Actions Card
          GlassCard(
            blur: 10,
            opacity: 0.4,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.security, size: 16, color: theme.colorScheme.secondary),
                    const SizedBox(width: 8),
                    Text(
                      'Rekomendasi Tindakan',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildRecommendationItem(
                  theme: theme,
                  icon: isAuthentic ? Icons.verified_user_outlined : Icons.block_outlined,
                  text: isAuthentic
                      ? 'File media ini aman untuk didistribusikan secara resmi.'
                      : 'Jangan mendistribusikan file ini sebagai fakta nyata. Beri label manipulasi.',
                ),
                const SizedBox(height: 12),
                _buildRecommendationItem(
                  theme: theme,
                  icon: isAuthentic ? Icons.cloud_done_outlined : Icons.policy_outlined,
                  text: isAuthentic
                      ? 'Simpan tanda tangan forensik ke basis data tepercaya.'
                      : 'Laporkan file sintetis ke platform sosial jika konten ini sedang viral.',
                ),
              ],
            ),
          ),
        ],
      ],
    ).animate().fade(delay: 200.ms, duration: 500.ms).slideY(begin: 0.05);
  }

  Widget _buildMetaRow(ThemeData theme, String title, String val) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 11,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            val,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationItem({required ThemeData theme, required IconData icon, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 12,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(ThemeData theme, bool isDark) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 820),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 450;
            final children = [
              Expanded(
                flex: isMobile ? 0 : 2,
                child: ElevatedButton.icon(
                  onPressed: widget.onBackToDashboard,
                  icon: const Icon(Icons.radar, size: 18),
                  label: const Text('Scan Baru'),
                  style: theme.elevatedButtonTheme.style?.copyWith(
                    minimumSize: MaterialStateProperty.all(const Size.fromHeight(50)),
                  ),
                ),
              ),
              if (isMobile) const SizedBox(height: 12) else const SizedBox(width: 12),
              Expanded(
                flex: isMobile ? 0 : 1,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Laporan diunduh sebagai PDF di folder Unduhan.')),
                    );
                  },
                  icon: const Icon(Icons.download, size: 18),
                  label: const Text('Unduh PDF'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.onSurface,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    side: BorderSide(color: theme.colorScheme.outlineVariant.withOpacity(0.6)),
                  ),
                ),
              ),
              if (isMobile) const SizedBox(height: 12) else const SizedBox(width: 12),
              Expanded(
                flex: isMobile ? 0 : 1,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tautan laporan forensik disalin ke papan klip.')),
                    );
                  },
                  icon: const Icon(Icons.share, size: 18),
                  label: const Text('Bagikan'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.onSurface,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    side: BorderSide(color: theme.colorScheme.outlineVariant.withOpacity(0.6)),
                  ),
                ),
              ),
            ];

            if (isMobile) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children.map((w) => w is Expanded ? w.child : w).toList(),
              );
            } else {
              return Row(
                children: children,
              );
            }
          },
        ),
      ),
    ).animate().fade(delay: 350.ms, duration: 500.ms);
  }
}

// Custom Painter for Circular Sweeping Gauge
class CircularGaugePainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color trackColor;

  CircularGaugePainter({
    required this.progress,
    required this.color,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2) - 10;
    
    // Background track paint
    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, trackPaint);

    // Active sweep indicator paint
    final activePaint = Paint()
      ..color = color
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final double sweepAngle = 2 * pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2, // Start at 12 o'clock position
      sweepAngle,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CircularGaugePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

// Custom Painter for Waveform with Segment Highlighting
class WaveformPainter extends CustomPainter {
  final List<double> heights;
  final double progress;
  final bool isAuthentic;
  final Color activeColor;
  final Color anomalyColor;
  final Color inactiveColor;

  WaveformPainter({
    required this.heights,
    required this.progress,
    required this.isAuthentic,
    required this.activeColor,
    required this.anomalyColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double spacing = size.width / heights.length;
    final double center = size.height / 2;

    for (int i = 0; i < heights.length; i++) {
      final double x = i * spacing + spacing / 2;
      final double amplitudeHeight = heights[i] * size.height;
      final double top = center - amplitudeHeight / 2;
      final double bottom = center + amplitudeHeight / 2;
      
      // Determine color based on progress (played vs not played) & anomaly regions
      final bool isPlayed = (i / heights.length) <= progress;
      final bool isAnomalyRegion = !isAuthentic && i >= 22 && i <= 34;
      
      Color barColor;
      if (isPlayed) {
        barColor = isAnomalyRegion ? anomalyColor : activeColor;
      } else {
        barColor = isAnomalyRegion ? anomalyColor.withOpacity(0.35) : inactiveColor;
      }

      final paint = Paint()
        ..color = barColor
        ..strokeWidth = spacing * 0.6
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(Offset(x, top), Offset(x, bottom), paint);
    }
  }

  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isAuthentic != isAuthentic ||
        oldDelegate.activeColor != activeColor;
  }
}
