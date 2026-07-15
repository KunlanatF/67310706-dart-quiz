final double vatRate = 0.07;
void main() {
    final String shopName = 'Dart Cafe';
    print('Shop Name: $shopName');
    print('VAT Rate: $vatRate');
}

List<String> menuTatal = ['เครื่อรื่องดื่ม, ของคาว, ของหวาน'];
print('จำนวนเมนูทั้งหมด: ${menu.length} รายการ');
Map<String, int> menu = {
    'ลาเต้': 55,
    'ข้าวผัด': 60,      
    'เย็นตาโฟ': 55,     
    'ข้าวกะเพราหมูสับ': 35,    
  };
  print('จำนวนเมนูทั้งหมด: ${menu.length} รายการ');
  String targetMenu = 'ข้าวผัด';
  print('ราคาของ $targetMenu: ${menu[targetMenu]} บาท');
 };