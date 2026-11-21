import 'package:checks/checks.dart';
import 'package:rtlsdr/rtlsdr.dart';
import 'package:rtlsdr/src/utils/error_code.dart';

/// Extension on [Subject] of [RtlSdrException] providing domain-specific checks.
extension RtlSdrExceptionChecks on Subject<RtlSdrException> {
  /// Extracts the exception message.
  Subject<String> get message => has('message', (e) => e.message);

  /// Extracts the error code.
  Subject<ErrorCode?> get errorCode => has('errorCode', (e) => e.errorCode);
}

/// Extension on [Subject] of [RtlSdr] providing domain-specific checks.
extension RtlSdrChecks on Subject<RtlSdr> {
  /// Extracts the device index.
  Subject<int> get index => has('index', (d) => d.index);

  /// Extracts the device name.
  Subject<String> get name => has('name', (d) => d.name);

  /// Extracts whether the device is valid.
  Subject<bool> get isValid => has('isValid', (d) => d.isValid);

  /// Extracts whether the device is closed.
  Subject<bool> get isClosed => has('isClosed', (d) => d.isClosed);

  /// Extracts the device manufacturer string.
  Subject<String> get manufacturer =>
      has('manufacturer', (d) => d.manufacturer);

  /// Extracts the device product string.
  Subject<String> get product => has('product', (d) => d.product);

  /// Extracts the device serial string.
  Subject<String> get serial => has('serial', (d) => d.serial);
}
