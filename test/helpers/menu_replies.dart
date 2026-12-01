const categoriesReply = '''
{
  "data": {
    "categories": [
      {"categoryId": 9, "categoryName": "General", "arabicName": "",
       "imageUrl": "", "colorCode": "blue"},
      {"categoryId": 2, "categoryName": "Juice", "arabicName": "عصير",
       "imageUrl": "", "colorCode": "red"}
    ]
  },
  "isSuccess": true
}
''';

const productsReply = '''
{
  "data": [
    {"productId": 7, "productName": "Cola ", "arabicName": "",
     "imageUrl": "http://server.test/cola.jpg", "colorCode": "#49293e",
     "vatId": 1, "vatValue": 10, "price": 0.2, "isLocked": false},
    {"productId": 8, "productName": "Tea", "arabicName": "شاي",
     "imageUrl": null, "colorCode": "#49293e",
     "vatId": 1, "vatValue": 10, "price": 1, "isLocked": true}
  ],
  "isSuccess": true
}
''';
