import 'dart:io';

class Files {
  final String _title;
  final File _file;

  Files(
    this._file,
    this._title
  );

  String get title => _title;
  File get file => _file;
  
}