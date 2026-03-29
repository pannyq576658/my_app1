import 'dart:io';
import 'package:flutter/material.dart';
import 'UI.dart';
import 'textMove.dart';
import 'dart:async';
import '../models/menu_item.dart';
import '../models/order_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '點餐app',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 3, 113, 240),
        ),
      ),
      home: const MyHomePage(title: '王將點餐系統'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  double MainNoticeWidth = 1;
  double orderBtnWidth = 0;
  String orderHint = "您可以先按大分類，然後選喜歡的品項";
  bool isOrdering = true;
  int total = 0;
  int sec = 30;
  Timer? _timer;
  bool isCounting = false; // ⭐ 控制倒數是否進行
  // String Meal_categories = '招牌推薦';
  final List<String> Meal_categories_array = [
    '招牌推薦',
    '藥燉湯品',
    '精緻湯品',
    '米飯類',
    '麵食類',
    '會辣麵食',
    '其他單品',
    '小菜A',
    '小菜B/飲品',
    '',
  ];
  final List<MenuItem> menuItems = [
    MenuItem(name: '人氣推薦', image: 'meal.jpg', price: 700, type: '招牌推薦'),
    MenuItem(name: '雞肉類', image: '雞肉.jpg', price: 95, type: '招牌推薦'),
    MenuItem(name: '豬肉類', image: 'meal.jpg', price: 93, type: '招牌推薦'),
    MenuItem(name: '牛肉類', image: 'nood.jpg', price: 170, type: '招牌推薦'),
    MenuItem(name: '蔬菜類', image: 'meal.jpg', price: 50, type: '招牌推薦'),
    MenuItem(name: '湯品', image: 'meal.jpg', price: 40, type: '招牌推薦'),
    MenuItem(name: '炸物', image: 'meal.jpg', price: 100, type: '招牌推薦'),
    MenuItem(name: '飲料', image: '炒飯.jpg', price: 30, type: '招牌推薦'),
    MenuItem(name: '小菜', image: 'meal.jpg', price: 50, type: '招牌推薦'),
    MenuItem(name: '點心', image: 'meal.jpg', price: 50, type: '招牌推薦'),
    MenuItem(name: '冰淇淋', image: '冰淇淋.jpg', price: 35, type: '招牌推薦'),

    MenuItem(name: '暗黑料理', image: 'dark.jpg', price: 30, type: '招牌推薦'),
    MenuItem(name: '日式料理', image: 'meal.jpg', price: 160, type: '招牌推薦'),
    MenuItem(name: '藥燉排骨', image: 'meal.jpg', price: 150, type: '招牌推薦'),
    MenuItem(name: '炒飯', image: '炒飯.jpg', price: 70, type: '招牌推薦'),

    MenuItem(name: '日式料理', image: 'meal.jpg', price: 160, type: '藥燉湯品'),
    MenuItem(name: '藥燉排骨', image: 'meal.jpg', price: 150, type: '藥燉湯品'),
    MenuItem(name: '炒飯', image: '炒飯.jpg', price: 70, type: '藥燉湯品'),
    MenuItem(name: '雞肉類', image: '雞肉.jpg', price: 95, type: '藥燉湯品'),
    MenuItem(name: '豬肉類', image: 'meal.jpg', price: 93, type: '藥燉湯品'),

    MenuItem(name: '豬肉類', image: 'meal.jpg', price: 93, type: '精緻湯品'),
    MenuItem(name: '日式料理', image: 'meal.jpg', price: 160, type: '精緻湯品'),
    MenuItem(name: '藥燉排骨', image: 'meal.jpg', price: 150, type: '精緻湯品'),

    MenuItem(name: '日式料理', image: 'meal.jpg', price: 160, type: '米飯類'),
    MenuItem(name: '藥燉排骨', image: 'meal.jpg', price: 150, type: '米飯類'),
  ];
  final List<orderItem> orderItems = [];
  List<MenuItem> menuTypeItems = [];
  void _incrementCounter() {
    setState(() {
      _counter++;
      orderItems.add(orderItem(name: "雞腿飯", price: 85, qty: 1));
    });
  }

  @override
  void initState() {
    super.initState();
    // 一開始先顯示第一個分類
    final firstCategory = Meal_categories_array[0];
    menuTypeItems = menuItems
        .where((item) => item.type == firstCategory)
        .toList();
  }

  void startCountdown() {
    if (isCounting) return; // 避免重複啟動

    isCounting = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      setState(() {
        if (sec > 0) {
          sec--;
        } else {
          CancelPay();
          stopCountdown();
        }
      });
    });
  }

  void stopCountdown() {
    _timer?.cancel();
    _timer = null;

    setState(() {
      isCounting = false;
    });
  }

  void CancelPay() {
    isOrdering = true;
    MainNoticeWidth = 0.6;
    orderBtnWidth = 0.4;
    orderHint = '請繼續點餐，謝謝您! Next Step.';
    sec = 30;
    total = 0;
  }

  void CancelOrder() {
    orderItems.clear();
    MainNoticeWidth = 1;
    orderBtnWidth = 0;
    orderHint = "您可以先按大分類，然後選喜歡的品項";
    total = 0;
  }

  void CertainOrder() {
    isOrdering = false;
    MainNoticeWidth = 1;
    orderBtnWidth = 0;
    for (var item in orderItems) {
      total += item.subtotal;
    }
    orderHint = '請選擇支付方式，開始收款，謝謝您!';
  }

  void DialogShow(String msg) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: SizedBox(
            height: 30,
            child: Center(
              child: Text(
                msg,
                textAlign: TextAlign.center, // 水平置中
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<int?> showQuantityDialog(String MenuItemName) async {
    int quantity = 1;

    return await showDialog<int>(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: SizedBox(
            width: 250,
            child: StatefulBuilder(
              builder: (context, setState) {
                return Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        MenuItemName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: Text(
                              '數量',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          SizedBox(width: 100),
                          _circleBtn(
                            icon: Icons.remove,
                            onTap: quantity > 1
                                ? () => setState(() => quantity--)
                                : null,
                            color: Colors.orange,
                          ),

                          SizedBox(
                            width: 30,
                            child: Center(
                              child: Text(
                                '$quantity',
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),

                          _circleBtn(
                            icon: Icons.add,
                            onTap: () => setState(() => quantity++),
                            color: Colors.orange,
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,
                        height: 36,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context, quantity); // ⭐ 回傳
                          },
                          child: const Text('確定'),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _circleBtn({
    required IconData icon,
    VoidCallback? onTap,
    Color color = Colors.grey,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: onTap == null ? Colors.grey.shade300 : color.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: onTap == null ? Colors.grey : color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
        //toolbarHeight: 40,
      ),
      body: SafeArea(
        child: Column(
          //mainAxisAlignment: .center,
          mainAxisSize: MainAxisSize.min, // 👈 它是 MVP
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
              child: ListView.builder(
                itemCount: orderItems.length + 1, // +1 是表頭
                itemBuilder: (context, index) {
                  if (index == 0) {
                    // 📌 表頭 Row
                    return Container(
                      height: 25,
                      alignment: Alignment.center,
                      color: Colors.grey.shade300,
                      child: Row(
                        children: const [
                          Expanded(flex: 1, child: Text('#')),
                          Expanded(flex: 3, child: Text('品項')),
                          Expanded(flex: 2, child: Text('單價')),
                          Expanded(flex: 1, child: Text('數量')),
                          Expanded(flex: 2, child: Text('小計')),
                          Expanded(flex: 1, child: Text('選項')),
                          Expanded(flex: 1, child: Text('刪')),
                        ],
                      ),
                    );
                  }

                  // 📌 資料列
                  final item = orderItems[index - 1]; // 因為第0是表頭
                  return Container(
                    height: 25,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(flex: 1, child: Text('$index')),
                        Expanded(flex: 3, child: Text(item.name)),
                        Expanded(flex: 2, child: Text('${item.price}')),
                        Expanded(flex: 1, child: Text('${item.qty}')),
                        Expanded(flex: 2, child: Text('${item.subtotal}')),
                        Expanded(
                          flex: 1,
                          child: IconButton(
                            icon: Icon(Icons.check),
                            onPressed: () {},
                            iconSize: 16,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                orderItems.removeAt(index - 1);
                              });
                            },
                            iconSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width * MainNoticeWidth,
                  height: 43,
                  alignment: Alignment.center,
                  color: Colors.lightGreen,
                  child: Row(
                    //crossAxisAlignment:
                    // CrossAxisAlignment.stretch, // 👈 讓子元件撐滿高度
                    children: [
                      Expanded(
                        // flex: 7,
                        child: Label(
                          text: orderHint,
                          //backgroundColor: Colors.lightGreen,
                          style: TextStyle(fontSize: 14),
                          textOverflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  width: MediaQuery.of(context).size.width * orderBtnWidth,
                  height: 43,
                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch, // 👈 讓子元件撐滿高度
                    children: [
                      Expanded(
                        child: GradientExpandButton2(
                          onPressed: () {
                            setState(() {
                              CancelOrder();
                              DialogShow("已經清空了~~可以重新點餐了!!");
                            });
                          },
                          color1: const Color(0xFFFFBD6A), // 紫色漸層上
                          color2: const Color(0xFFF4A144),
                          hover_color1: const Color.fromARGB(
                            255,
                            235,
                            236,
                            128,
                          ), // 紫色漸層上
                          hover_color2: const Color.fromARGB(
                            255,
                            240,
                            187,
                            126,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'lib/images/x.png',
                                width: 15,
                                height: 20,
                              ),
                              const Text(
                                '取消重來',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 236, 3, 22),
                                ),
                              ),
                            ],
                          ),
                          border: Border.all(
                            color: Color.fromARGB(255, 52, 139, 221), // 藍框色
                            width: 2.5,
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      SizedBox(width: 2),
                      // 我點好了
                      Expanded(
                        child: GradientExpandButton2(
                          onPressed: () {
                            setState(() {
                              CertainOrder();
                              startCountdown();
                            });
                          },
                          color1: const Color(0xFF8E2DE2), // 紫色漸層上
                          color2: const Color.fromARGB(255, 243, 8, 184),
                          hover_color1: const Color.fromARGB(255, 16, 19, 43),
                          hover_color2: const Color.fromARGB(255, 250, 2, 2),
                          child: orderBtnWidth == 0
                              ? const SizedBox()
                              : BounceMove(
                                  speed: 1,
                                  content: coolText(text: "我點好了", fontSize: 13),
                                ),
                          hoverChild: BounceMove(
                            speed: 1,
                            content: coolText(
                              text: "我點好了",
                              fontSize: 13,
                              color: const Color.fromARGB(255, 230, 221, 198),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (isOrdering) ...[
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: Meal_categories_array.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5, // 一排 5 個
                  mainAxisExtent: 30,
                  crossAxisSpacing: 0,
                  mainAxisSpacing: 0,
                ),
                itemBuilder: (context, index) {
                  final Meal_categories = Meal_categories_array[index];

                  return paddingExpandButton(
                    onPressed: () {
                      setState(() {
                        menuTypeItems = menuItems
                            .where((item) => item.type == Meal_categories)
                            .toList();
                      });
                    },
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(Meal_categories, textAlign: TextAlign.center),
                    ),
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith<Color>((
                        Set<WidgetState> states,
                      ) {
                        if (states.contains(WidgetState.pressed) ||
                            states.contains(WidgetState.hovered)) {
                          return const Color.fromARGB(
                            255,
                            132,
                            245,
                            104,
                          ); // 按下時顏色
                        }
                        return const Color.fromARGB(255, 212, 248, 6); // 平常顏色
                      }),
                      foregroundColor: WidgetStateProperty.resolveWith<Color>((
                        Set<WidgetState> states,
                      ) {
                        if (states.contains(WidgetState.pressed) ||
                            states.contains(WidgetState.hovered)) {
                          return const Color.fromARGB(
                            255,
                            219,
                            6,
                            191,
                          ); // 按下時顏色
                        }
                        return const Color.fromARGB(255, 53, 54, 48); // 平常顏色
                      }),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      padding: WidgetStateProperty.all(EdgeInsets.zero),
                    ),
                  );
                },
              ),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: menuTypeItems.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5, // 一排 5 個
                  mainAxisExtent: 120, // 👈 每格高度 60
                  crossAxisSpacing: 0,
                  mainAxisSpacing: 0,
                ),
                itemBuilder: (context, index) {
                  final menu = menuTypeItems[index];
                  return ElevatedButton(
                    onPressed: () async {
                      final qty = await showQuantityDialog(menu.name);
                      if (qty == null) return;
                      setState(() {
                        final existIndex = orderItems.indexWhere(
                          (item) => item.name == menu.name,
                        );

                        if (existIndex != -1) {
                          orderItems[existIndex].qty += qty;
                        } else {
                          orderItems.add(
                            orderItem(
                              name: menu.name,
                              price: menu.price,
                              qty: qty,
                            ),
                          );

                          //print(context);
                        }
                        MainNoticeWidth = 0.6;
                        orderBtnWidth = 0.4;
                        orderHint = '請繼續點餐，謝謝您! Next Step.';
                      });
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith<Color>((
                        Set<WidgetState> states,
                      ) {
                        if (states.contains(WidgetState.pressed) ||
                            states.contains(WidgetState.hovered)) {
                          return const Color.fromARGB(
                            255,
                            170,
                            170,
                            159,
                          ); // 按下時顏色
                        }
                        return const Color.fromARGB(255, 250, 250, 250); // 平常顏色
                      }),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      padding: WidgetStateProperty.all(EdgeInsets.zero),
                    ),
                    child: Column(
                      children: [
                        Image.asset(
                          'lib/images/' + menu.image,
                          height: 85,
                          fit: BoxFit.cover,
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 6,
                                child: Text(
                                  menu.name,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 11),
                                ),
                              ),
                              Expanded(
                                flex: 4,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 1.5),
                                  child: Text(
                                    '\$${menu.price}',
                                    textAlign: TextAlign.right,
                                    style: TextStyle(fontSize: 11),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ] else ...[
              // BounceTextWidget(Width: 300, Speed: 7.0),
              /* Container(
                height: 30,
                alignment: Alignment.centerLeft,
                color: const Color.fromARGB(255, 245, 123, 9),
                child: Label(
                  text: "應付 Amount:\$ ${total} 請開始付款結帳,謝謝 Check out Please.",
                  //backgroundColor: Colors.lightGreen,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color.fromARGB(228, 5, 5, 236),
                    fontWeight: FontWeight.bold,
                  ),
                  textOverflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),*/
              Container(
                height: 35,
                alignment: Alignment.centerLeft,
                color: const Color.fromARGB(255, 245, 123, 9),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: RichText(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(228, 5, 5, 236), // 預設藍色
                    ),
                    children: [
                      const TextSpan(text: '應付 Amount: \$ '),
                      TextSpan(
                        text: '$total',
                        style: const TextStyle(
                          color: Color.fromARGB(221, 255, 255, 255), // ⭐ 中間金額顏色
                        ),
                      ),

                      const TextSpan(text: '    請開始付款結帳,謝謝 Check out Please.'),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: const Color(0xFFFFF3A0), // 淡黃色背景
                  padding: const EdgeInsets.only(top: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 250,
                        padding: const EdgeInsets.only(left: 50),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "應付金額：        ${total}",
                              style: TextStyle(
                                fontSize: 20,
                                color: Color.fromARGB(228, 5, 5, 236),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '已付金額：          0',
                              style: TextStyle(
                                fontSize: 20,
                                color: Color.fromARGB(228, 5, 5, 236),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '未付金額：        ${total}',
                              style: TextStyle(
                                fontSize: 20,
                                color: Color.fromARGB(228, 5, 5, 236),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        height: 40,
                        width: double.infinity,
                        color: const Color.fromARGB(255, 1, 240, 248),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 7,
                              child: Center(
                                child: Text(
                                  '請確認金額後操作',
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Center(
                                child: Text(
                                  '$sec 秒後取消',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Color.fromARGB(255, 6, 2, 243),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: GradientExpandButton2(
                                onPressed: () {
                                  setState(() {
                                    CancelPay();
                                    stopCountdown();
                                  });
                                },
                                color1: const Color(0xFFFFBD6A), // 紫色漸層上
                                color2: const Color(0xFFF4A144),
                                hover_color1: const Color.fromARGB(
                                  255,
                                  235,
                                  236,
                                  128,
                                ), // 紫色漸層上
                                hover_color2: const Color.fromARGB(
                                  255,
                                  240,
                                  187,
                                  126,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'lib/images/x.png',
                                      width: 15,
                                      height: 20,
                                    ),
                                    const Text(
                                      '取消',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: Color.fromARGB(255, 236, 3, 22),
                                      ),
                                    ),
                                  ],
                                ),
                                border: Border.all(
                                  color: Color.fromARGB(
                                    255,
                                    52,
                                    139,
                                    221,
                                  ), // 藍框色
                                  width: 2.5,
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            Expanded(flex: 3, child: Center()),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),

      /*floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,*/
    );
  }
}
