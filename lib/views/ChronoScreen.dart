import 'dart:async';
import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

  //////صفحه حساب الوقت/////

class ChronoScreen extends StatefulWidget {
  const ChronoScreen({super.key, required this.swimmers});

  final List<String> swimmers; // ترتيبهم = رقم الحارة

  @override
  State<ChronoScreen> createState() => ChronoScreenState();
}

class ChronoScreenState extends State<ChronoScreen> {
  final stopwatch = Stopwatch();
  final Map<int, Duration> results = {}; // رقم السباح -> وقته
  Timer? timer;

  void start() {
    stopwatch.start();
    timer = Timer.periodic(
      const Duration(milliseconds: 100),
      (_) => setState(() {}),
    );
    setState(() {});
  }

  void stop() {
    stopwatch.stop();
    timer?.cancel();
    setState(() {});
  }

  void reset() {
    stopwatch.reset();
    setState(results.clear);
  }

  void finish(int index) {
    setState(() => results[index] = stopwatch.elapsed);
    if (results.length == widget.swimmers.length) stop(); // الكل وصل
  }

  String format(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    final t = d.inMilliseconds % 1000 ~/ 100;
    return "$m:$s.$t";
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final running = stopwatch.isRunning;
    final allDone = results.length == widget.swimmers.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text("Poolside Chrono")),
      body: Column(
        children: [
          const SizedBox(height: 24),
          Text(
            format(stopwatch.elapsed),
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 56,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton(
                onPressed: running ? stop : (allDone ? null : start),
                style: FilledButton.styleFrom(backgroundColor: AppColors.navy),
                child: Text(running ? "Stop" : "Start"),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: running ? null : reset,
                child: const Text("Reset"),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: widget.swimmers.length,
              itemBuilder: (context, i) {
                final time = results[i];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.smallcontanir,
                      child: Text("${i + 1}"),
                    ),
                    title: Text(widget.swimmers[i]),
                    trailing: time != null
                        ? Text(
                            format(time),
                            style: const TextStyle(
                              color: AppColors.activecolor,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          )
                        : TextButton(
                            onPressed: running ? () => finish(i) : null,
                            child: const Text("Finish"),
                          ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
