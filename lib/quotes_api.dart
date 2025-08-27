import 'dart:convert';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:quotesapi/quotes_model.dart';


class quotesApi extends StatefulWidget {
  const quotesApi({super.key});

  @override
  State<quotesApi> createState() => _quotesApiState();
}

class _quotesApiState extends State<quotesApi> {
  bool _isLoading=true;
  QuotesModelApi? dataFromApi;

  _getData() async{
    try{
      String url="https://dummyjson.com/quotes";
      http.Response res=await http.get(Uri.parse(url));
      if(res.statusCode==200){
        dataFromApi=QuotesModelApi.fromJson(json.decode(res.body));
        _isLoading=false;
        setState(() {
          
        });
      }
    }catch(e){
      print(e.toString());
    }
  }
  
    @override
  void initState(){
    super.initState();
    _getData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quotes"),backgroundColor: Colors.blue,centerTitle: true,),
      body:_isLoading? const Center(child: CircularProgressIndicator(),)
      :dataFromApi==null?Center(child: Text("Failed to load data"),)
      
      
       :ListView.builder(itemBuilder: (context,index){
        final quote=dataFromApi!.quotes[index];
        return Container(
          
          
          height: 250,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: const Color.fromARGB(255, 194, 197, 199)),
          padding: EdgeInsets.all(8),
          margin: EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("quote:${quote.id}",style: TextStyle(fontSize: 15),),
              SizedBox(height: 5,),
              Text(quote.quote,style: TextStyle(fontSize: 20)),
              SizedBox(height: 5,),
              Text(quote.author,style: TextStyle(fontSize: 15)),
            ],
            
          ),
        );
      }),
    );
  }
}