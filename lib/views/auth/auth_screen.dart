import 'package:airbnb_v1/views/auth/login_tab.dart';
import 'package:airbnb_v1/views/auth/register_tab.dart';
import 'package:flutter/material.dart';


class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: DefaultTabController(
        length: 2,
        child: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                pinned: true,
                toolbarHeight: 150,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  background: Container(
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 255, 64, 93),
                    
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 50.0),
                      child: Column(
                        children: [
                        
                          Image.asset('assets/images/logo_transperant_light.png',height: 100,width: 100,),
                          Text('Loco Renting',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 237, 255, 254)),),
                          SizedBox(height: 20,)
                        ],
                      ),
                    ),
                    //
                  ),
                ),
                bottom: const TabBar(
                  indicatorColor: Colors.white,
                  indicatorWeight: 4.0,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white
                  ),
                  tabs: [
                    Tab(text: 'LOGIN',),
                    Tab(text: 'REGISTER'),
                  ],
                ),
              ),
            ];
          },
          body: const TabBarView(children: [LoginTab(), RegisterTab()]),
        ),
      ),
    );
  }
}
