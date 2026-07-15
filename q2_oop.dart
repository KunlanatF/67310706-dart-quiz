abstract class MenuItem {
  final String name;
  final double basePrice;
  static int itemCount = 0;

  MenuItem({required this.name, required this.basePrice}) {
    itemCount++;
  }

  double price();

  void show() {
    print('$name - ${price()} บาท');
  }
}
class Drink extends MenuItem {
  final int toppings;

  Drink({
    required String name,
    required double basePrice,
    required this.toppings,
  }) : super(name: name, basePrice: basePrice);

  @override
  double price() {
    return basePrice + (10 * toppings);
  }
}
class Food extends MenuItem {
  final String size;

  Food({
    required String name,
    required double basePrice,
    required this.size,
  }) : super(name: name, basePrice: basePrice);

  @override
  double price() {
    double multiplier;
    switch (size.toUpperCase()) {
      case 'S': multiplier = 1.0; break;
      case 'M': multiplier = 1.2; break;
      case 'L': multiplier = 1.5; break;
      default: multiplier = 1.0;
    }
    return basePrice * multiplier;
  }
}
class Wallet {
  double _balance = 0.0;

  double get balance => _balance;

  set balance(double value) {
    if (value < 0) {
      print('ผิดพลาด: ยอดเงินติดลบไม่ได้');
    } else {
      _balance = value;
    }
  }

  bool pay(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
      return true;
    } else {
      print('ยอดเงินไม่พอ');
      return false;
    }
  }
}

void main() {
  List<MenuItem> order = [
    Drink(name: 'ลาเต้', basePrice: 45.0, toppings: 2), 
    Food(name: 'ข้าวผัด', basePrice: 75.0, size: 'M'),  
    Drink(name: 'อเมริกาโน่', basePrice: 45.0, toppings: 0), 
  ];

  double totalAmount = 0.0;
  for (var item in order) {
    item.show();
    totalAmount += item.price();
  }
  print('ยอดรวมทั้งสิ้น : $totalAmount บาท');
  print('---');
  Wallet myWallet = Wallet();
  myWallet.balance = 300.0; 
  myWallet.balance = -100.0; 

  if (myWallet.pay(200.0)) {
    print('ชำระเงินสำเร็จ');
    printStatusThai(OrderStatus.paid);
    print('ยอดคงเหลือ : ${myWallet.balance} บาท');
  }
  if (!myWallet.pay(200.0)) {
    printStatusThai(OrderStatus.pending);
    print('ยอดคงเหลือ : ${myWallet.balance} บาท');
  }
  print('---');
  print('จำนวนรายการเมนูที่ถูกสร้าง: ${MenuItem.itemCount}');
}
enum OrderStatus { pending, paid, cancelled }

void printStatusThai(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      print('สถานะ: รอชำระเงิน');
      break;
    case OrderStatus.paid:
      print('สถานะ: ชำระเงินแล้ว');
      break;
    case OrderStatus.cancelled:
      print('สถานะ: ยกเลิกคำสั่งซื้อ');
      break;
  }
}