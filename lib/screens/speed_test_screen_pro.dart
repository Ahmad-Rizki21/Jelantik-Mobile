import 'package:flutter/material.dart';
import 'dart:async';
import 'package:speed_checker_plugin/speed_checker_plugin.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import '../utils/navigation_helper.dart';

class SpeedTestScreenPro extends StatefulWidget {
  const SpeedTestScreenPro({super.key});

  @override
  State<SpeedTestScreenPro> createState() => _SpeedTestScreenProState();
}

class _SpeedTestScreenProState extends State<SpeedTestScreenPro> {
  final _plugin = SpeedCheckerPlugin();
  String _status = 'Ready to test';
  double _downloadSpeed = 0;
  double _uploadSpeed = 0;
  int _ping = 0;
  int _percent = 0;
  bool _isTesting = false;
  bool _isTestFinished = false;
  String _isp = '';
  String _server = '';

  @override
  void initState() {
    super.initState();
    // iOS license key akan disetel di build() setelah context tersedia
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Set iOS license key (kosong untuk free version)
    // Di Android juga bisa tapi tidak akan berpengaruh
    _plugin.setIosLicenseKey('');
  }

  void _startSpeedTest() async {
    if (_isTesting) return;

    // Request location permission (required by SpeedChecker free version)
    var status = await Permission.location.status;
    if (!status.isGranted) {
      var result = await Permission.location.request();
      if (!result.isGranted) {
        setState(() {
          _status = 'Location permission required';
          _isTesting = false;
        });
        Fluttertoast.showToast(
          msg: 'Location permission is required for speed test',
          backgroundColor: Colors.orange,
          textColor: Colors.white,
        );
        return;
      }
    }

    setState(() {
      _isTesting = true;
      _isTestFinished = false;
      _status = 'Initializing...';
      _downloadSpeed = 0;
      _uploadSpeed = 0;
      _ping = 0;
      _percent = 0;
    });

    // Listen to results
    StreamSubscription? subscription;
    subscription = _plugin.speedTestResultStream.listen(
      (result) {
        if (mounted) {
          setState(() {
            _status = result.status;
            _ping = result.ping;
            _percent = result.percent;
            _downloadSpeed = result.downloadSpeed;
            _uploadSpeed = result.uploadSpeed;
            _isp = result.isp;
            _server = result.server;

            if (result.status.toLowerCase().contains('finished') ||
                result.status.toLowerCase().contains('completed')) {
              _isTestFinished = true;
              _isTesting = false;
              subscription?.cancel();
            }

            if (result.error.isNotEmpty) {
              Fluttertoast.showToast(
                msg: result.error,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          });
        }
      },
      onError: (error) {
        if (mounted) {
          setState(() {
            _status = 'Error: ${error.toString()}';
            _isTesting = false;
          });
          Fluttertoast.showToast(
            msg: 'Speed test error: ${error.toString()}',
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
        subscription?.cancel();
      },
    );

    // Add timeout to prevent infinite testing
    Future.delayed(const Duration(seconds: 60), () {
      if (mounted && _isTesting) {
        setState(() {
          _status = 'Test timeout';
          _isTesting = false;
        });
        Fluttertoast.showToast(
          msg: 'Speed test timed out after 60 seconds',
          backgroundColor: Colors.orange,
          textColor: Colors.white,
        );
        subscription?.cancel();
      }
    });

    // Start the test
    try {
      _plugin.startSpeedTest();
    } catch (e) {
      setState(() {
        _status = 'Error: ${e.toString()}';
        _isTesting = false;
      });
      Fluttertoast.showToast(
        msg: 'Failed to start speed test',
        backgroundColor: Colors.red,
      );
    }
  }

  String _formatSpeed(double mbps) {
    if (mbps >= 1) {
      if (mbps >= 100) {
        return '${mbps.toStringAsFixed(0)} Mbps';
      } else {
        return '${mbps.toStringAsFixed(1)} Mbps';
      }
    } else {
      return '${(mbps * 1000).toStringAsFixed(0)} Kbps';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF),
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1F2937)),
            onPressed: () => NavigationHelper.safePop(context),
          ),
        ),
        title: const Text(
          'Professional Speed Test',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xFFF0F3FF),
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ISP Info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Network Information',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.business, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _isp.isNotEmpty ? _isp : 'Detecting...',
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    if (_server.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.dns, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Server: $_server',
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (_ping > 0) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.timer, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 8),
                          Text(
                            'Ping: $_ping ms',
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Speed Meter
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (_isTesting || _percent > 0)
                      SizedBox(
                        width: 280,
                        height: 280,
                        child: CircularProgressIndicator(
                          value: _percent / 100,
                          strokeWidth: 15,
                          backgroundColor: const Color(0xFFF3F4F6),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _isTesting ? const Color(0xFF3B82F6) : const Color(0xFF10B981),
                          ),
                        ),
                      ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _formatSpeed(_downloadSpeed),
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _status,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        if (_isTestFinished) ...[
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                children: [
                                  const Icon(Icons.download, color: Color(0xFF10B981)),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatSpeed(_downloadSpeed),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Text('Download'),
                                ],
                              ),
                              Column(
                                children: [
                                  const Icon(Icons.upload, color: Color(0xFFF59E0B)),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatSpeed(_uploadSpeed),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Text('Upload'),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // Test Button
              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: _isTesting
                        ? [Colors.grey[400]!, Colors.grey[500]!]
                        : [const Color(0xFF3B82F6), const Color(0xFF1D4ED8)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF3B82F6).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: _isTesting ? null : _startSpeedTest,
                    child: Center(
                      child: _isTesting
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Testing... $_percent%',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            )
                          : const Text(
                              'START PROFESSIONAL TEST',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}