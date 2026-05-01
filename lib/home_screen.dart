import 'package:flutter/material.dart';
import 'core/colors_manager.dart';
import 'core/txt_style.dart';
import 'details_screen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> coffeeType = ["Cappuccino", "Machiato", "Latte", "Mocha"];

  bool isHome = true;
  bool isFav = false;
  bool isBag = false;
  bool isNoti = false;
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          //layer 1 color of background ------------------------------------------------------------LY1
          Container(
            height: 300,
            color: ColorsManager.black,
          ),
          //layer 2 Body Of Screen ----------------------------------------------------------------LY2
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35 , vertical: 50),
            child: Column(
              children: [
                //section 1 >>  user details  ----------------------------------------------------SEC1
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Location", style: TxtStyle.font400ize12White,),
                        Row(
                          children: [
                            Text("Bilzen,Tanjungbalai", style: TxtStyle.font600ize14White,),
                            Icon(Icons.keyboard_arrow_down,color: ColorsManager.white,),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    Image.asset("assets/images/avatar_logo.png"),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                //section 2 >>  search bar -------------------------------------------------------SEC2
                Container(
                  width: 345,
                  height: 54,
                  decoration: BoxDecoration(
                    color: ColorsManager.overBlack,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Expanded(child: TextFormField(
                        cursorColor: ColorsManager.white,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                          border: InputBorder.none,
                          hintText: "Search Coffee",
                          hintStyle: TxtStyle.font400size14BlackGrey,
                          prefixIcon: Image.asset("assets/icons/search_bar.png"),
                        ),
                        style: TextStyle(
                          color: ColorsManager.white,
                        ),
                      )),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: ColorsManager.brown,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Image.asset("assets/icons/filter_bar.png",scale: 0.8,),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                //section 3 >>  offer banner -----------------------------------------------------SEC3
                Image.asset(
                    "assets/images/banner_frame.png"),
                //section 4 >>  list View --------------------------------------------------------SEC4
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: SizedBox(
                    height: 40,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: coffeeType.length,
                        itemBuilder: (context,index){
                          bool isSelected =  selectedIndex == index;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal:3),
                            child: InkWell(
                              onTap: (){
                                selectedIndex = index;
                                setState(() {});
                              },
                              child: Container(
                                width: 121,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: isSelected ? ColorsManager.brown : ColorsManager.blackWhite,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Text(
                                    coffeeType[index], style: isSelected  ? TxtStyle.font600ize14White: TxtStyle.font400size14OverGrey,),
                                ),
                              ),
                            ),
                          );
                        }),
                  ),
                ),
                //section 5 >>  grid view of products --------------------------------------------SEC5
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: SizedBox(
                    height: 370,
                    child: GridView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 4,
                        crossAxisSpacing: 8,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (context,index) {
                        return InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreean(),));
                          },
                          child: Stack(
                            children: [
                              Container(
                                width: 155,
                                height: 238,
                                decoration: BoxDecoration(
                                  color: ColorsManager.white,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(child: Image.asset("assets/images/product_detail.png")),
                                    SizedBox(height: 5,),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 12),
                                      child: Column(
                                        children: [
                                          Text("Cappuccino", style: TxtStyle.font600Size16Black,),
                                          Text("with Chocolate", style: TxtStyle.font400Size12grey,),
                                          SizedBox(height: 10,),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("\$ 4.53", style: TxtStyle.font600Size16Black,),
                                          Container(
                                            height: 32,
                                            width: 32,
                                            decoration: BoxDecoration(
                                              color: ColorsManager.brown,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Icon(Icons.add,color: ColorsManager.white),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 14 , vertical: 5),
                                child: Row(
                                  children: [
                                    Icon(Icons.star,color: ColorsManager.brown,size: 14,),
                                    SizedBox(width: 5,),
                                    Text("4.8", style: TxtStyle.font600ize13White),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },),
                  ),
                ),
                Spacer(),
                //section 6 >>  home bar ----------------------------------------------------------SEC6
                Container(
                  width: 320,
                  height: 90,
                  decoration: BoxDecoration(
                    color: ColorsManager.overWhite,
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(20)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(child: Icon(Icons.home_filled,color: isHome == true ? ColorsManager.brown : ColorsManager.blackOverGrey,size: 30,)
                          ,onTap: (){
                            isHome = true;
                            isFav = false;
                            isBag = false;
                            isNoti = false;
                            setState(() {});
                          },),
                        InkWell(child: Icon(Icons.favorite_rounded,color:isFav == true ? ColorsManager.brown : ColorsManager.blackOverGrey, size: 30,)
                          ,onTap: (){
                            isHome = false;
                            isFav = true;
                            isBag = false;
                            isNoti = false;
                            setState(() {});
                          },),
                        InkWell(child: Icon(Icons.shopping_bag,color:isBag == true ? ColorsManager.brown : ColorsManager.blackOverGrey, size: 30)
                          ,onTap: (){
                            isHome = false;
                            isFav = false;
                            isBag = true;
                            isNoti = false;
                            setState(() {});
                          },),
                        InkWell(child: Icon(Icons.notifications,color:isNoti == true ? ColorsManager.brown : ColorsManager.blackOverGrey, size: 30)
                          ,onTap: (){
                            isHome = false;
                            isFav = false;
                            isBag = false;
                            isNoti = true;
                            setState(() {});
                          },)
                      ],
                    ),
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}