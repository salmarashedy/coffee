import 'package:flutter/material.dart';
import 'core/colors_manager.dart';

import 'core/txt_style.dart';
class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  double get totalPrice => quantity * unitPrice;
  double get grandTotal => totalPrice + deliveryFee;
  int quantity = 1;
  double unitPrice = 4.53;
  double deliveryFee = 1.0;
  bool isDeliver = true;
  bool isPickUp = false;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Stack(
        children: [
          //layer >> 1 order detail -----------------------------------------------------LY1
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35,vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 40,
                ),
                //Section >> 1  Order title -------------------------------------------- SEC1
                Row(
                  children: [
                    IconButton(onPressed:() {
                      Navigator.pop(context);
                    }, icon: Icon(Icons.arrow_back_ios),),
                    SizedBox(
                      width: 105,
                    ),
                    Text("Order",style: TxtStyle.font600Size18Black),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                //Section >> 2  order type ---------------------------------------------- SEC2
                Center(
                  child: Container(
                    height: 48,
                    width: 350,
                    decoration: BoxDecoration(
                      color: ColorsManager.whiteGrey,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child:
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            child: Container(
                              height: 40,
                              width: 160,
                              decoration: BoxDecoration(
                                color: isDeliver == true ? ColorsManager.brown : ColorsManager.whiteGrey,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(child: Text("Deliver",style: isDeliver == true ? TxtStyle.font600ize16White : TxtStyle.font400size16Black,)),
                            ),
                            onTap: (){
                              isDeliver = true;
                              isPickUp = false;
                              setState(() {});
                            },
                          ),
                          InkWell(
                            child: Container(
                              height: 40,
                              width: 160,
                              decoration: BoxDecoration(
                                color: isPickUp == true ? ColorsManager.brown : ColorsManager.whiteGrey,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(child: Text("Pick Up",style: isPickUp == true ? TxtStyle.font600ize16White : TxtStyle.font400size16Black,)),
                            ),
                            onTap: (){
                              isDeliver = false;
                              isPickUp = true;
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                //Section >> 3  order details ------------------------------------------- SEC3
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Delivery Address", style: TxtStyle.font600Size16Black,),
                      SizedBox(
                        height: 10,
                      ),
                      Text("Jl. Kpg Sutoyo", style: TxtStyle.font600size14Black,),
                      SizedBox(
                        height: 10,
                      ),
                      Text("Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.", style: TxtStyle.font400size12GreyBlack,),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Container(
                            height: 27,
                            width: 125,
                            decoration: BoxDecoration(
                              color: ColorsManager.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: ColorsManager.borderWhite,width: 1.5),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/icons/edit_address.png"),
                                SizedBox(
                                  width: 5,
                                ),
                                Text("Edit Address", style: TxtStyle.font400size12Black,),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                            height: 27,
                            width: 110,
                            decoration: BoxDecoration(
                              color: ColorsManager.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: ColorsManager.borderWhite,width: 1.5),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/icons/add_note.png"),
                                SizedBox(
                                  width: 5,
                                ),
                                Text("Add Note", style: TxtStyle.font400size12Black,),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Divider(),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                //Section >> 4  order counter -------------------------------------------- SEC4
                SizedBox(
                  height: 60,
                  width: 350,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset("assets/images/product_detail.png"),
                      SizedBox(
                        width: 30,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Text("Cappuccino", style: TxtStyle.font600Size16Black,),
                          SizedBox( height: 3),
                          Text("with Chocolate", style: TxtStyle.font400Size12grey,),
                        ],
                      ),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Row(
                          children: [
                            InkWell(
                                onTap: (){
                                  if (quantity > 1) {
                                    setState(() {
                                      quantity--;
                                    });
                                  }
                                },
                                child: Image.asset("assets/icons/minus_icon.png")),
                            SizedBox(width: 20),
                            Text("$quantity", style: TxtStyle.font600Size16Black,),
                            SizedBox(width: 20),
                            InkWell(
                                onTap: (){
                                  setState(() {
                                    quantity++;
                                  });
                                },
                                child: Image.asset("assets/icons/plus_icon.png")),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 55,
                ),
                //Section >> 5  discount option ------------------------------------------ SEC5
                Container(
                  width: 350,
                  height: 51,
                  decoration: BoxDecoration(
                    color: ColorsManager.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: ColorsManager.moreOverWhiteGrey,width: 1.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset("assets/icons/discount_icon.png"),
                        SizedBox(
                          width: 15,
                        ),
                        Text("1 Discount is applied", style: TxtStyle.font600size14Black,),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                //Section >> 6  payment summary ------------------------------------------ SEC6
                Text("Payment Summary",
                  style: TxtStyle.font600Size16Black,),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Price", style: TxtStyle.font400Size14Black,),
                    Text("\$ ${totalPrice.toStringAsFixed(2)}", style: TxtStyle.font600size14Black,),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Text("Delivery Fees", style: TxtStyle.font400Size14Black,),
                    Spacer(),
                    Text("\$ 2.00", style: TxtStyle.font600size14Black.copyWith(
                      color: ColorsManager.grey,
                      decoration: TextDecoration.lineThrough,
                    )),
                    SizedBox(width: 10,),
                    Text("\$ 1.00", style: TxtStyle.font600size14Black,),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Divider(),
                SizedBox(
                  height: 10,
                ),
                //Section >> 7  total payment ------------------------------------------ SEC7
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total Payment",style: TxtStyle.font400Size14Black,),
                    Text("\$ ${grandTotal.toStringAsFixed(2)}", style: TxtStyle.font600size14Black,),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Divider(),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Image.asset("assets/icons/moneys_icon.png"),
                    SizedBox(
                      width: 20,
                    ),
                    Container(
                      width: 51,
                      height: 24,
                      decoration: BoxDecoration(
                        color: ColorsManager.brown,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(child: Text("Cash", style: TxtStyle.font400ize12White,)),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Text("\$ ${grandTotal.toStringAsFixed(2)}", style: TxtStyle.font600size14Black),
                    Spacer(),
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: ColorsManager.greyBlack,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(child: Icon(Icons.more_horiz,color: ColorsManager.white,)),
                    ),

                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Container(
                  width: 375,
                  height: 55,
                  decoration: BoxDecoration(
                    color: ColorsManager.brown,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(child: Text("Order", style: TxtStyle.font600ize16White,)),
                ),
              ],
            ),
          ),
          //layer >> 2 divider -----------------------------------------------------------LY2
          Center(
            child: Divider(
              color: ColorsManager.moreOverBlackGrey,
              thickness: 3,
            ),
          ),
        ],
      ),
    );
  }
}