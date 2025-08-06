// // ignore_for_file: file_names, must_be_immutable, avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables

// import 'package:admin_panel/screens/check-single-order-screen.dart';
// import 'package:admin_panel/utils/app-constant.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../models/order-model.dart';

// class SpecificCustomerOrderScreen extends StatelessWidget {
//   String docId;
//   String customerName;
//   SpecificCustomerOrderScreen({
//     super.key,
//     required this.docId,
//     required this.customerName,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppConstant.appMainColor,
//         title: Text(customerName),
//       ),
//       body: FutureBuilder(
//         future: FirebaseFirestore.instance
//             .collection('orders')
//             .doc(docId)
//             .collection('confirmOrders')
//             .orderBy('createdAt', descending: true)
//             .get(),
//         builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
//           if (snapshot.hasError) {
//             return Container(
//               child: const Center(
//                 child: Text('Error occurred while fetching orders!'),
//               ),
//             );
//           }
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Container(
//               child: const Center(child: CupertinoActivityIndicator()),
//             );
//           }
//           if (snapshot.data!.docs.isEmpty) {
//             return Container(
//               child: const Center(child: Text('No orders found!')),
//             );
//           }

//           if (snapshot.data != null) {
//             return ListView.builder(
//               shrinkWrap: true,
//               physics: const BouncingScrollPhysics(),
//               itemCount: snapshot.data!.docs.length,
//               itemBuilder: (context, index) {
//                 final data = snapshot.data!.docs[index];
//                 String orderDocId = data.id;
//                 OrderModel orderModel = OrderModel(
//                   categoriesId: data['categoryId'],
//                   categoryName: data['categoryName'],
//                   createdAt: data['createdAt'],
//                   customerAddress: data['customerAddress'],
//                   customerDeviceToken: data['customerDeviceToken'],
//                   customerId: data['customerId'],
//                   customerName: data['customerName'],
//                   customerPhone: data['customerPhone'],
//                   deliveryTime: data['deliveryTime'],
//                   fullPrice: data['fullPrice'],
//                   isSale: data['isSale'],
//                   productDescription: data['productDescription'],
//                   productId: data['productId'],
//                   productImages: data['productImages'],
//                   productName: data['productName'],
//                   productQuantity: data['productQuantity'],
//                   productTotalPrice: data['productTotalPrice'],
//                   salePrice: data['salePrice'],
//                   status: data['status'],
//                   updatedAt: data['updatedAt'],
//                 );

//                 return Card(
//                   elevation: 5,
//                   child: ListTile(
//                     onTap: () => Get.to(
//                       () => CheckSingleOrderScreen(
//                         docId: snapshot.data!.docs[index].id,
//                         orderModel: orderModel,
//                       ),
//                     ),
//                     leading: CircleAvatar(
//                       backgroundColor: AppConstant.appScendoryColor,
//                       child: Text(orderModel.customerName[0]),
//                     ),
//                     title: Text(data['customerName']),
//                     subtitle: Text(orderModel.productName),
//                     trailing: InkWell(
//                       onTap: () {
//                         showBottomSheet(
//                           userDocId: docId,
//                           orderModel: orderModel,
//                           orderDocId: orderDocId,
//                         );
//                       },
//                       child: Icon(Icons.more_vert),
//                     ),
//                   ),
//                 );
//               },
//             );
//           }

//           return Container();
//         },
//       ),
//     );
//   }

//   void showBottomSheet({
//     required String userDocId,
//     required OrderModel orderModel,
//     required String orderDocId,
//   }) {
//     Get.bottomSheet(
//       Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20.0),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: ElevatedButton(
//                     onPressed: () async {
//                       await FirebaseFirestore.instance
//                           .collection('orders')
//                           .doc(userDocId)
//                           .collection('confirmOrders')
//                           .doc(orderDocId)
//                           .update({'status': false});
//                     },
//                     child: Text('Pending'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: ElevatedButton(
//                     onPressed: () async {
//                       await FirebaseFirestore.instance
//                           .collection('orders')
//                           .doc(userDocId)
//                           .collection('confirmOrders')
//                           .doc(orderDocId)
//                           .update({'status': true});
//                     },
//                     child: Text('Delivered'),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// ignore_for_file: file_names, must_be_immutable, avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:admin_panel/screens/check-single-order-screen.dart';
import 'package:admin_panel/utils/app-constant.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/order-model.dart';

class SpecificCustomerOrderScreen extends StatelessWidget {
  String docId;
  String customerName;
  SpecificCustomerOrderScreen({
    super.key,
    required this.docId,
    required this.customerName,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstant.appMainColor,
        title: Text(
          customerName,
          style: TextStyle(fontSize: mediaQuery.size.width * 0.045),
        ),
      ),
      body: FutureBuilder(
        future: FirebaseFirestore.instance
            .collection('orders')
            .doc(docId)
            .collection('confirmOrders')
            .orderBy('createdAt', descending: true)
            .get(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error occurred while fetching orders!',
                style: TextStyle(fontSize: mediaQuery.size.width * 0.04),
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CupertinoActivityIndicator());
          }
          if (snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                'No orders found!',
                style: TextStyle(fontSize: mediaQuery.size.width * 0.04),
              ),
            );
          }

          if (snapshot.data != null) {
            return ListView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final data = snapshot.data!.docs[index];
                String orderDocId = data.id;

                OrderModel orderModel = OrderModel(
                  categoriesId: data['categoryId'],
                  categoryName: data['categoryName'],
                  createdAt: data['createdAt'],
                  customerAddress: data['customerAddress'],
                  customerDeviceToken: data['customerDeviceToken'],
                  customerId: data['customerId'],
                  customerName: data['customerName'],
                  customerPhone: data['customerPhone'],
                  deliveryTime: data['deliveryTime'],
                  fullPrice: data['fullPrice'],
                  isSale: data['isSale'],
                  productDescription: data['productDescription'],
                  productId: data['productId'],
                  productImages: data['productImages'],
                  productName: data['productName'],
                  productQuantity: data['productQuantity'],
                  productTotalPrice: data['productTotalPrice'],
                  salePrice: data['salePrice'],
                  status: data['status'],
                  updatedAt: data['updatedAt'],
                );

                return Card(
                  elevation: 5,
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: mediaQuery.size.width * 0.04,
                      vertical: mediaQuery.size.height * 0.01,
                    ),
                    onTap: () => Get.to(
                      () => CheckSingleOrderScreen(
                        docId: snapshot.data!.docs[index].id,
                        orderModel: orderModel,
                      ),
                    ),
                    leading: CircleAvatar(
                      backgroundColor: AppConstant.appScendoryColor,
                      child: Text(orderModel.customerName[0]),
                    ),
                    title: Text(
                      data['customerName'],
                      style: TextStyle(fontSize: mediaQuery.size.width * 0.04),
                    ),
                    subtitle: Text(
                      orderModel.productName,
                      style: TextStyle(fontSize: mediaQuery.size.width * 0.035),
                    ),
                    trailing: InkWell(
                      onTap: () {
                        showBottomSheet(
                          context: context,
                          userDocId: docId,
                          orderModel: orderModel,
                          orderDocId: orderDocId,
                          mediaQuery: mediaQuery,
                        );
                      },
                      child: Icon(Icons.more_vert),
                    ),
                  ),
                );
              },
            );
          }

          return SizedBox();
        },
      ),
    );
  }

  void showBottomSheet({
    required BuildContext context,
    required String userDocId,
    required OrderModel orderModel,
    required String orderDocId,
    required MediaQueryData mediaQuery,
  }) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(mediaQuery.size.width * 0.05),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
        ),
        child: Wrap(
          children: [
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      await FirebaseFirestore.instance
                          .collection('orders')
                          .doc(userDocId)
                          .collection('confirmOrders')
                          .doc(orderDocId)
                          .update({'status': false});
                      Get.back();
                    },
                    child: Text('Pending'),
                  ),
                  SizedBox(width: mediaQuery.size.width * 0.05),
                  ElevatedButton(
                    onPressed: () async {
                      await FirebaseFirestore.instance
                          .collection('orders')
                          .doc(userDocId)
                          .collection('confirmOrders')
                          .doc(orderDocId)
                          .update({'status': true});
                      Get.back();
                    },
                    child: Text('Delivered'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
