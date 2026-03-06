import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/contact_viewmodel.dart';
import 'contact_form_screen.dart';
import 'contact_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Contactos'),
      ),
      // Consumer escucha los cambios del ViewModel y redibuja esta parte
      body: Consumer<ContactViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.contacts.isEmpty) {
            return const Center(child: Text('No hay contactos. Presiona + para agregar uno.'));
          }
          
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: viewModel.contacts.length,
            itemBuilder: (context, index) {
              final contact = viewModel.contacts[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ListTile(
                  // --- AQUÍ ESTÁ LA MAGIA DEL CLIC ---
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ContactDetailScreen(contact: contact),
                      ),
                    );
                  },
                  // ------------------------------------
                  contentPadding: const EdgeInsets.all(12),
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.blueAccent.shade100,
                    child: Text(
                      contact.name.isNotEmpty ? contact.name[0].toUpperCase() : '?',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent, fontSize: 20),
                    ),
                  ),
                  title: Text(
                    '${contact.name} ${contact.lastName}'.trim(), 
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Row(children: [const Icon(Icons.phone, size: 14, color: Colors.grey), const SizedBox(width: 4), Text(contact.phone)]),
                      const SizedBox(height: 2),
                      Row(children: [const Icon(Icons.email, size: 14, color: Colors.grey), const SizedBox(width: 4), Text(contact.email)]),
                    ],
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ContactFormScreen(contact: contact)));
                      } else if (value == 'delete') {
                        viewModel.deleteContact(contact.id!);
                      }
                    },
                    itemBuilder: (BuildContext context) => [
                      const PopupMenuItem(value: 'edit', child: Row(children: [Icon(Icons.edit, color: Colors.blue), SizedBox(width: 8), Text('Editar')])),
                      const PopupMenuItem(value: 'delete', child: Row(children: [Icon(Icons.delete, color: Colors.red), SizedBox(width: 8), Text('Eliminar')])),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      // Posiciona el botón en la parte inferior izquierda (startFloat)
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ContactFormScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}