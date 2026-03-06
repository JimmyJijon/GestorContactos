import 'package:flutter/foundation.dart';
import '../models/contact.dart';
import '../services/database_service.dart';

class ContactViewModel extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  
  // Lista privada que mantendrá el estado actual de los contactos en memoria
  List<Contact> _contacts = [];

  // Getter público para que la vista pueda leer los contactos
  List<Contact> get contacts => _contacts;

  // Cargar contactos desde la base de datos
  Future<void> loadContacts() async {
    _contacts = await _dbService.getContacts();
    notifyListeners(); // Avisa a la UI que la lista se actualizó
  }

  // Agregar un contacto
  Future<void> addContact(Contact contact) async {
    await _dbService.insertContact(contact);
    await loadContacts(); // Recargamos la lista completa para mantenerla sincronizada
  }

  // Actualizar un contacto
  Future<void> updateContact(Contact contact) async {
    await _dbService.updateContact(contact);
    await loadContacts();
  }

  // Eliminar un contacto
  Future<void> deleteContact(int id) async {
    await _dbService.deleteContact(id);
    await loadContacts();
  }
}