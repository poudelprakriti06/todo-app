import 'package:flutter/material.dart';
import 'package:to_do/todo.dart';

class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  List<Todo> todos = [
    Todo(todo: "Prob"),
    Todo(todo: "wap")
  ];
final TextEditingController addtodo = TextEditingController();


  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        backgroundColor: Colors.blueGrey[100],
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.menu,
            size: 30,
            color: Colors.black,),
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20)
              ),
              child: Icon(Icons.person,
              size: 30,),
            )
          ],
        ),
        ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(20)
              ),
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search)
                ),
              ),
            ),
            SizedBox(height: 30,),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("All ToDos",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
              textAlign: TextAlign.left,),
            ),
            SizedBox(height: 10,),
            Expanded(
              child: ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index){
                    final todo = todos[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical:8.0),
                      child: Card(
                        child: ListTile(
                          leading: IconButton(onPressed: (){
                            setState(() {
                              todo.done = !todo.done;
                            });
                          }, icon: Icon(todo.done? Icons.check_box : Icons.check_box_outline_blank),),
                          title: Text(todo.todo),
                          trailing: IconButton(onPressed: (){
                            showDialog(context: context, builder: (context) {
                              return AlertDialog(
                                title: Text("Delete todo"),
                                content: Text("Are you sure you want to delete it?"),
                                actions: [
                                  TextButton(onPressed: (){
                                    Navigator.pop(context);
                                  }, child: Text("Cancel")),
                                  TextButton(onPressed: (){
                                    setState(() {
                                      todos.removeAt(index);
                                    });
                                    Navigator.pop(context);
                                  }, child: Text("Delete", style: TextStyle(color: Colors.red),))
                                ],
                              );
                            });

                          }, icon: Icon(Icons.delete, color: Colors.red,)),
                      ),
                    ),);

                  }),
            ),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 10)],
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white
                ),
                child: TextField(
                  controller: addtodo,
                      decoration: InputDecoration(
                        hintText: 'Add to do list here',
                        border: OutlineInputBorder()
                      ),
                    ),
              ),
            ),
            SizedBox(width: 10,),
            Container(
              margin: EdgeInsets.only( right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10)
              ),
              child: ElevatedButton(onPressed: (){
                setState(() {
                  if (addtodo.text.isNotEmpty) {
                    todos.add(
                      Todo(todo: addtodo.text),
                    );
                    addtodo.clear();
                  }

                });
              }, child: Text("+", style: TextStyle(color: Colors.white, fontSize: 40),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                ),
              ),
            )
          ],
        ),
      )


    );
  }
}
