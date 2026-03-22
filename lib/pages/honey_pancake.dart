import 'package:flutter/material.dart';
import 'package:fitness/models/pancake_model.dart';
import 'package:fitness/utils/app_themes.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HoneyPancake extends StatefulWidget {
  final String title;
  final String iconPath;

  const HoneyPancake({
  required this.title,
  required this.iconPath,  // ← add this
  super.key
});

  @override
  
  State<HoneyPancake> createState() => _HoneyPancakeState();
}

class _HoneyPancakeState extends State<HoneyPancake> {
  final List<PancakeModel> pancakes = PancakeModel.getPancake();
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    print('iconPath: ${widget.iconPath}'); 
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Hero(
            tag: 'diet-${widget.title}',
            child: SvgPicture.asset(widget.iconPath, height: 250),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              itemCount: pancakes.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final isSelected = selectedIndex == index;
                final backgroundColor = isSelected
                    ? Theme.of(context).colorScheme.primary.withAlpha((0.2 * 255).round())
                    : AppColors.grey100;
                return GestureDetector(
                  onTap: () => setState(() => selectedIndex = index),
                  child: Container(
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(pancakes[index].name,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(pancakes[index].description,
                            style: const TextStyle(fontSize: 14, color: AppColors.textSecondaryMuted)),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
