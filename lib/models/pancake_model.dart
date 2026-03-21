class PancakeModel { //defining a class called PancakeModel
  final String name;
  final String description;

  PancakeModel({required this.name, required this.description}); //constructor to initialize the name and description properties

  static List<PancakeModel> getPancake() { //defining a static method to return a list of PancakeModel objects
    List<PancakeModel> pancakes = []; //creating an empty list to hold the PancakeModel objects
    pancakes.add(
      PancakeModel(
        name: 'Honey Pancakes with Egg Whites',
        description: 'A delicious and healthy pancake recipe made with oat flour, egg whites, almond milk, honey, and baking powder. Perfect for a nutritious breakfast or brunch.',
      ),
    );
    pancakes.add(
      PancakeModel(
        name: 'Classic Honey Pancakes',
        description: 'Fluffy pancakes made with all-purpose flour, eggs, milk, honey, and baking powder. A timeless recipe that is sure to satisfy your sweet tooth.',
      ),
    );
    pancakes.add(
      PancakeModel(
        name: 'Banana Honey Pancakes',
        description: 'A delightful twist on traditional pancakes, made with mashed bananas, oat flour, egg whites, almond milk, honey, and baking powder. A great way to use up ripe bananas!',
      ),
    );
    pancakes.add(
      PancakeModel(
        name: 'Blueberry Honey Pancakes',
        description: 'These pancakes are bursting with fresh blueberries and sweetened with honey. Made with  oat flour, egg whites, almond milk, and baking powder, they are a delicious and healthy breakfast option.',
      ),
    );
    return pancakes;
  }
}