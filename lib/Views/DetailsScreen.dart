import 'package:final_movie_flutter/Providers/MovieProvider.dart';
import 'package:final_movie_flutter/Views/BookSeat.dart';
import 'package:final_movie_flutter/Views/BookingDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class DetailsScreen extends StatelessWidget {
  String ImageUrl;
  String MovieName;
  String ShowDate;
  String ShowTime;
  int movieId;
   DetailsScreen({required this.movieId,required this.ImageUrl,required this.MovieName,required this.ShowDate,required this.ShowTime,super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: Text(MovieName,style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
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
                        )
                      ],
                    )
              )
            ),
            SizedBox(height: 6,),
            Text("Select Your Seat",style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(height: 6,),

            Consumer<Movieprovider>(
              builder:(context, value, child) {
                var movie=value.moviemodel!.data.firstWhere((e)=>e["id"]==movieId);
                List<dynamic> seats=movie["seats"];
                return Expanded(
                  child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5), 
                  itemCount: seats.length,
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: (){
                      if(seats[index]["status"]=="Available"){
                        Navigator.push(context, MaterialPageRoute(builder: (context) =>BookSeat(
                          seatId: seats[index]["seatId"],
                          SeatNumber: seats[index]["seatNumber"], 
                          movieId: movieId, 
                          ImageUrl: ImageUrl, 
                          MovieName: MovieName, 
                          ShowDate: ShowDate, 
                          ShowTime: ShowTime) ,));
                      }else{
                        Navigator.push(context, MaterialPageRoute(builder: (context) => BookingDetails(
                          bookingId: seats[index]["bookingId"],
                          CustomerName: seats[index]["customerName"], 
                          SeatNumber: seats[index]["seatNumber"], 
                          ImageUrl: ImageUrl, 
                          MovieName: MovieName, 
                          ShowDate: ShowDate, 
                          ShowTime: ShowTime),));
                      }
                    },
                    child: Card(
                    elevation: 3,
                    color:seats[index]["status"]=="Available"?Colors.amber:Colors.red,
                    child: Center(
                      child: Text(seats[index]["seatNumber"],style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                      
                    ),
                    ),
                  ),),
                );
              }, )

          ],
        ),
      ),
     
    );
  }
}