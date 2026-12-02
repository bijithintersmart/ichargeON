// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:ichargeon/core/theme/app_colors.dart';
// import 'package:ichargeon/core/utils/app_utils/functions.dart';
// import 'package:intl/intl.dart';

// class PackageDetails extends StatefulWidget {
//   final bool enableSwap;
//   const PackageDetails({super.key, this.enableSwap = true});

//   @override
//   State<PackageDetails> createState() => _PackageDetailsState();
// }

// class _PackageDetailsState extends State<PackageDetails> {
//   final bool _isLoading = false;

//   final Map<String, dynamic> userData = {
//     'package': 'Weekly Package',
//     'lastRentedTime':
//         DateTime.now().subtract(const Duration(hours: 3, minutes: 45)),
//     'swapCount': 3,
//     'totalCost': 299.0,
//     'gst': 53.82,
//     'currentStation': {
//       'name': 'Metro City Station',
//       'address': 'Kacheripady, Ernakulam, Kerala',
//       'operatingHours': '10:00 AM - 10:00 PM',
//       'availableBanks': 7,
//       'totalBanks': 12,
//       'stationID': 'ST-34298131',
//       'status': 'Open',
//     },
//     'previousStation': {
//       'name': 'Central Station',
//       'address': 'Rajaji Rd, Shenoys, Kochi, Ernakulam, Kerala',
//       'swappedAt': DateTime.now().subtract(const Duration(days: 1, hours: 5)),
//     },
//   };

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.surface,
//         foregroundColor: Theme.of(context).colorScheme.surface,
//         surfaceTintColor: Theme.of(context).colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           onPressed: () {
//             if (GoRouter.of(context).canPop()) {
//               GoRouter.of(context).pop();
//             }
//           },
//           icon: Icon(
//             Icons.arrow_back,
//             color: Colors.white,
//           ),
//         ),
//         title: Text(
//           'Package Details',
//           style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//         ),
//         bottom: PreferredSize(
//           preferredSize: Size.fromHeight(60),
//           child: _buildPackageHeader(),
//         ),
//       ),
//       body: SafeArea(
//         child: _isLoading
//             ? const Center(
//                 child: CircularProgressIndicator(
//                   color: Color(0xFF6ABE55),
//                 ),
//               )
//             : SingleChildScrollView(
//                 physics: const ClampingScrollPhysics(),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     if (widget.enableSwap) _buildSwapStatus(),
//                     _buildCurrentStationCard(),
//                     _buildRentalDetailsCard(),
//                     _buildPreviousSwapCard(),
//                     const SizedBox(height: 80),
//                   ],
//                 ),
//               ),
//       ),
//       floatingActionButton: !widget.enableSwap
//           ? SizedBox.shrink()
//           : FloatingActionButton.extended(
//               onPressed: () {},
//               backgroundColor: const Color(0xFF6ABE55),
//               icon: const Icon(Icons.swap_horiz),
//               label: const Text('Initiate Swap'),
//             ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }

//   Widget _buildPackageHeader() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surface,
//         // borderRadius: const BorderRadius.only(
//         //   bottomLeft: Radius.circular(30),
//         //   bottomRight: Radius.circular(30),
//         // ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   const Icon(
//                     Icons.flash_on,
//                     color: Color(0xFF6ABE55),
//                     size: 18,
//                   ),
//                   const SizedBox(width: 6),
//                   Text(
//                     userData['package'],
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 '₹${userData['totalCost']} • GST Included',
//                 style: TextStyle(
//                   color: Colors.grey[400],
//                   fontSize: 13,
//                 ),
//               ),
//             ],
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color: const Color(0xFF6ABE55).withValues(alpha: 0.2),
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(
//                 color: const Color(0xFF6ABE55),
//                 width: 1.5,
//               ),
//             ),
//             child: Row(
//               children: [
//                 const Icon(
//                   Icons.swap_vert,
//                   color: Color(0xFF6ABE55),
//                   size: 18,
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   'Swap #${userData['swapCount']}',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF6ABE55),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ).animate().fadeIn(duration: 600.ms).slideY(
//         begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOutQuad);
//   }

//   Widget _buildSwapStatus() {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 24, 16, 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             const Color(0xFF6ABE55),
//             const Color(0xFF6ABE55).withValues(alpha: 0.7),
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF6ABE55).withValues(alpha: 0.3),
//             blurRadius: 15,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Swap Status',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 20),
//           const Row(
//             children: [
//               CircleAvatar(
//                 backgroundColor: Colors.white,
//                 radius: 24,
//                 child: Icon(
//                   Icons.battery_charging_full,
//                   color: Color(0xFF6ABE55),
//                   size: 28,
//                 ),
//               ),
//               SizedBox(width: 16),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Battery Ready for Swap',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   Text(
//                     'Dock ID: PS-8734',
//                     style: TextStyle(
//                       color: Colors.white70,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           LinearProgressIndicator(
//             value: 1.0,
//             backgroundColor: Colors.white.withValues(alpha: 0.2),
//             color: Colors.white,
//             minHeight: 8,
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ],
//       ),
//     ).animate().fadeIn(duration: 800.ms, delay: 400.ms).scale(
//         begin: const Offset(0.95, 0.95),
//         duration: 800.ms,
//         delay: 400.ms,
//         curve: Curves.easeOutQuad);
//   }

//   Widget _buildCurrentStationCard() {
//     final station = userData['currentStation'];
//     // final availabilityPercentage =
//     //     station['availableBanks'] / station['totalBanks'];

//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surface,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Current Station',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               // Container(
//               //   padding:
//               //       const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//               //   decoration: BoxDecoration(
//               //     color: const Color(0xFF6ABE55).withValues(alpha:0.2),
//               //     borderRadius: BorderRadius.circular(12),
//               //   ),
//               //   child: Row(
//               //     children: [
//               //       const Icon(
//               //         Icons.circle,
//               //         color: Color(0xFF6ABE55),
//               //         size: 8,
//               //       ),
//               //       const SizedBox(width: 4),
//               //       Text(
//               //         station['status'],
//               //         style: const TextStyle(
//               //           color: Color(0xFF6ABE55),
//               //           fontWeight: FontWeight.bold,
//               //           fontSize: 12,
//               //         ),
//               //       ),
//               //     ],
//               //   ),
//               // ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF6ABE55).withValues(alpha: 0.2),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Icon(
//                   Icons.location_on,
//                   color: Color(0xFF6ABE55),
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     station['name'],
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     station['address'],
//                     style: TextStyle(
//                       color: Colors.grey[400],
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           const Divider(height: 1, thickness: 1),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildStationInfoItem(
//                   icon: Icons.access_time,
//                   label: 'Hours',
//                   value: station['operatingHours'],
//                 ),
//               ),
//               Expanded(
//                 child: _buildStationInfoItem(
//                   icon: Icons.badge,
//                   label: 'Station ID',
//                   value: station['stationID'],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildStationInfoItem(
//                   icon: Icons.battery_charging_full_sharp,
//                   label: 'Available',
//                   value: "${station['availableBanks']} Batteries",
//                 ),
//               ),
//               Expanded(
//                 child: _buildStationInfoItem(
//                   icon: Icons.flash_on,
//                   label: 'Slots',
//                   value:
//                       // '${station['availableBanks']}/${station['totalBanks']} Available',
//                       '${station['totalBanks']} Slots',
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           // const Text(
//           //   'Available Powerbanks',
//           //   style: TextStyle(
//           //     fontSize: 14,
//           //     fontWeight: FontWeight.w500,
//           //   ),
//           // ),
//           // const SizedBox(height: 8),
//           // ClipRRect(
//           //   borderRadius: BorderRadius.circular(10),
//           //   child: Stack(
//           //     children: [
//           //       LinearProgressIndicator(
//           //         value: availabilityPercentage,
//           //         backgroundColor: Colors.grey[800],
//           //         color: const Color(0xFF6ABE55),
//           //         minHeight: 24,
//           //       ),
//           //       Positioned.fill(
//           //         child: Center(
//           //           child: Text(
//           //             '${station['availableBanks']} of ${station['totalBanks']} Powerbanks',
//           //             style: const TextStyle(
//           //               color: Colors.white,
//           //               fontWeight: FontWeight.bold,
//           //               fontSize: 12,
//           //             ),
//           //           ),
//           //         ),
//           //       ),
//           //     ],
//           //   ),
//           // ),
//           // const SizedBox(height: 16),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               onPressed: () =>
//                   getDirectionsUrl(destLatLng: LatLng(9.990335, 76.287328)),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.grey[800],
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 padding: const EdgeInsets.symmetric(vertical: 12),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               icon: const Icon(Icons.map, size: 18),
//               label: const Text('View Station Location'),
//             ),
//           ),
//         ],
//       ),
//     ).animate().fadeIn(duration: 800.ms, delay: 600.ms).slideY(
//         begin: 0.2,
//         end: 0,
//         duration: 800.ms,
//         delay: 600.ms,
//         curve: Curves.easeOutQuad);
//   }

//   Widget _buildStationInfoItem({
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Icon(
//               icon,
//               size: 14,
//               color: Colors.grey[400],
//             ),
//             const SizedBox(width: 6),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.grey[400],
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: const TextStyle(
//             fontWeight: FontWeight.w500,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildRentalDetailsCard() {
//     final formatter = DateFormat('MMM dd, yyyy • hh:mm a');
//     final lastRentedTime = formatter.format(userData['lastRentedTime']);

//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surface,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Rental Details',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.withValues(alpha: 0.2),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   'Active',
//                   style: TextStyle(
//                     color: Colors.blue,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 12,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           _buildDetailRow(
//             icon: Icons.access_time,
//             label: 'Last Rented',
//             value: lastRentedTime,
//           ),
//           const SizedBox(height: 12),
//           _buildDetailRow(
//             icon: Icons.swap_horiz,
//             label: 'Swap Count',
//             value: '${userData['swapCount']} swaps',
//           ),
//           const SizedBox(height: 12),
//           _buildDetailRow(
//             icon: Icons.currency_rupee,
//             label: 'Base Cost',
//             value: '₹${userData['totalCost'] - userData['gst']}',
//           ),
//           const SizedBox(height: 12),
//           _buildDetailRow(
//             icon: Icons.receipt,
//             label: 'GST (18%)',
//             value: '₹${userData['gst']}',
//           ),
//           const Divider(height: 24),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Total Cost',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 '₹${userData['totalCost']}',
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF6ABE55),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ).animate().fadeIn(duration: 800.ms, delay: 800.ms).slideY(
//         begin: 0.2,
//         end: 0,
//         duration: 800.ms,
//         delay: 800.ms,
//         curve: Curves.easeOutQuad);
//   }

//   Widget _buildPreviousSwapCard() {
//     final previousStation = userData['previousStation'];
//     final formatter = DateFormat('MMM dd, yyyy • hh:mm a');
//     final swappedAt = formatter.format(previousStation['swappedAt']);

//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surface,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Previous Swap',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 16),
//           ListView.separated(
//               separatorBuilder: (_, i) => SizedBox(
//                     height: 15,
//                   ),
//               shrinkWrap: true,
//               itemCount: 2,
//               itemBuilder: (_, i) {
//                 return Card(
//                   elevation: 5,
//                   color: AppColors.cardShade,
//                   child: Padding(
//                     padding: const EdgeInsets.all(15),
//                     child: Column(
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 color: Colors.amber.withValues(alpha: 0.2),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: const Icon(
//                                 Icons.history,
//                                 color: Colors.amber,
//                               ),
//                             ),
//                             const SizedBox(width: 16),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   previousStation['name'],
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 Text(
//                                   previousStation['address'],
//                                   style: TextStyle(
//                                     color: Colors.grey[400],
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),
//                         Row(
//                           children: [
//                             const Icon(
//                               Icons.access_time,
//                               size: 16,
//                               color: Colors.grey,
//                             ),
//                             const SizedBox(width: 8),
//                             Text(
//                               'Swapped on $swappedAt',
//                               style: TextStyle(
//                                 color: Colors.grey[400],
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//                 );
//               }),
//         ],
//       ),
//     ).animate().fadeIn(duration: 800.ms, delay: 1000.ms).slideY(
//         begin: 0.2,
//         end: 0,
//         duration: 800.ms,
//         delay: 1000.ms,
//         curve: Curves.easeOutQuad);
//   }

//   Widget _buildDetailRow({
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       children: [
//         Icon(
//           icon,
//           size: 18,
//           color: Colors.grey,
//         ),
//         const SizedBox(width: 12),
//         Text(
//           '$label:',
//           style: TextStyle(
//             color: Colors.grey[400],
//           ),
//         ),
//         const Spacer(),
//         Text(
//           value,
//           style: const TextStyle(
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }
