class StateModel {
  final int id;
  final String name;

  StateModel({required this.id, required this.name});

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(id: json['id'], name: json['name']);
  }
}

class StatesResponse {
  final List<StateModel> states;

  StatesResponse({required this.states});

  factory StatesResponse.fromJson(Map<String, dynamic> json) {
    final statesJson = json['data']['states'] as List;
    return StatesResponse(
      states: statesJson.map((e) => StateModel.fromJson(e)).toList(),
    );
  }
}
