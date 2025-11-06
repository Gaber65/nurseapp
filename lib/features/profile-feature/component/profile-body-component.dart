import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurseapp/features/profile-feature/cubit/profile-state.dart';

import '../cubit/profile-cubit.dart';

class ProfileBody extends StatelessWidget {
   ProfileBody({Key? key}) : super(key: key);
   TextEditingController namecontroller=TextEditingController();
   TextEditingController emailcontroller=TextEditingController();
   TextEditingController phonecontroller=TextEditingController();
   TextEditingController passwordcontroller=TextEditingController();

  @override
  Widget build(BuildContext context) {
   return BlocProvider(create: (context)=>ProfileCubit()..getUserData(),
     child: BlocConsumer<ProfileCubit,ProfileStates>(
       listener: (context,state){},
       builder: (context,state){
         var cubit=ProfileCubit.get(context);
         if(state is GetUserLoadingHomePageStates){
           return Center(child: CircularProgressIndicator());
         }
         else
         return Padding(
           padding: const EdgeInsets.all(15.0),
           child: SingleChildScrollView(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,


               children: [
                 Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Stack(
                     alignment: AlignmentDirectional.bottomEnd,
                     children: [
                       CircleAvatar(
                         radius: 120.0,
                         backgroundColor:
                         Theme.of(context).scaffoldBackgroundColor,
                         child: CircleAvatar(
                           radius: 115.0,
                           backgroundImage: cubit.imageProfile == null
                               ? NetworkImage(
                             '${cubit.userModel.image}',
                           ) as ImageProvider
                               : FileImage(cubit.imageProfile!),
                         ),
                       ),
                       IconButton(
                         icon: CircleAvatar(
                           backgroundColor:
                           ThemeData.light().scaffoldBackgroundColor,
                           radius: 20.0,
                           child: const Icon(
                             Icons.camera_alt_outlined,
                             size: 16.0,
                           ),
                         ),
                         onPressed: () {
                           cubit.getProfileImage();
                         },
                       ),
                     ],
                   ),
                 ),
                 SizedBox(height: 20,),
                 TextFormField(
                   controller: namecontroller,
                   keyboardType: TextInputType.name,
                   decoration: InputDecoration(
                       label:Text('Edit Your name'),
                       suffixIcon: Icon(Icons.person_sharp),
                       border: OutlineInputBorder(

                       )
                   ),
                   onTap: (){
                     cubit.userModel.name;
                   },
                 ),
                 SizedBox(height: 20,),
                 TextFormField(
                   controller: emailcontroller,
                   keyboardType: TextInputType.emailAddress,
                   decoration: InputDecoration(
                       label:Text('Edit Your Email'),
                       suffixIcon: Icon(Icons.email_outlined),
                       border: OutlineInputBorder(

                       )
                   ),
                   onTap: (){cubit.userModel.email;
                   },
                 ),
                 SizedBox(height: 20,),
                 TextFormField(
                   controller: phonecontroller,
                   keyboardType:TextInputType.number,
                   decoration: InputDecoration(
                       label:Text('Edit Your phone'),
                       suffixIcon: Icon(Icons.phone),

                       border: OutlineInputBorder(

                       )
                   ),
                   onTap: (){
                    cubit.userModel.phone;
                   },
                 ),
                 SizedBox(height: 20,),
                 TextFormField(
                   controller: passwordcontroller,
                   decoration: InputDecoration(
                     label:Text('Edit Your password'),
                     border: OutlineInputBorder(),
                     suffixIcon: IconButton(
                       onPressed: () {
                         cubit.changePasswordVisibility();
                       },
                       icon: Icon(
                         cubit.suffix,
                         color: Colors.black,
                       ),
                     ),

                   ),
                  
                 ),
                 SizedBox(height: 20,),
                 Container(
                   height: 50,
                   width: double.infinity,
                   decoration: BoxDecoration(
                     color: Colors.grey.shade300,
                     borderRadius: BorderRadius.circular(20)
                     
                   ),
                   child: MaterialButton(onPressed: (){
                     cubit.updateUserData(name: namecontroller.text, phone: phonecontroller.text, email: emailcontroller.text);
                     cubit.updateProfile();
                     print('dataaaaaaaaaaaaaa update');
                   },child: Text(
                     'Edit Your Data'
                   ),),
                 )



               ],
             ),
           ),
         );
       },
     ),
   );
  }
}
