import 'package:flutter/material.dart';
import '../models/calculator_mode.dart';
import '../utils/expression_parser.dart';
import '../utils/calculator_logic.dart';
import '../services/storage_service.dart';
class CalculatorProvider extends ChangeNotifier {

  String _bieuThuc = '';
  String _ketQua = '0';
  CalculatorMode _cheDoHienTai = CalculatorMode.basic;
  int _doChinhXac = 2;
  bool _isDegree = true;
  bool _isDarkMode = true;

  String _currentBase = 'DEC';
  String get currentBase => _currentBase;

  void changeBase(String base) {
    _currentBase = base;
    notifyListeners();
  }

  List<String> _danhSachLichSu = [];
  List<String> get danhSachLichSu => _danhSachLichSu;
  CalculatorProvider() {
    _taiLichSuTuMay();
  }
  Future<void> _taiLichSuTuMay() async {
    _danhSachLichSu = await StorageService.docLichSu();
    notifyListeners();
  }
  String _bin = '0', _oct = '0', _dec = '0', _hex = '0';
  bool get isDarkMode => _isDarkMode;
  bool get isDegree => _isDegree;
  int get doChinhXac => _doChinhXac;
  String get bieuThuc => _bieuThuc;
  String get ketQua => _ketQua;
  CalculatorMode get cheDoHienTai => _cheDoHienTai;
  String get bin => _bin;
  String get oct => _oct;
  String get dec => _dec;
  String get hex => _hex;

  void thayDoiGiaoDien(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
  void nhanNut(String giaTri) {

    if (giaTri == '=') {
      thucHienTinhToan();
      notifyListeners();
      return;
    }


    if (_cheDoHienTai == CalculatorMode.programmer) {
      _xuLyChoLapTrinhVien(giaTri);
    } else {
      _xuLyChoCoBanVaKhoaHoc(giaTri);
    }

    notifyListeners();
  }


  void _xuLyChoCoBanVaKhoaHoc(String nut) {
    if (nut == '=') {
      thucHienTinhToan();
    } else if (nut == 'C') {
      lamMoi();
    } else if (nut == 'DEL') {
      xoaMotKyTu();
    }
    else if(nut =='mod'){
      _bieuThuc += ' % ';
    }
    else {

      List<String> cacHam = ['sin', 'cos', 'tan', 'log', 'ln', 'sqrt'];
      if (cacHam.contains(nut)) {
        _bieuThuc += '$nut(';
      } else {
        _bieuThuc += nut;
      }
    }
  }



  void _xuLyChoLapTrinhVien(String nut) {

    if (nut == 'C' || nut == 'AC') {
      lamMoi();
      return;
    }
    if (nut == '=') {
      thucHienTinhToan();}

    if (nut == 'DEL') {
      if (_bieuThuc.isNotEmpty) {

        if (_bieuThuc.endsWith(' ')) {
          _bieuThuc = _bieuThuc.trimRight();
          _bieuThuc = _bieuThuc.substring(0, _bieuThuc.lastIndexOf(' ') + 1);
        } else {
          _bieuThuc = _bieuThuc.substring(0, _bieuThuc.length - 1);
        }
      }
    }

    else if (['+', '-', '×', '÷', 'AND', 'OR', 'XOR'].contains(nut)) {

      if (_bieuThuc.isEmpty && nut != '-') return;

      if (_bieuThuc.endsWith(' ')) return;

      _bieuThuc += " $nut ";
    }

    else if (RegExp(r'[0-9A-Fa-f]').hasMatch(nut)) {

      if (_currentBase == 'BIN' && !RegExp(r'[0-1]').hasMatch(nut)) return;
      if (_currentBase == 'OCT' && !RegExp(r'[0-7]').hasMatch(nut)) return;
      if (_currentBase == 'DEC' && !RegExp(r'[0-9]').hasMatch(nut)) return;

      _bieuThuc += nut;
    }


    _tinhToanNhanhProgrammer();

    notifyListeners();
  }


  void _tinhToanNhanhProgrammer() {
    if (_bieuThuc.isEmpty) {
      _hex = '0'; _dec = '0'; _oct = '0'; _bin = '0'; _ketQua = '0';
      return;
    }

    try {

      List<String> parts = _bieuThuc.trim().split(' ');
      String lastPart = parts.last;


      if (['+', '-', '×', '÷', 'AND', 'OR', 'XOR'].contains(lastPart)) {
        _ketQua = _bieuThuc;
        return;
      }

      int radix = 10;
      if (_currentBase == 'HEX') radix = 16;
      else if (_currentBase == 'OCT') radix = 8;
      else if (_currentBase == 'BIN') radix = 2;


      int giaTriInt = int.parse(lastPart, radix: radix);


      _dec = giaTriInt.toString();
      _hex = giaTriInt.toRadixString(16).toUpperCase();
      _oct = giaTriInt.toRadixString(8);
      _bin = giaTriInt.toRadixString(2);


      _ketQua = _bieuThuc;
    } catch (e) {
      _ketQua = _bieuThuc;
    }
  }


  void thucHienTinhToan() {
    if (_bieuThuc.isEmpty) return;
    if (_cheDoHienTai == CalculatorMode.programmer) {
      try {

        List<String> parts = _bieuThuc.trim().split(' ');
        if (parts.length < 3) return;

        int radix = (_currentBase == 'HEX') ? 16 : (_currentBase == 'BIN') ? 2 : (_currentBase == 'OCT') ? 8 : 10;


        int num1 = int.parse(parts[0], radix: radix);
        String op = parts[1];
        int num2 = int.parse(parts[2], radix: radix);

        int result = 0;
        switch (op) {
          case '+': result = num1 + num2; break;
          case '-': result = num1 - num2; break;
          case '×': result = num1 * num2; break;
          case '÷': result = num1 ~/ num2; break;
          case 'AND': result = num1 & num2; break;
          case 'OR': result = num1 | num2; break;
          case 'XOR': result = num1 ^ num2; break;
        }


        _bieuThuc = result.toString();
        _ketQua = result.toString();
        _capNhatCacHeCoSo(_ketQua);

        notifyListeners();
        return;
      } catch (e) {
        _ketQua = "Error";
        notifyListeners();
        return;
      }
    }
    try {

      String bieuThucDaSua = ExpressionParser.chuanHoaBieuThuc(_bieuThuc);


      double giaTri = ExpressionParser.tinhToanGiaTri(bieuThucDaSua);


      _ketQua = giaTri.toStringAsFixed(_doChinhXac);


      if (_ketQua.contains('.')) {
        _ketQua = _ketQua.replaceAll(RegExp(r'0*$'), '').replaceAll(RegExp(r'\.$'), '');
      }
      String dongLichSu = "$_bieuThuc = $_ketQua";
      _danhSachLichSu.add(dongLichSu);
      StorageService.luuLichSu(_danhSachLichSu);
    } catch (e) {
      _ketQua = 'Lỗi';
    }
  }
  void xoaLichSu() {
    _danhSachLichSu.clear();
    StorageService.xoaHetLichSu();
    notifyListeners();
  }
  void lamMoi() {
    _bieuThuc = '';
    _ketQua = '0';
    _bin = '0'; _oct = '0'; _dec = '0'; _hex = '0';
    notifyListeners();
  }

  void xoaMotKyTu() {
    if (_bieuThuc.isNotEmpty) {
      _bieuThuc = _bieuThuc.substring(0, _bieuThuc.length - 1);
      notifyListeners();
    }
  }

  void doiCheDo(CalculatorMode moi) {
    _cheDoHienTai = moi;
    lamMoi();
  }
  void capNhatCaiDat(bool degree, int precision) {
    _isDegree = degree;
    _doChinhXac = precision;
    thucHienTinhToan();
    notifyListeners();
  }
  void _capNhatCacHeCoSo(String giaTriThapPhan) {
    try {
      int val = int.tryParse(giaTriThapPhan) ?? 0;
      _dec = val.toString();
      _hex = val.toRadixString(16).toUpperCase();
      _oct = val.toRadixString(8);
      _bin = val.toRadixString(2);
    } catch (e) {
      _dec = '0'; _hex = '0'; _oct = '0'; _bin = '0';
    }
  }
}