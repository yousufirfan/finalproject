import 'dart:async';
import 'dart:developer';
import 'dart:io';

class Patient {
  String name;
  String id;
  String phoneNumber;
  String treatment;
  Patient(this.name,this.id,this.phoneNumber,this.treatment);
}
class Treatment {
  String name;
  int price;
  Treatment(this.name,this.price);
}
class Appointment {
  String name;
  String date;
  String time;
  Appointment(this.name,this.date,this.time);
}

List<Patient>patients = [];
List<Treatment>treatments = [
  Treatment('teeth whitening', 1500),
  Treatment('tooth extractions', 1000),
  Treatment('root canal treatment', 5000),
  Treatment('dental fillings', 3000)
];
List<Appointment>appointments = [];

void main (){
  while (true) {
   print('----------Dentist Clinic System----------');
   print('1.add patient');
   print('2.view patient');
   print('3.search patient');
   print('4.treatment list');
   print('5.edit patient');
   print('6.appointment list');
   print('7.delete patient');
   print('8.exit');

   stdout.write('choose option:');
   String number = stdin.readLineSync()!;
   if (number == '1') addPatient();
   else if(number== '2') viewPatient();
   else if (number == '3') searchPatient();
   else if (number == '4') treatmentList();
   else if (number == '5') editPatient();
   else if (number == '6') appointmentMenu();
   else if (number == '7') deletePatient();
   else if (number == '8') {
    print('==========Thank you for visting my clinic==========');
    break;
   }
   else('Invalid Option');
   }
  }
void addPatient(){
  stdout.write('Enter Patient Name');
  String name = stdin.readLineSync()!;

  stdout.write('enter id');
  String id = stdin.readLineSync()!;
  
  stdout.write('Enter Phone Number');
  String phone = stdin.readLineSync()!;

  print('-----Available Treatment-----');
  for (var i = 0; i < treatments.length; i++) {
    print('${i+1}. ${treatments[i].name}- Rs ${treatments[i].price}');
  }
  stdout.write('Enter Treatment Number');
  int n = int.parse(stdin.readLineSync()!);

  String selectedTreatment = treatments[n-1].name;

  patients.add(Patient(name, id, phone, selectedTreatment));
  print('Patient Added Succesfully');
}

void viewPatient(){
  if (patients.isEmpty) {
    print('No Patient found'); 
    return;
  }
  print('-----Patients List-----');
  for (var i = 0; i < patients.length; i++) {
    print('${i+1}.${patients[i].id}. ${patients[i].name}. ${patients[i].phoneNumber} treatment:${patients[i].treatment}');
  }
}

void searchPatient(){
  stdout.write('search name');
  String name = stdin.readLineSync()!;

  bool found = false;

  for (var p in patients) {
    if(p.name.toLowerCase()== name.toLowerCase()){
      print('-----Patient Found-----');
      print('Name:${p.name}');
      print('Phone:${p.phoneNumber}');
      print('Treatment:${p.treatment}');
      found = true;
      break;
    }
  }
  if(!found){
  print('Patient Not Found');
}
}

void treatmentList(){
  for (var t in treatments) {
   print('${t.name} - Rs ${t.price}'); 
  }
}

void editPatient(){
  stdout.write('Enter Name to Edit');
  String name = stdin.readLineSync()!;
  bool found = false; 

  for (var p in patients) {
    if (p.name.toLowerCase() == name.toLowerCase()) {
     found = true;

      stdout.write('Enter New Name');
      p.name = stdin.readLineSync()!;

      stdout.write('Enter New Phone Number');
      p.phoneNumber = stdin.readLineSync()!;

      stdout.write('Enter New Id');
      p.id = stdin.readLineSync()!;

      print('-----Choose New Treatment-----');
      for (var i = 0; i < treatments.length; i++) {
        print('${i+1}.${treatments[i].name}');
      }
    
      stdout.write('Choose Treatment Number');
      int t = int.parse(stdin.readLineSync()!);
      p.treatment = treatments[t-1].name;
      print('Patient Edited');
      break;
    }

    if(!found){
    print('Patient Not Found');
  }
    
}
}

void appointmentMenu(){
  print('1.add Appointment');
  print('2.view Appointment');

  stdout.write('choose number');
  String choice = stdin.readLineSync()!;
  if(choice == '1') addAppointment();
  else if ( choice == '2') viewAppointment();
}

void addAppointment(){
  stdout.write('Enter Patient Name');
  String name = stdin.readLineSync()!;

  stdout.write('Enter date (DD/MM/YY)');
  String date = stdin.readLineSync()!;

  stdout.write('Enter Time');
  String time = stdin.readLineSync()!;

  appointments.add(Appointment(name, date, time));
  print('Appointment Added');
}

void viewAppointment(){
  if(appointments.isEmpty){
    print('No Appointment Found');
    return;
  }
  print('-----Appointment List-----');
  for (var a in appointments) {
    print('${a.name}.${a.date}.${a.time}');
  }
}

void deletePatient(){
  stdout.write('Enter Name to Delete');
  String name =stdin.readLineSync()!;

var patientExists = patients.any((p) => p.name.toLowerCase()==name.toLowerCase());
if(patientExists){
  patients.removeWhere((p) => p.name.toLowerCase()==name.toLowerCase());
    print('patient deleted sucessfully');
} else {
  print('invalid name');
}
  }

