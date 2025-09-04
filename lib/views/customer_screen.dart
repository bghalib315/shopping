import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ourpro/add_customer.dart';
import 'package:ourpro/bloc/customer_bloc.dart';
import 'package:ourpro/data/state_types.dart';
import 'package:ourpro/widget/custombottom.dart';
import 'package:ourpro/widget/state_widget.dart';

class CustomerScreen extends StatefulWidget {
  CustomerScreen({super.key});

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  _DeleteCustomer(BuildContext context, int id) {
    var _bloc = context.read<customerBloc>();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          title: Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Theme.of(context).colorScheme.error,
              ),
              SizedBox(width: 8),
              Text(
                'حذف عميل ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Container(
            constraints: const BoxConstraints(
              minWidth: 100,
              maxWidth: 300,
              maxHeight: 150,
              minHeight: 50,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.delete_forever,
                  size: 50,
                  color: Theme.of(context).colorScheme.error,
                ),
                SizedBox(height: 16),
                Text(
                  'هل أنت متأكد أنك تريد حذف هذا العميل؟',
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'تراجع',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Color(0xff1A1F71),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onPressed: () {
                _bloc.add(deleteCustomer(id));
                Navigator.of(context).pop();
              },
              child: Text(
                'تأكيد',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Theme.of(context).colorScheme.onError,
                ),
              ),
            ),
          ],
          actionsAlignment: MainAxisAlignment.spaceEvenly,
        );
      },
    );
  }

  void _openAddCustomeroverlay() async {
    var res = await showModalBottomSheet(
      // isScrollControlled: true,
      context: context,
      builder: (ctx) => NewCustomer(0, ''),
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
  Widget build(BuildContext context) {
    var _bloc = context.read<customerBloc>();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: _openAddCustomeroverlay,
                icon: const Icon(Icons.add),
                color: Colors.white,
              )
            ],
            title: Text(
              'العملاء',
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
          body: BlocBuilder<customerBloc, CustomerState>(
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
                        child: state.items.isEmpty
                            ? Center(
                                child: Text(
                                'لا يوجد بيانات',
                                style: TextStyle(
                                    color: Color(0xff1A1F71), fontSize: 14),
                              ))
                            : Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          "${state.items[index].Name}",
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18),
                                        ),
                                        const Spacer(),
                                        IconButton(
                                          icon: const Icon(Icons.delete),
                                          onPressed: () {
                                            _DeleteCustomer(context,
                                                state.items![index].id!);
                                          },
                                        ),
                                        const SizedBox(
                                          width: 6,
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.edit),
                                          onPressed: () {
                                            _openUpdateCustomeroverlay(
                                              state.items[index].id!,
                                              state.items[index].Name!,
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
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
                    _bloc.add(CustomerLoadData());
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
           bottomNavigationBar: CustomBottomNavigationBar(selectPage: 'customer',),
        ),
      ),
    );
  }
}
