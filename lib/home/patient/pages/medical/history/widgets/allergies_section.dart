
import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AllergiesSection extends StatelessWidget {
  final List<String> allergies;
  final Function(String) onAdd;
  final Function(int, String) onEdit;
  final Function(int) onRemove;

  const AllergiesSection({
    super.key,
    required this.allergies,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: LocaleHelper.tr('allergies'),
      buttonText: LocaleHelper.tr('add'),
      onAddPressed: () => _openAllergyDialog(context, null, null),
      children: allergies.asMap().entries.map((e) {
        return _buildCard(context, e.key, e.value);
      }).toList(),
    );
  }

  Widget _buildCard(BuildContext context, int index, String value) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.15), // ظل أزرق فاتح
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          /// Red dot
          Container(
            width: 7,
            height: 7,
            margin: const EdgeInsets.only(right: 10),
            decoration: const BoxDecoration(
              color: Colors.redAccent,
              shape: BoxShape.circle,
            ),
          ),

          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),

          _AnimatedIconButton(
            onTap: () => _openAllergyDialog(context, index, value),
          ),
        ],
      ),
    );
  }

  void _openAllergyDialog(BuildContext context, int? index, String? value) {
    final controller = TextEditingController(text: value ?? '');
    final isRtl = LocaleHelper.isRTL();

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(
            value == null
                ? LocaleHelper.tr('add_allergy')
                : LocaleHelper.tr('edit_allergies'),
          ),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: LocaleHelper.tr('enter_allergy'),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          actions: [
            if (value != null)
              TextButton(
                onPressed: () {
                  onRemove(index!);
                  Navigator.pop(context);
                },
                child: Text(
                  LocaleHelper.tr('delete'),
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            _PressableButton(
              text: LocaleHelper.tr('save'),
              onTap: () {
                if (controller.text.trim().isEmpty) return;
                value == null
                    ? onAdd(controller.text.trim())
                    : onEdit(index!, controller.text.trim());
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Edit button with long press feedback and blue shadow
class _AnimatedIconButton extends StatefulWidget {
  final VoidCallback onTap;

  const _AnimatedIconButton({required this.onTap});

  @override
  State<_AnimatedIconButton> createState() => _AnimatedIconButtonState();
}

class _AnimatedIconButtonState extends State<_AnimatedIconButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) setState(() => _pressed = false);
        });
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(_pressed ? 0.3 : 0.15),
          borderRadius: BorderRadius.circular(10),
          boxShadow: _pressed
              ? [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.25),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: const Icon(
          Icons.edit_rounded,
          size: 18,
          color: Colors.orange,
        ),
      ),
    );
  }
}

/// Save button with visible press duration and blue shadow
class _PressableButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;

  const _PressableButton({
    required this.text,
    required this.onTap,
  });

  @override
  State<_PressableButton> createState() => _PressableButtonState();
}

class _PressableButtonState extends State<_PressableButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) setState(() => _pressed = false);
        });
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(18),
          boxShadow: _pressed
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Text(
          widget.text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}




















