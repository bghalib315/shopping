import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ourpro/AaddReceipt.dart';
import 'package:ourpro/add_customer.dart';
import 'package:ourpro/bloc/customer_bloc.dart';
import 'package:ourpro/bloc/receiptBloc.dart';
import 'package:ourpro/constants.dart';
import 'package:ourpro/data/state_types.dart';
import 'package:ourpro/helper/workmanager.dart';
import 'package:ourpro/widget/custombottom.dart';
import 'package:ourpro/widget/state_widget.dart';
import 'package:workmanager/workmanager.dart';

class ReceiptScreen extends StatefulWidget {
  ReceiptScreen({super.key});

  @override
  State<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends State<ReceiptScreen> {
  void _openAddCustomeroverlay() async {
    var res = await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewReceipt(),
    );
    setState(() {});
  }

  void _openUpdateCustomeroverlay(int id, String name) async {
    var res = await showModalBottomSheet(
      // isScrollControlled: true,
      context: context,
      builder: (ctx) => NewCustomer(id, name),
    );
    setState(() {});
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
      Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: true, // اجعلها false للإصدار النهائي
  );
  Workmanager().registerPeriodicTask(
    "syncTask",
    "syncReceipts",
    frequency: const Duration(minutes: 5), // أقل مدة هي 15 دقيقة
    constraints: Constraints(
      networkType: NetworkType.connected, // يعمل فقط عند توفر الإنترنت
    ),
  );
  }

  @override
  Widget build(BuildContext context) {
    var _bloc = context.read<ReceptBloc>();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xff1A1F71),
            actions: [
              IconButton(
                onPressed: _openAddCustomeroverlay,
                icon: const Icon(Icons.add),
                color: Colors.white,
              )
            ],
            title: Text(
              'عمليات الدفع',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium!
                  .copyWith(color: Colors.white),
            ),
            // bottom: TabBar(tabs: [
            //   Tab(
            //     child: IconButton(
            //       icon: const Icon(Icons.home),
            //       color: Colors.white,
            //       onPressed: () async {
            //         var res =
            //             await Navigator.pushReplacementNamed(context, "/home");
            //         print("=========== RES: ${res}");
            //       },
            //     ),
            //   ),
            //   Tab(
            //     child: IconButton(
            //       icon: const Icon(Icons.production_quantity_limits_sharp),
            //       color: Colors.white,
            //       onPressed: () async {
            //         var res = await Navigator.pushReplacementNamed(
            //             context, "/product_screen");
            //         print("=========== RES: ${res}");
            //       },
            //     ),
            //   ),
            //   Tab(
            //     child: IconButton(
            //       icon: const Icon(Icons.shopping_basket),
            //       color: Colors.white,
            //       onPressed: () async {
            //         var res = await Navigator.pushReplacementNamed(
            //             context, "/order_screen");
            //         print("=========== RES: ${res}");
            //       },
            //     ),
            //   ),
            // ]),
          ),
          body: BlocBuilder<ReceptBloc, ReceiptState>(
            builder: (context, state) {
              switch (state.currentState) {
                case StateTypes.loading:
                  {
                    return loading(context);
                  }
                  break;

                case StateTypes.loaded:
                  {
                    return ListView.builder(
                      itemCount: state.items.length,
                      itemBuilder: (ctx, index) => Card(
                        shadowColor: KPrimaryColor,
                        elevation: 5,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 16,
                          ),
                          child: ListTile(
                            leading: Icon(Icons.receipt),
                            title: Text(
                              "${state.items[index].customer_name!}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                            subtitle: Text(
                                      "${state.items[index].date!.year}-${state.items[index].date!.month}-${state.items[index].date!.day} ${state.items[index].date!.hour}:${state.items[index].date!.minute}",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10),
                                    ),
                            trailing: Text("${state.items[index].status}"),
                             
                            
                          ),
                        ),
                      ),
                    );
                  }
                  break;

                case StateTypes.error:
                  {
                    return error(context, state.error.toString());
                  }
                  break;

                case StateTypes.submitting:
                  {
                    return submitting(context);
                  }
                  break;

                case StateTypes.submitted:
                  {
                    final String? messsage;
                    if (state.isUpdate!) {
                      messsage = "تم التحديث بنجاح";
                    } else if (state.isDelet!) {
                      messsage = "تم الحذف بنجاح";
                    } else {
                      messsage = "تمت الاضافة بنجاح";
                    }
                    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(messsage!)));
                    });
                    _bloc.add(ReceptLoadData());
                    return const SizedBox();
                  }
                  break;
                default:
                  {
                    return defaultState(context);
                  }
              }
            },
          ),
          bottomNavigationBar: CustomBottomNavigationBar(
            selectPage: 'payment',
          ),
        ),
      ),
    );
  }
}
