import 'package:flutter/material.dart';

// ============================================================
//  ProfilePage — หน้า Profile "เกษตรกรรุ่นใหม่"
//  Theme: เขียวเข้ม (#1B5E20) + เขียวอ่อน (#C8E6C9)
//  ใช้ StatefulWidget เพราะมี interaction (popup, nav)
// ============================================================
class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // ── สี Theme เกษตรกรรุ่นใหม่ ────────────────────────────
  static const Color darkGreen  = Color(0xFF1B5E20); // เขียวเข้ม
  static const Color midGreen   = Color(0xFF388E3C); // เขียวกลาง
  static const Color lightGreen = Color(0xFFC8E6C9); // เขียวอ่อน
  static const Color paleGreen  = Color(0xFFE8F5E9); // เขียวซีดมาก
  static const Color goldColor  = Color(0xFFF9A825); // ทองเกษตร
  static const Color bgColor    = Color(0xFFF1F8E9); // พื้นหลัง

  // ── ข้อมูลผู้ใช้ — แก้ตรงนี้หรือดึงจาก API ──────────────
  final String userName   = 'Natthaphon';
  final String userTitle  = 'เกษตรกรรุ่นใหม่ 🌱';
  final int    userLevel  = 5;
  final int    currentXP  = 350;
  final int    maxXP      = 500;
  final String farmName   = 'ไร่นัทธพล สีเขียว';
  final String farmArea   = 'เชียงราย • 12 ไร่';

  int _currentNavIndex = 3; // Profile tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileCard(),
            const SizedBox(height: 12),
            _buildFarmStatusCard(),
            const SizedBox(height: 12),
            _buildStreakCard(),
            const SizedBox(height: 12),
            _buildAchievementsSection(),
            const SizedBox(height: 12),
            _buildTransactionHistory(),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ══════════════════════════════════════════════════════════
  //  AppBar — แถบด้านบน
  // ══════════════════════════════════════════════════════════
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: darkGreen,
      elevation: 0,
      title: Row(
        children: [
          // โลโก้ใบข้าว
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.grass, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'FarmPoint',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                'เกษตรกรรุ่นใหม่',
                style: TextStyle(color: Color(0xFFA5D6A7), fontSize: 11),
              ),
            ],
          ),
        ],
      ),
      actions: [
        // ── ปุ่มการแจ้งเตือน ── กดแล้วขึ้น SnackBar (แก้เป็น Navigator จริงได้)
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.white),
              onPressed: () => _showSnackBar('📋 ไม่มีการแจ้งเตือนใหม่'),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 9,
                height: 9,
                decoration: const BoxDecoration(
                  color: goldColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        // ── ปุ่มตั้งค่า ──
        IconButton(
          icon: const Icon(Icons.settings_outlined, color: Colors.white),
          onPressed: () => _showSnackBar('⚙️ เปิดหน้าตั้งค่า'),
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════
  //  SECTION 1 — Profile Card
  //  รูปโปรไฟล์ myface.jpeg + ชื่อ + Level + XP bar
  // ══════════════════════════════════════════════════════════
  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      decoration: BoxDecoration(
        // gradient เขียวเข้ม → เขียวกลาง
        gradient: const LinearGradient(
          colors: [darkGreen, midGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: darkGreen.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── รูปโปรไฟล์ myface.jpeg ──────────────────
                GestureDetector(
                  // กดที่รูปเพื่อ "เปลี่ยนรูป" (TODO: image picker)
                  onTap: () => _showSnackBar('📷 กดเพื่อเปลี่ยนรูปโปรไฟล์'),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: goldColor, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/myface.jpeg',
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            // fallback หากไม่พบไฟล์
                            errorBuilder: (ctx, err, stack) => Container(
                              width: 80,
                              height: 80,
                              color: lightGreen,
                              child: const Icon(Icons.person,
                                  size: 48, color: darkGreen),
                            ),
                          ),
                        ),
                      ),
                      // ไอคอนกล้อง
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: goldColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1.5),
                          ),
                          child: const Icon(Icons.camera_alt,
                              size: 14, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                // ── ชื่อ + Level + Farm ──────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ชื่อ
                      Text(
                        userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      // ตำแหน่ง
                      Text(
                        userTitle,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // Level Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: goldColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star,
                                color: Colors.white, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              'เลเวล $userLevel — เกษตรกรมืออาชีพ',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      // ชื่อฟาร์ม + พื้นที่
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              color: Color(0xFFA5D6A7), size: 14),
                          const SizedBox(width: 4),
                          Text(
                            '$farmName  •  $farmArea',
                            style: const TextStyle(
                              color: Color(0xFFA5D6A7),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // ── XP Progress Bar ──────────────────────────────
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'แต้มสะสม: $currentXP / $maxXP XP',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'อีก ${maxXP - currentXP} XP → เลเวล ${userLevel + 1}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: currentXP / maxXP,
                    minHeight: 10,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(goldColor),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // ── ปุ่มด่วน 3 ปุ่ม ─────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildQuickBtn(Icons.qr_code_scanner, 'สแกน QR', () =>
                    _showSnackBar('📷 เปิดกล้องสแกน QR')),
                _buildQuickBtn(Icons.storefront, 'ตลาด', () =>
                    _showSnackBar('🛒 เปิดตลาดเกษตร')),
                _buildQuickBtn(Icons.card_giftcard, 'แลกรางวัล', () =>
                    _showSnackBar('🎁 เปิดหน้าแลกรางวัล')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ปุ่มด่วนเล็กๆ ใน profile card
  Widget _buildQuickBtn(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3), width: 1),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 5),
          Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 11)),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════
  //  SECTION 2 — Farm Status Card (สถานะฟาร์ม)
  //  แสดง: ผลผลิต, สภาพอากาศ, คำแนะนำ
  // ══════════════════════════════════════════════════════════
  Widget _buildFarmStatusCard() {
    // ── แก้ข้อมูลหรือดึงจาก API พยากรณ์อากาศ ──
    final List<Map<String, dynamic>> stats = [
      {'icon': Icons.agriculture, 'value': '2.4 ตัน', 'label': 'ผลผลิต/ไร่', 'color': midGreen},
      {'icon': Icons.water_drop,  'value': '68%',     'label': 'ความชื้นดิน', 'color': Colors.blue.shade600},
      {'icon': Icons.wb_sunny,    'value': '32°C',    'label': 'อุณหภูมิ',    'color': goldColor},
      {'icon': Icons.spa,         'value': '3 ชนิด',  'label': 'พืชที่ปลูก', 'color': Colors.teal},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header + ปุ่มดูรายละเอียด
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: paleGreen,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.agriculture,
                        color: darkGreen, size: 20),
                  ),
                  const SizedBox(width: 8),
                  const Text('สถานะฟาร์มวันนี้',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
              // ── ปุ่มดูรายละเอียดฟาร์ม ──
              TextButton(
                onPressed: () => _showFarmDetailDialog(),
                child: const Text('ดูรายละเอียด >',
                    style: TextStyle(color: darkGreen, fontSize: 13)),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 4 stat boxes
          Row(
            children: stats
                .map((s) => Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            _showSnackBar('📊 ${s['label']}: ${s['value']}'),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: paleGreen,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: lightGreen, width: 1),
                          ),
                          child: Column(
                            children: [
                              Icon(s['icon'] as IconData,
                                  color: s['color'] as Color, size: 22),
                              const SizedBox(height: 6),
                              Text(
                                s['value'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: s['color'] as Color,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(s['label'],
                                  style: const TextStyle(
                                      fontSize: 10, color: Colors.black54)),
                            ],
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),

          const SizedBox(height: 12),
          // คำแนะนำ
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: paleGreen,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: lightGreen),
            ),
            child: Row(
              children: [
                const Icon(Icons.tips_and_updates,
                    color: goldColor, size: 22),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    '💡 ควรให้น้ำเพิ่มช่วงบ่าย เพราะอุณหภูมิสูงและความชื้นต่ำ',
                    style: TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════
  //  SECTION 3 — Streak Card (ความต่อเนื่อง)
  // ══════════════════════════════════════════════════════════
  Widget _buildStreakCard() {
    // แก้ streakDays และ weekDays ให้ดึงจาก backend
    const int streakDays = 12;
    final List<bool>   weekDays  = [true, true, true, true, true, true, false];
    final List<String> dayLabels = ['จ.', 'อ.', 'พ.', 'พฤ.', 'ศ.', 'ส.', 'อา.'];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.local_fire_department,
                    color: Colors.orange.shade700, size: 24),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('บันทึกฟาร์มต่อเนื่อง',
                      style: TextStyle(fontSize: 12, color: Colors.black54)),
                  Row(
                    children: [
                      const Text(
                        '$streakDays',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text('วัน',
                          style: TextStyle(
                              fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              // checkmark วัน
              ...List.generate(weekDays.length, (i) {
                final bool done = weekDays[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Column(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: done ? darkGreen : Colors.grey.shade200,
                          border: Border.all(
                              color: done ? darkGreen : Colors.grey.shade300),
                        ),
                        child: done
                            ? const Icon(Icons.check,
                                color: Colors.white, size: 16)
                            : null,
                      ),
                      const SizedBox(height: 3),
                      Text(dayLabels[i],
                          style: TextStyle(
                              fontSize: 9,
                              color: done ? darkGreen : Colors.black38)),
                    ],
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            decoration: BoxDecoration(
              color: paleGreen,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.emoji_events, color: goldColor, size: 16),
                SizedBox(width: 6),
                Text(
                  'เก่งมาก! บันทึกฟาร์มทุกวันไม่ขาด',
                  style: TextStyle(fontSize: 12, color: darkGreen),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════
  //  SECTION 4 — Achievements (ป้ายรางวัลเกษตร)
  // ══════════════════════════════════════════════════════════
  Widget _buildAchievementsSection() {
    // เพิ่ม/ลด achievements ได้ที่นี่
    final List<Map<String, dynamic>> achievements = [
      {'label': 'Seed Master', 'icon': Icons.grass,           'color': midGreen,              'unlocked': true},
      {'label': 'ปลูกครบ 10 ไร่','icon': Icons.landscape,    'color': Colors.brown.shade500, 'unlocked': true},
      {'label': 'พืชหลากหลาย', 'icon': Icons.spa,            'color': Colors.teal,           'unlocked': true},
      {'label': 'ขายได้ 100 กก.','icon': Icons.shopping_cart,'color': goldColor,             'unlocked': true},
      {'label': 'เกษตรHero',    'icon': Icons.military_tech, 'color': Colors.grey,           'unlocked': false},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: paleGreen,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.emoji_events,
                        color: goldColor, size: 20),
                  ),
                  const SizedBox(width: 8),
                  const Text('ความสำเร็จ',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
              // ── ปุ่มดูทั้งหมด ──
              TextButton(
                onPressed: () => _showAllAchievementsDialog(achievements),
                child: const Text('ดูทั้งหมด >',
                    style: TextStyle(color: darkGreen, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: achievements
                .map((a) => GestureDetector(
                      // กดที่ badge เพื่อดูรายละเอียด
                      onTap: () => _showSnackBar(
                          a['unlocked']
                              ? '🏅 ได้รับ: ${a['label']}'
                              : '🔒 ${a['label']} — ยังไม่ได้ปลดล็อก'),
                      child: _buildBadge(
                        label: a['label'],
                        icon: a['icon'],
                        color: a['unlocked']
                            ? a['color']
                            : Colors.grey,
                        unlocked: a['unlocked'],
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge({
    required String label,
    required IconData icon,
    required Color color,
    required bool unlocked,
  }) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: unlocked
                ? RadialGradient(colors: [
                    color.withValues(alpha: 0.25),
                    color.withValues(alpha: 0.75),
                  ])
                : null,
            color: unlocked ? null : Colors.grey.shade200,
            border: Border.all(
                color: unlocked ? color : Colors.grey.shade400, width: 2),
            boxShadow: unlocked
                ? [
                    BoxShadow(
                        color: color.withValues(alpha: 0.35),
                        blurRadius: 6,
                        offset: const Offset(0, 3))
                  ]
                : null,
          ),
          child: Icon(icon,
              color: unlocked ? color : Colors.grey.shade400, size: 28),
        ),
        const SizedBox(height: 5),
        SizedBox(
          width: 60,
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: TextStyle(
              fontSize: 9,
              color: unlocked ? Colors.black87 : Colors.grey,
              fontWeight: unlocked ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════
  //  SECTION 5 — Transaction History (ประวัติกิจกรรมฟาร์ม)
  // ══════════════════════════════════════════════════════════
  Widget _buildTransactionHistory() {
    // แทนด้วยข้อมูลจาก API
    final List<Map<String, dynamic>> transactions = [
      {
        'title': 'บันทึกผลผลิตข้าวหอมมะลิ',
        'date': '02/07/2568', 'time': '07:30',
        'place': 'แปลงที่ 1 — ข้าว',
        'xp': '+15 XP', 'positive': true,
        'icon': Icons.grass, 'iconColor': midGreen,
      },
      {
        'title': 'ส่งสินค้าตลาดออนไลน์',
        'date': '01/07/2568', 'time': '09:00',
        'place': 'FarmMart Online',
        'xp': '+10 XP', 'positive': true,
        'icon': Icons.local_shipping, 'iconColor': Colors.blue.shade600,
      },
      {
        'title': 'แลกปุ๋ยอินทรีย์ 5 กก.',
        'date': '30/06/2568', 'time': '14:15',
        'place': 'FarmPoint Shop',
        'xp': '-40 XP', 'positive': false,
        'icon': Icons.card_giftcard, 'iconColor': Colors.red,
      },
      {
        'title': 'โบนัส — สแกน QR ร้านเมล็ดพันธุ์',
        'date': '28/06/2568', 'time': '10:45',
        'place': 'ร้านเมล็ดพันธุ์ดี',
        'xp': '+20 XP', 'positive': true,
        'icon': Icons.qr_code_scanner, 'iconColor': goldColor,
      },
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: paleGreen,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.history,
                        color: darkGreen, size: 20),
                  ),
                  const SizedBox(width: 8),
                  const Text('ประวัติกิจกรรม',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
              // ── ปุ่มดูทั้งหมด ──
              TextButton(
                onPressed: () =>
                    _showAllTransactionsDialog(transactions),
                child: const Text('ดูทั้งหมด >',
                    style: TextStyle(color: darkGreen, fontSize: 13)),
              ),
            ],
          ),
          // รายการ
          ...transactions.map((t) => _buildTransactionItem(t)),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(Map<String, dynamic> t) {
    return Column(
      children: [
        const Divider(height: 20, color: Color(0xFFEEEEEE)),
        // ── กดที่รายการเพื่อดูรายละเอียด ──
        InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => _showTransactionDetailDialog(t),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                // ไอคอน
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: (t['iconColor'] as Color).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(t['icon'] as IconData,
                      color: t['iconColor'] as Color, size: 22),
                ),
                const SizedBox(width: 12),
                // ชื่อ + วันเวลา
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t['title'],
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${t['date']}  ${t['time']}  •  ${t['place']}',
                        style: const TextStyle(
                            fontSize: 11, color: Colors.black45),
                      ),
                    ],
                  ),
                ),
                // XP
                Text(
                  t['xp'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: t['positive'] ? darkGreen : Colors.red,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right,
                    color: Colors.black26, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════
  //  Bottom Navigation Bar
  //  แก้ onTap ให้ Navigate ไปหน้าอื่นด้วย Navigator.push(...)
  // ══════════════════════════════════════════════════════════
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentNavIndex,
      selectedItemColor: darkGreen,
      unselectedItemColor: Colors.black38,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
      elevation: 12,
      onTap: (index) {
        setState(() => _currentNavIndex = index);
        // ── Navigate ไปหน้าอื่น ──────────────────────────
        // TODO: เปลี่ยน _showSnackBar เป็น Navigator.push จริงๆ เมื่อสร้างหน้าอื่นแล้ว
        switch (index) {
          case 0:
            _showSnackBar('🏠 ไปหน้า Home');
          case 1:
            _showSnackBar('🛒 ไปหน้าตลาดเกษตร');
          case 2:
            _showSnackBar('📷 เปิดกล้องสแกน');
          case 3:
            break; // อยู่หน้า Profile อยู่แล้ว
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'หน้าหลัก',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.storefront_outlined),
          activeIcon: Icon(Icons.storefront),
          label: 'ตลาด',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.qr_code_scanner_outlined),
          activeIcon: Icon(Icons.qr_code_scanner),
          label: 'สแกน',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'โปรไฟล์',
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════
  //  Helper Methods — Dialogs & SnackBars
  // ══════════════════════════════════════════════════════════

  // SnackBar แสดงข้อความชั่วคราว
  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: darkGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Dialog รายละเอียดฟาร์ม
  void _showFarmDetailDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.agriculture, color: _ProfileState.darkGreen),
            SizedBox(width: 8),
            Text('รายละเอียดฟาร์ม',
                style: TextStyle(fontSize: 18, color: _ProfileState.darkGreen)),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoRow(label: 'ชื่อฟาร์ม', value: 'ไร่นัทธพล สีเขียว'),
            _InfoRow(label: 'จังหวัด',   value: 'เชียงราย'),
            _InfoRow(label: 'พื้นที่',   value: '12 ไร่'),
            _InfoRow(label: 'พืชหลัก',   value: 'ข้าวหอมมะลิ, ข้าวโพด, มะเขือเทศ'),
            _InfoRow(label: 'ฤดูกาล',    value: 'ฤดูฝน 2568'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด',
                style: TextStyle(color: _ProfileState.darkGreen)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: _ProfileState.darkGreen),
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('✏️ เปิดหน้าแก้ไขข้อมูลฟาร์ม');
            },
            child: const Text('แก้ไข',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // Dialog รายละเอียด Transaction
  void _showTransactionDetailDialog(Map<String, dynamic> t) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(t['icon'] as IconData, color: t['iconColor'] as Color),
            const SizedBox(width: 8),
            const Text('รายละเอียดกิจกรรม',
                style: TextStyle(fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoRow(label: 'กิจกรรม', value: t['title']),
            _InfoRow(label: 'วันที่',  value: '${t['date']} เวลา ${t['time']}'),
            _InfoRow(label: 'สถานที่', value: t['place']),
            _InfoRow(
              label: 'แต้ม XP',
              value: t['xp'],
              valueColor:
                  t['positive'] ? const Color(0xFF1B5E20) : Colors.red,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด',
                style: TextStyle(color: _ProfileState.darkGreen)),
          ),
        ],
      ),
    );
  }

  // Dialog ดูทั้งหมด Achievements
  void _showAllAchievementsDialog(List<Map<String, dynamic>> list) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.55,
        builder: (_, scrollController) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              const Text('ความสำเร็จทั้งหมด',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.count(
                  controller: scrollController,
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: list
                      .map((a) => GestureDetector(
                            onTap: () => _showSnackBar(
                                a['unlocked']
                                    ? '🏅 ${a['label']}'
                                    : '🔒 ยังไม่ปลดล็อก'),
                            child: _buildBadge(
                              label: a['label'],
                              icon: a['icon'],
                              color: a['unlocked']
                                  ? a['color']
                                  : Colors.grey,
                              unlocked: a['unlocked'],
                            ),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // BottomSheet ดูทั้งหมด Transactions
  void _showAllTransactionsDialog(List<Map<String, dynamic>> list) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (_, scrollController) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              const Text('ประวัติกิจกรรมทั้งหมด',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: list
                      .map((t) => _buildTransactionItem(t))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════
//  Helper Widget — InfoRow (ใช้ใน Dialog)
// ══════════════════════════════════════════════════════════
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(label,
                style: const TextStyle(
                    color: Colors.black45, fontSize: 13)),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: valueColor ?? Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
