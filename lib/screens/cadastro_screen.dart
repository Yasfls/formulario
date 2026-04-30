import 'package:flutter/material.dart';
import '../validators/form_validators.dart';
import '../formatters/input_formatters.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {

  final _formKey = GlobalKey<FormState>();

  // Controllers
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final cpfController = TextEditingController();
  final telefoneController = TextEditingController();
  final dataController = TextEditingController();
  final senhaController = TextEditingController();
  final confirmarController = TextEditingController();

  // FocusNodes
  final nomeFocus = FocusNode();
  final emailFocus = FocusNode();
  final cpfFocus = FocusNode();
  final telefoneFocus = FocusNode();
  final dataFocus = FocusNode();
  final senhaFocus = FocusNode();
  final confirmarFocus = FocusNode();

  bool termos = false;
  bool enviando = false;

  // Máscaras (BÔNUS)
  final cpfMask = CpfInputFormatter();
  final telMask = TelefoneInputFormatter();

  // BÔNUS: emails já existentes
  final emailsExistentes = ["teste@email.com"];

  bool emailCarregando = false;
  String? emailErroAsync;

  Future<void> validarEmailAsync(String email) async {
    setState(() {
      emailCarregando = true;
      emailErroAsync = null;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (emailsExistentes.contains(email)) {
      emailErroAsync = "Email já cadastrado";
    }

    setState(() => emailCarregando = false);
  }

  void enviar() async {
    if (!_formKey.currentState!.validate() || !termos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Erro no formulário"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => enviando = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => enviando = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cadastro realizado com sucesso"),
        backgroundColor: Colors.green,
      ),
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirmar"),
        content: Text("Nome: ${nomeController.text}\nEmail: ${emailController.text}"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Editar"),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _formKey.currentState!.reset();
            },
            child: const Text("Confirmar"),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    cpfController.dispose();
    telefoneController.dispose();
    dataController.dispose();
    senhaController.dispose();
    confirmarController.dispose();

    nomeFocus.dispose();
    emailFocus.dispose();
    cpfFocus.dispose();
    telefoneFocus.dispose();
    dataFocus.dispose();
    senhaFocus.dispose();
    confirmarFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller: nomeController,
                focusNode: nomeFocus,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => emailFocus.requestFocus(),
                decoration: const InputDecoration(labelText: "Nome"),
                validator: FormValidators.nome,
              ),

              TextFormField(
                controller: emailController,
                focusNode: emailFocus,
                onFieldSubmitted: (_) => cpfFocus.requestFocus(),
                onChanged: validarEmailAsync,
                decoration: InputDecoration(
                  labelText: "Email",
                  suffixIcon: emailCarregando
                      ? const CircularProgressIndicator()
                      : null,
                  errorText: emailErroAsync,
                ),
                validator: FormValidators.email,
              ),

              TextFormField(
                controller: cpfController,
                inputFormatters: [cpfMask],
                focusNode: cpfFocus,
                onFieldSubmitted: (_) => telefoneFocus.requestFocus(),
                decoration: const InputDecoration(labelText: "CPF"),
                validator: FormValidators.cpf,
              ),

              TextFormField(
                controller: telefoneController,
                inputFormatters: [telMask],
                focusNode: telefoneFocus,
                onFieldSubmitted: (_) => dataFocus.requestFocus(),
                decoration: const InputDecoration(labelText: "Telefone"),
                validator: FormValidators.telefone,
              ),

              TextFormField(
                controller: dataController,
                focusNode: dataFocus,
                onFieldSubmitted: (_) => senhaFocus.requestFocus(),
                decoration: const InputDecoration(labelText: "Data de nascimento"),
                validator: FormValidators.data,
              ),

              TextFormField(
                controller: senhaController,
                focusNode: senhaFocus,
                obscureText: true,
                onFieldSubmitted: (_) => confirmarFocus.requestFocus(),
                decoration: const InputDecoration(labelText: "Senha"),
                validator: FormValidators.senha,
              ),

              TextFormField(
                controller: confirmarController,
                focusNode: confirmarFocus,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Confirmar senha"),
                validator: (value) => FormValidators.confirmarSenha(
                  value,
                  senhaController.text,
                ),
              ),

              CheckboxListTile(
                value: termos,
                onChanged: (v) => setState(() => termos = v!),
                title: const Text("Aceitar termos"),
              ),

              const SizedBox(height: 20),

              FilledButton(
                onPressed: enviando ? null : enviar,
                child: enviando
                    ? const CircularProgressIndicator()
                    : const Text("Cadastrar"),
              )
            ],
          ),
        ),
      ),
    );
  }
}