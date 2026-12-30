import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:guardify_app/core/security/trusted_root_certificates.dart';

void main() {
  test('GlobalSign Root R46 berupa PEM yang valid', () {
    final context = SecurityContext(withTrustedRoots: false);

    // Dipanggil langsung karena addTo() menelan TlsException.
    expect(
      () => context.setTrustedCertificatesBytes(
        TrustedRootCertificates.globalSignRootR46.codeUnits,
      ),
      returnsNormally,
    );
  });

  test('menambahkan root yang sudah ada tidak melempar error', () {
    final context = SecurityContext(withTrustedRoots: true);

    TrustedRootCertificates.addTo(context);
    expect(() => TrustedRootCertificates.addTo(context), returnsNormally);
  });
}
