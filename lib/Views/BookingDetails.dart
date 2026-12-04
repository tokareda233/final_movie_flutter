import 'package:final_movie_flutter/Providers/MovieProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class BookingDetails extends StatelessWidget {
  String ImageUrl;
  String MovieName;
  String ShowDate;
  String ShowTime;
  int bookingId;
  String SeatNumber;
  String CustomerName;
  TextEditingController UpdateController=TextEditingController();
  BookingDetails({required this.bookingId,required this.CustomerName,required this.SeatNumber,required this.ImageUrl,required this.MovieName,required this.ShowDate,required this.ShowTime,super.key}){
    UpdateController.text=CustomerName;
  }
  

  @override
  Widget build(BuildContext context) {
    Movieprovider providerObj=Provider.of<Movieprovider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Booking Details",style: TextStyle(color: Colors.white),),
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
              controller: UpdateController,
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
              ElevatedButton(onPressed: ()async{
              await providerObj.deleteBookingNameProvider(bookingId);
              Navigator.pop(context);
              }, child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.delete,color: Colors.red,),
                  SizedBox(width: 5,),
                  Text("Cancel Boking",style: TextStyle(color: Colors.red),)
                ],
              ),style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 45)),),

              SizedBox(height: 8,),
               ElevatedButton(onPressed: ()async{
              await providerObj.putBookingNameProvider(bookingId,UpdateController.text);
              Navigator.pop(context);
              }, child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.edit,color: Colors.white,),
                  SizedBox(width: 5,),
                  Text("Update Booking",style: TextStyle(color: Colors.white),)
                ],
              ),style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 45),backgroundColor: Colors.blueAccent),),
        ],
       ),
     ),
    );
  }
}