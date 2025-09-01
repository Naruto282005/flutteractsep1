import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Custom Activity',
      theme: ThemeData(primarySwatch: Colors.amber),
      home: CustomActivity(),
    );
  }
}

class CustomActivity extends StatelessWidget {
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: Duration(seconds: 2)),
    );
  }

  void _deleteAction(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Confirmation'),
        content: Text('Are you sure you want to delete this item?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar(context, 'Item deleted!');
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Custom App', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.amber,
        centerTitle: true,
        actions: [
          Tooltip(
            message: 'Search',
            child: IconButton(
              icon: Icon(Icons.search, color: Colors.white),
              onPressed: () => _showSnackBar(context, 'Search pressed!'),
            ),
          ),
          Tooltip(
            message: 'Notifications',
            child: IconButton(
              icon: Icon(Icons.notifications, color: Colors.white),
              onPressed: () => _showSnackBar(context, 'Notifications pressed!'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Welcome to My Custom Flutter App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            Container(
              width: double.infinity,
              height: 250,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.shutterstock.com%2Fdiscover%2Ffree-nature-images&psig=AOvVaw21XbLlrUyS-TeBg9ulk70E&ust=1756797009666000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCOjPqf-At48DFQAAAAAdAAAAABAE',
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) =>
                      progress == null ? child : Center(child: CircularProgressIndicator()),
                  errorBuilder: (context, error, stack) => Container(
                    color: Colors.grey[300],
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline, size: 50, color: Colors.red),
                          Text('Failed to load image', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Tooltip(
                  message: 'Edit Item',
                  child: ElevatedButton.icon(
                    onPressed: () => _showSnackBar(context, 'Edit button pressed!'),
                    icon: Icon(Icons.edit, color: Colors.white),
                    label: Text('Edit', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                ),
                Tooltip(
                  message: 'Delete Item',
                  child: ElevatedButton.icon(
                    onPressed: () => _deleteAction(context),
                    icon: Icon(Icons.delete, color: Colors.white),
                    label: Text('Delete', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.amber,
        child: Container(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Tooltip(
                message: 'Profile',
                child: IconButton(
                  icon: Icon(Icons.person, color: Colors.white, size: 28),
                  onPressed: () => _showSnackBar(context, 'Profile pressed!'),
                ),
              ),
              Tooltip(
                message: 'Home',
                child: IconButton(
                  icon: Icon(Icons.home, color: Colors.white, size: 28),
                  onPressed: () => _showSnackBar(context, 'Home pressed!'),
                ),
              ),
              Tooltip(
                message: 'Settings',
                child: IconButton(
                  icon: Icon(Icons.settings, color: Colors.white, size: 28),
                  onPressed: () => _showSnackBar(context, 'Settings pressed!'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}