import 'package:flutter/material.dart';

class TestWidgetScreen extends StatefulWidget {
  // UpperCamelCase

  // method -> lowerCamelCase
  const TestWidgetScreen({super.key});

  @override
  State<TestWidgetScreen> createState() => _TestWidgetScreenState();
}

class _TestWidgetScreenState extends State<TestWidgetScreen> {
  double logoSize = 50;
  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  String? _emailError;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // override for configuration
      // split the screen
      appBar: AppBar(
        title: Text(
          'Splash Screen',
          style: TextStyle(
            fontSize: 20.1,
            color: Colors.red,
            fontWeight: FontWeight.bold,
            letterSpacing: 0,
            wordSpacing: 0,
            backgroundColor: Colors.transparent,
            decoration: TextDecoration.underline,
            decorationColor: Colors.red,
            decorationThickness: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff5648c7),
        leading: Icon(Icons.add),
        actions: [
          Icon(Icons.login, color: Colors.red, size: 28),
          SizedBox(width: 20), // space , resizing
        ],
        elevation: 4,
        shadowColor: Color(0xff5648c7),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            SizedBox(height: 20),
            TextFormField(
              controller: _emailController,
              focusNode: _emailFocus,
              readOnly: false,
              obscureText: false,
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.text,
              onTap: () {
                print('on tap called');
              },
              onFieldSubmitted: (value) {
                print('onFieldSubmitted $value');
              },
              onEditingComplete: () {
                print('onEditingComplete');
                _emailFocus.unfocus();
              },
              onTapOutside: (v) {
                print('onTapOutside');
              },
              onChanged: (value) {
                print('onChanged $value');
              },
              decoration: InputDecoration(
                border: buildOutlineInputBorder(),
                focusedBorder: buildOutlineInputBorder(
                  borderColor: Colors.yellow,
                ),
                disabledBorder: buildOutlineInputBorder(
                  borderColor: Colors.grey,
                ),
                enabledBorder: buildOutlineInputBorder(
                  borderColor: Colors.blue,
                ),
                errorBorder: buildOutlineInputBorder(borderColor: Colors.red),
                focusedErrorBorder: buildOutlineInputBorder(
                  borderColor: Colors.redAccent,
                ),
                enabled: true,
                fillColor: Colors.grey.shade200,
                filled: false,
                labelText: 'Email',
                hintText: 'Anas@gmail.com',
                errorText: _emailError,
                labelStyle: TextStyle(color: Colors.red),
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Colors.brown.shade300,
                ),
                prefixIcon: Icon(Icons.email, color: Colors.red),
                suffixIcon: Transform.scale(
                  child: Image.asset('assets/store (1).png'),
                  scale: 2,
                ),
                icon: Icon(Icons.star),

                // label: Icon(Icons.ac_unit_outlined),
              ),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // step validation
                setState(() {
                  _emailError = null;
                  if (_emailController.text.isEmpty) {
                    _emailError = 'This field is required';
                    return;
                  }
                  if (!_emailController.text.contains('@')) {
                    _emailError = 'Please check your email format';
                    return;
                  }
                  print('success'); // navigate
                });
              },
              child: Text('login'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(height: 100, color: Colors.red),
    ); // widgets in general , attributes , build screen , capital letter  Text Icon Column Row Expanded
  }

  OutlineInputBorder buildOutlineInputBorder({
    Color borderColor = Colors.blue,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: borderColor),
    );
  }

  Container buildContainer(BuildContext context) {
    return Container(
      color: Colors.white, // height 100%
      width: MediaQuery.of(context).size.width,
      child: SingleChildScrollView(
        child: Column(
          // layout widget
          mainAxisAlignment: MainAxisAlignment.center, // vertical
          crossAxisAlignment: CrossAxisAlignment.center, // horizontal
          mainAxisSize: MainAxisSize.max, // Column (body) min size
          children: [
            // SizedBox(height: 40), // white space , resizing
            Text('Anas'),
            Icon(Icons.add),
            // SizedBox(height: 20),
            SizedBox(
              height: 47,
              width: MediaQuery.of(context).size.width * 0.7,
              child: ElevatedButton(
                onPressed: () {
                  if (logoSize == 50) {
                    logoSize = 130;
                  } else {
                    logoSize = 50;
                  }
                  setState(() {});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  shadowColor: Colors.blue,
                  elevation: 4,
                  enableFeedback: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: Colors.white, width: 1),
                  ),
                ),
                child: Text(
                  'press me!!',
                  style: TextStyle(color: Colors.white),
                ),
              ), // responsive
            ),
            Icon(Icons.ac_unit, size: 100),
            Text('asdasasd'),
            SizedBox(
              height: 100,
              child: Row(
                // by default full width  -> control width height
                mainAxisAlignment: MainAxisAlignment.spaceAround, // horizontal
                crossAxisAlignment: CrossAxisAlignment.center, // vertical
                children: [
                  Icon(Icons.add),
                  Icon(Icons.remove),
                  Icon(Icons.ac_unit_outlined),
                ],
              ),
            ),
            FlutterLogo(
              // ctrl + s hot reload
              size: logoSize,
              curve: Curves.easeInOutCubicEmphasized,
              duration: Duration(seconds: 6),
            ),
            Container(
              height: 100,
              width: MediaQuery.of(
                context,
              ).size.width, // match parent  fixed value
              decoration: BoxDecoration(
                color: Colors.brown,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.yellow, width: 2),
                shape: BoxShape.rectangle,
                gradient: LinearGradient(
                  colors: [Colors.red, Colors.redAccent, Colors.orange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // wrap content , dynamic value
                  Icon(Icons.ac_unit, color: Colors.white),
                  Icon(Icons.ac_unit, color: Colors.white),
                  Icon(Icons.ac_unit, color: Colors.white),
                  Icon(Icons.ac_unit, color: Colors.white),
                ],
              ),
            ),
            // Image.asset('assets/abdoun.jpeg',),
            // Image.asset('assets/amman-big-grid.jpg',),
            Image.network(
              'https://www.abdoun.com.jo/public/assets/web/images/amman-big-grid.jpg',
            ),
            // height width , child (wrap content)
          ],
        ),
      ),
    );
  }

  void onPressed() {
    print('anas rasheed');
    print('Step by step academy');
    print('Flutter Workshop');
  }
}
