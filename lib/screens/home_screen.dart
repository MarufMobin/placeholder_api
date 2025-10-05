import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List users = [];
  bool isLoading = false;
  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true;
    });
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
      headers: {
        'Accept' : 'application/json',
      }
    );
    setState(() {
      isLoading = false;
    });
    if( response.statusCode == 200 ){
      users = jsonDecode(response.body);
    }else{
      throw Exception('Some thing went Wrong');
    }

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchUsers();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Placeholder Api',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: isLoading ? Center(
        child: CircularProgressIndicator(
          strokeWidth: 8,
          constraints: BoxConstraints(minHeight: 200,minWidth: 200),
          color: Colors.blue,
        ),
      ): ListView.builder(
        padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.deepPurple,
              child: Text(
                user['name'][0],
                style: TextStyle(color: Colors.white, fontSize: 28),
              ),
            ),
            title: Text(user['name']),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Text('Username:${user['username']}', style: TextStyle(color: Colors.grey)),
                Text('email:${user['email']}', style: TextStyle(color: Colors.grey)),
                Text('address:${user['address']['city']}', style: TextStyle(color: Colors.grey)),
                Text('Phone:${user['phone']}', style: TextStyle(color: Colors.grey)),
                Text('company:${user['company']['name']}', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        },
      ),
    );
  }
}
