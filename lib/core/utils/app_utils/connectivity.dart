// import 'package:connectivity_plus/connectivity_plus.dart';

// // This class can check for the connectivity of this application (Internet availability)

// class AppConnectivity {
//   late List<ConnectivityResult> connectivityResult;
//   Future<void> init() async {
//     connectivityResult = await (Connectivity().checkConnectivity());
//   }

//   // Check for internet availability
//   bool isConnectedToInternet({List<ConnectivityResult>? results}) {
//     if (results == null) {
//       if (connectivityResult.contains(ConnectivityResult.mobile) ||
//           connectivityResult.contains(ConnectivityResult.wifi) ||
//           connectivityResult.contains(ConnectivityResult.ethernet)) {
//         return true;
//       } else {
//         return false;
//       }
//     } else {
//       if (results.contains(ConnectivityResult.mobile) ||
//           results.contains(ConnectivityResult.wifi) ||
//           results.contains(ConnectivityResult.ethernet)) {
//         return true;
//       } else {
//         return false;
//       }
//     }
//   }

//   // Listen to internet availability
//   Stream<List<ConnectivityResult>> listen() {
//     return Connectivity().onConnectivityChanged;
//   }
// }
