


import 'package:flutter/material.dart';

Widget loading (BuildContext context){

  return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            color: Colors.blueAccent,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Loading...",
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        ],
                      ),
                    );
}


Widget error (BuildContext context,String error){

  return  Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error,
                            color: Colors.red,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Error: ${error}",
                            style: const TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    );
}

Widget submitting (BuildContext context){

  return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            color: Colors.blueAccent,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Submitting...",
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        ],
                      ),
                    );
}

Widget defaultState (BuildContext context){

  return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error,
                            color: Colors.red,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Error: Unknown State",
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    );
}