# Navigator 

A new Flutter project.

## Getting Started

<pre>
fast page

ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                         <h4> প্রথমত এখানে ফোকাস করো আমরা অন্য পেজে ডাটা পাঠাচ্ছি</h4>
                     return Profile(name: "Adnan", age: 222);
                    },
                  ),
                );
              },
              child: Text(
                "Profile Page",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

last page

class Profile extends StatelessWidget {
  <h4> ২ টি ভ্যারিয়েবল তৈরি করলাম এবং ডাটা গ্রহণ করলাম ( কনস্ট্রাক্টর ) </h4>
  final String name;
  final int age;

  <h4>সঠিক কনস্ট্রাকটর যা রিকোয়ার্ড ডেটা রিসিভ করবে</h4>
   const Profile({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Test 5"),
        leading: Icon(Icons.menu),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.one_x_mobiledata_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Text(
            "This is a Profile Page",
            style: TextStyle(color: Colors.pink, fontSize: 30),
          ),
          Card(
            shape: Border.all(color: Colors.pink, width: 2),
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 5, vertical: 5),
              child: Container(
                height: 220,
                width: double.infinity,
                color: Colors.black,
                //call parameter
                child: Text(name, style: TextStyle(color: Colors.cyan)),
              ),
            ),
          ),
          Container(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: () {
                // পপ ব্যবহার করলে তার পূর্বের পেইজে ফিরে আসে
                Navigator.pop(context);
              },
              child: Text(
                "Home Page",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



</pre>