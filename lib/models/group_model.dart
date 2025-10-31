class GroupModel {
  final String name;
  final String uniqueId;
  final int order;




  GroupModel({
    required this.name,
    required this.uniqueId,
    required this.order,


  });

// Convert the object to a map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'uniqueId': uniqueId,
      'order': order,


    };
  }
}
