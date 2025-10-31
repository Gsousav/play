import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/trip_data_service.dart';
import 'screens/home_screen.dart';
import 'models/trip_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Lock to portrait orientation only
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eurotrip 2025',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const TripPlannerHome(),
    );
  }
}

class TripPlannerHome extends StatefulWidget {
  const TripPlannerHome({super.key});

  @override
  State<TripPlannerHome> createState() => _TripPlannerHomeState();
}

class _TripPlannerHomeState extends State<TripPlannerHome> {
  TripData? _tripData;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadTripData();
  }

  Future<void> _loadTripData() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      final tripData = await TripDataService.loadTripData();

      if (TripDataService.validateTripData(tripData)) {
        setState(() {
          _tripData = tripData;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Los datos del viaje no son válidos';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error al cargar los datos: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Eurotrip 2025'),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_errorMessage != null || _tripData == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Eurotrip 2025'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                _errorMessage ?? 'Error desconocido',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadTripData,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Eurotrip 2025'),
      ),
      body: HomeScreen(tripData: _tripData!),
    );
  }
}
