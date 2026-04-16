import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:rest_api_project1/Model/products_model.dart';

class HomeScreens
    extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() =>
      _HomeScreensState();
}

class _HomeScreensState
    extends State<HomeScreens> {
  Future<products_model>
  getproducts() async {
    final response = await http.get(
      Uri.parse(
        "https://webhook.site/0dd5629e-b174-40d4-ae73-915ba7b1f651",
      ),
    );
    var data = jsonDecode(
      response.body.toString(),
    );
    if (response.statusCode == 200) {
      return products_model.fromJson(
        data,
      );
    } else {
      return products_model.fromJson(
        data,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shop List"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          20,
        ),
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<products_model>(
                future: getproducts(),
                builder: (context, snapshot) {
                  if (snapshot
                      .hasData) {
                    return ListView.builder(
                      itemCount:
                          snapshot
                              .data!
                              .data!
                              .length,
                      itemBuilder: (context, index) {
                        return Column(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .start,
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            ListTile(
                              title: Text(
                                snapshot
                                    .data!
                                    .data![index]
                                    .shop!
                                    .name
                                    .toString(),
                              ),
                              subtitle: Text(
                                snapshot
                                    .data!
                                    .data![index]
                                    .shop!
                                    .shopemail
                                    .toString(),
                              ),
                              leading: CircleAvatar(
                                backgroundImage: NetworkImage(
                                  snapshot
                                      .data!
                                      .data![index]
                                      .shop!
                                      .image
                                      .toString(),
                                ),
                              ),
                            ),
                            Container(
                              height:
                                  MediaQuery.of(
                                    context,
                                  ).size.height *
                                  .3,
                              width:
                                  MediaQuery.of(
                                    context,
                                  ).size.width *
                                  1,
                              child: ListView.builder(
                                scrollDirection:
                                    Axis.horizontal,
                                itemCount: snapshot
                                    .data!
                                    .data![index]
                                    .images!
                                    .length,
                                itemBuilder:
                                    (
                                      context,
                                      position,
                                    ) {
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          right: 10,
                                        ),
                                        child: Container(
                                          height:
                                              MediaQuery.of(
                                                context,
                                              ).size.height *
                                              .25,
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width *
                                              .5,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: NetworkImage(
                                                snapshot.data!.data![index].images![position].url.toString(),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                              ),
                            ),
                            Icon(
                              snapshot.data!.data![index].inWishlist ==
                                      true
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                            ),
                          ],
                        );
                      },
                    );
                  } else {
                    return Text(
                      "error",
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
