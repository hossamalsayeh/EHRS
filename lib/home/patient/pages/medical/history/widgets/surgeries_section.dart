
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';

class SurgeriesSection extends StatelessWidget {
  final List<SurgeryModel> surgeries;
  final Function(SurgeryModel) onAdd;
  final Function(int, SurgeryModel) onEdit;
  final Function(int) onRemove;

  const SurgeriesSection({
    super.key,
    required this.surgeries,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: LocaleHelper.tr('surgery_history'),
      buttonText: LocaleHelper.tr('add'),
      onAddPressed: () async {
        await Future.delayed(const Duration(milliseconds: 150));
        _openDialog(context, null, null);
      },
      children: surgeries.asMap().entries.map((e) {
        final s = e.value;
        return _buildCard(context, e.key, s);
      }).toList(),
    );
  }

  Widget _buildCard(BuildContext context, int index, SurgeryModel surgery) {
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
            color: Colors.blue.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 7,
            height: 7,
            margin: const EdgeInsets.only(right: 10, top: 6),
            decoration: const BoxDecoration(
              color: Colors.redAccent,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  surgery.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  '${surgery.date.day}/${surgery.date.month}/${surgery.date.year}',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                if (surgery.notes.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    surgery.notes,
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ],
            ),
          ),
          _AnimatedIconButton(
            onTap: () => _openDialog(context, index, surgery),
          ),
        ],
      ),
    );
  }

  void _openDialog(BuildContext context, int? index, SurgeryModel? surgery) {
    final name = TextEditingController(text: surgery?.name ?? '');
    final notes = TextEditingController(text: surgery?.notes ?? '');
    DateTime? date = surgery?.date;
    final isRtl = LocaleHelper.isRTL();

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(
            surgery == null
                ? LocaleHelper.tr('add_surgery')
                : LocaleHelper.tr('edit_surgeries'),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field(name, LocaleHelper.tr('surgery_name')),
              const SizedBox(height: 10),
              _field(notes, LocaleHelper.tr('notes')),
              const SizedBox(height: 10),
              InkWell(
                onTap: () async {
                  final d = await showDatePicker(
                    context: context,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                    initialDate: date ?? DateTime.now(),
                    locale: LocaleHelper.currentLocale,
                  );
                  if (d != null) date = d;
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    date == null
                        ? LocaleHelper.tr('select_date')
                        : '${date!.day}/${date!.month}/${date!.year}',
                  ),
                ),
              ),
            ],
          ),
          actions: [
            if (surgery != null)
              _PressableTextButton(
                text: LocaleHelper.tr('delete'),
                onTap: () {
                  onRemove(index!);
                  Navigator.pop(context);
                },
              ),
            _PressableContainerButton(
              text: LocaleHelper.tr('save'),
              onTap: () {
                if (name.text.trim().isEmpty || date == null) return;
                final s = SurgeryModel(
                  name: name.text.trim(),
                  notes: notes.text.trim(),
                  date: date!,
                );
                surgery == null ? onAdd(s) : onEdit(index!, s);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String hint) {
    return TextField(
      controller: c,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}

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
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 300));
        if (!mounted) return;
        setState(() => _pressed = false);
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

class _PressableTextButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;

  const _PressableTextButton({required this.text, required this.onTap});

  @override
  State<_PressableTextButton> createState() => _PressableTextButtonState();
}

class _PressableTextButtonState extends State<_PressableTextButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        Future.delayed(const Duration(milliseconds: 150), () {
          if (mounted) setState(() => _pressed = false);
        });
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: Transform.scale(
        scale: _pressed ? 0.9 : 1.0,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(
            widget.text,
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

class _PressableContainerButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;

  const _PressableContainerButton({required this.text, required this.onTap});

  @override
  State<_PressableContainerButton> createState() =>
      _PressableContainerButtonState();
}

class _PressableContainerButtonState extends State<_PressableContainerButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        Future.delayed(const Duration(milliseconds: 150), () {
          if (mounted) setState(() => _pressed = false);
        });
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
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
                  )
                ]
              : [],
        ),
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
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

















