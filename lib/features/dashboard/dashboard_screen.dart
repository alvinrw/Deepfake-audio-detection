import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/widgets/glass_card.dart';
import 'history_screen.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onStartDetection;
  final Function(String fileName, double score, bool isAuthentic) onViewReport;
  final Function(ThemeMode) onThemeChanged;

  const DashboardScreen({
    Key? key,
    required this.onStartDetection,
    required this.onViewReport,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with SingleTickerProviderStateMixin {
  late AnimationController _scanController;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Bento Grid for Desktop/Tablet (Row) or Mobile (Column)
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 650) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: _buildDetectionActionCard(theme, isDark),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 1,
                      child: _buildStatsStack(theme, isDark),
                    ),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildDetectionActionCard(theme, isDark),
                    const SizedBox(height: 16),
                    _buildStatsStack(theme, isDark),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 32),

          // Recent Scans List Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.manage_search, color: theme.primaryColor),
                  const SizedBox(width: 8),
                  Text(
                    'Riwayat Deteksi',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HistoryScreen(
                        onThemeChanged: widget.onThemeChanged,
                      ),
                    ),
                  );
                },
                child: Text(
                  'LIHAT SEMUA',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Recent Scans Feed List
          _buildRecentScansList(theme, isDark),
        ],
      ),
    );
  }

  Widget _buildSecurityBanner(ThemeData theme, bool isDark) {
    final bannerBg = isDark
        ? const Color(0xFF003F2A).withOpacity(0.3)
        : const Color(0xFF6FFBBE).withOpacity(0.1);
    final borderColor = isDark
        ? const Color(0xFF4EDEA3).withOpacity(0.2)
        : const Color(0xFF705D00).withOpacity(0.1);
    final textGreen = isDark
        ? const Color(0xFF4EDEA3)
        : const Color(0xFF005236);

    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: bannerBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.0),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4EDEA3).withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF4EDEA3).withOpacity(0.1),
              border: Border.all(color: const Color(0xFF4EDEA3).withOpacity(0.3)),
            ),
            child: Icon(Icons.security, color: textGreen, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Status Keamanan: Aman',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: textGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  'Sistem aktif memantau ancaman media sintetis.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? const Color(0xFFBAC9CC) : const Color(0xFF434656),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetectionActionCard(ThemeData theme, bool isDark) {
    return GestureDetector(
      onTap: widget.onStartDetection,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          constraints: const BoxConstraints(minHeight: 240),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: theme.primaryColor.withOpacity(isDark ? 0.2 : 0.4),
              width: 1.5,
            ),
          ),
          child: LayoutBuilder(
            builder: (context, cardConstraints) {
              return Stack(
                children: [
                  // Grid background simulation
                  Positioned.fill(
                    child: Container(
                      color: isDark ? const Color(0xFF171F33) : Colors.white,
                      child: CustomPaint(
                        painter: GridPainter(
                          color: isDark ? Colors.white.withOpacity(0.02) : Colors.blue.withOpacity(0.04),
                        ),
                      ),
                    ),
                  ),
                  


                  // Ambient background glow in corners
                  Positioned(
                    bottom: -50,
                    right: -50,
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.primaryColor.withOpacity(0.1),
                      ),
                    ),
                  ),

                  // Card Text / UI Content
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF222A3D) : const Color(0xFFEDEEEF),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: theme.primaryColor.withOpacity(0.2),
                                ),
                              ),
                              child: Icon(Icons.radar, color: theme.primaryColor, size: 28),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: isDark ? Colors.black.withOpacity(0.4) : const Color(0xFFDFE3FF),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: theme.primaryColor.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                'AKSI UTAMA',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontSize: 10,
                                  color: theme.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mulai Deteksi',
                              style: theme.textTheme.displayLarge?.copyWith(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : theme.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Unggah atau rekam media untuk menganalisis manipulasi AI, deepfake, dan anomali forensik dengan presisi tinggi.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: isDark ? const Color(0xFFBAC9CC) : const Color(0xFF434656),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
          ),
        ),
      ),
    ).animate().fade(duration: 500.ms).slideY(begin: 0.1);
  }

  Widget _buildStatsStack(ThemeData theme, bool isDark) {
    return Column(
      children: [
        // Last Scan Card
        GlassCard(
          blur: 10,
          opacity: 0.4,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.history, size: 18, color: theme.colorScheme.onSurfaceVariant),
                  const SizedBox(width: 6),
                  Text(
                    'SCAN TERAKHIR',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '2 jam lalu',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.check_circle, size: 14, color: Colors.green),
                  const SizedBox(width: 4),
                  Text(
                    'Aman (0 Ancaman)',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Total Analyzed Card
        GlassCard(
          blur: 10,
          opacity: 0.4,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.analytics, size: 18, color: theme.colorScheme.onSurfaceVariant),
                  const SizedBox(width: 6),
                  Text(
                    'TOTAL DIANALISIS',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '1,204',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: theme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'File',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Mini running progress bar
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: 0.75,
                  backgroundColor: isDark ? const Color(0xFF2D3449) : Colors.black12,
                  valueColor: AlwaysStoppedAnimation<Color>(theme.primaryColor),
                  minHeight: 4,
                ),
              ),
            ],
          ),
        ),
      ],
    ).animate().fade(delay: 150.ms, duration: 500.ms).slideY(begin: 0.1);
  }

  Widget _buildRecentScansList(ThemeData theme, bool isDark) {
    return Column(
      children: [
        // Item 1: Genuine Audio File
        _buildScanItem(
          theme: theme,
          isDark: isDark,
          title: 'dokumen_rahasia_v2.jpg',
          subtitle: 'Hari ini, 10:45 WIB',
          statusText: 'ASLI (99.8%)',
          isAuthentic: true,
          icon: Icons.image_outlined,
          onTap: () => widget.onViewReport('dokumen_rahasia_v2.jpg', 0.998, true),
        ),
        const SizedBox(height: 12),
        // Item 2: Deepfake Detected
        _buildScanItem(
          theme: theme,
          isDark: isDark,
          title: 'interview_ceo_leaked.mp4',
          subtitle: 'Kemarin, 14:20 WIB',
          statusText: 'DEEPFAKE DETECTED',
          isAuthentic: false,
          icon: Icons.movie_outlined,
          onTap: () => widget.onViewReport('interview_ceo_leaked.mp4', 0.98, false),
        ),
        const SizedBox(height: 12),
        // Item 3: Active Processing
        _buildScanItem(
          theme: theme,
          isDark: isDark,
          title: 'audio_recording_001.wav',
          subtitle: 'Sedang memindai...',
          statusText: 'MEMINDAI',
          isAuthentic: null,
          icon: Icons.audiotrack_outlined,
          onTap: () {
            // Actively triggers a fake scanning popup or similar
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('File sedang dalam pemindaian intensif forensik...')),
            );
          },
        ),
      ],
    ).animate().fade(delay: 250.ms, duration: 600.ms);
  }

  Widget _buildScanItem({
    required ThemeData theme,
    required bool isDark,
    required String title,
    required String subtitle,
    required String statusText,
    required bool? isAuthentic, // null means scanning
    required IconData icon,
    required VoidCallback onTap,
  }) {
    Color statusBgColor;
    Color statusTextColor;
    IconData statusIcon;

    if (isAuthentic == null) {
      statusBgColor = theme.primaryColor.withOpacity(0.1);
      statusTextColor = theme.primaryColor;
      statusIcon = Icons.autorenew;
    } else if (isAuthentic) {
      statusBgColor = const Color(0xFF4EDEA3).withOpacity(0.1);
      statusTextColor = isDark ? const Color(0xFF4EDEA3) : const Color(0xFF005236);
      statusIcon = Icons.verified;
    } else {
      statusBgColor = theme.colorScheme.error.withOpacity(0.1);
      statusTextColor = theme.colorScheme.error;
      statusIcon = Icons.warning;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: GlassCard(
          blur: 10,
          opacity: 0.4,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final child = Row(
                children: [
                  // Icon indicator
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isAuthentic == false 
                          ? theme.colorScheme.error.withOpacity(0.1) 
                          : (isDark ? const Color(0xFF222A3D) : const Color(0xFFEDEEEF)),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isAuthentic == false
                            ? theme.colorScheme.error.withOpacity(0.2)
                            : Colors.white.withOpacity(0.05),
                      ),
                    ),
                    child: isAuthentic == null
                        ? RotationTransition(
                            turns: const AlwaysStoppedAnimation(0.2), // Or a spinning animation
                            child: Icon(statusIcon, color: statusTextColor, size: 20),
                          ).animate(onPlay: (controller) => controller.repeat()).rotate(duration: 2.seconds)
                        : Icon(icon, color: isAuthentic ? statusTextColor : theme.colorScheme.error, size: 20),
                  ),
                  const SizedBox(width: 14),
                  // File Description
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.schedule, size: 12, color: theme.colorScheme.onSurfaceVariant),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                subtitle,
                                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  
                  // Status Badge or Loader
                  if (isAuthentic == null)
                    SizedBox(
                      width: 80,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          minHeight: 4,
                          valueColor: AlwaysStoppedAnimation(theme.primaryColor),
                          backgroundColor: isDark ? const Color(0xFF222A3D) : Colors.black12,
                        ),
                      ).animate(onPlay: (controller) => controller.repeat()).shimmer(duration: 1.5.seconds),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusBgColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusTextColor.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(statusIcon, color: statusTextColor, size: 14),
                          const SizedBox(width: 6),
                          Text(
                            statusText,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: statusTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              );

              return child;
            },
          ),
        ),
      ),
    );
  }
}

// Custom Grid Painter for background
class GridPainter extends CustomPainter {
  final Color color;

  GridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0;

    const step = 24.0;

    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) => false;
}
