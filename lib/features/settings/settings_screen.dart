import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/widgets/glass_card.dart';

class SettingsScreen extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged;
  final VoidCallback onLogout;

  const SettingsScreen({
    Key? key,
    required this.onThemeChanged,
    required this.onLogout,
  }) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double _aiSensitivityThreshold = 0.85;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile Card
              _buildProfileHeader(theme, isDark),
              const SizedBox(height: 24),

              // Settings Items Bento Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 550) {
                    return Column(
                      children: [
                        Row(
                          children: [
                            Expanded(child: _buildModelPrefCard(theme, isDark)),
                            const SizedBox(width: 16),
                            Expanded(child: _buildSecurityCard(theme, isDark)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildSettingsListGroup(theme, isDark),
                      ],
                    );
                  } else {
                    return Column(
                      children: [
                        _buildModelPrefCard(theme, isDark),
                        const SizedBox(height: 16),
                        _buildSecurityCard(theme, isDark),
                        const SizedBox(height: 16),
                        _buildSettingsListGroup(theme, isDark),
                      ],
                    );
                  }
                },
              ),
              const SizedBox(height: 24),

              // DeepGuard Info Box
              _buildAboutCard(theme, isDark),
              const SizedBox(height: 32),

              // Logout Button
              _buildLogoutButton(theme, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(ThemeData theme, bool isDark) {
    return GlassCard(
      blur: 15,
      opacity: 0.5,
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          // Avatar with edit button overlay
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? const Color(0xFF222A3D) : const Color(0xFFEDEEEF),
                  border: Border.all(
                    color: theme.primaryColor.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.manage_accounts,
                  size: 40,
                  color: theme.primaryColor,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.primaryColor,
                  ),
                  child: Icon(
                    Icons.edit,
                    size: 14,
                    color: isDark ? const Color(0xFF0B1326) : Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),

          // User info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Analis Forensik',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ID Investigator: DG-7782',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                
                // Badges row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4EDEA3).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF4EDEA3).withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.verified_user, size: 12, color: Color(0xFF4EDEA3)),
                          const SizedBox(width: 4),
                          Text(
                            'Terverifikasi',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF4EDEA3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: theme.primaryColor.withOpacity(0.2),
                        ),
                      ),
                      child: Text(
                        'Pro Tier',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fade(duration: 400.ms).slideY(begin: 0.05);
  }

  Widget _buildModelPrefCard(ThemeData theme, bool isDark) {
    return Container(
      height: 172,
      margin: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        blur: 10,
        opacity: 0.4,
        padding: const EdgeInsets.all(20),
        onTap: () {
          // Open mock AI threshold slider modal
          _showAIThresholdSlider(theme);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: theme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.psychology, color: theme.primaryColor),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Preferensi Model AI',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Atur nilai ambang sensitivitas kecurigaan AI: ${(_aiSensitivityThreshold * 100).toInt()}%',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 100.ms, duration: 400.ms).slideY(begin: 0.05);
  }

  Widget _buildSecurityCard(ThemeData theme, bool isDark) {
    return Container(
      height: 172,
      margin: const EdgeInsets.only(bottom: 16),
      child: GlassCard(
        blur: 10,
        opacity: 0.4,
        padding: const EdgeInsets.all(20),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Autentikasi dua-faktor aktif melindungi data forensik Anda.')),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: theme.colorScheme.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.security, color: theme.colorScheme.secondary),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keamanan Akun',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Atur kata sandi baru, kelola 2FA, dan periksa enkripsi data lokal.',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 200.ms, duration: 400.ms).slideY(begin: 0.05);
  }

  Widget _buildSettingsListGroup(ThemeData theme, bool isDark) {
    return GlassCard(
      blur: 10,
      opacity: 0.4,
      padding: EdgeInsets.zero,
      child: Material(
        color: Colors.transparent,
        child: Column(
          children: [
            // Language setting
            ListTile(
              leading: Icon(Icons.language, color: theme.colorScheme.onSurfaceVariant),
              title: Text(
                'Bahasa',
                style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('Indonesia (ID)', style: theme.textTheme.bodyMedium),
              trailing: Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Bahasa Indonesia terpilih secara bawaan.')),
                );
              },
            ),
            Divider(height: 1, color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
            
            // Dark/Light Mode Toggler
            SwitchListTile(
              secondary: Icon(
                isDark ? Icons.dark_mode : Icons.light_mode,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              title: Text(
                'Mode Gelap',
                style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('Tema antarmuka sistem', style: theme.textTheme.bodyMedium),
              value: isDark,
              activeColor: theme.primaryColor,
              onChanged: (bool value) {
                widget.onThemeChanged(value ? ThemeMode.dark : ThemeMode.light);
              },
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 250.ms, duration: 400.ms);
  }

  Widget _buildAboutCard(ThemeData theme, bool isDark) {
    return GlassCard(
      blur: 10,
      opacity: 0.4,
      child: Material(
        color: Colors.transparent,
        child: ListTile(
          leading: Icon(Icons.info_outline, color: theme.colorScheme.onSurfaceVariant),
          title: Text(
            'Tentang DeepGuard',
            style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          subtitle: const Text('Versi 2.4.1 (Build 8892) • Skripsi Lab'),
          trailing: Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
          onTap: () {
            // Mock alert about credits
            showAboutDialog(
              context: context,
              applicationName: 'DeepGuard AI',
              applicationVersion: '2.4.1 (Build 8892)',
              applicationLegalese: '© 2026 DeepGuard. Forensic Audio Voice Verification Lab.',
            );
          },
        ),
      ),
    ).animate().fade(delay: 300.ms, duration: 400.ms);
  }

  Widget _buildLogoutButton(ThemeData theme, bool isDark) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: OutlinedButton.icon(
          onPressed: widget.onLogout,
          icon: const Icon(Icons.logout),
          label: const Text('Keluar dari Sistem'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.redAccent,
            side: const BorderSide(color: Colors.redAccent, width: 1.2),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
    ).animate().fade(delay: 350.ms, duration: 400.ms);
  }

  void _showAIThresholdSlider(ThemeData theme) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return GlassCard(
              borderRadius: 24,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Sensitivitas Analisis AI',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Mengatur tingkat kepekaan pemicu indikasi deepfake media. Ambang batas yang lebih rendah menghasilkan deteksi yang lebih agresif.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Sensitif (Agresif)', style: theme.textTheme.bodyMedium),
                      Text(
                        '${(statesVal() * 100).toInt()}%',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Normal', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                  Slider(
                    value: _aiSensitivityThreshold,
                    min: 0.5,
                    max: 0.99,
                    activeColor: theme.primaryColor,
                    inactiveColor: theme.colorScheme.outlineVariant.withOpacity(0.3),
                    onChanged: (val) {
                      setSheetState(() {
                        _aiSensitivityThreshold = val;
                      });
                      setState(() {
                        _aiSensitivityThreshold = val;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Simpan Konfigurasi'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  double statesVal() => _aiSensitivityThreshold;
}
