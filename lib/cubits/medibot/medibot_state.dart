import 'dart:io';

class MediBotMessage {
  final String text;
  final bool isUser;
  final File? imageFile;

  MediBotMessage({
    required this.text,
    required this.isUser,
    this.imageFile,
  });
}

abstract class MediBotState {}

class MediBotInitial extends MediBotState {}

class MediBotLoading extends MediBotState {
  final List<MediBotMessage> messages;
  MediBotLoading(this.messages);
}

class MediBotLoaded extends MediBotState {
  final List<MediBotMessage> messages;
  MediBotLoaded(this.messages);
}

class MediBotError extends MediBotState {
  final List<MediBotMessage> messages;
  final String error;
  MediBotError(this.messages, this.error);
}