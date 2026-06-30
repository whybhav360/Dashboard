import 'package:flutter/material.dart';

class PerformanceChart extends StatelessWidget {
  const PerformanceChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isSmall = constraints.maxWidth < 500;
        return Container(
          width: double.infinity,
          height: 300,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Over All Performance",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      Text(
                        "The Years",
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                    ],
                  ),
                  if (!isSmall)
                    Row(
                      children: [
                        _buildLegend("Pending Done", Colors.redAccent),
                        const SizedBox(width: 12),
                        _buildLegend("Project Done", Colors.blueAccent),
                      ],
                    ),
                ],
              ),
              if (isSmall)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    children: [
                      _buildLegend("Pending Done", Colors.redAccent),
                      const SizedBox(width: 12),
                      _buildLegend("Project Done", Colors.blueAccent),
                    ],
                  ),
                ),
              const Expanded(
                child: Center(
                  child: Text("Chart Placeholder", textAlign: TextAlign.center),
                ),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("2015", style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text("2016", style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text("2017", style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text("2018", style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text("2019", style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text("2020", style: TextStyle(color: Colors.grey, fontSize: 10)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLegend(String label, Color color) {
    return Row(
      children: [
        CircleAvatar(radius: 4, backgroundColor: color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }
}
