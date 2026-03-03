
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';
import 'package:ehr_app/utils/locale_helper.dart';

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
    final res = Responsive(context);

    return SectionContainer(
      title: LocaleHelper.tr('surgery_history'),
      buttonText: LocaleHelper.tr('add'),
      onAddPressed: () async {
        await Future.delayed(const Duration(milliseconds: 50));
        _openDialog(context, null, null);
      },
      children: surgeries.asMap().entries.map((e) {
        final s = e.value;
        return _buildCard(context, e.key, s, res);
      }).toList(),
    );
  }

  Widget _buildCard(BuildContext context, int index, SurgeryModel surgery, Responsive res) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 50),
      curve: Curves.easeOut,
      margin: EdgeInsets.only(bottom: res.h(8)),
      padding: EdgeInsets.symmetric(horizontal: res.w(14), vertical: res.h(6)),
      decoration: BoxDecoration(
color: const Color.fromARGB(255, 236, 243, 248),        borderRadius: BorderRadius.circular(res.w(10)),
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
            width: res.w(7),
            height: res.w(7),
            margin: EdgeInsets.only(right: res.w(8), top: res.h(6)),
            decoration: const BoxDecoration(
color: const Color.fromARGB(255, 236, 243, 248),              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  surgery.name,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: res.sp(14)),
                ),
                SizedBox(height: res.h(8)),
                Text(
                  '${surgery.date.day}/${surgery.date.month}/${surgery.date.year}',
                  style: TextStyle(color: Colors.grey, fontSize: res.sp(12)),
                ),
                if (surgery.notes.isNotEmpty) ...[
                  SizedBox(height: res.h(7)),
                  Text(
                    surgery.notes,
                    style: TextStyle(fontSize: res.sp(13)),
                  ),
                ],
              ],
            ),
          ),
          _AnimatedIconButton(
            onTap: () => _openDialog(context, index, surgery),
            res: res,
          ),
        ],
      ),
    );
  }

  void _openDialog(BuildContext context, int? index, SurgeryModel? surgery) {
    final res = Responsive(context);

    final name = TextEditingController(text: surgery?.name ?? '');
    final notes = TextEditingController(text: surgery?.notes ?? '');
    DateTime? date = surgery?.date;

    final isRtl = LocaleHelper.isRTL();

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: StatefulBuilder(
          builder: (context, setStateDialog) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(res.w(24))),
            title: Text(
              surgery == null
                  ? LocaleHelper.tr('add_surgery')
                  : LocaleHelper.tr('edit_surgeries'),
              style: TextStyle(fontSize: res.sp(16)),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _field(name, LocaleHelper.tr('surgery_name'), res),
                SizedBox(height: res.h(10)),
                _field(notes, LocaleHelper.tr('notes'), res),
                SizedBox(height: res.h(10)),
                InkWell(
                  onTap: () async {
                    final d = await showDatePicker(
                      context: context,
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                      initialDate: date ?? DateTime.now(),
                      locale: LocaleHelper.currentLocale,
                    );
                    if (d != null) setStateDialog(() => date = d);
                  },
                  child: Container(
                    padding: EdgeInsets.all(res.w(12)),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(res.w(18)),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      date != null
                          ? '${date?.day}/${date?.month}/${date?.year}'
                          : LocaleHelper.tr('select_date'),
                      style: TextStyle(fontSize: res.sp(14)),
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
                  res: res,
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

                  if (surgery == null) {
                    onAdd(s);
                  } else {
                    onEdit(index!, s);
                  }
                  Navigator.pop(context);
                },
                res: res,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String hint, Responsive res) {
    return TextField(
      controller: c,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(res.w(18))),
      ),
    );
  }
}

class _AnimatedIconButton extends StatefulWidget {
  final VoidCallback onTap;
  final Responsive res;

  const _AnimatedIconButton({required this.onTap, required this.res});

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
        duration: const Duration(milliseconds: 50),
        padding: EdgeInsets.all(widget.res.w(6)),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(_pressed ? 0.3 : 0.15),
          borderRadius: BorderRadius.circular(widget.res.w(10)),
          boxShadow: _pressed
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.25),
                    blurRadius: 0,
                    offset: const Offset(0, 1),
                  ),
                ]
              : [],
        ),
        child: Icon(
          Icons.edit_rounded,
          size: widget.res.sp(18),
          color: Colors.blue,
        ),
      ),
    );
  }
}

class _PressableTextButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final Responsive res;

  const _PressableTextButton({required this.text, required this.onTap, required this.res});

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
        Future.delayed(const Duration(milliseconds: 50), () {
          if (mounted) setState(() => _pressed = false);
        });
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: Transform.scale(
        scale: _pressed ? 0.9 : 1.0,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: widget.res.w(16), vertical: widget.res.h(12)),
          child: Text(
            widget.text,
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: widget.res.sp(16),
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
  final Responsive res;

  const _PressableContainerButton({required this.text, required this.onTap, required this.res});

  @override
  State<_PressableContainerButton> createState() => _PressableContainerButtonState();
}

class _PressableContainerButtonState extends State<_PressableContainerButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        Future.delayed(const Duration(milliseconds: 50), () {
          if (mounted) setState(() => _pressed = false);
        });
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 50),
        padding: EdgeInsets.symmetric(horizontal: widget.res.w(28), vertical: widget.res.h(12)),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(widget.res.w(18)),
          boxShadow: _pressed
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.0),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ]
              : [],
        ),
        transform:
            _pressed ? (Matrix4.identity()..scale(0.5)) : Matrix4.identity(),
        child: Text(
          widget.text,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: widget.res.sp(16),
          ),
        ),
      ),
    );
  }
}





