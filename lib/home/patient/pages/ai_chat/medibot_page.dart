import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/patient_vitals_model.dart';
import 'package:ehr_app/cubits/medibot/medibot_cubit.dart';
import 'package:ehr_app/cubits/medibot/medibot_state.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class MediBotPage extends StatelessWidget {
  final PatientModel patient;
  final AppointmentModel? upcomingAppointment;
  final List<Map<String, dynamic>> recentVisits;
  final PatientVitalsModel? vitals;

  const MediBotPage({
    super.key,
    required this.patient,
    this.upcomingAppointment,
    required this.recentVisits,
    this.vitals,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MediBotCubit(
        patient: patient,
        upcomingAppointment: upcomingAppointment,
        recentVisits: recentVisits,
        vitals: vitals,
      ),
      child: const _MediBotView(),
    );
  }
}

class _MediBotView extends StatefulWidget {
  const _MediBotView();

  @override
  State<_MediBotView> createState() => _MediBotViewState();
}

class _MediBotViewState extends State<_MediBotView> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  File? _pendingFile;
  bool _pendingIsImage = true;

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _setPendingFile(File file, {required bool isImage}) {
    setState(() {
      _pendingFile = file;
      _pendingIsImage = isImage;
    });
  }

  void _removePendingFile() {
    setState(() {
      _pendingFile = null;
    });
  }

  void _sendText() {
    final text = _controller.text.trim();
    final file = _pendingFile;
    if (text.isEmpty && file == null) return;

    _controller.clear();
    setState(() {
      _pendingFile = null;
    });

    context.read<MediBotCubit>().sendMessage(text, imageFile: file);
    _scrollToBottom();
  }

  Future<void> _showAttachmentOptions(Responsive responsive) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(responsive.w(20))),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: responsive.h(16), horizontal: responsive.w(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: responsive.w(40),
                height: responsive.h(4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: responsive.h(16)),
              _AttachmentOption(
                icon: Icons.image_outlined,
                label: LocaleHelper.tr('medibot_attach_gallery'),
                color: Colors.blue,
                responsive: responsive,
                onTap: () async {
                  Navigator.pop(ctx);
                  final picked = await ImagePicker()
                      .pickImage(source: ImageSource.gallery);
                  if (picked != null && mounted) {
                    _setPendingFile(File(picked.path), isImage: true);
                  }
                },
              ),
              SizedBox(height: responsive.h(8)),
              _AttachmentOption(
                icon: Icons.camera_alt_outlined,
                label: LocaleHelper.tr('medibot_attach_camera'),
                color: Colors.blue,
                responsive: responsive,
                onTap: () async {
                  Navigator.pop(ctx);
                  final picked =
                      await ImagePicker().pickImage(source: ImageSource.camera);
                  if (picked != null && mounted) {
                    _setPendingFile(File(picked.path), isImage: true);
                  }
                },
              ),
              SizedBox(height: responsive.h(8)),
              _AttachmentOption(
                icon: Icons.attach_file_outlined,
                label: LocaleHelper.tr('medibot_attach_file'),
                color: Colors.blue,
                responsive: responsive,
                onTap: () async {
                  Navigator.pop(ctx);
                  final result = await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
                  );
                  if (result != null &&
                      result.files.single.path != null &&
                      mounted) {
                    final path = result.files.single.path!;
                    final isImage = !path.toLowerCase().endsWith('.pdf');
                    _setPendingFile(File(path), isImage: isImage);
                  }
                },
              ),
              SizedBox(height: responsive.h(8)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);
    final isRTL = LocaleHelper.isRTL();

    return BlocConsumer<MediBotCubit, MediBotState>(
      listener: (context, state) {
        if (state is MediBotLoaded || state is MediBotError) {
          _scrollToBottom();
        }
      },
      builder: (context, state) {
        final messages = state is MediBotLoaded
            ? state.messages
            : state is MediBotLoading
                ? state.messages
                : state is MediBotError
                    ? state.messages
                    : <MediBotMessage>[];
        final isLoading = state is MediBotLoading;

        return Directionality(
          textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: const Color(0xFFF5F7FA),
            appBar: AppBar(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              elevation: 0,
              title: Row(
                children: [
                  Container(
                    width: responsive.w(32),
                    height: responsive.w(32),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(responsive.w(16)),
                    ),
                    child: Icon(Icons.medical_services,
                        color: Colors.white, size: responsive.sp(18)),
                  ),
                  SizedBox(width: responsive.w(8)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocaleHelper.tr('medibot_title'),
                        style: TextStyle(
                            fontSize: responsive.sp(16),
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      Row(
                        children: [
                          Container(
                            width: responsive.w(7),
                            height: responsive.w(7),
                            decoration: const BoxDecoration(
                              color: Color(0xFF4CAF50),
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: responsive.w(4)),
                          Text(
                            LocaleHelper.tr('medibot_online'),
                            style: TextStyle(
                                fontSize: responsive.sp(10),
                                color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: messages.isEmpty
                      ? _buildWelcomeScreen(responsive)
                      : _buildChatList(messages, isLoading, responsive),
                ),
                if (isLoading) _buildTypingIndicator(responsive),
                if (_pendingFile != null) _buildPendingPreview(responsive),
                _buildInputBar(responsive, isLoading, context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPendingPreview(Responsive responsive) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(
        responsive.w(12),
        responsive.h(8),
        responsive.w(12),
        0,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: responsive.w(80),
              height: responsive.w(80),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(responsive.w(12)),
                color: Colors.grey.shade100,
                border: Border.all(color: Colors.grey.shade300),
              ),
              clipBehavior: Clip.antiAlias,
              child: _pendingIsImage
                  ? Image.file(_pendingFile!, fit: BoxFit.cover)
                  : Center(
                      child: Icon(Icons.insert_drive_file,
                          color: AppTheme.primaryColor,
                          size: responsive.sp(28)),
                    ),
            ),
            Positioned(
              top: -responsive.w(6),
              right: -responsive.w(6),
              child: GestureDetector(
                onTap: _removePendingFile,
                child: Container(
                  width: responsive.w(22),
                  height: responsive.w(22),
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close,
                      color: Colors.white, size: responsive.sp(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeScreen(Responsive responsive) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(responsive.w(20)),
      child: Column(
        children: [
          SizedBox(height: responsive.h(40)),
          Container(
            width: responsive.w(72),
            height: responsive.w(72),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.medical_services,
                color: AppTheme.primaryColor, size: responsive.sp(36)),
          ),
          SizedBox(height: responsive.h(16)),
          Text(
            LocaleHelper.tr('medibot_welcome'),
            style: TextStyle(
                fontSize: responsive.sp(20),
                fontWeight: FontWeight.bold,
                color: Colors.black87),
          ),
          SizedBox(height: responsive.h(6)),
          Text(
            LocaleHelper.tr('medibot_welcome_sub'),
            textAlign: TextAlign.center,
            style:
                TextStyle(fontSize: responsive.sp(13), color: Colors.black54),
          ),
          SizedBox(height: responsive.h(28)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shield_outlined,
                  size: responsive.sp(13), color: Colors.grey),
              SizedBox(width: responsive.w(4)),
              Text(
                LocaleHelper.tr('medibot_ai_assistant'),
                style:
                    TextStyle(fontSize: responsive.sp(11), color: Colors.grey),
              ),
            ],
          ),
          SizedBox(height: responsive.h(8)),
        ],
      ),
    );
  }

  Widget _buildChatList(
      List<MediBotMessage> messages, bool isLoading, Responsive responsive) {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(
          horizontal: responsive.w(16), vertical: responsive.h(12)),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        return _buildBubble(messages[index], responsive);
      },
    );
  }

  Widget _buildBubble(MediBotMessage msg, Responsive responsive) {
    final isUser = msg.isUser;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(bottom: responsive.h(10)),
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isUser ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(responsive.w(16)),
            topRight: Radius.circular(responsive.w(16)),
            bottomLeft: Radius.circular(isUser ? responsive.w(16) : 0),
            bottomRight: Radius.circular(isUser ? 0 : responsive.w(16)),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (msg.imageFile != null)
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(responsive.w(16)),
                  topRight: Radius.circular(responsive.w(16)),
                  bottomLeft: Radius.circular(
                      msg.text.isEmpty ? (isUser ? responsive.w(16) : 0) : 0),
                  bottomRight: Radius.circular(
                      msg.text.isEmpty ? (isUser ? 0 : responsive.w(16)) : 0),
                ),
                child: Image.file(
                  msg.imageFile!,
                  width: responsive.w(200),
                  height: responsive.h(150),
                  fit: BoxFit.cover,
                ),
              ),
            if (msg.text.isNotEmpty)
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: responsive.w(14), vertical: responsive.h(10)),
                child: Text(
                  msg.text,
                  style: TextStyle(
                    fontSize: responsive.sp(14),
                    color: isUser ? Colors.white : Colors.black87,
                    height: 1.4,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingIndicator(Responsive responsive) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: responsive.w(16), vertical: responsive.h(4)),
        padding: EdgeInsets.symmetric(
            horizontal: responsive.w(14), vertical: responsive.h(10)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(responsive.w(16)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6)
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _TypingDot(delay: 0),
            SizedBox(width: responsive.w(4)),
            _TypingDot(delay: 200),
            SizedBox(width: responsive.w(4)),
            _TypingDot(delay: 400),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar(
      Responsive responsive, bool isLoading, BuildContext ctx) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        responsive.w(12),
        responsive.h(8),
        responsive.w(12),
        responsive.h(16),
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, -2))
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: isLoading ? null : () => _showAttachmentOptions(responsive),
            child: Container(
              width: responsive.w(38),
              height: responsive.w(38),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.attach_file,
                  color:
                      isLoading ? Colors.grey.shade300 : Colors.grey.shade600,
                  size: responsive.sp(18)),
            ),
          ),
          SizedBox(width: responsive.w(8)),
          Expanded(
            child: TextField(
              controller: _controller,
              enabled: !isLoading,
              style: TextStyle(fontSize: responsive.sp(14)),
              textDirection: LocaleHelper.getTextDirection(),
              decoration: InputDecoration(
                hintText: LocaleHelper.tr('medibot_hint'),
                hintStyle:
                    TextStyle(fontSize: responsive.sp(13), color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFFF5F7FA),
                contentPadding: EdgeInsets.symmetric(
                    horizontal: responsive.w(14), vertical: responsive.h(10)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(responsive.w(24)),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => _sendText(),
            ),
          ),
          SizedBox(width: responsive.w(8)),
          GestureDetector(
            onTap: isLoading ? null : _sendText,
            child: Container(
              width: responsive.w(42),
              height: responsive.w(42),
              decoration: BoxDecoration(
                color: isLoading ? Colors.grey.shade300 : AppTheme.primaryColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.send,
                  color: Colors.white, size: responsive.sp(18)),
            ),
          ),
        ],
      ),
    );
  }
}

class _AttachmentOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final Responsive responsive;

  const _AttachmentOption({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    required this.responsive,
  });

  @override
  Widget build(BuildContext context) {
    final r = responsive;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(14)),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(r.w(14)),
        ),
        child: Row(
          children: [
            Container(
              width: r.w(40),
              height: r.w(40),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: r.sp(20)),
            ),
            SizedBox(width: r.w(14)),
            Text(label,
                style: TextStyle(
                    fontSize: r.sp(15),
                    fontWeight: FontWeight.w500,
                    color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}

class _TypingDot extends StatefulWidget {
  final int delay;
  const _TypingDot({required this.delay});

  @override
  State<_TypingDot> createState() => _TypingDotState();
}

class _TypingDotState extends State<_TypingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
    _anim = Tween(begin: 0.3, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _anim,
      child: Container(
        width: 7,
        height: 7,
        decoration:
            BoxDecoration(color: Colors.grey.shade400, shape: BoxShape.circle),
      ),
    );
  }
}
