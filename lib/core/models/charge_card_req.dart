class ChargeCardReq {
  double? amount;
  String? cardPan;
  String? eposTerminalId;
  String? eposTerminalSerialNumber;
  String? transactionPin;
  double? discountInPercent;
  String? hash;
  String? channel;
  String? sessionId;

  ChargeCardReq({
    this.amount,
    this.cardPan,
    this.eposTerminalId,
    this.eposTerminalSerialNumber,
    this.transactionPin,
    this.discountInPercent,
    this.hash,
    this.channel,
    this.sessionId,
  });

  Map<String, dynamic> toJson() {
    final body = {
      "amount": amount,
      "cardPan": cardPan,
      "eposTerminalId": eposTerminalId,
      "eposTerminalSerialNumber": eposTerminalSerialNumber,
      "transactionPin": transactionPin,
      "discountInPercent": discountInPercent,
      "hash": hash,
      "channel": channel,
      "sessionId": sessionId,
    };
    return body;
  }
}
