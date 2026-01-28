// widgets/time_logic.dart
List<String> calculateTimes(String frequency) {
  switch (frequency) {
    case 'once':
      return ['08:00'];
    case 'twice':
      return ['08:00', '21:00'];
    case 'thrice':
      return ['08:00', '14:00', '21:00'];
    case '8hours':
      return ['06:00', '14:00', '22:00'];
    default:
      return [];
  }
}

