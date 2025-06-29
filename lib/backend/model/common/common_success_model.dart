// class CommonSuccessModel {
//   CommonSuccessModel({
//     required this.message,
//   });

//   Message message;

//   factory CommonSuccessModel.fromJson(Map<String, dynamic> json) =>
//       CommonSuccessModel(
//         message: Message.fromJson(json["message"]),
//       );

//   Map<String, dynamic> toJson() => {
//         "message": message.toJson(),
//       };
// }

// class Message {
//   Message({
//     required this.success,
//   });

//   List<String> success;

//   factory Message.fromJson(Map<String, dynamic> json) => Message(
//         success: List<String>.from(json["success"].map((x) => x)),
//       );

//   Map<String, dynamic> toJson() => {
//         "success": List<dynamic>.from(success.map((x) => x)),
//       };
// }





// class CommonSuccessModel {
//   CommonSuccessModel({
//     required this.message,
//   });

//   Message message;

//   factory CommonSuccessModel.fromJson(Map<String, dynamic> json) {
//     // Null check for json
//     if (json.isEmpty) {
//       throw FormatException('JSON is empty');
//     }

//     // Check if message key exists
//     if (!json.containsKey('message')) {
//       throw FormatException(
//           'JSON missing "message" key. Available keys: ${json.keys.toList()}');
//     }

//     // Check if message value is null
//     if (json["message"] == null) {
//       throw FormatException('Message value is null');
//     }

//     try {
//       return CommonSuccessModel(
//         message: Message.fromJson(json["message"]),
//       );
//     } catch (e) {
//       throw FormatException('Error creating CommonSuccessModel: $e');
//     }
//   }

//   Map<String, dynamic> toJson() => {
//         "message": message.toJson(),
//       };
// }

// class Message {
//   Message({
//     required this.success,
//   });

//   List<String> success;

//   factory Message.fromJson(Map<String, dynamic> json) {
//     // Null check for json
//     if (json.isEmpty) {
//       throw FormatException('Message JSON is empty');
//     }

//     // Check if success key exists
//     if (!json.containsKey('success')) {
//       throw FormatException(
//           'Message JSON missing "success" key. Available keys: ${json.keys.toList()}');
//     }

//     // Check if success value is null
//     if (json["success"] == null) {
//       throw FormatException('Success value is null');
//     }

//     // Check if success is a list
//     if (json["success"] is! List) {
//       throw FormatException(
//           'Success is not a list. Type: ${json["success"].runtimeType}, Value: ${json["success"]}');
//     }

//     try {
//       List<dynamic> successList = json["success"] as List;

//       // Convert to List<String> with null checks
//       List<String> stringList = [];
//       for (int i = 0; i < successList.length; i++) {
//         if (successList[i] != null) {
//           stringList.add(successList[i].toString());
//         } else {
//           // Handle null items in the list
//           print('Warning: Null item found at index $i in success list');
//         }
//       }

//       return Message(success: stringList);
//     } catch (e) {
//       throw FormatException('Error parsing success list: $e');
//     }
//   }

//   Map<String, dynamic> toJson() => {
//         "success": List<dynamic>.from(success.map((x) => x)),
//       };
// }

// // Alternative safer version with nullable fields
// class CommonSuccessModelSafe {
//   CommonSuccessModelSafe({
//     this.message,
//   });

//   MessageSafe? message;

//   factory CommonSuccessModelSafe.fromJson(Map<String, dynamic>? json) {
//     if (json == null || json.isEmpty) {
//       return CommonSuccessModelSafe(message: null);
//     }

//     MessageSafe? messageObj;
//     try {
//       if (json.containsKey('message') && json['message'] != null) {
//         messageObj = MessageSafe.fromJson(json["message"]);
//       }
//     } catch (e) {
//       print('Error parsing message: $e');
//     }

//     return CommonSuccessModelSafe(message: messageObj);
//   }

//   Map<String, dynamic> toJson() => {
//         "message": message?.toJson(),
//       };
// }

// class MessageSafe {
//   MessageSafe({
//     this.success,
//   });

//   List<String>? success;

//   factory MessageSafe.fromJson(Map<String, dynamic>? json) {
//     if (json == null || json.isEmpty) {
//       return MessageSafe(success: null);
//     }

//     List<String>? successList;
//     try {
//       if (json.containsKey('success') && json['success'] != null) {
//         if (json["success"] is List) {
//           List<dynamic> rawList = json["success"] as List;
//           successList = rawList
//               .where((item) => item != null)
//               .map((item) => item.toString())
//               .toList();
//         }
//       }
//     } catch (e) {
//       print('Error parsing success list: $e');
//     }

//     return MessageSafe(success: successList);
//   }

//   Map<String, dynamic> toJson() => {
//         "success":
//             success != null ? List<dynamic>.from(success!.map((x) => x)) : null,
//       };
// }











class CommonSuccessModel {
  CommonSuccessModel({
    required this.message,
  });

  Message message;

  factory CommonSuccessModel.fromJson(Map<String, dynamic> json) {
    print('🔍 CommonSuccessModel.fromJson - Input JSON: $json');

    // Null check for json
    if (json.isEmpty) {
      print('❌ CommonSuccessModel - JSON is empty');
      throw const FormatException('JSON is empty');
    }

    // Check if message key exists
    if (!json.containsKey('message')) {
      print(
          '❌ CommonSuccessModel - JSON missing "message" key. Available keys: ${json.keys.toList()}');
      throw FormatException(
          'JSON missing "message" key. Available keys: ${json.keys.toList()}');
    }

    // Check if message value is null
    if (json["message"] == null) {
      print('❌ CommonSuccessModel - Message value is null');
      throw const FormatException('Message value is null');
    }

    print(
        '✅ CommonSuccessModel - Message key found, value: ${json["message"]}');

    try {
      Message messageObj = Message.fromJson(json["message"]);
      print('✅ CommonSuccessModel - Successfully created Message object');
      return CommonSuccessModel(message: messageObj);
    } catch (e) {
      print('❌ CommonSuccessModel - Error creating Message: $e');
      throw FormatException('Error creating CommonSuccessModel: $e');
    }
  }

  Map<String, dynamic> toJson() => {
        "message": message.toJson(),
      };
}

class Message {
  Message({
    required this.success,
  });

  List<String> success;

  factory Message.fromJson(Map<String, dynamic> json) {
    print('🔍 Message.fromJson - Input JSON: $json');
    print('🔍 Message.fromJson - JSON type: ${json.runtimeType}');

    // Null check for json
    if (json.isEmpty) {
      print('❌ Message - JSON is empty');
      throw const FormatException('Message JSON is empty');
    }

    // Check if success key exists
    if (!json.containsKey('success')) {
      print(
          '❌ Message - JSON missing "success" key. Available keys: ${json.keys.toList()}');
      throw FormatException(
          'Message JSON missing "success" key. Available keys: ${json.keys.toList()}');
    }

    // Check if success value is null
    if (json["success"] == null) {
      print('❌ Message - Success value is null');
      throw const FormatException('Success value is null');
    }

    print('✅ Message - Success key found, value: ${json["success"]}');
    print('✅ Message - Success type: ${json["success"].runtimeType}');

    // Check if success is a list
    if (json["success"] is! List) {
      print(
          '❌ Message - Success is not a list. Type: ${json["success"].runtimeType}, Value: ${json["success"]}');
      throw FormatException(
          'Success is not a list. Type: ${json["success"].runtimeType}, Value: ${json["success"]}');
    }

    try {
      List<dynamic> successList = json["success"] as List;
      print(
          '✅ Message - Successfully cast to List, length: ${successList.length}');
      print('✅ Message - Raw success list: $successList');

      // Convert to List<String> with null checks
      List<String> stringList = [];
      for (int i = 0; i < successList.length; i++) {
        if (successList[i] != null) {
          String stringValue = successList[i].toString();
          stringList.add(stringValue);
          print('✅ Message - Added item $i: "$stringValue"');
        } else {
          print(
              '⚠️ Message - Warning: Null item found at index $i in success list');
        }
      }

      print('✅ Message - Final string list: $stringList');
      return Message(success: stringList);
    } catch (e) {
      print('❌ Message - Error parsing success list: $e');
      throw FormatException('Error parsing success list: $e');
    }
  }

  Map<String, dynamic> toJson() => {
        "success": List<dynamic>.from(success.map((x) => x)),
      };
}
