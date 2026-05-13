import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Modo Escuro'),
            subtitle: const Text('Alterar o tema do aplicativo'),
            secondary: const Icon(Icons.brightness_6),
            value: appProvider.isDarkMode,
            onChanged: (value) => appProvider.toggleDarkMode(),
          ),
          const Divider(),
          ListTile(
            title: const Text('Atualizar Banco de Questões'),
            subtitle: const Text('Buscar novas questões online'),
            leading: const Icon(Icons.cloud_download),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Buscando atualizações...')),
              );
            },
          ),
          ListTile(
            title: const Text('Limpar Histórico'),
            subtitle: const Text('Apagar todos os resultados salvos'),
            leading: const Icon(Icons.delete_forever),
            onTap: () {
              // Implementar limpeza
            },
          ),
          const Divider(),
          const AboutListTile(
            icon: Icon(Icons.info),
            applicationName: 'Aprova+',
            applicationVersion: '1.0.0',
            applicationLegalese: '© 2026 Aprova+ Simulados',
            child: Text('Sobre o Aplicativo'),
          ),
        ],
      ),
    );
  }
}
