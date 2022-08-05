class InternalMsg {
  /*{"id":"284","date_created":"1654934779","sent_from":"1","sent_to":"15","sender_name":"",
  "sender_email":"","message_subject":"Hellow","message_body":"\r\nsoon will contact you\r\n\r\n\r\n---------------------------------------------------------\r\nOn Saturday 11th June at 08:06:02 Abdelaziz Osman Ahmed sent the following message:\r\n\r\nSupport Support",
  "opened":"1","code":"eKWQuyCLjyLNHcWeBasQtG26wbhh8d7E","from_admin":"1","message_folders_id":"2",
  "moved_to_junk_date":"1656148358",
  "folder_title":"Junk","username":"admin"}*/
  final String id;
  final String date_created;
  final String sent_from;
  final String sent_to;
  final String sender_name;
  final String sender_email;
  final String message_subject;
  final String opened;
  final String code;
  final String from_admin;
  final String message_folders_id;
  final String moved_to_junk_date;
  final String folder_title;
  final String username;
  final String message_body;

  InternalMsg({
    required this.id,
    required this.date_created,
    required this.sent_from,
    required this.sent_to,
    required this.sender_name,
    required this.sender_email,
    required this.message_subject,
    required this.opened,
    required this.code,
    required this.from_admin,
    required this.message_folders_id,
    required this.moved_to_junk_date,
    required this.folder_title,
    required this.username,
    required this.message_body,
  });
  factory InternalMsg.fromJson(Map<String, dynamic> json) {
    return InternalMsg(
        code: json['code'],
        date_created: json['date_created'],
        folder_title: json['folder_title'],
        from_admin: json['from_admin'],
        id: json['id'],
        message_folders_id: json['message_folders_id'],
        message_subject: json['message_subject'],
        moved_to_junk_date: json['moved_to_junk_date'],
        opened: json['opened'],
        sender_email: json['sender_email'],
        sender_name: json['sender_name'],
        sent_from: json['sent_from'],
        sent_to: json['sent_to'],
        username: json['username'],
        message_body: json['message_body']);
  }
}
