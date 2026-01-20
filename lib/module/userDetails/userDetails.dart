import 'package:blog_app/core/model/userModel.dart';
import 'package:blog_app/core/provider/postProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserDetails extends StatelessWidget {
  final UserModel user;
  const UserDetails({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Details")),
      body: FutureBuilder(
        future: Provider.of<PostProvider>(context).getUsersPost(user.id),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (asyncSnapshot.hasError) {
            return Center(child: Text(asyncSnapshot.error.toString()));
          }
          return ListView(
            scrollDirection: Axis.vertical,
            children: [
              SizedBox(height: 16),
              ListTile(
                title: Text(user.name),
                subtitle: Text(user.email),
                leading: CircleAvatar(
                  child: Text(user.name.substring(0, 1).toUpperCase()),
                ),
              ),
              Spacer(),
              Text("User Personal Details"),

              Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    ListTile(title: Text("Phone"), subtitle: Text(user.phone)),
                    ListTile(
                      title: Text("Website"),
                      subtitle: Text(user.website),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Text("Company Details"),
              Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    ListTile(
                      title: Text("Company Name"),
                      subtitle: Text(user.company.name),
                    ),
                    ListTile(
                      title: Text("Company Catch Phrase"),
                      subtitle: Text(user.company.catchPhrase),
                    ),
                    ListTile(
                      title: Text("Company BS"),
                      subtitle: Text(user.company.bs),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Text("Address Details"),
              Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    ListTile(
                      title: Text("Street"),
                      subtitle: Text(user.address.street),
                    ),
                    ListTile(
                      title: Text("Suite"),
                      subtitle: Text(user.address.suite),
                    ),
                    ListTile(
                      title: Text("City"),
                      subtitle: Text(user.address.city),
                    ),
                    ListTile(
                      title: Text("Zipcode"),
                      subtitle: Text(user.address.zipcode.toString()),
                    ),
                  ],
                ),
              ),
              Spacer(),
            ],
          );
        },
      ),
    );
  }
}
