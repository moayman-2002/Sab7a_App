import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom_container.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

int colorhex = 0xFFFF0000;
Color maincolor = Color(0xFFFF0000);

class _HomePageState extends State<HomePage> {
  setCount(int value) async {
    final SharedPreferences pr = await SharedPreferences.getInstance();
    pr.setInt('cir', value);
  }

  setGoal(int value) async {
    final SharedPreferences pr = await SharedPreferences.getInstance();
    pr.setInt('count', value);
  }
  resetCount({bool resetGoal=false}){
    setCount(cir=0);
    resetGoal==0? setGoal(count=0):null;
    settTimer(timer=0);
  }

  settTimer(int value) async {
    final SharedPreferences pr = await SharedPreferences.getInstance();
    pr.setInt('timer', value);
  }

  settTotal(int value) async {
    final SharedPreferences pr = await SharedPreferences.getInstance();
    pr.setInt('tot', value);
  }

  Future<void> getCount() async {
    final SharedPreferences pr = await SharedPreferences.getInstance();
    setState(() {
      cir = pr.getInt("cir") ?? 0;
      timer = pr.getInt("timer") ?? 0;
      tot = pr.getInt("tot") ?? 0;
      count = pr.getInt("count") ?? 0;
    });
  }

  int count = 0;
  int rad = 0;
  int cir = 0;
  int timer = 0;
  int tot = 0;
  @override
  void initState() {
    getCount();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int colorhex = 0xFFFF0000;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: maincolor,
        leading: IconButton(
          onPressed: () {
            setState(() {
              rad = (rad + 1) % 4;
              if (rad == 0) {
                maincolor = Colors.red;
              } else if (rad == 1) {
                maincolor = Colors.blue;
              } else if (rad == 2) {
                maincolor = Colors.black;
              } else if (rad == 3) {
                maincolor = Colors.amber;
              }
            });
          },
          icon: Icon(Icons.color_lens, color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(color: maincolor),
            child: Center(
              child: Column(
                children: [
                  Text(
                    "الهدف",
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {resetCount();
                            if (count >= 1000) return;
                            setGoal(count++);
                          });
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        icon: Icon(Icons.add),
                        color: maincolor,
                      ),
                      SizedBox(width: 15),
                      Text(
                        count.toString(),
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                      SizedBox(width: 15),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (count <= 0) return;
                            setGoal(count--);
                          });
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        icon: Icon(Icons.remove),
                        color: maincolor,
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            setGoal(count += 1000);
                          });
                        },
                        child: CustomContainer(text: "1000+"),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          setState(() {
                            count += 100;
                            setGoal(count);
                          });
                        },
                        child: CustomContainer(text: "100+"),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          setState(() {
                            setGoal(count = 100);
                          });
                        },
                        child: CustomContainer(text: "100"),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          setState(() {
                            setGoal(count = 33);
                          });
                        },
                        child: CustomContainer(text: "33"),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          setState(() {
                            setGoal(count = 0);
                          });
                        },
                        child: CustomContainer(text: "0"),
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 15),
          Text("الاستغفار", style: TextStyle(fontSize: 24, color: maincolor)),
          SizedBox(height: 15),
          Text(
            cir.toString(),
            style: TextStyle(fontSize: 24, color: maincolor),
          ),
          SizedBox(height: 15),
          CircularPercentIndicator(
            progressColor: maincolor,
            progressBorderColor: maincolor,
            backgroundColor: maincolor.withOpacity(0.1),
            radius: 70.0,
            lineWidth: 3.0,
            percent: cir / 33,
            center: IconButton(
              onPressed: () {
                setState(() {
                  cir++;

                  if (cir == 33) {
                    timer++;
                    tot += 33;
                    cir = 0;
                  }

                  setCount(cir);
                });
              },

              icon: Icon(Icons.touch_app, color: maincolor, size: 50),
            ),
          ),
          SizedBox(height: 15),
          Text(
            "$timer:مرات التكرار",
            style: TextStyle(fontSize: 24, color: maincolor),
          ),
          SizedBox(height: 15),
          Text(
            "${timer*33+cir}:المجموع",
            style: TextStyle(fontSize: 24, color: maincolor),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      resetCount();
                    });
                  },
                  style: IconButton.styleFrom(backgroundColor: maincolor),
                  icon: Icon(Icons.restart_alt, color: Colors.white),
                ),
                Spacer(),
                Radio(
                  value: 0,
                  groupValue: rad,
                  fillColor: MaterialStateColor.resolveWith((_) => Colors.red),
                  onChanged: (value) {
                    setState(() {
                      rad = value!;
                      maincolor = Colors.red;
                    });
                  },
                ),
                Radio(
                  value: 1,
                  groupValue: rad,
                  fillColor: MaterialStateColor.resolveWith((_) => Colors.blue),
                  onChanged: (value) {
                    setState(() {
                      rad = value!;
                      maincolor = Colors.blue;
                    });
                  },
                ),
                Radio(
                  value: 2,
                  groupValue: rad,
                  fillColor: MaterialStateColor.resolveWith(
                    (_) => Colors.black,
                  ),
                  onChanged: (value) {
                    setState(() {
                      rad = value!;
                      maincolor = Colors.black;
                    });
                  },
                ),
                Radio(
                  value: 3,
                  groupValue: rad,
                  fillColor: MaterialStateColor.resolveWith(
                    (_) => Colors.amber,
                  ),
                  onChanged: (value) {
                    setState(() {
                      rad = value!;
                      maincolor = Colors.amber;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
