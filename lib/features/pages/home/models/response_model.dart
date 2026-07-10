class ResponseModel {
  String? message;
  String? token;
  String? name;
  int? statusCode;
  bool? status;

  ResponseModel(
      {this.message, this.token, this.name, this.statusCode, this.status});

  ResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    token = json['token'];
    name = json['name'];
    statusCode = json['statusCode'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = message;
    data['token'] = token;
    data['name'] = name;
    data['statusCode'] = statusCode;
    data['status'] = status;
    return data;
  }
}