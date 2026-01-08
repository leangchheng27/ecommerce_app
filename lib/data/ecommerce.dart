import 'dart:collection';
import '../models/ecommerce.dart';

// Master products list - all products
final List<Product> mockProducts = [
  // Pizzas (20 items)
  Product(id: "1", name: "Pizza Marghrita", price: 12.99, description: "Classic pizza with cheese and tomato.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "2", name: "Pepperoni Pizza", price: 13.99, description: "Pepperoni pizza with mozzarella and tomato sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "3", name: "Buffalo Pizza", price: 14.99, description: "Buffalo-style pizza with spicy sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "4", name: "Vegetarian Pizza", price: 13.49, description: "Fresh vegetable pizza.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "5", name: "BBQ Pizza", price: 14.49, description: "BBQ chicken pizza with caramelized onions.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "6", name: "Four Cheese Pizza", price: 15.99, description: "Mix of four premium cheeses.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "7", name: "Meat Lovers Pizza", price: 16.49, description: "Loaded with bacon, sausage, and pepperoni.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "8", name: "White Pizza", price: 13.99, description: "Creamy white sauce with ricotta and spinach.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "9", name: "Seafood Pizza", price: 17.99, description: "Fresh shrimp, calamari, and mussels.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "10", name: "Hawaiian Pizza", price: 14.49, description: "Ham and pineapple pizza.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "11", name: "Greek Pizza", price: 15.49, description: "Feta cheese, olives, and fresh tomatoes.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "12", name: "Supreme Pizza", price: 16.99, description: "Combination of vegetables and meats.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "13", name: "Garlic Crust Pizza", price: 13.99, description: "Garlic-infused crust with fresh basil.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "14", name: "Truffle Pizza", price: 18.99, description: "Black truffle oil with mushrooms.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "15", name: "Spicy Arrabbiata Pizza", price: 14.49, description: "Fiery tomato sauce with garlic and chili.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "16", name: "Prosciutto Pizza", price: 16.49, description: "Prosciutto, arugula, and parmesan.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "17", name: "Caramelized Onion Pizza", price: 15.99, description: "Sweet caramelized onions with goat cheese.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  Product(id: "18", name: "Caprese Pizza", price: 15.49, description: "Fresh mozzarella, tomato, and basil.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "19", name: "Roasted Garlic Pizza", price: 14.99, description: "Whole roasted garlic cloves and herbs.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 4, preparationTime: "20-30 mins"),
  Product(id: "20", name: "Spinach Ricotta Pizza", price: 14.49, description: "Creamy spinach and ricotta filling.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.pizzas, rating: 5, preparationTime: "20-30 mins"),
  
  // Burgers (20 items)
  Product(id: "21", name: "Veggie Burger", price: 9.99, description: "Delicious veggie burger with fresh vegetables.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "22", name: "Chicken Burger", price: 10.99, description: "Juicy chicken burger with lettuce and tomato.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "23", name: "Beef Burger", price: 11.99, description: "Classic beef burger with cheese and pickles.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "24", name: "Spicy Burger", price: 12.99, description: "Spicy burger with jalapenos and hot sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "25", name: "Double Burger", price: 14.99, description: "Double patty with double cheese.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "26", name: "Bacon Burger", price: 13.49, description: "Crispy bacon with cheddar cheese.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "27", name: "Mushroom Burger", price: 12.49, description: "Sautéed mushrooms and Swiss cheese.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "28", name: "Avocado Burger", price: 13.99, description: "Fresh avocado with lime mayo.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "29", name: "Breakfast Burger", price: 14.49, description: "Egg, bacon, and cheddar.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "30", name: "Blue Cheese Burger", price: 13.99, description: "Crumbled blue cheese and caramelized onions.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "31", name: "Teriyaki Burger", price: 12.99, description: "Japanese-inspired teriyaki glaze.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "32", name: "Southwest Burger", price: 13.49, description: "Chipotle mayo with crispy onion strings.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "33", name: "Mediterranean Burger", price: 12.99, description: "Feta cheese, olives, and tzatziki.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "34", name: "Truffle Burger", price: 16.99, description: "Black truffle aioli and arugula.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "35", name: "Korean BBQ Burger", price: 13.99, description: "Korean BBQ sauce and kimchi.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "36", name: "Portobello Burger", price: 14.49, description: "Grilled portobello mushroom cap.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "37", name: "Italian Burger", price: 13.49, description: "Pesto, mozzarella, and tomato.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "38", name: "Smash Burger", price: 11.99, description: "Thin smashed patty with crispy edges.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "39", name: "Pulled Pork Burger", price: 14.99, description: "Slow-cooked pulled pork and coleslaw.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "40", name: "Crispy Fish Burger", price: 12.49, description: "Beer-battered fish with tartar sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.burgers, rating: 4, preparationTime: "15-20 mins"),
  
  // Steaks (20 items)
  Product(id: "41", name: "Ribeye Steak", price: 24.99, description: "Premium marbled ribeye cut.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "42", name: "Filet Mignon", price: 28.99, description: "Tender filet mignon with truffle butter.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "43", name: "New York Strip", price: 22.99, description: "Classic NY strip steak.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "44", name: "T-Bone Steak", price: 26.99, description: "Combination of strip and tenderloin.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "45", name: "Porterhouse Steak", price: 27.99, description: "Large T-bone with extra tenderloin.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "46", name: "Skirt Steak", price: 18.99, description: "Flavorful skirt steak with chimichurri.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "47", name: "Flank Steak", price: 19.99, description: "Lean flank steak with garlic herb rub.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "48", name: "Hanger Steak", price: 20.99, description: "Butcher's favorite with savory crust.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "49", name: "Wagyu Steak", price: 34.99, description: "Premium Japanese Wagyu beef.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "50", name: "Denver Steak", price: 21.99, description: "Tender cut from chuck roll.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "51", name: "Sirloin Steak", price: 17.99, description: "Classic sirloin with red wine reduction.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "52", name: "Prime Rib", price: 31.99, description: "Slow-roasted prime rib with au jus.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "53", name: "Tomahawk Steak", price: 45.99, description: "Massive ribeye with bone attached.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "54", name: "Strip Steak Medallion", price: 23.99, description: "Perfectly portioned strip steak.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "55", name: "Picanha Steak", price: 25.99, description: "Brazilian cut with caramelized fat cap.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "56", name: "London Broil", price: 19.99, description: "Flank steak marinated and grilled.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 4, preparationTime: "15-20 mins"),
  Product(id: "57", name: "Reverse Sear Steak", price: 26.99, description: "Low and slow cooked steak.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "58", name: "Cowboy Steak", price: 29.99, description: "Thick-cut ribeye with bone in.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "59", name: "Steak au Poivre", price: 27.99, description: "Crusted with cracked black pepper.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  Product(id: "60", name: "Surf and Turf", price: 32.99, description: "Steak with lobster tail.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.steaks, rating: 5, preparationTime: "15-20 mins"),
  
  // Drinks (20 items)
  Product(id: "61", name: "Orange Juice", price: 3.99, description: "Fresh squeezed orange juice.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "62", name: "Coca Cola", price: 2.49, description: "Classic Coca Cola soft drink.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "63", name: "Iced Tea", price: 2.99, description: "Refreshing iced tea with lemon.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "64", name: "Lemonade", price: 3.49, description: "Homemade fresh lemonade.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "65", name: "Mango Smoothie", price: 4.99, description: "Blended mango smoothie.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "66", name: "Strawberry Shake", price: 5.49, description: "Thick strawberry milkshake.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "67", name: "Iced Coffee", price: 3.99, description: "Cold brew coffee with ice.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "68", name: "Latte", price: 4.49, description: "Creamy coffee latte.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "69", name: "Espresso", price: 2.99, description: "Strong shot of espresso.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "70", name: "Cappuccino", price: 4.49, description: "Italian cappuccino with foam.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "71", name: "Watermelon Juice", price: 4.49, description: "Fresh watermelon juice.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "72", name: "Passion Fruit Smoothie", price: 5.49, description: "Tropical passion fruit blend.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "73", name: "Sprite", price: 2.49, description: "Lemon-lime flavored soda.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "74", name: "Fanta Orange", price: 2.49, description: "Orange flavored soda.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "75", name: "Mineral Water", price: 1.99, description: "Bottled mineral water.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 3, preparationTime: "5-10 mins"),
  Product(id: "76", name: "Coconut Water", price: 4.49, description: "Fresh coconut water.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "77", name: "Ginger Ale", price: 3.49, description: "Spicy ginger ale.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "78", name: "Iced Mocha", price: 4.99, description: "Coffee and chocolate blend.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "79", name: "Acai Bowl Drink", price: 5.99, description: "Acai berry juice blend.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "80", name: "Green Tea", price: 3.49, description: "Refreshing green tea.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.drinks, rating: 4, preparationTime: "5-10 mins"),
  
  // Sandwiches (20 items)
  Product(id: "81", name: "Classic Club", price: 9.99, description: "Triple-decker with bacon and turkey.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "82", name: "Philly Cheesesteak", price: 11.99, description: "Sliced steak with melted cheese.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "83", name: "Caprese Sandwich", price: 9.49, description: "Mozzarella, tomato, and basil.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "84", name: "Italian Sub", price: 10.49, description: "Cured meats and Italian herbs.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "85", name: "Tuna Melt", price: 10.99, description: "Tuna salad with melted cheddar.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "86", name: "Turkey Club", price: 10.49, description: "Turkey with bacon and avocado.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "87", name: "Roast Beef", price: 11.49, description: "Hot roast beef with gravy.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "88", name: "BLT Sandwich", price: 8.99, description: "Bacon, lettuce, and tomato.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "89", name: "Cuban Sandwich", price: 11.99, description: "Ham, pork, and pickles.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "90", name: "Greek Wrap", price: 9.99, description: "Feta, olives, and hummus wrap.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "91", name: "California Club", price: 10.99, description: "Chicken, avocado, and bacon.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "92", name: "Gyro Sandwich", price: 10.49, description: "Seasoned meat with tzatziki.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "93", name: "Po Boy Sandwich", price: 11.99, description: "Fried shrimp on toasted bread.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "94", name: "Egg Salad Sandwich", price: 7.99, description: "Creamy egg salad on wheat.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 3, preparationTime: "5-10 mins"),
  Product(id: "95", name: "Chicken Pesto", price: 10.99, description: "Grilled chicken with pesto mayo.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "96", name: "Reuben Sandwich", price: 11.49, description: "Corned beef with sauerkraut.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "97", name: "Meatball Sub", price: 10.99, description: "Meatballs in marinara sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "98", name: "Veggie Wrap", price: 9.49, description: "Fresh vegetables with hummus.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "99", name: "Pulled Pork Sandwich", price: 11.99, description: "Slow-cooked pulled pork.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "100", name: "Falafel Wrap", price: 9.99, description: "Crispy falafel with tahini sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.sandwiches, rating: 4, preparationTime: "5-10 mins"),
  
  // Chinese (20 items)
  Product(id: "101", name: "Fried Rice", price: 11.99, description: "Delicious fried rice with vegetables and egg.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "102", name: "Chow Mein", price: 10.99, description: "Stir-fried noodles with vegetables and chicken.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "103", name: "Spring Rolls", price: 8.99, description: "Crispy spring rolls with dipping sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "104", name: "Mapo Tofu", price: 13.99, description: "Spicy tofu in Sichuan sauce with ground pork.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "105", name: "Lo Mein", price: 11.49, description: "Soft noodles with mixed vegetables.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "106", name: "Kung Pao Chicken", price: 12.99, description: "Spicy chicken with peanuts.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "107", name: "Sweet and Sour Pork", price: 12.49, description: "Crispy pork in tangy sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "108", name: "General Tso Chicken", price: 13.49, description: "Spicy glazed chicken.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "109", name: "Egg Drop Soup", price: 5.99, description: "Silky egg drop soup with corn.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "110", name: "Wonton Soup", price: 6.99, description: "Wontons in savory broth.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "111", name: "Shrimp Tempura", price: 13.99, description: "Battered shrimp with sweet dipping sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "112", name: "Vegetable Lo Mein", price: 10.99, description: "Noodles with assorted vegetables.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "113", name: "Peking Duck", price: 18.99, description: "Roasted Peking duck with pancakes.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "114", name: "Beef with Broccoli", price: 12.49, description: "Tender beef with fresh broccoli.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "115", name: "Orange Chicken", price: 13.49, description: "Crispy chicken with citrus sauce.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "116", name: "Moo Shu Pork", price: 12.99, description: "Shredded pork with vegetable pancakes.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "117", name: "Hot and Sour Soup", price: 6.49, description: "Spicy and tangy soup with tofu.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "118", name: "Sesame Chicken", price: 13.99, description: "Glazed chicken with sesame seeds.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "119", name: "Szechuan Beef", price: 13.99, description: "Spicy Szechuan peppercorn beef.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "120", name: "Vegetable Fried Rice", price: 10.99, description: "Fried rice with mixed vegetables.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.chinese, rating: 4, preparationTime: "5-10 mins"),
  
  // Desserts (20 items)
  Product(id: "121", name: "Chocolate Cake", price: 5.99, description: "Rich chocolate layer cake.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "122", name: "Vanilla Cheesecake", price: 6.49, description: "Creamy New York style cheesecake.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "123", name: "Strawberry Tart", price: 5.49, description: "Fresh strawberries on pastry cream.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "124", name: "Tiramisu", price: 6.99, description: "Classic Italian tiramisu dessert.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "125", name: "Brownie", price: 4.99, description: "Fudgy chocolate brownie.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "126", name: "Lemon Pie", price: 5.49, description: "Tangy lemon meringue pie.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "127", name: "Apple Crumble", price: 5.99, description: "Warm apple crumble with ice cream.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "128", name: "Panna Cotta", price: 6.49, description: "Silky Italian panna cotta.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "129", name: "Carrot Cake", price: 5.99, description: "Moist carrot cake with cream cheese frosting.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "130", name: "Donut", price: 3.99, description: "Glazed or chocolate-filled donut.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "131", name: "Macarons", price: 4.49, description: "Assorted French macarons.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "132", name: "Churro", price: 4.49, description: "Fried pastry with cinnamon sugar.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "133", name: "Chocolate Mousse", price: 5.99, description: "Airy chocolate mousse.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "134", name: "Berry Cheesecake", price: 6.99, description: "Cheesecake topped with mixed berries.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "135", name: "Creme Brulee", price: 7.49, description: "Silky custard with caramelized sugar top.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "136", name: "Banana Bread", price: 4.99, description: "Moist banana bread loaf.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "137", name: "Sorbet", price: 4.99, description: "Refreshing fruit sorbet.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 4, preparationTime: "5-10 mins"),
  Product(id: "138", name: "Waffle", price: 5.49, description: "Crispy waffle with toppings.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "139", name: "Pavlova", price: 6.99, description: "Meringue dessert with cream and berries.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
  Product(id: "140", name: "Chocolate Tart", price: 7.99, description: "Decadent dark chocolate tart.", imageUrl: 'assets/pizza/p1.png', category: ProductCategory.desserts, rating: 5, preparationTime: "5-10 mins"),
];

// Categories with embedded products
late final List<Category> mockCategories = [
  Category(
    id: 'cat1',
    name: UICategory.all.displayName,
    iconUrl: 'assets/category/fire.png',
    color: UICategory.all.color,
    products: UnmodifiableListView(mockProducts),
  ),
  Category(
    id: 'cat2',
    name: UICategory.drinks.displayName,
    iconUrl: 'assets/category/drink.png',
    color: UICategory.drinks.color,
    products: UnmodifiableListView(mockProducts.where((p) => p.category == ProductCategory.drinks).toList()),
  ),
  Category(
    id: 'cat3',
    name: UICategory.fastFood.displayName,
    iconUrl: 'assets/category/fast_food.png',
    color: UICategory.fastFood.color,
    products: UnmodifiableListView(
      [...mockProducts.where((p) => p.category == ProductCategory.burgers).toList(), ...mockProducts.where((p) => p.category == ProductCategory.pizzas).toList()]
    ),
  ),
  Category(
    id: 'cat4',
    name: UICategory.desserts.displayName,
    iconUrl: 'assets/category/fire.png',
    color: UICategory.desserts.color,
    products: UnmodifiableListView(mockProducts.where((p) => p.category == ProductCategory.desserts).toList()),
  ),
  Category(
    id: 'cat5',
    name: UICategory.chineseFood.displayName,
    iconUrl: 'assets/category/drink.png',
    color: UICategory.chineseFood.color,
    products: UnmodifiableListView(mockProducts.where((p) => p.category == ProductCategory.chinese).toList()),
  ),
];

// Derived from mockProducts
final List<Product> suggestedProducts = mockProducts.sublist(0, 4);
final List<Product> popularSearch = mockProducts.sublist(4, 8);
final List<Product> chineseFoodProducts = mockProducts.sublist(8, 12);

// Mock Orders Data
final List<Order> mockOrders = [];

List<Product> cartItems = [];
Map<String, int> cartQuantities = {}; // Track quantities by product ID
List<Map<String, dynamic>> cartSpecialSets = []; // Store SpecialSet items with quantity

// Special Sets Data
final List<SpecialSet> specialSets = [
  SpecialSet(
    id: "s1",
    name: "Pizza Lover's Combo",
    description: "A delicious combination of our most popular pizzas with a refreshing drink",
    price: 34.99,
    originalPrice: 41.97,
    imageUrl: 'assets/pizza/p1.png',
    productIds: ['1', '2', '3'], // Pizza Marghrita, Pepperoni Pizza, Buffalo Pizza
    discountPercentage: 17,
    rating: 5,
  ),
  SpecialSet(
    id: "s2",
    name: "Burger & Sides",
    description: "Perfect combo featuring our best burgers with Chinese sides",
    price: 29.99,
    originalPrice: 36.97,
    imageUrl: 'assets/pizza/p1.png',
    productIds: ['5', '6', '7', '9'], // Veggie Burger, Chicken Burger, Beef Burger, Fried Rice
    discountPercentage: 19,
    rating: 4,
  ),
  SpecialSet(
    id: "s3",
    name: "Chinese Feast",
    description: "Complete Chinese dining experience with all our signature dishes",
    price: 44.99,
    originalPrice: 56.96,
    imageUrl: 'assets/pizza/p1.png',
    productIds: ['9', '10', '11', '12'], // Fried Rice, Chow Mein, Spring Rolls, Mapo Tofu
    discountPercentage: 21,
    rating: 5,
  ),
  SpecialSet(
    id: "s4",
    name: "Veggie Paradise",
    description: "Healthy and delicious vegetarian special set",
    price: 24.99,
    originalPrice: 30.97,
    imageUrl: 'assets/pizza/p1.png',
    productIds: ['4', '5', '11'], // Vegetarian Pizza, Veggie Burger, Spring Rolls
    discountPercentage: 19,
    rating: 4,
  ),
];