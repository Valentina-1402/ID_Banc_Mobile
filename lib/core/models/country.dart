// import 'package:helproute/core/utils/mixins/searchable.dart';

// class State implements Searchable {
//   State({
//     required this.id,
//     required this.name,
//     required this.lga,
//     required this.code,
//   });

//   final int id;
//   final String name;
//   final List<Lga> lga;
//   final String code;

//   factory State.fromJson(Map<String, dynamic> json) => State(
//         id: json["id"],
//         name: json["name"],
//         lga: List<Lga>.from(json["lga"].map((x) => Lga.fromJson(x))),
//         code: json["code"],
//       );

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "lga": List<dynamic>.from(lga.map((x) => x.toJson())),
//         "code": code,
//       };

//   @override
//   String getSubtitle() {
//     return "";
//   }

//   @override
//   String getTitle() => name;

//   @override
//   bool search(String filter) {
//     return name.toLowerCase().contains(filter.toLowerCase());
//   }
// }

// class Lga implements Searchable {
//   Lga({
//     required this.id,
//     required this.name,
//   });

//   int id;
//   String name;

//   factory Lga.fromJson(Map<String, dynamic> json) => Lga(
//         id: json["id"],
//         name: json["name"],
//       );

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//       };

//   @override
//   String getSubtitle() {
//     return "";
//   }

//   @override
//   String getTitle() => name;

//   @override
//   bool search(String filter) {
//     return name.toLowerCase().contains(filter.toLowerCase());
//   }
// }

// class Country implements Searchable {
//   Country({
//     required this.name,
//     required this.slug,
//   });

//   String name;
//   String slug;

//   factory Country.fromJson(Map<String, dynamic> json) => Country(
//         name: json["name"],
//         slug: json["slug"],
//       );

//   Map<String, dynamic> toJson() => {
//         "name": name,
//         "slug": slug,
//       };

//   @override
//   String getSubtitle() {
//     return "";
//   }

//   @override
//   String getTitle() => name;

//   @override
//   bool search(String filter) {
//     return name.toLowerCase().contains(filter.toLowerCase());
//   }
// }
