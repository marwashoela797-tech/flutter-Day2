import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());

}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final String networkImageUrl="https://media.istockphoto.com/id/814423752/photo/eye-of-model-with-colorful-art-make-up-close-up.jpg?s=612x612&w=0&k=20&c=l15OdMWjgCKycMMShP8UK94ELVlEGvt7GmB_esHWPYE=";
    return MaterialApp(
      home: Scaffold(
      appBar: AppBar(title: Text("Profile Page",textAlign:TextAlign.center,style:TextStyle(fontSize:30),),
      centerTitle: true,
      ),   body:SingleChildScrollView(
        child: Column(
        children: [
          Stack(
          children: [
               Container(
             alignment:Alignment.bottomLeft,
             padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
             margin: EdgeInsets.symmetric(horizontal:0,vertical: 20), 
            color:const Color.fromARGB(255, 94, 135, 130) ,
            height: 200,
          ),
         
         Positioned(
          top: 90,
          left:20 ,
          child: CircleAvatar(
               radius: 60,
              backgroundImage:NetworkImage(networkImageUrl), 
         )
         ),
         Positioned(
          top:170 ,
           left: 330,
           child: CircleAvatar(
           radius: 20,
           backgroundColor: Color.fromARGB(255, 94, 135, 130) ,
           child: Icon(Icons.edit
           ,color: Colors.white,
           size: 30,
           ),
           ),         
         )
          ],
         ),
         SizedBox(height: 0),
         AppBar(title: Text("marwa algamel",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),),
         SizedBox(height: 0),
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.email),
            Text("marwa.algamel@example.com",style: TextStyle(fontSize: 18),)
          ],
         ),
         SizedBox(height:0),
         Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.phone),
            Text("+1234567890",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
          ],
         ),
         Card(
         color:Colors.grey ,
         elevation: 9,
         shadowColor: Colors.blueGrey,
         margin: EdgeInsets.all(5),
         child: ListTile(
          leading:Icon(Icons.task),
          title: Text("task 1"),
          subtitle: Text("complete your profile"),
          trailing: Icon(Icons.check_circle,color: Colors.green),
         ),
         ),
           Card(
         color:Colors.grey ,
         elevation: 9,
         shadowColor: Colors.blueGrey,
         margin: EdgeInsets.all(5),
         child: ListTile(
          leading:Icon(Icons.task),
          title: Text("task 2"),
          subtitle: Text("verify your email"),
          trailing: Icon(Icons.hourglass_bottom,color: Colors.orange),
         ),
         ),
           Card(
         color:Colors.grey ,
         elevation: 9,
         shadowColor: Colors.blueGrey,
         margin: EdgeInsets.all(5),
         child: ListTile(
          leading:Icon(Icons.task),
          title: Text("task 3"),
          subtitle: Text("add a phone number"),
          trailing: Icon(Icons.cancel,color: Colors.red),
         ),
         ),
         Card(
          child: Padding(
            padding: EdgeInsets.all(15),
            child:ListTile(
              leading:Icon(Icons.settings),
              title: Text("settings"),
            ),
            
           
          ),
         )


         ],
        ),
        ),
        ),

        
      );
    
  
    
  }
}
