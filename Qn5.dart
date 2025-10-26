class Camera {
  int _id;
  String _brand;
  String _color;
  double _price;

  Camera(this._id, this._brand, this._color, this._price);

  int get id => _id;
  set id(int value) => _id = value;

  String get brand => _brand;
  set brand(String value) => _brand = value;

  String get color => _color;
  set color(String value) => _color = value;

  double get price => _price;
  set price(double value) => _price = value;
}

void main() {
  Camera cam1 = Camera(1, 'Canon', 'Black', 1200.0);
  Camera cam2 = Camera(2, 'Nikon', 'Silver', 1500.0);
  Camera cam3 = Camera(3, 'Sony', 'Red', 1800.0);

  List<Camera> cameras = [cam1, cam2, cam3];

  for (var cam in cameras) {
    print('ID: ${cam.id}, Brand: ${cam.brand}, Color: ${cam.color}, Price: \$${cam.price}');
  }
}
