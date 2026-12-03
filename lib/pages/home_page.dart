import 'package:flutter/material.dart';

import '../models/cep.dart';
import '../services/cep_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();
  final CepService service = CepService();
  Cep? cep;
  bool carregando = false;

  Future<void> pesquisar() async {
    setState(() {
      cep = null;
    });

    if (controller.text.isEmpty) {
      return;
    }

    if (controller.text.length != 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('CEP inválido! Digite 8 números.')),
      );
      return;
    }

    setState(() {
      carregando = true;
    });

    cep = await service.buscarCep(controller.text);

    setState(() {
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Consultar CEP')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Digite o CEP',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: pesquisar,
                ),
              ),
            ),
            const SizedBox(height: 15),
            if (carregando) const CircularProgressIndicator(),
            Expanded(
              child: ListView(
                children: [
                  if (cep != null)
                    Card(
                      elevation: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('CEP: ${cep!.cep}'),
                            const SizedBox(height: 5),
                            Text('Logradouro: ${cep!.logradouro}'),
                            const SizedBox(height: 5),
                            Text('Complemento: ${cep!.complemento}'),
                            const SizedBox(height: 5),
                            Text('Unidade: ${cep!.unidade}'),
                            const SizedBox(height: 5),
                            Text('Bairro: ${cep!.bairro}'),
                            const SizedBox(height: 5),
                            Text('Localidade: ${cep!.localidade}'),
                            const SizedBox(height: 5),
                            Text('UF: ${cep!.uf}'),
                            const SizedBox(height: 5),
                            Text('Estado: ${cep!.estado}'),
                            const SizedBox(height: 5),
                            Text('Região: ${cep!.regiao}'),
                            const SizedBox(height: 5),
                            Text('IBGE: ${cep!.ibge}'),
                            const SizedBox(height: 5),
                            Text('GIA: ${cep!.gia}'),
                            const SizedBox(height: 5),
                            Text('DDD: ${cep!.ddd}'),
                            const SizedBox(height: 5),
                            Text('SIAFI: ${cep!.siafi}'),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
