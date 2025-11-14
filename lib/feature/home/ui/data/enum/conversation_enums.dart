enum ConversationOption { open, resolved, pending, snoozed, all }

extension ConversationOptionExt on ConversationOption {
  String get value {
    switch (this) {
      case ConversationOption.open:
        return "Open";
      case ConversationOption.resolved:
        return "Resolved";
      case ConversationOption.pending:
        return "Pending";
      case ConversationOption.snoozed:
        return "Snoozed";
      case ConversationOption.all:
        return "All Conversations";
    }
  }
}

enum FilterConversation {
  status,
  assigneeName,
  inboxName,
  campaignName,
  labels,
  dateCreated
}

extension FilterConversationExt on FilterConversation {
  String get value {
    switch (this) {
      case FilterConversation.status:
        return "Status";
      case FilterConversation.assigneeName:
        return "Assignee Name";
      case FilterConversation.inboxName:
        return "Inbox Name";
      case FilterConversation.campaignName:
        return "Campaign Name";
      case FilterConversation.labels:
        return "Labels";
      case FilterConversation.dateCreated:
        return "Date Created";
    }
  }
}
