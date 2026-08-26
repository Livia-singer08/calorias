import 'package:flutter/material.dart';
import '../models/caminhada.dart';

class HomeScreen extends StatefulWidget {
  final bool temaEscuro;
  final ValueChanged<bool> onTemaChanged;

  const HomeScreen({
    super.key,
    required this.temaEscuro,
    required this.onTemaChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Caminhada> caminhadas = [];

  Future<void> adicionarCaminhada() async {
    final resultado = await showDialog<Caminhada>(
      context: context,
      builder: (context) {
        return const FormularioCaminhada();
      },
    );

    if (resultado != null) {
      setState(() {
        caminhadas.add(resultado);
      });
    }
  }

  Future<void> editarCaminhada(int index) async {
    final resultado = await showDialog<Caminhada>(
      context: context,
      builder: (context) {
        return FormularioCaminhada(caminhada: caminhadas[index]);
      },
    );

    if (resultado != null) {
      setState(() {
        caminhadas[index] = resultado;
      });
    }
  }

  void excluirCaminhada(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir caminhada'),
          content: const Text('Deseja realmente excluir esta caminhada?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  caminhadas.removeAt(index);
                });

                Navigator.pop(context);
              },
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Caminhadas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: adicionarCaminhada,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: caminhadas.isEmpty
          ? const Center(child: Text('Nenhuma caminhada cadastrada.'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: caminhadas.length,
              itemBuilder: (context, index) {
                final caminhada = caminhadas[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: () {
                      editarCaminhada(index);
                    },
                    leading: const CircleAvatar(
                      child: Icon(Icons.directions_walk),
                    ),
                    title: Text(
                      '${caminhada.partida} → ${caminhada.chegada}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Text(
                          'Distância: '
                          '${caminhada.distanciaEmKm.toStringAsFixed(2)} km',
                        ),
                        Text(
                          'Peso: '
                          '${caminhada.pesoAtualKg.toStringAsFixed(1)} kg',
                        ),
                        Text(
                          'Calorias: '
                          '${caminhada.calorias.toStringAsFixed(1)} kcal',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        excluirCaminhada(index);
                      },
                      icon: const Icon(Icons.delete),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: adicionarCaminhada,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class FormularioCaminhada extends StatefulWidget {
  final Caminhada? caminhada;

  const FormularioCaminhada({super.key, this.caminhada});

  @override
  State<FormularioCaminhada> createState() => _FormularioCaminhadaState();
}

class _FormularioCaminhadaState extends State<FormularioCaminhada> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController partidaController;
  late TextEditingController chegadaController;
  late TextEditingController distanciaController;
  late TextEditingController pesoController;

  @override
  void initState() {
    super.initState();

    partidaController = TextEditingController(
      text: widget.caminhada?.partida ?? '',
    );

    chegadaController = TextEditingController(
      text: widget.caminhada?.chegada ?? '',
    );

    distanciaController = TextEditingController(
      text: widget.caminhada?.distanciaEmKm.toString() ?? '',
    );

    pesoController = TextEditingController(
      text: widget.caminhada?.pesoAtualKg.toString() ?? '',
    );
  }

  @override
  void dispose() {
    partidaController.dispose();
    chegadaController.dispose();
    distanciaController.dispose();
    pesoController.dispose();

    super.dispose();
  }

  void salvar() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final distancia = double.tryParse(
      distanciaController.text.replaceAll(',', '.'),
    );

    final peso = double.tryParse(pesoController.text.replaceAll(',', '.'));

    if (distancia == null || peso == null) {
      return;
    }

    final caminhada = Caminhada(
      partida: partidaController.text.trim(),
      chegada: chegadaController.text.trim(),
      distanciaEmKm: distancia,
      pesoAtualKg: peso,
    );

    Navigator.pop(context, caminhada);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.caminhada == null ? 'Nova caminhada' : 'Editar caminhada',
      ),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: partidaController,
                decoration: const InputDecoration(
                  labelText: 'Partida',
                  hintText: 'Ex.: Casa',
                  prefixIcon: Icon(Icons.trip_origin),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe a partida';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: chegadaController,
                decoration: const InputDecoration(
                  labelText: 'Chegada',
                  hintText: 'Ex.: Parque',
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe a chegada';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: distanciaController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Distância',
                  hintText: 'Ex.: 5.5',
                  suffixText: 'km',
                  prefixIcon: Icon(Icons.straighten),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe a distância';
                  }

                  final numero = double.tryParse(valor.replaceAll(',', '.'));

                  if (numero == null || numero <= 0) {
                    return 'Informe uma distância válida';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: pesoController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Peso atual',
                  hintText: 'Ex.: 70',
                  suffixText: 'kg',
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe o peso';
                  }

                  final numero = double.tryParse(valor.replaceAll(',', '.'));

                  if (numero == null || numero <= 0) {
                    return 'Informe um peso válido';
                  }

                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: salvar,
          child: Text(widget.caminhada == null ? 'Salvar' : 'Alterar'),
        ),
      ],
    );
  }
}