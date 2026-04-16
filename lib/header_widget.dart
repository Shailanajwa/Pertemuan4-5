import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String role;
  final int level;

  const HeaderWidget({
    super.key, 
    required this.name, 
    required this.role, 
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white,  Color.fromARGB(255, 255, 158, 191)],
          )
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(
                  "https://picsum.photos/seed/picsum/536/354"
                ),
              ),
              Positioned(
                right: 3,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 201, 116, 143),
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Text("Level $level",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 255, 247, 200),
                      fontSize: 10,
                      fontWeight: FontWeight.bold
                    ),
                  ),
      
                ),
              )
            ],
      
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 27),
                  ),
                Text(role),
                
              ],
            ),
          ),        
        ],
      ),
    );
  }
}