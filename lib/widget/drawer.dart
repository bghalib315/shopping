import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:ourpro/constants.dart';
import 'package:ourpro/login.dart';


class draw extends StatelessWidget {
  const draw({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xff1A1F71),
              // image: DecorationImage(image:AssetImage("assets/images/20.jpg"),
              // alignment: Alignment.topRight,),
            ),
            accountName: Text(
              textStorage.instance.user_name,
            ),
            accountEmail: Text(
              textStorage.instance.user_name + "@gmail.com",
            ),
            currentAccountPicture: Image.asset("assets/images/20.jpg"),
          ),
          //  ListTile(
          //   focusColor: Color.fromRGBO(236, 200, 193, 1),
          //   leading: Icon(Icons.home),
          //   title: Text('Home Page'),
          //   subtitle: Text('the main page'),
          //   onTap: () async{
          //     var res =
          //               await Navigator.pushReplacementNamed(context, "/home");
          //           print("=========== RES: ${res}");
          //   },
          // ),

          ListTile(
            leading: const Icon(
              Icons.dashboard_customize,
            ),
            title: Text(
              'العملاء',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              'خدمات العملاء',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            onTap: () async {
              var res = await Navigator.pushReplacementNamed(context, "/customer_screen");
             
            },
          ),
          const Divider(),
          ListTile(
            focusColor: const Color.fromRGBO(236, 200, 193, 1),
            leading: const Icon(Icons.home),
            title: Text(
              'المنتجات',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              'الاصناف المتوفرة',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            onTap: () async {
              var res = await Navigator.pushReplacementNamed(context, "/customer_screen");
              print("=========== RES: ${res}");
            },
          ),
          const Divider(),
           ListTile(
            focusColor: const Color.fromRGBO(236, 200, 193, 1),
            leading: const Icon(Icons.home),
            title: Text(
              'الطلبيات',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              'طلبيات العملاء',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            onTap: () async {
              var res = await Navigator.pushReplacementNamed(context, "/ReceiptScreen");
              print("=========== RES: ${res}");
            },
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.exit_to_app_outlined),
            title: Text(
              'مغادرة التطبيق',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            onTap: () {
              SystemNavigator.pop();
            },
          ),

          const Divider(),
        ],
      ),
    );
  }
}
