enum DeliveryType { DELIVERY
, PICKUP }
class Address{
  String street;
  String city;
  Address(this.street, this.city);
}
class Product {
  String name;
  double price;
  Product(this.name, this.price);
}
class Order {
  List<Product> products;
  DeliveryType deliveryType;
  Address? address;
  Order(this.products, this.deliveryType, this.address);
  double getTotal() {
    double total = 0;
    for(var product in products) {
      total+=product.price;
    }
    return total;
  }
void main() {
  Product p1 = Product("Mouse", 20);
  Product p2 = Product("Keyboard", 30);
  Address add = Address("Street 1", "Phnom Penh");
// i error to show ordder i dont know why
}
