import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/widgets/glass_card.dart';
import '../results/analysis_report_screen.dart';

class HistoryScreen extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged;

  const HistoryScreen({
    Key? key,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'Semua';

  // Mock data matching Screenshot 2 perfectly
  final List<Map<String, dynamic>> _allHistoryItems = [
    {
      'fileName': 'interview_presdir_wawancara.mp3',
      'fileType': 'Audio',
      'fileSize': '24.5 MB',
      'duration': '03:15',
      'timestamp': 'Kemarin, 14:20 WIB',
      'bottomLeftText': 'Audio • 24.5 MB',
      'status': 'Suspected Deepfake',
      'isAuthentic': false,
      'score': 0.98,
      'aiModel': 'NeuralSync v4',
    },
    {
      'fileName': 'rekaman_rapat_mingguan.wav',
      'fileType': 'Audio',
      'fileSize': '12.1 MB',
      'duration': '01:45',
      'timestamp': 'Kemarin, 09:15',
      'bottomLeftText': 'Kemarin, 09:15',
      'status': 'Likely Authentic',
      'isAuthentic': true,
      'score': 0.02,
      'aiModel': 'WaveGuard v2',
    },
    {
      'fileName': 'news_clip_viral_socmed.mp3',
      'fileType': 'Audio',
      'fileSize': '45.8 MB',
      'duration': '05:30',
      'timestamp': '2 hari lalu, 18:40 WIB',
      'bottomLeftText': 'Audio • 45.8 MB',
      'status': 'Inconclusive / Review',
      'isAuthentic': false, // Inconclusive will hide or have intermediate score
      'score': 0.45,
      'aiModel': 'NeuralSync v4',
    },
    {
      'fileName': 'vlog_audio_01.wav',
      'fileType': 'Audio',
      'fileSize': '112 MB',
      'duration': '12:15',
      'timestamp': '3 hari lalu, 11:20 WIB',
      'bottomLeftText': 'Audio • 112 MB',
      'status': 'Likely Authentic',
      'isAuthentic': true,
      'score': 0.01,
      'aiModel': 'WaveGuard v2',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Filter items based on search query and category
    final filteredItems = _allHistoryItems.where((item) {
      final matchesSearch = item['fileName']
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
      
      if (_selectedCategory == 'Semua') {
        return matchesSearch;
      } else if (_selectedCategory == 'Audio') {
        return matchesSearch && item['fileType'] == 'Audio';
      } else if (_selectedCategory == 'Rekaman Langsung') {
        // Mock matching category: none of these are live recording, or let's say none for now,
        // but we can mock one if we want.
        return false;
      }
      return matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Icon(Icons.shield_outlined, color: theme.primaryColor, size: 24),
            const SizedBox(width: 8),
            Text(
              'DeepGuard',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: theme.primaryColor,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: theme.colorScheme.onSurface,
            ),
            onPressed: () {
              widget.onThemeChanged(isDark ? ThemeMode.light : ThemeMode.dark);
            },
          ),
          const SizedBox(width: 8),
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.primaryColor.withOpacity(0.15),
              border: Border.all(color: theme.primaryColor.withOpacity(0.3)),
            ),
            child: Icon(Icons.person_outline, size: 16, color: theme.primaryColor),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Text(
                  'Riwayat Deteksi',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF001E2F),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tinjau kembali hasil analisis media Anda sebelumnya.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? const Color(0xFFBAC9CC) : const Color(0xFF434656),
                  ),
                ),
                const SizedBox(height: 20),

                // Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF171F33) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: TextField(
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val;
                      });
                    },
                    style: theme.textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: 'Cari nama file atau ID...',
                      hintStyle: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? const Color(0xFF6F797A) : const Color(0xFF7E8485),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: isDark ? const Color(0xFFBAC9CC) : const Color(0xFF434656),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: isDark ? Colors.white10 : Colors.black12,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: isDark ? Colors.white10 : Colors.black12,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: theme.primaryColor,
                          width: 1.5,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Filter Chips Row
                Row(
                  children: [
                    _buildFilterChip('Semua', isDark, theme),
                    const SizedBox(width: 8),
                    _buildFilterChip('Audio', isDark, theme),
                    const SizedBox(width: 8),
                    _buildFilterChip('Rekaman Langsung', isDark, theme),
                  ],
                ),
                const SizedBox(height: 24),

                // Items list
                if (filteredItems.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40.0),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Tidak ada riwayat ditemukan',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredItems.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      return _buildHistoryCard(item, theme, isDark);
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isDark, ThemeData theme) {
    final isActive = _selectedCategory == label;
    
    // In light mode matching Screenshot 2, the active chip is solid blue (lightPrimary)
    final activeBg = isDark ? theme.primaryColor : const Color(0xFF003EC7);
    final activeText = Colors.white;
    
    final inactiveBg = Colors.transparent;
    final inactiveText = isDark ? const Color(0xFFBAC9CC) : const Color(0xFF434656);
    final inactiveBorderColor = isDark ? Colors.white24 : Colors.black12;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? activeBg : inactiveBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? activeBg : inactiveBorderColor,
            width: 1.0,
          ),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: isActive ? activeText : inactiveText,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> item, ThemeData theme, bool isDark) {
    final String status = item['status'];
    final bool isAuthentic = item['isAuthentic'];
    final String fileName = item['fileName'];

    Color cardBorderColor;
    Color statusBgColor;
    Color statusTextColor;
    IconData statusIcon;

    if (status == 'Suspected Deepfake') {
      cardBorderColor = Colors.red.withOpacity(isDark ? 0.3 : 0.2);
      statusBgColor = Colors.red.withOpacity(0.08);
      statusTextColor = isDark ? const Color(0xFFFFB4AB) : const Color(0xFFBA1A1A);
      statusIcon = Icons.warning_amber_rounded;
    } else if (status == 'Likely Authentic') {
      cardBorderColor = theme.primaryColor.withOpacity(isDark ? 0.3 : 0.15);
      statusBgColor = const Color(0xFFDFE3FF).withOpacity(isDark ? 0.2 : 0.5);
      statusTextColor = isDark ? const Color(0xFFC3F5FF) : const Color(0xFF003EC7);
      statusIcon = Icons.verified_user_outlined;
    } else {
      // Inconclusive / Review
      cardBorderColor = Colors.orange.withOpacity(isDark ? 0.3 : 0.2);
      statusBgColor = Colors.orange.withOpacity(0.08);
      statusTextColor = isDark ? Colors.orangeAccent : const Color(0xFFB57000);
      statusIcon = Icons.info_outline;
    }

    return GlassCard(
      blur: 10,
      opacity: 0.4,
      borderColor: cardBorderColor,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Document Icon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF222A3D) : const Color(0xFFEDEEEF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.insert_drive_file_outlined,
                  color: isDark ? const Color(0xFFBAC9CC) : const Color(0xFF434656),
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              // Description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fileName,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : const Color(0xFF191C1D),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Audio • ${item['fileSize']}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        color: isDark ? const Color(0xFFBAC9CC) : const Color(0xFF6F7485),
                      ),
                    ),
                  ],
                ),
              ),
              // Options menu
              IconButton(
                icon: const Icon(Icons.more_vert, size: 20),
                onPressed: () {
                  // Show mock actions
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Status Badge
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: statusBgColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: statusTextColor.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(statusIcon, color: statusTextColor, size: 14),
                  const SizedBox(width: 6),
                  Text(
                    status,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: statusTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Divider
          Divider(
            height: 1,
            color: isDark ? Colors.white10 : Colors.black12,
          ),
          const SizedBox(height: 12),

          // Bottom links row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item['bottomLeftText'],
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: isDark ? const Color(0xFFBAC9CC) : const Color(0xFF6F7485),
                ),
              ),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    // Navigate to Detailed Forensic Analysis
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AnalysisReportScreen(
                          fileName: fileName,
                          fileFormat: fileName.split('.').last.toUpperCase(),
                          fileSize: item['fileSize'],
                          fileDuration: item['duration'],
                          aiModel: item['aiModel'],
                          onBackToDashboard: () => Navigator.pop(context),
                          onThemeChanged: widget.onThemeChanged,
                        ),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        'Detail',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 12,
                          color: const Color(0xFF0052FF),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward,
                        size: 14,
                        color: Color(0xFF0052FF),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
