class ApprovalRequest {
  const ApprovalRequest({
    required this.id,
    required this.taskId,
    required this.taskTitle,
    required this.points,
    required this.childDetails,
  });

  final String id;
  final String taskId;
  final String taskTitle;
  final int points;
  final String childDetails;
}
