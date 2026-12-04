import 'package:final_movie_flutter/Models/MovieModel.dart';
import 'package:final_movie_flutter/Services/MovieService.dart';
import 'package:flutter/foundation.dart';

class Movieprovider extends ChangeNotifier {
Moviemodel? moviemodel;
getMoviesProvider()async{
  moviemodel=await Movieservice.getMoviesService();
  notifyListeners();
}

addBookingProvider(int movieId,int seatId,String CustomerName)async{
  await Movieservice.addBookingService(movieId, seatId, CustomerName);
  await getMoviesProvider();
}

putBookingNameProvider(int bookingId,String CustomerName)async{
  await Movieservice.putBookingNameService(bookingId, CustomerName);
  await getMoviesProvider();
}

deleteBookingNameProvider(int bookingId)async{
  await Movieservice.deleteBookingService(bookingId);
  await getMoviesProvider();
}

}