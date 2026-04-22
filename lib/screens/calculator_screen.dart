import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../models/calculator_mode.dart';
import '../widgets/display_area.dart';
import '../widgets/button_grid.dart';
import '../widgets/mode_selector.dart';
import 'settings_screen.dart';
import 'history_screen.dart';
class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final p = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),


      drawer: Drawer(
        backgroundColor: const Color(0xFF1E1E1E),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF262626)),
              child: Center(
                child: Text(
                  "CALCULATOR MODES",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ),
            _buildDrawerItem(context, "Basic Mode", CalculatorMode.basic, p),
            _buildDrawerItem(context, "Scientific Mode", CalculatorMode.scientific, p),
            _buildDrawerItem(context, "Programmer Mode", CalculatorMode.programmer, p),
          ],
        ),
      ),


      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          p.cheDoHienTai.toString().split('.').last.toUpperCase(),
          style: const TextStyle(fontSize: 14, color: Colors.white60),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white60),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HistoryScreen()),
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white60),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),


      body: SafeArea(
        child: Column(
          children: [

            const ModeSelector(),


             Expanded(
              flex: p.cheDoHienTai == CalculatorMode.programmer ? 3 : 2,
              child: const DisplayArea(),
            ),


            const Expanded(
              flex: 4,
              child: ButtonGrid(),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildDrawerItem(
      BuildContext context,
      String title,
      CalculatorMode mode,
      CalculatorProvider p
      ) {
    bool isSelected = p.cheDoHienTai == mode;

    return ListTile(
      leading: Icon(
        mode == CalculatorMode.basic ? Icons.calculate :
        mode == CalculatorMode.scientific ? Icons.science : Icons.code,
        color: isSelected ? Colors.cyanAccent : Colors.white60,
      ),
      title: Text(
        title,
        style: TextStyle(
            color: isSelected ? Colors.cyanAccent : Colors.white
        ),
      ),
      selected: isSelected,
      onTap: () {
        p.doiCheDo(mode);
        Navigator.pop(context);
      },
    );
  }
}