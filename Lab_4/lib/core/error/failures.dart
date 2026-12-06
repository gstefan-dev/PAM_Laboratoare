/// Erorile pe care le vede restul aplicației (Domain + Presentation).
/// Stratul Data transformă excepțiile tehnice (HTTP, JSON) în una dintre acestea.
sealed class Failure implements Exception {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

/// Fără internet, timeout, serverul nu răspunde.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Nu există conexiune cu serverul. Verifică internetul.']);
}

/// Serverul a răspuns cu eroare (ex. 404, 500).
class ServerFailure extends Failure {
  final int? statusCode;
  ServerFailure(this.statusCode)
      : super('Serverul a răspuns cu eroare${statusCode != null ? ' ($statusCode)' : ''}.');
}

/// Răspunsul a venit, dar JSON-ul nu are forma așteptată.
class ParsingFailure extends Failure {
  const ParsingFailure([super.message = 'Datele primite de la server sunt invalide.']);
}

/// Produsul cerut nu există.
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Produsul nu a fost găsit.']);
}
