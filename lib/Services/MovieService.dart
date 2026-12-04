import 'package:dio/dio.dart';
import 'package:final_movie_flutter/Models/MovieModel.dart';

class Movieservice {
  static Dio dio=Dio();
  static Future<Moviemodel> getMoviesService()async{
    try{
       Response response=await dio.get("https://apimovie.runasp.net/api/Movies");
       return Moviemodel.fromJson(response.data);
    }on DioException catch(dioErorr){
      throw Exception(dioErorr);
    }catch(e){
      throw Exception(e);
    }
  }

  static Future<void> addBookingService(int movieId,int seatId,String CustomerName)async{
    try{
       await dio.post("https://apimovie.runasp.net/api/Bookings",
       data: {
        "movieId":movieId,
        "seatId":seatId,
        "CustomerName":CustomerName
       }
       );
      
    }on DioException catch(dioErorr){
      throw Exception(dioErorr);
    }catch(e){
      throw Exception(e);
    }
  }

static Future<void> putBookingNameService(int bookingId,String CustomerName)async{
    try{
       await dio.put("https://apimovie.runasp.net/api/Bookings/$bookingId",
       data: {
       
        "CustomerName":CustomerName
       }
       );
      
    }on DioException catch(dioErorr){
      throw Exception(dioErorr);
    }catch(e){
      throw Exception(e);
    }
  }

  static Future<void> deleteBookingService(int bookingId)async{
    try{
       await dio.delete("https://apimovie.runasp.net/api/Bookings/$bookingId",
       );
      
    }on DioException catch(dioErorr){
      throw Exception(dioErorr);
    }catch(e){
      throw Exception(e);
    }
  }

}