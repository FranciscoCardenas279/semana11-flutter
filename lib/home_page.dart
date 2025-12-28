import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> clientes = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _agregarCliente(String nombre) {
    final limpio = nombre.trim();
    if (limpio.isEmpty) return;

    setState(() => clientes.add(limpio));
  }

  void _eliminarCliente(int index) {
    setState(() => clientes.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cliente eliminado')),
    );
  }

  Future<void> _mostrarDialogoAgregar() async {
    _controller.clear();

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Agregar cliente'),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Nombre',
              hintText: 'Ej: Juan Pérez',
              border: OutlineInputBorder(),
            ),
            autofocus: true,
            onSubmitted: (_) => _confirmarAgregar(context),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => _confirmarAgregar(context),
              child: const Text('Agregar'),
            ),
          ],
        );
      },
    );
  }

  void _confirmarAgregar(BuildContext dialogContext) {
    final nombre = _controller.text.trim();
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe un nombre válido')),
      );
      return;
    }
    _agregarCliente(nombre);
    Navigator.pop(dialogContext);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cliente agregado')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Clientes'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.people),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Total de clientes: ${clientes.length}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: _mostrarDialogoAgregar,
                      icon: const Icon(Icons.person_add),
                      label: const Text('Agregar'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: clientes.isEmpty
                  ? const _EmptyState()
                  : ListView.separated(
                      itemCount: clientes.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              child: Text(
                                clientes[index].isNotEmpty
                                    ? clientes[index][0].toUpperCase()
                                    : '?',
                              ),
                            ),
                            title: Text(clientes[index]),
                            subtitle: const Text('Cliente activo'),
                            trailing: IconButton(
                              tooltip: 'Eliminar',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _eliminarCliente(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarDialogoAgregar,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo cliente'),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.inbox_outlined, size: 48),
              const SizedBox(height: 10),
              Text(
                'Aún no hay clientes',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              const Text('Presiona “Nuevo cliente” para agregar el primero.'),
            ],
          ),
        ),
      ),
    );
  }
}
