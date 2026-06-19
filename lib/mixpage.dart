import 'package:flutter/material.dart';

class MixPage extends StatefulWidget {
  const MixPage({super.key});

  @override
  State<MixPage> createState() => _MixPageState();
}

class _MixPageState extends State<MixPage> {
  final List<String> gridItems = List<String>.generate(
    20,
    (index) => 'Item ${index + 1}',
  );

  final List<String> listItems = List<String>.generate(
    1000,
    (index) => '${index + 1}',
  );

  static const Color primaryPink = Color(0xFFE91E8C);
  static const Color purpleBorder = Color(0xFF9C6ADE);

  final List<Color> gridColors = const [
    Color(0xFFFFB6C1),
    Color(0xFFF48FB1),
    Color(0xFFCE93D8),
    Color(0xFFB39DDB),
  ];

  void _openDetail(String itemName) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (context, animation, secondaryAnimation) =>
            DetailPage(itemName: itemName),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0, 0.05),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  void _openAllGrid() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AllGridPage(
          items: gridItems,
          colors: gridColors,
          onTap: _openDetail,
        ),
      ),
    );
  }

  void _openAllList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AllListPage(items: listItems, onTap: (n) => _openDetail('Item $n')),
      ),
    );
  }

  Widget _sectionHeader(VoidCallback onSeeAll) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'รายการ',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          GestureDetector(
            onTap: onSeeAll,
            child: const Text(
              'รายการทั้งหมด',
              style: TextStyle(
                color: purpleBorder,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: primaryPink,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          'My app',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // ===== ครึ่งบน : Grid =====
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              color: Colors.white,
              child: Column(
                children: [
                  _sectionHeader(_openAllGrid),
                  Expanded(
                    child: GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 1.3,
                          ),
                      itemCount: gridItems.length,
                      itemBuilder: (context, index) {
                        final color = gridColors[index % gridColors.length];
                        return Material(
                          color: color,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            splashColor: Colors.white.withOpacity(0.3),
                            onTap: () => _openDetail(gridItems[index]),
                            child: const Center(
                              child: Icon(
                                Icons.pets,
                                size: 36,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== ครึ่งล่าง : List =====
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    width: 36,
                    height: 3,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  _sectionHeader(_openAllList),
                  Expanded(
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      itemCount: listItems.length,
                      itemBuilder: (context, index) => _NumberPill(
                        number: listItems[index],
                        onTap: () => _openDetail('Item ${listItems[index]}'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== กล่องมนขอบม่วง พื้นฟ้าอ่อน มีตัวเลข =====
class _NumberPill extends StatelessWidget {
  final String number;
  final VoidCallback onTap;

  const _NumberPill({required this.number, required this.onTap});

  static const Color purpleBorder = Color(0xFF9C6ADE);
  static const Color boxFill = Color(0xFFE0F7FA);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: boxFill,
        borderRadius: BorderRadius.circular(28),
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          splashColor: purpleBorder.withOpacity(0.15),
          onTap: onTap,
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: purpleBorder, width: 1.5),
            ),
            alignment: Alignment.centerLeft,
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ===== หน้าแสดง Grid ทั้งหมด (กดจาก "รายการทั้งหมด") =====
class AllGridPage extends StatelessWidget {
  final List<String> items;
  final List<Color> colors;
  final void Function(String) onTap;

  const AllGridPage({
    super.key,
    required this.items,
    required this.colors,
    required this.onTap,
  });

  static const Color primaryPink = Color(0xFFE91E8C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryPink,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'รายการทั้งหมด',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.2,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final color = colors[index % colors.length];
          return Material(
            color: color,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => onTap(items[index]),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.pets, size: 36, color: Colors.white),
                    const SizedBox(height: 6),
                    Text(
                      items[index],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ===== หน้าแสดง List ทั้งหมด (กดจาก "รายการทั้งหมด") =====
class AllListPage extends StatelessWidget {
  final List<String> items;
  final void Function(String) onTap;

  const AllListPage({super.key, required this.items, required this.onTap});

  static const Color primaryPink = Color(0xFFE91E8C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryPink,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'รายการทั้งหมด',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) =>
            _NumberPill(number: items[index], onTap: () => onTap(items[index])),
      ),
    );
  }
}

// ===== หน้ารายละเอียด เมื่อกดแต่ละ Item =====
class DetailPage extends StatelessWidget {
  final String itemName;

  const DetailPage({super.key, required this.itemName});

  static const Color primaryPink = Color(0xFFE91E8C);
  static const Color lightPink = Color(0xFFFCE4EC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: primaryPink,
        title: Text(itemName, style: const TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: lightPink,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.favorite, color: primaryPink, size: 60),
            ),
            const SizedBox(height: 20),
            Text(
              itemName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'นี่คือหน้ารายละเอียดของ $itemName',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('กลับ'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryPink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
