import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            index: 0,
            label: 'Kasir',
            iconOn: 'assets/icons/kasirOn.svg',
            iconOff: 'assets/icons/kasirOff.svg',
          ),
          _buildNavItem(
            index: 1,
            label: 'Ringkasan',
            iconOn: 'assets/icons/ringkasanOn.svg',
            iconOff: 'assets/icons/ringkasanOff.svg',
          ),
          _buildNavItem(
            index: 2,
            label: 'Barang',
            iconOn: 'assets/icons/boxOn.svg',
            iconOff: 'assets/icons/boxOff.svg',
          ),
        ],
      ),
    );
  }

  // Helper Widget untuk setiap Item Menu
  Widget _buildNavItem({
    required int index,
    required String label,
    required String iconOn,
    required String iconOff,
  }) {
    final isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () => onTap(index), // Memanggil fungsi callback ketika diklik
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            isActive ? iconOn : iconOff,
            width: 28,
            height: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? const Color(0xFFFF8533) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}