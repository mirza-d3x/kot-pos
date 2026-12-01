import 'package:equatable/equatable.dart';

class Category extends Equatable {
  const Category({
    required this.id,
    required this.name,
    this.arabicName = '',
    this.colorCode = '',
    this.imageUrl,
  });

  final int id;
  final String name;
  final String arabicName;
  final String colorCode;
  final String? imageUrl;

  @override
  List<Object?> get props => [id, name, arabicName, colorCode, imageUrl];
}
