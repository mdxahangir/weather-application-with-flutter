import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:novren_ecom/model/weather_model.dart';

class Hourlyweatherlistitem extends StatelessWidget {
  final Hour? hour;
  const Hourlyweatherlistitem({Key? key, this.hour}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      width: 120,
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  hour?.tempC?.round().toString() ?? "",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const Text("o", style: TextStyle(color: Colors.white)),
            ],
          ),

          // Container(
          //   height: 50,
          //   decoration: BoxDecoration(
          //     shape: BoxShape.circle,
          //     color: Colors.teal
          //   ),
          //   child: Image.network("https: ${hour?.condition?.icon.toString()}"),
          // )
          Container(
            height: 50,
            width: 50,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.teal,
            ),
            child: ClipOval(
              child: Image.network(
                "https:${hour?.condition?.icon ?? ''}", // Correct URL format
                fit: BoxFit.cover, // Makes the image fill the circle nicely
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.error, color: Colors.white),
              ),
            ),
          ),
          Text(
            DateFormat.j().format(DateTime.parse(hour?.time?.toString() ?? "")),
            style: TextStyle(color: Colors.white),
            
          ),
        ],
      ),
    );
  }
}
