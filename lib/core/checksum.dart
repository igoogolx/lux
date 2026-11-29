import 'dart:io';

import 'package:crypto/crypto.dart';

// checksum-start
 const darwinAmd64Checksum = "6dfb3fb7a48e2e5aea75a5a5c55759b1fd504a03a2cbc01a7619f8ab0ea23247";
 const darwinArm64Checksum = "045509e28e2098b0b806a1b9fda7db9d71371a96214166670ff661724b91a4e4";
 const windowsAmd64Checksum = "5fd34fe006854c427659769e8d214b219bd7181df41b3b57adfaa3d280eccd48";
// checksum-end

Future<void> verifyCoreBinary(String filePath) async {
  var input = File(filePath);
  if (!input.existsSync()) {
    throw "File $filePath does not exist.";
  }
  var value = await sha256.bind(input.openRead()).first;
  var curChecksum = value.toString();
  var validChecksums = <String>[];
  if (Platform.isWindows) {
    validChecksums.add(windowsAmd64Checksum);
  } else {
    validChecksums.add(darwinAmd64Checksum);
    validChecksums.add(darwinArm64Checksum);
  }
  if (!validChecksums.contains(curChecksum)) {
    throw "Checksum of core binary is not matched. Expect $validChecksums, get $curChecksum.";
  }
}

Future<bool> verifyFileSha256(String filePath, fileSha256) async {
  var input = File(filePath);
  if (!input.existsSync()) {
    throw "File $filePath does not exist.";
  }
  var value = await sha256.bind(input.openRead()).first;
  var curChecksum = value.toString();

  return curChecksum == fileSha256;
}
