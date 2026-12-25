import 'package:flutter/material.dart';

void main() {
  runApp(const KidsGuardApp());
}

class KidsGuardApp extends StatelessWidget {
  const KidsGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'কিডসগার্ড - প্যারেন্টাল কন্ট্রোল',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF312E81), // Indigo-900
          primary: const Color(0xFF312E81),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      ),
      home: const RoleSelectionScreen(),
    );
  }
}

/// দুই ফোন কানেক্ট করার সবচেয়ে সহজ স্ক্রিন (Parent / Child Mode Selection)
class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String _selectedRole = ''; // 'parent' অথবা 'child'
  final String _pairingCode = '849201'; // ডেমো ৬-ডিজিট পেয়ারিং কোড
  final TextEditingController _codeController = TextEditingController();
  String? _errorMessage;

  void _connectChildDevice() {
    if (_codeController.text.trim() == _pairingCode) {
      setState(() => _errorMessage = null);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ChildConnectedScreen()),
      );
    } else {
      setState(() {
        _errorMessage = 'ভুল কোড! অভিভাবকের ফোনের কোড (849201) দিন।';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.shield_rounded, size: 72, color: Color(0xFF312E81)),
              const SizedBox(height: 12),
              const Text(
                'কিডসগার্ড (KidsGuard)',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF312E81)),
              ),
              const SizedBox(height: 6),
              Text(
                'এই ফোনটি কে ব্যবহার করবেন?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 30),

              if (_selectedRole.isEmpty) ...[
                _buildRoleCard(
                  title: 'অভিভাবকের ফোন (Parent)',
                  subtitle: 'সন্তানের ফোন নিয়ন্ত্রণ ও মনিটর করুন',
                  icon: Icons.admin_panel_settings,
                  color: const Color(0xFF312E81),
                  onTap: () => setState(() => _selectedRole = 'parent'),
                ),
                const SizedBox(height: 14),
                _buildRoleCard(
                  title: 'সন্তানের ফোন (Child)',
                  subtitle: 'কোড দিয়ে অভিভাবকের সাথে কানেক্ট করুন',
                  icon: Icons.child_care,
                  color: const Color(0xFF10B981),
                  onTap: () => setState(() => _selectedRole = 'child'),
                ),
              ] else if (_selectedRole == 'parent') ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'সন্তানের ফোনে এই ৬-ডিজিট কোডটি দিন:',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade50,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          '849 201',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4,
                            color: Color(0xFF312E81),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF312E81),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('ড্যাশবোর্ডে প্রবেশ করুন'),
                      ),
                      TextButton(
                        onPressed: () => setState(() => _selectedRole = ''),
                        child: const Text('ফিরে যান'),
                      ),
                    ],
                  ),
                ),
              ] else if (_selectedRole == 'child') ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'অভিভাবকের ফোনে থাকা কোডটি লিখুন',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _codeController,
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 6),
                        decoration: InputDecoration(
                          hintText: '849201',
                          errorText: _errorMessage,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: _connectChildDevice,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('কানেক্ট করুন'),
                      ),
                      TextButton(
                        onPressed: () => setState(() => _selectedRole = ''),
                        child: const Text('ফিরে যান'),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 3)),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withOpacity(0.12),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

/// সন্তানের ফোন সফলভাবে কানেক্ট হলে যে স্ক্রিনটি দেখাবে
class ChildConnectedScreen extends StatelessWidget {
  const ChildConnectedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified_user_rounded, size: 84, color: Color(0xFF10B981)),
              const SizedBox(height: 16),
              const Text(
                'সফলভাবে কানেক্ট হয়েছে!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'এই ফোনটি এখন অভিভাবকের কিডসগার্ড ড্যাশবোর্ডের মাধ্যমে সুরক্ষিত আছে।',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF312E81),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('হোমে ফিরে যান'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// অ্যাপের তথ্য রাখার মডেল ক্লাস
class ChildAppInfo {
  final int id;
  final String name;
  final String category;
  final String usage;
  bool isBlocked;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  ChildAppInfo({
    required this.id,
    required this.name,
    required this.category,
    required this.usage,
    required this.isBlocked,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  bool _isDeviceLocked = false;
  double _screenTimeLimit = 3.0; // ঘণ্টা
  final double _usedHours = 2.25; // ২ ঘণ্টা ১৫ মিনিট

  // নতুন নিরাপত্তা ফিচারের স্টেটসমূহ
  bool _isBadWebsiteBlocked = true;
  bool _isAdBlockerEnabled = true;
  bool _isUninstallProtected = true;
  final String _parentPin = '1234'; // অভিভাবকের ডিফল্ট পিন

  // ডেমো অ্যাপের তালিকা
  final List<ChildAppInfo> _appsList = [
    ChildAppInfo(
      id: 1,
      name: 'YouTube',
      category: 'ভিডিও ও বিনোদন',
      usage: '৪৮ মিনিট',
      isBlocked: false,
      icon: Icons.play_circle_fill,
      iconColor: Colors.red,
      bgColor: Colors.red.shade50,
    ),
    ChildAppInfo(
      id: 2,
      name: 'Free Fire MAX',
      category: 'গেমস',
      usage: '৩৫ মিনিট',
      isBlocked: true,
      icon: Icons.sports_esports,
      iconColor: Colors.orange.shade800,
      bgColor: Colors.orange.shade50,
    ),
    ChildAppInfo(
      id: 3,
      name: 'TikTok',
      category: 'সোশ্যাল মিডিয়া',
      usage: '৩০ মিনিট',
      isBlocked: true,
      icon: Icons.music_note,
      iconColor: Colors.black87,
      bgColor: Colors.grey.shade200,
    ),
    ChildAppInfo(
      id: 4,
      name: 'Google Chrome',
      category: 'ব্রাউজার',
      usage: '১৫ মিনিট',
      isBlocked: false,
      icon: Icons.public,
      iconColor: Colors.blue,
      bgColor: Colors.blue.shade50,
    ),
    ChildAppInfo(
      id: 5,
      name: 'WhatsApp',
      category: 'যোগাযোগ',
      usage: '১০ মিনিট',
      isBlocked: false,
      icon: Icons.chat,
      iconColor: Colors.green,
      bgColor: Colors.green.shade50,
    ),
    ChildAppInfo(
      id: 6,
      name: 'Khan Academy',
      category: 'শিক্ষামূলক',
      usage: '২৫ মিনিট',
      isBlocked: false,
      icon: Icons.menu_book,
      iconColor: Colors.indigo,
      bgColor: Colors.indigo.shade50,
    ),
  ];

  // স্ন্যাকবার মেসেজ দেখানোর হেল্পার ফাংশন
  void _showSnackBar(String message, Color bgColor) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: bgColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ফোন লক বা আনলক করার ফাংশন
  void _toggleDeviceLock() {
    setState(() {
      _isDeviceLocked = !_isDeviceLocked;
    });
    if (_isDeviceLocked) {
      _showSnackBar('সন্তানের ফোন দূর থেকে লক করা হয়েছে!', Colors.red.shade700);
    } else {
      _showSnackBar('সন্তানের ফোন আনলক করা হয়েছে', Colors.green.shade700);
    }
  }

  // সব গেমস ব্লক করার ফাংশন
  void _blockAllGames() {
    setState(() {
      for (var app in _appsList) {
        if (app.category == 'গেমস') {
          app.isBlocked = true;
        }
      }
    });
    _showSnackBar('সকল গেমস সফলভাবে ব্লক করা হয়েছে!', Colors.red.shade700);
  }

  // আনইনস্টল বা সেটিংস অ্যাক্সেস বন্ধ করার সময় পিন ভেরিফিকেশন ডায়ালগ
  void _showPinDialog({required String actionTitle, required VoidCallback onSuccess}) {
    final TextEditingController pinController = TextEditingController();
    String? errorText;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: Row(
                children: [
                  const Icon(Icons.security, color: Color(0xFF312E81)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      actionTitle,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'অভিভাবকের অনুমতি ছাড়া এই অ্যাপটি আনইনস্টল বা অ্যাক্সেস বন্ধ করা যাবে না। অনুগ্রহ করে ৪-ডিজিটের পিন দিন (ডেমো পিন: 1234)।',
                    style: TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: pinController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'প্যারেন্ট পিন',
                      hintText: '****',
                      errorText: errorText,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      prefixIcon: const Icon(Icons.pin),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('বাতিল'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF312E81),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    if (pinController.text == _parentPin) {
                      Navigator.pop(context);
                      onSuccess();
                    } else {
                      setDialogState(() {
                        errorText = 'ভুল পিন! সঠিক পিন দিন।';
                      });
                    }
                  },
                  child: const Text('নিশ্চিত করুন'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildDashboardTab(),
      _buildAppsTab(),
      _buildSecurityTab(),
      _buildLocationTab(),
      _buildAlertsTab(),
    ];

    final List<String> titles = [
      'কিডসগার্ড ড্যাশবোর্ড',
      'অ্যাপ ব্লকার ও কন্ট্রোল',
      'সুরক্ষা ও পিন লক',
      'লাইভ লোকেশন',
      'অ্যালার্ট ও লগ',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF312E81),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.shield_rounded, color: Color(0xFF10B981)),
            const SizedBox(width: 8),
            Text(
              titles[_currentIndex],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.battery_charging_full, color: Color(0xFF34D399), size: 16),
                    SizedBox(width: 4),
                    Text('৭৮%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: Colors.white,
        elevation: 8,
        indicatorColor: const Color(0xFF312E81).withOpacity(0.12),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard, color: Color(0xFF312E81)),
            label: 'ড্যাশবোর্ড',
          ),
          NavigationDestination(
            icon: Icon(Icons.apps_outlined),
            selectedIcon: Icon(Icons.apps, color: Color(0xFF312E81)),
            label: 'অ্যাপস',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield, color: Color(0xFF312E81)),
            label: 'সুরক্ষা',
          ),
          NavigationDestination(
            icon: Icon(Icons.location_on_outlined),
            selectedIcon: Icon(Icons.location_on, color: Color(0xFF312E81)),
            label: 'লোকেশন',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('৩'),
              child: Icon(Icons.notifications_outlined),
            ),
            selectedIcon: Icon(Icons.notifications, color: Color(0xFF312E81)),
            label: 'অ্যালার্ট',
          ),
        ],
      ),
    );
  }

  /// ট্যাব ১: ড্যাশবোর্ড
  Widget _buildDashboardTab() {
    int blockedCount = _appsList.where((a) => a.isBlocked).length;
    double usagePercent = (_usedHours / _screenTimeLimit).clamp(0.0, 1.0).toDouble();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // সন্তানের ডিভাইস কার্ড
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF312E81),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.indigo.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: Color(0xFF6366F1),
                child: Text(
                  'রা',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'রাফি (ছেলে)',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'অনলাইন • Samsung Galaxy A54',
                      style: TextStyle(color: Color(0xFF6EE7B7), fontSize: 13),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: _toggleDeviceLock,
                icon: Icon(_isDeviceLocked ? Icons.lock_open : Icons.lock, size: 18),
                label: Text(_isDeviceLocked ? 'আনলক' : 'লক করুন'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isDeviceLocked ? const Color(0xFF10B981) : const Color(0xFFE11D48),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),

        if (_isDeviceLocked) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.red.shade700),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'সন্তানের ফোন বর্তমানে লক করা আছে। শুধু জরুরি কল সচল রয়েছে।',
                    style: TextStyle(color: Colors.red.shade900, fontWeight: FontWeight.w500, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 16),

        // স্ট্যাটাস গ্রিড
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.45,
          children: [
            _buildStatCard(
              'আজকের স্ক্রিন টাইম',
              '২ ঘণ্টা ১৫ মি.',
              'লিমিট: ${_screenTimeLimit.toStringAsFixed(1)} ঘণ্টা',
              Icons.access_time_filled,
              Colors.blue,
            ),
            _buildStatCard(
              'ব্লক করা অ্যাপ',
              '$blockedCount টি',
              'মোট ${_appsList.length}টি অ্যাপ',
              Icons.block,
              Colors.pink.shade600,
            ),
          ],
        ),

        const SizedBox(height: 16),

        // স্ক্রিন টাইম লিমিট কার্ড
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'দৈনিক স্ক্রিন টাইম লিমিট',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_screenTimeLimit.toStringAsFixed(1)} ঘণ্টা',
                      style: const TextStyle(color: Color(0xFF312E81), fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Slider(
                value: _screenTimeLimit,
                min: 1,
                max: 8,
                divisions: 14,
                activeColor: const Color(0xFF312E81),
                onChanged: (val) {
                  setState(() {
                    _screenTimeLimit = val;
                  });
                },
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: usagePercent,
                backgroundColor: Colors.grey.shade200,
                color: usagePercent >= 0.9 ? Colors.red : const Color(0xFF312E81),
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'ব্যবহৃত: ${(usagePercent * 100).round()}%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: usagePercent >= 0.9 ? Colors.red : Colors.indigo,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // রিমোট মনিটরিং টুলস
        const Text(
          'রিমোট মনিটরিং টুলস',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.2,
          children: [
            _buildRemoteActionBtn('স্ক্রিন মিররিং', Icons.cast, Colors.indigo, () {
              _showSnackBar('স্ক্রিন মিররিং চালু করা হচ্ছে...', Colors.indigo);
            }),
            _buildRemoteActionBtn('রিমোট ক্যামেরা', Icons.camera_alt, Colors.teal, () {
              _showSnackBar('রিমোট ক্যামেরা রিকোয়েস্ট পাঠানো হয়েছে', Colors.teal);
            }),
            _buildRemoteActionBtn('ওয়ান-ওয়ে অডিও', Icons.mic, Colors.orange.shade800, () {
              _showSnackBar('আশেপাশের অডিও রেকর্ড করা হচ্ছে...', Colors.orange.shade800);
            }),
            _buildRemoteActionBtn('অ্যালার্ম বাজান', Icons.volume_up, Colors.red.shade700, () {
              _showSnackBar('সন্তানের ফোনে জরুরি অ্যালার্ম বাজানো হচ্ছে!', Colors.red.shade700);
            }),
          ],
        ),
      ],
    );
  }

  /// ট্যাব ২: ডেমো অ্যাপ ব্লকার
  Widget _buildAppsTab() {
    final blockedCount = _appsList.where((app) => app.isBlocked).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              const Icon(Icons.apps, color: Color(0xFF312E81), size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'অ্যাপ ব্লকার ও কন্ট্রোল',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$blockedCount/${_appsList.length}টি অ্যাপ ব্লক করা',
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _blockAllGames,
          icon: const Icon(Icons.sports_esports),
          label: const Text('সব গেম ব্লক করুন'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF312E81),
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 12),
        ..._appsList.map(
          (app) => Card(
            elevation: 0,
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              secondary: CircleAvatar(
                backgroundColor: app.bgColor,
                child: Icon(app.icon, color: app.iconColor),
              ),
              title: Text(app.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${app.category} • ${app.usage}'),
              value: app.isBlocked,
              activeThumbColor: Colors.red.shade600,
              onChanged: (isBlocked) {
                setState(() => app.isBlocked = isBlocked);
                _showSnackBar(
                  isBlocked ? '${app.name} ব্লক করা হয়েছে' : '${app.name} আনব্লক করা হয়েছে',
                  isBlocked ? Colors.red.shade700 : Colors.green.shade700,
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const Spacer(),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildRemoteActionBtn(
    String title,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  /// ট্যাব ৩: ওয়েবসাইট ব্লক, অ্যাড ব্লকার ও অ্যান্টি-আনইনস্টল সুরক্ষা
  Widget _buildSecurityTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'ইন্টারনেট ও অ্যাড সুরক্ষা',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          child: SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            secondary: CircleAvatar(
              backgroundColor: Colors.red.shade50,
              child: Icon(Icons.public_off, color: Colors.red.shade700),
            ),
            title: const Text('খারাপ ওয়েবসাইট ব্লক', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('অ্যাডাল্ট, জুয়া ও ক্ষতিকর সাইট স্বয়ংক্রিয়ভাবে বন্ধ রাখবে।', style: TextStyle(fontSize: 12)),
            value: _isBadWebsiteBlocked,
            activeColor: const Color(0xFF312E81),
            onChanged: (val) {
              setState(() {
                _isBadWebsiteBlocked = val;
              });
              _showSnackBar(
                val ? 'খারাপ ওয়েবসাইট ব্লকার চালু করা হয়েছে' : 'খারাপ ওয়েবসাইট ব্লকার বন্ধ করা হয়েছে',
                val ? Colors.green.shade700 : Colors.orange.shade800,
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          child: SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            secondary: CircleAvatar(
              backgroundColor: Colors.amber.shade50,
              child: Icon(Icons.ad_units, color: Colors.amber.shade800),
            ),
            title: const Text('অ্যাড ব্লকার (Ad Blocker)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('ব্রাউজার ও অ্যাপের সকল বিরক্তিকর এবং ক্ষতিকর বিজ্ঞাপন বন্ধ করবে।', style: TextStyle(fontSize: 12)),
            value: _isAdBlockerEnabled,
            activeColor: const Color(0xFF312E81),
            onChanged: (val) {
              setState(() {
                _isAdBlockerEnabled = val;
              });
              _showSnackBar(
                val ? 'অ্যাড ব্লকার চালু করা হয়েছে' : 'অ্যাড ব্লকার বন্ধ করা হয়েছে',
                val ? Colors.green.shade700 : Colors.orange.shade800,
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'অ্যান্টি-আনইনস্টল ও অ্যাক্সেস প্রটেকশন',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          child: SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            secondary: CircleAvatar(
              backgroundColor: Colors.indigo.shade50,
              child: const Icon(Icons.admin_panel_settings, color: Color(0xFF312E81)),
            ),
            title: const Text('আনইনস্টল ও অ্যাক্সেস লক', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('অ্যাপ আনইনস্টল বা অ্যাক্সেসিবিলিটি বন্ধ করতে গেলে পিন চাইবে।', style: TextStyle(fontSize: 12)),
            value: _isUninstallProtected,
            activeColor: const Color(0xFF312E81),
            onChanged: (val) {
              if (!val) {
                // বন্ধ করতে চাইলে পিন চাইবে
                _showPinDialog(
                  actionTitle: 'সুরক্ষা বন্ধ করতে পিন দিন',
                  onSuccess: () {
                    setState(() {
                      _isUninstallProtected = false;
                    });
                    _showSnackBar('আনইনস্টল প্রটেকশন বন্ধ করা হয়েছে', Colors.orange.shade800);
                  },
                );
              } else {
                setState(() {
                  _isUninstallProtected = true;
                });
                _showSnackBar('আনইনস্টল প্রটেকশন চালু করা হয়েছে', Colors.green.shade700);
              }
            },
          ),
        ),
        const SizedBox(height: 16),
        // টেস্ট বাটন: শিশু আনইনস্টল করার চেষ্টা করলে কী দেখাবে
        ElevatedButton.icon(
          onPressed: () {
            if (_isUninstallProtected) {
              _showPinDialog(
                actionTitle: 'অ্যাপ আনইনস্টল প্রটেকশন',
                onSuccess: () {
                  _showSnackBar('সঠিক পিন! এখন অ্যাপটি আনইনস্টল করা যাবে।', Colors.green.shade700);
                },
              );
            } else {
              _showSnackBar('সুরক্ষা বন্ধ আছে! পিন ছাড়াই আনইনস্টল সম্ভব।', Colors.red.shade700);
            }
          },
          icon: const Icon(Icons.delete_forever),
          label: const Text('আনইনস্টল চেষ্টা করুন (টেস্ট)'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade600,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ],
    );
  }

  /// ট্যাব ৪: লাইভ লোকেশন
  Widget _buildLocationTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          height: 300,
          decoration: BoxDecoration(
            color: const Color(0xFFE5E7EB),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // নিরাপদ জোন বৃত্ত
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green.withOpacity(0.15),
                  border: Border.all(color: Colors.green, width: 2),
                ),
              ),
              // লোকেশন পিন
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF312E81),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8)],
                    ),
                    child: const Text(
                      'রা',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                    ),
                    child: const Text(
                      'জামালপুর জিলা স্কুল (নিরাপদ জোন)',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () {
            _showSnackBar('সন্তানের বর্তমান লোকেশন রিফ্রেশ করা হয়েছে', const Color(0xFF312E81));
          },
          icon: const Icon(Icons.refresh),
          label: const Text('লোকেশন রিফ্রেশ করুন'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF312E81),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        const SizedBox(height: 16),
        const Text('লোকেশন হিস্টোরি', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _buildHistoryTile('সকাল ০৮:৪০ (বর্তমান)', 'জামালপুর জিলা স্কুল', 'নিরাপদ জোনে প্রবেশ করেছে', Colors.green),
        _buildHistoryTile('সকাল ০৮:১৫', 'বাড়ি থেকে বের হয়েছে', 'জামালপুর সদর', Colors.blue),
        _buildHistoryTile('গতকাল বিকাল ০৫:৩০', 'কোচিং সেন্টার', 'স্টেশন রোড', Colors.grey),
      ],
    );
  }

  Widget _buildHistoryTile(String time, String place, String note, Color color) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(Icons.location_on, color: color, size: 20),
        ),
        title: Text(place, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text('$time • $note', style: const TextStyle(fontSize: 12)),
      ),
    );
  }

  /// ট্যাব ৪: অ্যালার্ট ও লগ
  Widget _buildAlertsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildAlertCard(
          'ব্লক করা অ্যাপ খোলার চেষ্টা',
          'রাফি Free Fire MAX খোলার চেষ্টা করেছিল, কিন্তু সিস্টেম তা ব্লক করে দিয়েছে।',
          '১০ মিনিট আগে',
          Icons.security,
          Colors.red,
        ),
        _buildAlertCard(
          'নিরাপদ জোনে প্রবেশ',
          'রাফি নিরাপদে জামালপুর জিলা স্কুল জিও-ফেন্স জোনে প্রবেশ করেছে।',
          '২ ঘণ্টা আগে',
          Icons.location_on,
          Colors.green,
        ),
        _buildAlertCard(
          'নতুন অ্যাপ ইনস্টল নোটিশ',
          'প্লে-স্টোর থেকে TikTok ইনস্টল করা হয়েছে। আপনি অ্যাপ কন্ট্রোল থেকে এটি নিয়ন্ত্রণ করতে পারেন।',
          'গতকাল',
          Icons.download,
          Colors.orange,
        ),
      ],
    );
  }

  Widget _buildAlertCard(String title, String desc, String time, IconData icon, Color color) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: color.withOpacity(0.12),
          child: Icon(icon, color: color),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ),
            Text(time, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(desc, style: const TextStyle(fontSize: 13)),
        ),
      ),
    );
  }
}