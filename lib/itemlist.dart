import 'package:flutter/material.dart';

class ProductItems extends StatelessWidget {
  const ProductItems({
    super.key,
    required this.name,
    required this.image,
    required this.rate,
    required this.rateCount,
    required this.price,
    required this.inCart,
    required this.onAdd,
    required this.onRemove
    });
  final String name;
  final String image;
  final String rate;
  final String rateCount;
  final String price;
  final bool inCart;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  

    

  @override
  Widget build(BuildContext context) {
      return 
      Card(
          
        // margin: EdgeInsets.only(left: 11),
          
                color: Colors.white,
                //margin: EdgeInsets.only(right: 20),
                  child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                        
                             Stack(
                               children: [
                                 Container( 
                                 width: 170,
                                 height: 157,
                                 decoration: BoxDecoration(
                                 color: Color.fromARGB(255, 244, 242, 242),
                                  //color: Color.fromARGB(255, 237, 236, 236),
                                 borderRadius: BorderRadius.circular(10)
                                 ),
                                                    
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Image.asset(image),
                                  ),
                                                         ),
                             
                             Positioned(
                              bottom: 5,
                              right:5,
                              child: GestureDetector(
                                onTap: inCart ? onRemove : onAdd,
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Colors.white,
                                  child:Icon(
                                      inCart ? Icons.remove : Icons.add
/*
                                   Icons.add,
                                   size: 20,
                                   color: Colors.black, */


                                  ),
                              )),
                               )  ],
                             ),
                           
                        
        
                         SizedBox(height: 10),
        
                          Padding(
                          padding: const EdgeInsets.only(left: 11),
                          child: Text(name,                                
                                    style: TextStyle(fontSize: 17, 
                                    fontWeight: FontWeight.bold),
                                  ),
                                ),
        
                          SizedBox(height: 7),
        
                           Padding(
                           padding: const EdgeInsets.only(left: 11),
                            child: Row(
                                 children: [ 
                                  Image.asset("assets/images/icons/star.png",
                                   width: 18,
                                   height: 18),
                                    
                                  SizedBox(width: 10),
        
                                    Text(
                                      rate,
                                      style: TextStyle(fontSize: 15),
                                    ),
        
                                  SizedBox(width: 6),
        
                                    Text(
                                      rateCount,
                                      style: TextStyle(fontSize: 14),
                                    ),
                              ],
                              ),
                                ),
        
                                SizedBox(height: 6),
        
                                Padding(
                                  padding: const EdgeInsets.only(left: 11),
                                  child: Text(
                                    price,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ),
                                
                              ],
                            ),
                          );
      
                     
  }
}