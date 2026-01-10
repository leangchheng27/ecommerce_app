# E-Commerce App - UML Class Diagram

## Complete Class Diagram

```mermaid
classDiagram
    %% Enumerations
    class ProductCategory {
        <<enumeration>>
        +PIZZAS
        +BURGERS
        +STEAKS
        +DRINKS
        +SANDWICHES
        +DESSERTS
        +CHINESE
        +String displayName
    }

    class UICategory {
        <<enumeration>>
        +ALL
        +DRINKS
        +FAST_FOOD
        +DESSERTS
        +CHINESE_FOOD
        +String displayName
        +Color color
    }

    %% Main Model Classes
    class Product {
        -String id
        -String name
        -String description
        -double price
        -String imageUrl
        -ProductCategory category
        -int rating
        -String preparationTime
        +Product(id, name, price, description, imageUrl, category, rating, preparationTime)
    }

    class Category {
        -String id
        -String name
        -String iconUrl
        -Color color
        -UnmodifiableListView~Product~ products
        +Category(id, name, iconUrl, color, products)
    }

    class CartItem {
        -String id
        -Product product
        -int quantity
        -double totalPrice
        -String? setName
        -int? setQuantity
        +CartItem(id, product, quantity, totalPrice, setName, setQuantity)
    }

    class Order {
        -String id
        -List~CartItem~ items
        -double totalAmount
        -DateTime orderDate
        +Order(id, items, totalAmount, orderDate)
    }

    class SpecialSet {
        -String id
        -String name
        -String description
        -double price
        -double originalPrice
        -String imageUrl
        -List~String~ productIds
        -int discountPercentage
        -int rating
        +SpecialSet(id, name, description, price, originalPrice, imageUrl, productIds, discountPercentage, rating)
    }

    %% Relationships
    Product --> ProductCategory : uses
    Category *-- Product : contains
    CartItem o-- Product : references
    Order *-- CartItem : contains
    SpecialSet ..> Product : references by ID

    %% Multiplicity
    Category "1" *-- "*" Product
    Order "1" *-- "1..*" CartItem
    CartItem "1" o-- "1" Product
```

## Detailed Class Descriptions

### **1. Product**
**Type:** Entity Class  
**Purpose:** Represents a product in the e-commerce system

**Attributes:**
- `id: String` - Unique identifier for the product
- `name: String` - Product name
- `description: String` - Product description
- `price: double` - Product price
- `imageUrl: String` - URL to product image
- `category: ProductCategory` - Product category (enum)
- `rating: int` - Product rating (1-5)
- `preparationTime: String` - Time needed to prepare

**Relationships:**
- Uses `ProductCategory` enum
- Contained by `Category` (composition)
- Referenced by `CartItem` (aggregation)
- Referenced by `SpecialSet` (dependency)

---

### **2. Category**
**Type:** Container/Collection Class  
**Purpose:** Groups related products together

**Attributes:**
- `id: String` - Unique category identifier
- `name: String` - Category name
- `iconUrl: String` - URL to category icon
- `color: Color` - Display color for UI
- `products: UnmodifiableListView<Product>` - Immutable list of products

**Relationships:**
- **Composition** with Product (filled diamond ◆)
  - Category owns its products
  - Products cannot exist without category
  - When category is destroyed, products are destroyed

---

### **3. CartItem**
**Type:** Transaction Class  
**Purpose:** Represents an item in the shopping cart

**Attributes:**
- `id: String` - Unique cart item identifier
- `product: Product` - Reference to the product
- `quantity: int` - Quantity of the product
- `totalPrice: double` - Total price for this item
- `setName: String?` - Optional special set name
- `setQuantity: int?` - Optional set quantity

**Relationships:**
- **Aggregation** with Product (hollow diamond ◇)
  - CartItem references Product
  - Product can exist independently
  - Same product can be in multiple cart items

---

### **4. Order**
**Type:** Transaction Class  
**Purpose:** Represents a customer's order

**Attributes:**
- `id: String` - Unique order identifier
- `items: List<CartItem>` - List of items in the order
- `totalAmount: double` - Total order amount
- `orderDate: DateTime` - When the order was placed

**Relationships:**
- **Composition** with CartItem (filled diamond ◆)
  - Order owns its cart items
  - Cart items cannot exist without order
  - Multiplicity: 1 to many (1..*)

---

### **5. SpecialSet**
**Type:** Promotional Class  
**Purpose:** Represents a special product bundle/set

**Attributes:**
- `id: String` - Unique set identifier
- `name: String` - Set name
- `description: String` - Set description
- `price: double` - Discounted price
- `originalPrice: double` - Original price before discount
- `imageUrl: String` - URL to set image
- `productIds: List<String>` - IDs of products in the set
- `discountPercentage: int` - Discount percentage
- `rating: int` - Set rating

**Relationships:**
- **Dependency** on Product (dashed arrow - - ->)
  - References products by ID only
  - Weak coupling
  - Products are not owned by SpecialSet

---

### **6. ProductCategory**
**Type:** Enumeration  
**Purpose:** Defines product categories

**Values:**
- PIZZAS, BURGERS, STEAKS, DRINKS, SANDWICHES, DESSERTS, CHINESE

**Attributes:**
- `displayName: String` - Human-readable category name

---

### **7. UICategory**
**Type:** Enumeration  
**Purpose:** Defines UI display categories

**Values:**
- ALL, DRINKS, FAST_FOOD, DESSERTS, CHINESE_FOOD

**Attributes:**
- `displayName: String` - Display name
- `color: Color` - Category color for UI

---

## Relationship Types Explained

### 🔹 **Composition (Filled Diamond ◆)**
Used in: `Category ◆—→ Product`, `Order ◆—→ CartItem`

**Characteristics:**
- Strong "owns-a" relationship
- Child cannot exist without parent
- When parent is destroyed, children are destroyed
- Single owner (exclusive ownership)

**Example:** 
- A Category owns its Products
- An Order owns its CartItems

---

### 🔸 **Aggregation (Hollow Diamond ◇)**
Used in: `CartItem ◇—→ Product`

**Characteristics:**
- Weak "has-a" relationship
- Child can exist independently
- Child can belong to multiple parents
- No lifecycle dependency

**Example:**
- CartItem has a Product reference
- Product exists independently
- Same Product can be in multiple CartItems

---

### 🔹 **Dependency (Dashed Arrow - - ->)**
Used in: `SpecialSet - - -> Product`

**Characteristics:**
- Weak relationship
- One class uses another
- Reference by ID only
- No direct object reference

**Example:**
- SpecialSet stores Product IDs
- No direct Product object reference
- Loose coupling

---

### 🔹 **Association (Solid Arrow —→)**
Used in: `Product —→ ProductCategory`

**Characteristics:**
- General "uses-a" relationship
- Objects are connected
- Bidirectional or unidirectional
- Objects can exist independently

**Example:**
- Product uses ProductCategory enum
- Product has a category field

---

## Multiplicity Notations

| Notation | Meaning |
|----------|---------|
| `1` | Exactly one |
| `0..1` | Zero or one (optional) |
| `*` | Zero or more |
| `1..*` | One or more |
| `n..m` | Between n and m |

**In this diagram:**
- `Category "1" *-- "*" Product` - One Category contains zero or more Products
- `Order "1" *-- "1..*" CartItem` - One Order contains one or more CartItems
- `CartItem "1" o-- "1" Product` - One CartItem references exactly one Product

---

## Design Patterns Used

1. **Immutability Pattern**
   - All classes use `final` fields
   - `UnmodifiableListView` for collections
   - Prevents accidental data mutations

2. **Value Object Pattern**
   - Products, Categories, Orders are value objects
   - Identity based on attributes
   - Immutable after creation

3. **Enumeration Pattern**
   - Type-safe categories
   - Compile-time validation
   - Enhanced enums with properties

---

## Object Lifecycle

### Product Lifecycle
1. Created with all required attributes
2. Added to Category
3. Referenced by CartItem (when added to cart)
4. Referenced by SpecialSet (if part of a set)
5. Persists independently of cart/orders

### Order Lifecycle
1. Created when user places order
2. Contains CartItems (composition)
3. CartItems destroyed if Order is destroyed
4. Order persists in order history

### CartItem Lifecycle
1. Created when product added to cart
2. References Product (aggregation)
3. Can be modified (quantity changes)
4. Becomes part of Order (composition)
5. Destroyed when removed from cart or order completed

---

## Class Relationships Summary

```
Product ←─ uses ─── ProductCategory (Enum)
   ↑
   │ (composition)
   ◆
Category

Product ←─ references ─── CartItem ─── composition ──→ Order
   ↑                          ◇
   │ (dependency)             │
   └─────── SpecialSet        └─ (aggregation)
```

---

## Additional Notes

- **Thread Safety:** All classes are immutable, making them thread-safe
- **Null Safety:** Uses Dart's null safety features (`?` for optional fields)
- **Type Safety:** Enums provide compile-time type checking
- **Data Integrity:** `UnmodifiableListView` prevents list modifications
- **Separation of Concerns:** Clear distinction between domain models and UI categories

---

*This UML diagram represents the complete domain model of the E-Commerce application with explicit relationship types and multiplicities.*
