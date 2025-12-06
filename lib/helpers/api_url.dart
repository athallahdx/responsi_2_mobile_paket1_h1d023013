class ApiUrl {
  static const String baseUrl = 'http://127.0.0.1:8000/api';
  static const String register = baseUrl + '/register';
  static const String login = baseUrl + '/login';
  static const String logout = baseUrl + '/logout';
  static const String listInventory = baseUrl + '/inventories';
  static const String createInventory = baseUrl + '/inventories';

  static String updateInventory(int id) {
    return baseUrl + '/inventories/' + id.toString();
  }

  static String showInventory(int id) {
    return baseUrl + '/inventories/' + id.toString();
  }

  static String deleteInventory(int id) {
    return baseUrl + '/inventories/' + id.toString();
  }
}