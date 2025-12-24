enum Flavors { dev, staging, prod }

class Flavor {
  final Flavors flavor;
  final String baseUrl;
  final String name;

  Flavor._({required this.flavor, required this.baseUrl, required this.name});
}
