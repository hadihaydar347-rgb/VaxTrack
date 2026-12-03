class Vaccine {
final String name;
final int months;
bool given = false;

Vaccine(this.name,this.months);

}
class Schedule{

  final DateTime birthDate;
  final List <Vaccine> vaccines=[Vaccine('Hep B (birth)', 0),
    Vaccine('6-in-1 (2 months)', 2),
    Vaccine('6-in-1 (4 months)', 4),
    Vaccine('Measles (9 months)', 9),
    Vaccine('MMR (12 months)', 12),];

    Schedule(this.birthDate);
    DateTime dueDate(Vaccine v) =>
    DateTime.utc(birthDate.year, birthDate.month + v.months, birthDate.day);
    int daysLeft(Vaccine v) {
    DateTime now = DateTime.now();
    DateTime today = DateTime.utc(now.year, now.month, now.day);
    return dueDate(v).difference(today).inDays;
  }
  Vaccine? nextVaccine() {
    for (Vaccine v in vaccines) {
      if (!v.given) {
        return v;
      }
    }
    return null;
  }

  int givenCount() => vaccines.where((v) => v.given).length;
  String  formatNumericDate(DateTime d){
    final day = d.day.toString().padLeft(2,'0');
    final month=d.month.toString().padLeft(2,'0');
    return '$day/ $month/${d.year}';
  }

  String formatShortDate(DateTime d){
    const months =[
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final day = d.day.toString().padLeft(2, '0');
    return '$day ${months[d.month - 1]} ${d.year}';
  }
}

