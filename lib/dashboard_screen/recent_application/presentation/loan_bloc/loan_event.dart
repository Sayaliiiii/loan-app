abstract class LoanEvent{}


class LoanApplicationLoaded extends LoanEvent{
}
class ApproveLoan extends LoanEvent {
  final String id;
  ApproveLoan(this.id);
}

class RejectLoan extends LoanEvent {
  final String id;
  RejectLoan(this.id);
}
