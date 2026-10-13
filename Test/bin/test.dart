import 'package:test/test.dart' as test;

void main(List<String> arguments) {
  final heure = DateTime.now();
  heure = 4;
  print('Hello world: ${test.calculate()}!');
  print("Il est $heure");
}
