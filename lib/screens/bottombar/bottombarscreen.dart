
import 'package:flutter/material.dart';
import 'package:salesafe/customWidgets/drawer_page.dart';
import 'package:salesafe/resources/resources.dart';
import 'package:salesafe/screens/dashboard/Posts/newpost_screen.dart';
import 'package:salesafe/screens/dashboard/Posts/postscreen.dart';
import 'package:salesafe/screens/dashboard/favourite/favourite_screen.dart';
import 'package:salesafe/screens/dashboard/home/home_screen.dart';
import 'package:salesafe/screens/dashboard/profile/profile_screen.dart';


class BottombarScreen extends StatefulWidget {
  @override
  _BottombarScreenState createState() => _BottombarScreenState();
}

class _BottombarScreenState extends State<BottombarScreen> {
  // Properties & Variables needed
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();

  List<Widget>? screens;
  late Widget currentScreen;
  int currentTab = 0; // to keep track of active tab index
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    screens = [
      HomeScreen(scaffoldKey: _scaffoldKey,),
      // FavouriteScreen(),
      HomeScreen(scaffoldKey: _scaffoldKey,),
      // SettingScreen(),
    ];
    currentScreen = HomeScreen(scaffoldKey: _scaffoldKey,);
  } // to store nested tabs

  final PageStorageBucket bucket =
      PageStorageBucket(); // Our first view in viewport
  @override
  Widget build(BuildContext context) {
    var appSize = MediaQuery.of(context).size;
    return Scaffold(

      drawer: DrawerFile(),
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      body: PageStorage(
        child: currentScreen,
        bucket: bucket,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        elevation: 0,
        child: Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Resource.colors.themeColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 3),
                  )
                ]),
            child: Icon(
              Icons.add,
              color: Colors.white,
            )),
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: ((context) => NewPostScreen()
            ),
          ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        surfaceTintColor: Resource.colors.themeColor,
        color: Colors.white,
        shape: CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                MaterialButton(
                  minWidth: 40,
                  onPressed: () {
                    setState(() {
                      currentScreen =
                          HomeScreen(scaffoldKey: _scaffoldKey,); // if user taps on this dashboard tab will be active
                      currentTab = 0;
                    });
                  },
                  child: Icon(
                    Icons.home_filled,
                    size: 35,
                    color: currentTab == 0
                        ? Resource.colors.themeColor
                        : Colors.grey,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                MaterialButton(
                  minWidth: 40,
                  onPressed: () {
                    setState(() {
                      currentScreen =
                          FavouriteScreen(scaffoldKey: _scaffoldKey,); // if user taps on this dashboard tab will be active
                      currentTab = 1;
                    });
                  },
                  child: Icon(
                    Icons.favorite,
                    size: 33,
                    color: currentTab == 1
                        ? Resource.colors.themeColor
                        : Colors.grey,
                  ),
                ),
              ],
            ),

            // Right Tab bar icons

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                MaterialButton(
                  minWidth: 40,
                  onPressed: () {
                    setState(() {
                      currentScreen =
                          PostScreen(scaffoldKey: _scaffoldKey,); // if user taps on this dashboard tab will be active
                      currentTab = 2;
                    });
                  },
                  child: Icon(
                    Icons.topic_outlined,
                    size: 35,
                    color: currentTab == 2
                        ? Resource.colors.themeColor
                        : Colors.grey,
                  ),
                ),
                MaterialButton(
                    minWidth: 40,
                    onPressed: () {
                      setState(() {
                        currentScreen =
                            ProfileScreen(scaffoldKey: _scaffoldKey,); // if user taps on this dashboard tab will be active
                        currentTab = 3;
                      });
                    },
                    child: Icon(
                      Icons.person_outline_outlined,
                      size: 35,
                      color: currentTab == 3
                          ? Resource.colors.themeColor
                          : Colors.grey,
                    ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
