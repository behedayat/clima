import 'package:flutter/material.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool notifications = true;
  bool darkMode = true;

  String tempUnit = "°C";
  String windUnit = "m/s";
  String pressureUnit = "hPa";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),


      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [


            _buildSection(
              title: "Units",
              children: [

                _buildDropdownTile(
                  title: "Temperature",
                  value: tempUnit,
                  items: const ["°C", "°F"],
                  onChanged: (v) => setState(() => tempUnit = v!),
                ),

                _buildDropdownTile(
                  title: "Wind Speed",
                  value: windUnit,
                  items: const ["m/s", "km/h"],
                  onChanged: (v) => setState(() => windUnit = v!),
                ),

                _buildDropdownTile(
                  title: "Pressure",
                  value: pressureUnit,
                  items: const ["hPa", "inHg"],
                  onChanged: (v) => setState(() => pressureUnit = v!),
                ),
              ],
            ),

            const SizedBox(height: 20),

            _buildSection(
              title: "General",
              children: [

                _buildSwitchTile(
                  title: "Notifications",
                  value: notifications,
                  onChanged: (v) => setState(() => notifications = v),
                  icon: Icons.notifications,
                ),

                _buildSwitchTile(
                  title: "Dark Mode",
                  value: darkMode,
                  onChanged: (v) => setState(() => darkMode = v),
                  icon: Icons.dark_mode,
                ),
              ],
            ),

            const SizedBox(height: 20),

            _buildSection(
              title: "About",
              children: [
                ListTile(
                  leading: const Icon(Icons.info, color: Colors.white70),
                  title: const Text("Clima Luxe"),
                  subtitle: const Text("Version 1.0.0"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                )
              ],
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1C2A3A), Color(0xFF0F172A)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 10,
            offset: Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }


  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required Function(bool) onChanged,
    required IconData icon,
  }) {
    return SwitchListTile(
      secondary: Icon(icon, color: Colors.white70),
      title: Text(title),
      value: value,
      activeColor: Colors.blueAccent,
      onChanged: onChanged,
    );
  }


  Widget _buildDropdownTile({
    required String title,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0B1220),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: DropdownButton<String>(
              value: value,
              dropdownColor: const Color(0xFF1C2A3A),
              underline: const SizedBox(),
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}