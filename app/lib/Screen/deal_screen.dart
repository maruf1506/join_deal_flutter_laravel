import 'package:flutter/material.dart';
import 'package:hashnex/Service/api_service.dart';

import '../Model/deal_model.dart';
import '../Model/success_model.dart';
import '../Widget/my_custom_toast.dart';
import '../Widget/my_deal.dart';
import '../constant.dart';

class DealScreen extends StatefulWidget {
  final int userId;

  DealScreen({required this.userId});

  @override
  State<DealScreen> createState() => _DealScreenState();
}

class _DealScreenState extends State<DealScreen> {
  late Future<List<Deal>> futureDeals;

  @override
  void initState() {
    super.initState();
    futureDeals = ApiService().fetchDeals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgMainColor,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          "Join Deal Task",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: bgMainColor,
      body: FutureBuilder<List<Deal>>(
        future: futureDeals,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No deals available"));
          } else {
            final deals = snapshot.data!;
            return ListView.builder(
              itemCount: deals.length,
              itemBuilder: (context, index) {
                return buildDealCard(deals[index], () async {
                  Success? success = await ApiService().deal_take(
                    widget.userId,
                    deals[index].id,
                  );
                  if(success != null){
                    if (success.status == 200) {
                      setState(() {
                        deals[index].joinedMembers++;
                      });
                      MyCustomToast.init(context).showToast(
                        message: success.message,
                        icon: Icons.info,
                        backgroundColor: Colors.green,
                      );
                    }else{
                      MyCustomToast.init(context).showToast(
                        message: success.message,
                        icon: Icons.error,
                        backgroundColor: Colors.red,
                      );
                    }
                  }
                },() async{
                  Success? success = await ApiService().deal_leave(
                    widget.userId,
                    deals[index].id,
                  );
                  if(success != null){
                    if (success.status == 200) {
                      setState(() {
                        deals[index].joinedMembers--;
                      });
                      MyCustomToast.init(context).showToast(
                        message: success.message,
                        icon: Icons.error_outline,
                        backgroundColor: Colors.red,
                      );
                    }
                  }
                });
              },
            );
          }
        },
      ),
    );
  }
}
