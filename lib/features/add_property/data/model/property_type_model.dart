import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PropertyTypeModel {
  final int id;
  final String name;

  PropertyTypeModel({required this.id, required this.name});

  factory PropertyTypeModel.fromJson(Map<String, dynamic> json) {
    return PropertyTypeModel(id: json['id'], name: json['name']);
  }
}

const Map<String, IconData> propertyTypeIcons = {
  'Apartment': FontAwesomeIcons.building,
  'Villa': FontAwesomeIcons.houseChimney,
  'Office': FontAwesomeIcons.briefcase,
  'Shop': FontAwesomeIcons.store,
  'Farm': FontAwesomeIcons.tractor,
  'Warehouse': FontAwesomeIcons.warehouse,
  'Medical Clinic': FontAwesomeIcons.hospital,
  'Wedding Hall': FontAwesomeIcons.champagneGlasses,
  'Sports Field': FontAwesomeIcons.futbol,
  'Agricultural Land': FontAwesomeIcons.seedling,
  'Residential Land': FontAwesomeIcons.drawPolygon,
  'Building': FontAwesomeIcons.city,
  'Student Housing': FontAwesomeIcons.school,
  'Arabic House': FontAwesomeIcons.house,
  'شقة': FontAwesomeIcons.building,
  'فيلا': FontAwesomeIcons.houseChimney,
  'مكتب': FontAwesomeIcons.briefcase,
  'محل تجاري': FontAwesomeIcons.store,
  'مزرعة': FontAwesomeIcons.tractor,
  'مستودع': FontAwesomeIcons.warehouse,
  'عيادة طبية': FontAwesomeIcons.hospital,
  'صالة أفراح': FontAwesomeIcons.champagneGlasses,
  'ملعب رياضي': FontAwesomeIcons.futbol,
  'أرض زراعية': FontAwesomeIcons.seedling,
  'أرض سكنية': FontAwesomeIcons.drawPolygon,
  'بناء': FontAwesomeIcons.city,
  'سكن طلابي': FontAwesomeIcons.school,
  'بيت عربي': FontAwesomeIcons.house,
};

class PropertyTypeRespose {
  final List<List<PropertyTypeModel>> propertyTypes;

  PropertyTypeRespose({required this.propertyTypes});

  factory PropertyTypeRespose.fromJson(Map<String, dynamic> json) {
    return PropertyTypeRespose(
      propertyTypes: (json['data']['property_types'] as List)
          .map(
            (innerList) => (innerList as List)
                .map((item) => PropertyTypeModel.fromJson(item))
                .toList(),
          )
          .toList(),
    );
  }
}
