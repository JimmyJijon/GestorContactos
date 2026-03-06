import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contact.dart';
import '../viewmodels/contact_viewmodel.dart';

class ContactFormScreen extends StatefulWidget {
  final Contact? contact;

  const ContactFormScreen({super.key, this.contact});

  @override
  State<ContactFormScreen> createState() => _ContactFormScreenState();
}

class _ContactFormScreenState extends State<ContactFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name, _lastName, _phone, _email, _address;

  @override
  void initState() {
    super.initState();
    _name = widget.contact?.name ?? '';
    _lastName = widget.contact?.lastName ?? '';
    _phone = widget.contact?.phone ?? '';
    _email = widget.contact?.email ?? '';
    _address = widget.contact?.address ?? '';
  }

  void _saveContact() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final viewModel = Provider.of<ContactViewModel>(context, listen: false);
      
      final newContact = Contact(
        id: widget.contact?.id,
        name: _name,
        lastName: _lastName,
        phone: _phone,
        email: _email,
        address: _address,
      );

      if (widget.contact == null) {
        viewModel.addContact(newContact);
      } else {
        viewModel.updateContact(newContact);
      }
      Navigator.pop(context);
    }
  }

  // Método de ayuda para crear campos de texto estilizados
  Widget _buildTextField({
    required String label,
    required String initialValue,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    required Function(String?) onSaved,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        initialValue: initialValue,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
        keyboardType: keyboardType,
        validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
        onSaved: onSaved,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.contact != null;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Contacto' : 'Nuevo Contacto'),
        elevation: 0,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView( // Permite hacer scroll si el teclado tapa los campos
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(label: 'Nombre', initialValue: _name, icon: Icons.person, onSaved: (val) => _name = val!),
              _buildTextField(label: 'Apellido', initialValue: _lastName, icon: Icons.person_outline, onSaved: (val) => _lastName = val!),
              _buildTextField(label: 'Teléfono', initialValue: _phone, icon: Icons.phone, keyboardType: TextInputType.phone, onSaved: (val) => _phone = val!),
              _buildTextField(label: 'Correo Electrónico', initialValue: _email, icon: Icons.email, keyboardType: TextInputType.emailAddress, onSaved: (val) => _email = val!),
              _buildTextField(label: 'Dirección', initialValue: _address, icon: Icons.location_on, onSaved: (val) => _address = val!),
              
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _saveContact,
                  icon: const Icon(Icons.save),
                  label: Text(isEditing ? 'Actualizar Contacto' : 'Guardar Contacto', style: const TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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