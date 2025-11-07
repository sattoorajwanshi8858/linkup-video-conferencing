import 'package:flutter/material.dart';

class MeetingScreen extends StatefulWidget {
  const MeetingScreen({super.key});

  @override
  State<MeetingScreen> createState() => MeetingScreenState();
}

class MeetingScreenState extends State<MeetingScreen> {
  bool isVideoOn = true;
  bool isAudioOn = true;
  bool isScreenSharing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Team Standup Meeting',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.people, color: Colors.white),
                    SizedBox(width: 16),
                    Icon(Icons.security, color: Colors.white),
                  ],
                ),
              ],
            ),
          ),

          // Video Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey[600],
                        child: const Icon(Icons.person, color: Colors.white, size: 30),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Participant ${index + 1}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Controls
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlButton(
                  icon: isAudioOn ? Icons.mic : Icons.mic_off,
                  label: isAudioOn ? 'Mute' : 'Unmute',
                  isActive: isAudioOn,
                  onPressed: () {
                    setState(() {
                      isAudioOn = !isAudioOn;
                    });
                  },
                ),
                _buildControlButton(
                  icon: isVideoOn ? Icons.videocam : Icons.videocam_off,
                  label: isVideoOn ? 'Stop Video' : 'Start Video',
                  isActive: isVideoOn,
                  onPressed: () {
                    setState(() {
                      isVideoOn = !isVideoOn;
                    });
                  },
                ),
                _buildControlButton(
                  icon: Icons.screen_share,
                  label: 'Share',
                  isActive: isScreenSharing,
                  onPressed: () {
                    setState(() {
                      isScreenSharing = !isScreenSharing;
                    });
                  },
                ),
                _buildControlButton(
                  icon: Icons.chat,
                  label: 'Chat',
                  isActive: false,
                  onPressed: () {},
                ),
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.call_end, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? Colors.blue : Colors.grey[700],
          ),
          child: IconButton(
            icon: Icon(icon, color: Colors.white),
            onPressed: onPressed,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}