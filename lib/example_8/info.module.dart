import 'package:flutter/material.dart';

@immutable
class Info {
  final String name;
  final String address;

  const Info({required this.name, required this.address});

  Info copyWith({String? name, String? address}) {
    return Info(name: name ?? this.name, address: address ?? this.address);
  }

  factory Info.fromJson(Map<String, dynamic> json) {
    return Info(name: json['name'], address: json['address']);
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'address': address};
  }

  @override
  String toString() => '''Info(name: $name, address: $address)''';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Info && other.name == name && other.address == address;
  }

  @override
  int get hashCode => name.hashCode ^ address.hashCode;
}
