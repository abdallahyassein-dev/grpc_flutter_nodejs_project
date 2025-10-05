// This is a generated file - do not edit.
//
// Generated from todo.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use todoDescriptor instead')
const Todo$json = {
  '1': 'Todo',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'completed', '3': 4, '4': 1, '5': 8, '10': 'completed'},
    {'1': 'created_at', '3': 5, '4': 1, '5': 3, '10': 'createdAt'},
    {'1': 'updated_at', '3': 6, '4': 1, '5': 3, '10': 'updatedAt'},
  ],
};

/// Descriptor for `Todo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List todoDescriptor = $convert.base64Decode(
    'CgRUb2RvEg4KAmlkGAEgASgJUgJpZBIUCgV0aXRsZRgCIAEoCVIFdGl0bGUSIAoLZGVzY3JpcH'
    'Rpb24YAyABKAlSC2Rlc2NyaXB0aW9uEhwKCWNvbXBsZXRlZBgEIAEoCFIJY29tcGxldGVkEh0K'
    'CmNyZWF0ZWRfYXQYBSABKANSCWNyZWF0ZWRBdBIdCgp1cGRhdGVkX2F0GAYgASgDUgl1cGRhdG'
    'VkQXQ=');

@$core.Deprecated('Use createTodoRequestDescriptor instead')
const CreateTodoRequest$json = {
  '1': 'CreateTodoRequest',
  '2': [
    {'1': 'title', '3': 1, '4': 1, '5': 9, '10': 'title'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `CreateTodoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTodoRequestDescriptor = $convert.base64Decode(
    'ChFDcmVhdGVUb2RvUmVxdWVzdBIUCgV0aXRsZRgBIAEoCVIFdGl0bGUSIAoLZGVzY3JpcHRpb2'
    '4YAiABKAlSC2Rlc2NyaXB0aW9u');

@$core.Deprecated('Use getTodoRequestDescriptor instead')
const GetTodoRequest$json = {
  '1': 'GetTodoRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `GetTodoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTodoRequestDescriptor =
    $convert.base64Decode('Cg5HZXRUb2RvUmVxdWVzdBIOCgJpZBgBIAEoCVICaWQ=');

@$core.Deprecated('Use updateTodoRequestDescriptor instead')
const UpdateTodoRequest$json = {
  '1': 'UpdateTodoRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'completed', '3': 4, '4': 1, '5': 8, '10': 'completed'},
  ],
};

/// Descriptor for `UpdateTodoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTodoRequestDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVUb2RvUmVxdWVzdBIOCgJpZBgBIAEoCVICaWQSFAoFdGl0bGUYAiABKAlSBXRpdG'
    'xlEiAKC2Rlc2NyaXB0aW9uGAMgASgJUgtkZXNjcmlwdGlvbhIcCgljb21wbGV0ZWQYBCABKAhS'
    'CWNvbXBsZXRlZA==');

@$core.Deprecated('Use deleteTodoRequestDescriptor instead')
const DeleteTodoRequest$json = {
  '1': 'DeleteTodoRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `DeleteTodoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTodoRequestDescriptor =
    $convert.base64Decode('ChFEZWxldGVUb2RvUmVxdWVzdBIOCgJpZBgBIAEoCVICaWQ=');

@$core.Deprecated('Use listTodosRequestDescriptor instead')
const ListTodosRequest$json = {
  '1': 'ListTodosRequest',
};

/// Descriptor for `ListTodosRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTodosRequestDescriptor =
    $convert.base64Decode('ChBMaXN0VG9kb3NSZXF1ZXN0');

@$core.Deprecated('Use todoResponseDescriptor instead')
const TodoResponse$json = {
  '1': 'TodoResponse',
  '2': [
    {'1': 'todo', '3': 1, '4': 1, '5': 11, '6': '.todo.Todo', '10': 'todo'},
  ],
};

/// Descriptor for `TodoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List todoResponseDescriptor = $convert.base64Decode(
    'CgxUb2RvUmVzcG9uc2USHgoEdG9kbxgBIAEoCzIKLnRvZG8uVG9kb1IEdG9kbw==');

@$core.Deprecated('Use deleteTodoResponseDescriptor instead')
const DeleteTodoResponse$json = {
  '1': 'DeleteTodoResponse',
  '2': [
    {'1': 'success', '3': 1, '4': 1, '5': 8, '10': 'success'},
  ],
};

/// Descriptor for `DeleteTodoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTodoResponseDescriptor =
    $convert.base64Decode(
        'ChJEZWxldGVUb2RvUmVzcG9uc2USGAoHc3VjY2VzcxgBIAEoCFIHc3VjY2Vzcw==');

@$core.Deprecated('Use listTodosResponseDescriptor instead')
const ListTodosResponse$json = {
  '1': 'ListTodosResponse',
  '2': [
    {'1': 'todos', '3': 1, '4': 3, '5': 11, '6': '.todo.Todo', '10': 'todos'},
  ],
};

/// Descriptor for `ListTodosResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTodosResponseDescriptor = $convert.base64Decode(
    'ChFMaXN0VG9kb3NSZXNwb25zZRIgCgV0b2RvcxgBIAMoCzIKLnRvZG8uVG9kb1IFdG9kb3M=');
