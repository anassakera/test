import 'package:flutter/material.dart';
import 'dart:ui';

class SecondScreen extends StatelessWidget {
  const SecondScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E5F0),
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNeumorphicIcon(Icons.cloud_outlined),
                  _buildNeumorphicCircle(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            const Color(0xFFD5D5E5),
                          ],
                        ),
                      ),
                      child: Icon(
                        Icons.person,
                        color: Colors.grey.shade600,
                        size: 20,
                      ),
                    ),
                  ),
                  _buildNeumorphicIcon(Icons.menu),
                ],
              ),
            ),

            // Recents Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        color: Colors.grey.shade400,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Recents',
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.list,
                        color: Colors.grey.shade300,
                        size: 22,
                      ),
                      const SizedBox(width: 15),
                      Icon(
                        Icons.grid_view,
                        color: Colors.grey.shade400,
                        size: 22,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Files Grid
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 3,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 20,
                        children: [
                          _buildFileItem(
                            Icons.folder_zip,
                            'Archive',
                            '.zip',
                            Colors.blue.shade400,
                          ),
                          _buildFileItem(
                            Icons.lightbulb,
                            'Illustration',
                            '.eps',
                            Colors.amber.shade400,
                          ),
                          _buildFileItem(
                            Icons.palette,
                            'Artwork',
                            '.psd',
                            Colors.pink.shade300,
                          ),
                          _buildFileItem(
                            Icons.language,
                            'Site',
                            '.link',
                            Colors.purple.shade300,
                          ),
                          _buildFileItem(
                            Icons.insert_drive_file,
                            'Filetype',
                            '.unknown',
                            Colors.cyan.shade400,
                          ),
                          _buildFileItem(
                            Icons.apps,
                            'App',
                            '.xcode',
                            Colors.pink.shade400,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Bottom Dark Section
                    Container(
                      height: 420,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF2D3250),
                            const Color(0xFF1F2339),
                          ],
                        ),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 30),
                          // Additional Files (Blurred)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildBlurredFileItem(
                                  Icons.folder,
                                  Colors.pink.shade200,
                                ),
                                _buildBlurredFileItem(
                                  Icons.folder,
                                  Colors.pink.shade300,
                                ),
                                _buildBlurredFileItem(
                                  Icons.text_snippet,
                                  Colors.blue.shade300,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 30),

                          // Date Timeline
                          Container(
                            height: 120,
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                _buildDateColumn('15', 'AUG', 100, true),
                                _buildDateColumn('14', '', 85, false),
                                _buildDateColumn('13', '', 70, false),
                                _buildDateColumn('12', '', 60, false),
                                _buildDateColumn('11', '', 50, false),
                              ],
                            ),
                          ),

                          const SizedBox(height: 30),

                          // Refresh Button
                          _buildNeumorphicCircleDark(
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    const Color(0xFF3D4565),
                                    const Color(0xFF2D3250),
                                  ],
                                ),
                              ),
                              child: Icon(
                                Icons.refresh,
                                color: Colors.blue.shade400,
                                size: 28,
                              ),
                            ),
                          ),

                          const Spacer(),

                          // Bottom Navigation
                          Container(
                            height: 60,
                            margin: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Icon(
                                  Icons.home,
                                  color: Colors.grey.shade700,
                                  size: 28,
                                ),
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.blue.shade400,
                                        Colors.blue.shade600,
                                      ],
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.location_on,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNeumorphicIcon(IconData icon) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFE5E5F0),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            blurRadius: 10,
            offset: const Offset(-5, -5),
          ),
          BoxShadow(
            color: Colors.grey.shade400.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(5, 5),
          ),
        ],
      ),
      child: Icon(
        icon,
        color: Colors.grey.shade600,
        size: 22,
      ),
    );
  }

  Widget _buildNeumorphicCircle({required Widget child}) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFE5E5F0),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            blurRadius: 10,
            offset: const Offset(-5, -5),
          ),
          BoxShadow(
            color: Colors.grey.shade400.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(5, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildNeumorphicCircleDark({required Widget child}) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF2D3250),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(5, 5),
          ),
          BoxShadow(
            color: const Color(0xFF3D4565).withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(-5, -5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildFileItem(
    IconData icon,
    String title,
    String subtitle,
    Color iconColor,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: const Color(0xFFE5E5F0),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            blurRadius: 10,
            offset: const Offset(-5, -5),
          ),
          BoxShadow(
            color: Colors.grey.shade400.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(5, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300.withOpacity(0.5),
                  blurRadius: 8,
                  offset: const Offset(3, 3),
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.9),
                  blurRadius: 8,
                  offset: const Offset(-3, -3),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 30,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade800,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlurredFileItem(IconData icon, Color iconColor) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          width: 95,
          height: 95,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white.withOpacity(0.05),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1),
                ),
                child: Icon(
                  icon,
                  color: iconColor.withOpacity(0.6),
                  size: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateColumn(
    String day,
    String month,
    double height,
    bool isActive,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (month.isNotEmpty) ...[
          Text(
            day,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.white.withOpacity(0.6),
              fontSize: isActive ? 18 : 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            month,
            style: TextStyle(
              color: isActive ? Colors.white70 : Colors.white.withOpacity(0.4),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
        ] else ...[
          Text(
            day,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
        ],
        Container(
          width: 45,
          height: height,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(22),
              topRight: Radius.circular(22),
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isActive
                  ? [
                      Colors.blue.shade300,
                      Colors.blue.shade500,
                      Colors.blue.shade700,
                    ]
                  : [
                      const Color(0xFF4A5578),
                      const Color(0xFF3D4565),
                      const Color(0xFF2D3250),
                    ],
            ),
            boxShadow: [
              BoxShadow(
                color: isActive
                    ? Colors.blue.withOpacity(0.3)
                    : Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
