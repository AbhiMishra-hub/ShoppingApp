import 'package:flutter/material.dart';
class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
    String name="";
    bool changebtn=false;
    final _formkey = GlobalKey<FormState>();

    movehome(BuildContext context)async{
      if(_formkey.currentState?.validate() ?? false){
             setState((){
                        changebtn=true;
                      });
                    await Future.delayed(Duration(seconds:1));
                    await Navigator.pushNamed(context,"/home");
                    setState(() {
                      changebtn=false;
                    });
      }
    }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
        child: Column(
          children: [
            Image.asset("assets/images/undraw_access-account_aydp.png",
          
            fit: BoxFit.cover,),
        
          SizedBox(height: 10,),
        
            Text("Welcome Back $name",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Colors.deepPurpleAccent
            ),),
        
          SizedBox(height: 20,),
        
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0,horizontal: 50),
            child: SingleChildScrollView(
              child: Form(
                key: _formkey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        hintText:"Enter UserName",
                        labelText: "Username"
                      ),
                      validator: (value){
                        if(value==null ||value.isEmpty){
                          return "Username can't be empty";
                        }
                        return null;
                      },
                      onChanged: (value){
                        name=value;
                        setState((){});
                      }
                    ),
                    
                    TextFormField(
                      decoration: InputDecoration(
                        hintText:"Enter Password",
                        labelText: "Password"
                      ),
                      obscureText: true,
                      validator: (value){
                        if(value==null || value.isEmpty){
                          return "Username can't be empty";
                        }
                        else if(value.length<8){
                          return "Password should be of atleast 8 characters";
                        }
                        return null;
                      },  //to hide password
                    ),
                    SizedBox(height: 20,),
                        
                    Material(
                        // color: Colors.transparent,
                      child: InkWell(
                        onTap: () =>movehome(context),
                        child: AnimatedContainer(
                          duration: Duration( milliseconds: 30),
                          width:changebtn? 50:150,
                          height: 50,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color:Colors.amber,
                            shape: changebtn?BoxShape.circle:BoxShape.rectangle,
                          ),
                          child:changebtn?Icon(
                            Icons.done,
                            color: Colors.black,
                            weight:700 ,
                          ) :Text("Login",
                            style:TextStyle(
                              fontSize:25,
                              fontWeight: FontWeight.w800,
                            )
                          ),
                        ),
                      ),
                    )


                    // ElevatedButton(
                    // onPressed:(){
                    //  Navigator.pushNamed(context, "/home");
                    // } ,
                    // style: TextButton.styleFrom(
                    //   backgroundColor: Colors.amber,
                    //   foregroundColor: Colors.black,
                    //   // enabledMouseCursor:MouseCursor.uncontrolled,
                    // ),
                    // child: Text("Login"),
                    // )
                  ],
                ),
              ),
            ),
          )
        
        
        
        
          ],
        ),
      
    );
  }
}