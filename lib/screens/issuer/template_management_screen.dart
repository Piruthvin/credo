import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';

class TemplateManagementScreen extends StatefulWidget {
  const TemplateManagementScreen({super.key});

  @override
  State<TemplateManagementScreen> createState() => _TemplateManagementScreenState();
}

class _TemplateManagementScreenState extends State<TemplateManagementScreen> {
  final List<Map<String, String>> _templates = [
    {'id': 'template_1', 'name': 'Blockchain Certificate Template', 'type': 'PDF'},
    {'id': 'template_2', 'name': 'Web Development Certificate', 'type': 'PNG'},
    {'id': 'template_3', 'name': 'Data Science Certificate', 'type': 'PDF'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Certificate Templates'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _templates.length,
        itemBuilder: (context, index) {
          final template = _templates[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            child: ListTile(
              leading: Icon(
                template['type'] == 'PDF' ? Icons.picture_as_pdf : Icons.image,
                color: template['type'] == 'PDF' ? Colors.red : Colors.blue,
              ),
              title: Text(template['name']!),
              subtitle: Text('Type: ${template['type']} • ID: ${template['id']}'),
              trailing: PopupMenuButton(
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'use',
                    child: Row(
                      children: [
                        Icon(Icons.check_circle),
                        SizedBox(width: 8),
                        Text('Use Template'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit),
                        SizedBox(width: 8),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete),
                        SizedBox(width: 8),
                        Text('Delete'),
                      ],
                    ),
                  ),
                ],
                onSelected: (value) => _handleTemplateAction(value, template),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/issuer/template'),
        icon: const Icon(Icons.add),
        label: const Text('Add Template'),
      ),
    );
  }

  void _handleTemplateAction(String action, Map<String, String> template) {
    switch (action) {
      case 'use':
        Navigator.of(context).pushNamed('/issuer/issue', arguments: template);
        break;
      case 'edit':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Edit template: ${template['name']} (mock)')),
        );
        break;
      case 'delete':
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Template'),
            content: Text('Are you sure you want to delete "${template['name']}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  setState(() => _templates.remove(template));
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Template deleted')),
                  );
                },
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        break;
    }
  }
}
