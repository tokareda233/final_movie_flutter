import 'package:final_movie_flutter/Providers/MovieProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class BookSeat extends StatelessWidget {
  String ImageUrl;
  String MovieName;
  String ShowDate;
  String ShowTime;
  int movieId;
  int seatId;
  String SeatNumber;
  TextEditingController addController=TextEditingController();
  BookSeat({required this.seatId,required this.SeatNumber,required this.movieId,required this.ImageUrl,required this.MovieName,required this.ShowDate,required this.ShowTime,super.key});

  @override
  Widget build(BuildContext context) {
    Movieprovider providerObj=Provider.of<Movieprovider>(context,listen: false);
    return Scaffold(
       appBar: AppBar(
        title: Text("Book Seat",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Card(
              elevation: 3,
              child: ListTile(
                leading: Image.network(ImageUrl),
                    title: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(MovieName,style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(height: 3,),
                        Row(
                          children: [
                            Icon(Icons.calendar_month),
                            Text(ShowDate)
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.timelapse),
                            Text(ShowTime)
                          ],
                        ),
                        Text("Seat: ${SeatNumber}",style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),)
                      ],
                    )
              )
            ),
            SizedBox(height: 30,),
            Text("Enter your Name",style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(height: 6,),
            TextField(
            controller: addController,
            decoration: InputDecoration(
              label: Text("Full Name"),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              )
            ),
            ),
            Spacer(),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: OutlinedButton(onPressed: (){
                    Navigator.pop(context);
                  }, child: Text("Cancel",style: TextStyle(color: Colors.purple),),style: ElevatedButton.styleFrom(minimumSize:Size(double.infinity, 45))),
                ),

                SizedBox(width: 12,),
                Expanded(
                  child: ElevatedButton(onPressed: ()async{
                    await providerObj.addBookingProvider(movieId, seatId, addController.text);
                    Navigator.pop(context);
                  }, child:Text("Confirm",style: TextStyle(color: Colors.purple),),style: ElevatedButton.styleFrom(minimumSize:Size(double.infinity, 45),backgroundColor: const Color.fromARGB(255, 223, 219, 219)) ),
                )
              ],
            )

          ],
        ),
      ),

    );
  }
}