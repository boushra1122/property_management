class AddWithOfficeRequestModel {
  final List<int> idOffice;

  AddWithOfficeRequestModel({required this.idOffice});
  Future<Map<String, dynamic>> toFormDataMap() async {
    final map = <String, dynamic>{'office_ids': idOffice};
    return map;
  }
}
