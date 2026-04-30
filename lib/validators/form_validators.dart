class FormValidators {

  static String? nome(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Nome obrigatório";
    }
    if (value.trim().length < 3) {
      return "Mínimo 3 caracteres";
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email obrigatório";
    }

    final email = value.trim();

    if (!email.contains("@") || !email.contains(".")) {
      return "Email inválido";
    }

    return null;
  }

  static String? cpf(String? value) {
    if (value == null || value.isEmpty) {
      return "CPF obrigatório";
    }

    final numbers = value.replaceAll(RegExp(r'\D'), '');

    if (numbers.length != 11) {
      return "CPF inválido";
    }

    return null;
  }

  static String? telefone(String? value) {
    if (value == null || value.isEmpty) {
      return "Telefone obrigatório";
    }

    final numbers = value.replaceAll(RegExp(r'\D'), '');

    if (numbers.length < 10 || numbers.length > 11) {
      return "Telefone inválido";
    }

    return null;
  }

  static String? data(String? value) {
    if (value == null || value.isEmpty) {
      return "Data obrigatória";
    }

    if (!RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(value)) {
      return "Formato inválido (DD/MM/AAAA)";
    }

    try {
      final parts = value.split('/');
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final date = DateTime(year, month, day);

      if (date.day != day || date.month != month || date.year != year) {
        return "Data inválida";
      }
    } catch (e) {
      return "Data inválida";
    }

    return null;
  }

  static String? senha(String? value) {
    if (value == null || value.isEmpty) {
      return "Senha obrigatória";
    }

    if (value.length < 6) {
      return "Mínimo 6 caracteres";
    }

    return null;
  }

  static String? confirmarSenha(String? value, String senha) {
    if (value == null || value.isEmpty) {
      return "Confirme a senha";
    }

    if (value != senha) {
      return "Senhas não coincidem";
    }

    return null;
  }
}