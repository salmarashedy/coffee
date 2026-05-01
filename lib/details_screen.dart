import 'package:flutter/material.dart';
import 'package:rich_readmore/rich_readmore.dart';
import 'core/colors_manager.dart';
import 'core/txt_style.dart';
import 'core/txt_style.dart';
import 'order_screen.dart';
class DetailsScreean extends StatefulWidget {
  const DetailsScreean({super.key});

  @override
  State<DetailsScreean> createState() => _DetailsScreeanState();
}

class _DetailsScreeanState extends State<DetailsScreean> {
  bool isFav = false;
  bool isS = true;
  bool isM = false;
  bool isL = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 30,
          ),
          //Row --------------------------------RW1
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon: Icon(Icons.arrow_back_ios),),
                Text("Detail",
                    style: TxtStyle.font600Size16Black),
                IconButton(onPressed: (){
                  isFav = !isFav;
                  setState(() {});
                }, icon: isFav == false ? Icon(Icons.favorite_border) : Icon(Icons.favorite,color: ColorsManager.brown,)),
              ],
            ),
          ),
          SizedBox(
            height: 12,
          ),
          //Column -----------------------------CL1
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/images/cofee_detail.png"),
                SizedBox(
                  height: 10,
                ),
                Text("Cappuccino",
                    style: TxtStyle.font600Size20Black),
                Text("with Chocolate",
                    style: TxtStyle.font400Size12grey),
                SizedBox(
                  height: 12,
                ),
                Row(
                  spacing: 6,
                  children: [
                    Icon(Icons.star,color: Colors.amber,),
                    Text("4.8",
                        style: TxtStyle.font600Size16Black),
                    Text("(230)",
                        style: TxtStyle.font400Size12grey),
                    Spacer(),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: ColorsManager.lightBrown,
                      ),
                      child: Image.asset("assets/logos/bean.png"),
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: ColorsManager.lightBrown,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Image.asset("assets/logos/milk.png"),
                    ),
                  ],
                ),
                SizedBox(
                  height:20,
                ),
                Text("Description",
                    style: TxtStyle.font600Size16Black),
                SizedBox(
                  height: 15,
                ),
                RichReadMoreText.fromString(
                  text: "A cappuccino is a traditional Italian coffee drink, typically measuring around 150 ml (5 oz) in total volume. It is made using 25 ml of espresso as the base, combined with approximately 85 ml of fresh, steamed milk, and finished with a layer of thick, velvety milk foam on top.",
                  textStyle: TextStyle(
                      color: ColorsManager.grey),
                  settings: LengthModeSettings(
                    trimLength: 70,
                    trimCollapsedText: "Read More",
                    trimExpandedText: "Show Less",
                    onPressReadMore: () {
                      /// specific method to be called on press to show more
                    },
                    onPressReadLess: () {
                      /// specific method to be called on press to show less
                    },
                    lessStyle: TextStyle(color: ColorsManager.brown),
                    moreStyle: TextStyle(color: ColorsManager.brown),
                  ),
                ),
                SizedBox(
                  height: 40,
                ),

                Text("Size",
                    style: TxtStyle.font600Size16Black),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      child: Container(
                        width: 96,
                        height: 43,
                        decoration: BoxDecoration(
                          color:isS == true ?ColorsManager.pressWhite : ColorsManager.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color:  isS == true ?ColorsManager.brown : ColorsManager.borderWhite,width: 1.5),
                        ),
                        child: Center(child: Text("S",style: TxtStyle.font400Size14Black,)),
                      ),
                      onTap: (){
                        isS = true;
                        isM = false;
                        isL = false;
                        setState(() {});
                      },
                    ),
                    InkWell(
                      child: Container(
                        width: 96,
                        height: 43,
                        decoration: BoxDecoration(
                          color: isM == true ? ColorsManager.pressWhite : ColorsManager.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isM == true ? ColorsManager.brown : ColorsManager.borderWhite,width: 1.5),
                        ),
                        child: Center(child: Text("M",style: TxtStyle.font400Size14Black,)),
                      ),
                      onTap: (){
                        isM = true;
                        isS = false;
                        isL = false;
                        setState(() {});
                      },
                    ),
                    InkWell(
                      child: Container(
                        width: 96,
                        height: 43,
                        decoration: BoxDecoration(
                          color: isL == true ? ColorsManager.pressWhite : ColorsManager.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isL == true ? ColorsManager.brown : ColorsManager.borderWhite,width: 1.5),
                        ),
                        child: Center(child: Text("L",style: TxtStyle.font400Size14Black,)),
                      ),
                      onTap: (){
                        isL = true;
                        isS = false;
                        isM = false;
                        setState(() {});
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Divider(
                  color: ColorsManager.borderWhite,
                  thickness: 1,
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Text("Price",
                            style: TxtStyle.font400Size14Grey),
                        SizedBox(
                          height: 8,
                        ),
                        Text(isS == true ? "\$ 4.53" : isM == true ? "\$ 8.53" : "\$ 12.53",
                          style: TxtStyle.font600ize18Brown,
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => OrderScreen(),));
                      },
                      child: Container(
                        height: 55,
                        width: 217,
                        decoration: BoxDecoration(
                          color: ColorsManager.brown,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text("Buy Now",
                            style: TxtStyle.font600ize16White,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}