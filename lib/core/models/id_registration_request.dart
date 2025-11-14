class CustomerIdRegReq {
  String? userId;
  String? cardPan;


  CustomerIdRegReq({
    this.userId,
    this.cardPan,

  });

  Map<String, dynamic> toJson() {
    final body = {
      "userId": userId,
      "cardPan": cardPan,
    };
    return body;
  }
}
