import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grocery_shopping/model.dart';
import 'itemlist.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<ProductModel> cart = [];

  List<String> banners = [
    "assets/images/banners/banner1.png",
    "assets/images/banners/banner2.png",
    "assets/images/banners/banner3.png",
  ];

  List<CategoryModel> category = [
    CategoryModel(
      name: "Fruits",
      image: "assets/images/category/fruits.png",
    ),
    CategoryModel(
      name: "Milk and Egg",
      image: "assets/images/category/milkandegg.png",
    ),
    CategoryModel(
      name: "Beverages",
      image: "assets/images/category/beverages.png",
    ),
    CategoryModel(
      name: "Laundry",
      image: "assets/images/category/laundry.png",
    ),
    CategoryModel(
      name: "Vegetables",
      image: "assets/images/category/vegetables.png",
    ),
  ];

  List<ProductModel> product = [
    ProductModel(
      name: "Banana",
      image: "assets/images/products/banana.png",
      rate: "4.8",
      rateCount: "(235)",
      price: "62 EGP",
    ),
    ProductModel(
      name: "Pepper",
      image: "assets/images/products/pepper.png",
      rate: "4.9",
      rateCount: "(168)",
      price: "38 EGP",
    ),
    ProductModel(
      name: "Orange",
      image: "assets/images/products/orange.png",
      rate: "4.86",
      rateCount: "(213)",
      price: "75 EGP",
    ),
    ProductModel(
      name: "Lemon",
      image: "assets/images/products/lemon.png",
      rate: "4.64",
      rateCount: "(235)",
      price: "22 EGP",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 1,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Image.asset("assets/images/icons/motorcycle.png"),
              const SizedBox(width: 10),
              Text(
                "Deliver to ",
                style: GoogleFonts.inter(fontSize: 16),
              ),
              Text(
                "Apartment",
                style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(width: 7),

              Image.asset("assets/images/icons/arrowdown.png",
                height: 22,
                width: 21),

              const Spacer(),
              Image.asset(
                "assets/images/icons/basket.png",
                width: 21,
                height: 21,
              ),
            ],
          ),
        ),
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),

                // Banner slider
                CarouselSlider.builder(
                  itemCount: banners.length,
                  itemBuilder:
                      (BuildContext context, int index, int pageViewIndex) =>
                          Image.asset(banners[index]),
                  options: CarouselOptions(
                    height: 260,
                    viewportFraction: 0.8,
                    initialPage: 0,
                    enableInfiniteScroll: true,
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 3),
                    autoPlayAnimationDuration: const Duration(seconds: 3),
                    autoPlayCurve: Curves.fastLinearToSlowEaseIn,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.3,
                    scrollDirection: Axis.horizontal,
                  ),
                ),

                const SizedBox(height: 12),

                // Category list
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    itemCount: category.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 15),
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 237, 236, 236),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(category[index].image),
                              ),
                            ),
                          ),
                          Text(category[index].name),
                        ],
                      );
                    },
                  ),
                ),

                // Fruits section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Fruits",
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Products list
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(product.length, (index) {
                      final item = product[index];
                      final isInCart = cart.contains(item);

                      return ProductItems(
                        name: item.name,
                        image: item.image,
                        rate: item.rate,
                        rateCount: item.rateCount,
                        price: item.price,
                        inCart: isInCart,
                        onAdd: () {
                          setState(() {
                            cart.add(item);
                          });
                        },
                        onRemove: () {
                          setState(() {
                            cart.remove(item);
                          });
                        },
                      );
                    }),
                  ),
                ),

                const SizedBox(height: 135), // leave space for cart bar
              ],
            ),
          ),

          // 🔹 Floating cart bar
          if (cart.isNotEmpty)
            Positioned(
              bottom: 39,
              left: 8,
              right: 8,
              child: Container(
                height: 75,
                decoration: BoxDecoration(
                  color: const Color(0xFF0CA201),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 220,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: cart.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle
                              ),
                              child: Image.asset(cart[index].image),
                            )
                      
                      
                          );
                        },
                      ),
                    ),

                    SizedBox(
                      height: 40,
                      child: VerticalDivider(
                        width: 25,
                        thickness: 2.0,
                        color: Colors.white,
                        
                        
                      ),
                    ),

                    Text("View Basket",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    )),

                    SizedBox(width: 10),

                    Image.asset("assets/images/icons/basket.png",
                      height: 22,
                      width: 22,
                      color: Colors.white,),
                    
                  

                  
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
