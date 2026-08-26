//import 'package:lab/lab.dart' as lab;

void main() {
//printNamesAndSalaries(Emploeey);
//printBonusEligible(Emploeey);
print(calculateAverageSalary(Emploeey));
}


List <Map<String, dynamic>>Emploeey =[{'name':"ahmad", 'department':"cs", 'salary':22000},
{'name':"sara", 'department':"is", 'salary':4400},
{'name':"shatha", 'department':"cs", 'salary':8000}
];

const double bonusThreshold = 5000.0;

void printNamesAndSalaries(List <Map<String, dynamic>> emploeeys){
  for(var employ in emploeeys){
   print('${employ['name']} - ${employ['salary']}');
  }
}

void printBonusEligible(List <Map<String,dynamic>> emploeeys){
   for(var employ in emploeeys){
    if(employ['salary']>=bonusThreshold){
      print('${employ['name']} - ${employ['salary']}');

    }
   }
}

void printReport (List <Map<String,dynamic>> emploeeys, {String title='"Employee Report"'}){
  print('the title === $title');
  for(var employ in emploeeys){
    print('${employ['name']} - ${employ['salary']}');
  }
}

double calculateFinalSalary (double salary , {double raise=0})=> salary+raise;

double  calculateAverageSalary(List <Map<String,dynamic>> emploeeys){
  double count=0;
  double total=0;

  for( var employ in emploeeys){
      total=total+ (employ['salary']);
     count=count+1;

  } 
  return total/count;
}