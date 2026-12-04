import 'package:final_movie_flutter/Providers/MovieProvider.dart';
import 'package:final_movie_flutter/Views/DetailsScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Movies",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),

      body: Consumer<Movieprovider>(
        builder:(context, value, child) {
          if(value.moviemodel==null){
            value.getMoviesProvider();
            return Center(child: CircularProgressIndicator(),);
          }else{
            return ListView.builder(
              itemCount: value.moviemodel!.data.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>DetailsScreen(
                   movieId: value.moviemodel!.data[index]["id"],
                   ImageUrl: value.moviemodel!.data[index]["poster"], 
                   MovieName: value.moviemodel!.data[index]["name"], 
                   ShowDate: value.moviemodel!.data[index]["showDate"], 
                   ShowTime: value.moviemodel!.data[index]["showTime"]) ,));
                },
                child: Card(
                  elevation: 3,
                  child: ListTile(
                    leading: Image.network(value.moviemodel!.data[index]["poster"]),
                    title: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(value.moviemodel!.data[index]["name"],style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(height: 3,),
                        Row(
                          children: [
                            Icon(Icons.calendar_month),
                            Text(value.moviemodel!.data[index]["showDate"])
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.timelapse),
                            Text(value.moviemodel!.data[index]["showTime"])
                          ],
                        )
                      ],
                    )
                  ),
                ),
              ),);
          }
        }, ),
    );
  }
}