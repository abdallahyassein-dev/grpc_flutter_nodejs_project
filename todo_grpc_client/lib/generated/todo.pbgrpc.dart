// This is a generated file - do not edit.
//
// Generated from todo.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'todo.pb.dart' as $0;

export 'todo.pb.dart';

@$pb.GrpcServiceName('todo.TodoService')
class TodoServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  TodoServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.TodoResponse> createTodo(
    $0.CreateTodoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createTodo, request, options: options);
  }

  $grpc.ResponseFuture<$0.TodoResponse> getTodo(
    $0.GetTodoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTodo, request, options: options);
  }

  $grpc.ResponseFuture<$0.TodoResponse> updateTodo(
    $0.UpdateTodoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateTodo, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteTodoResponse> deleteTodo(
    $0.DeleteTodoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteTodo, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListTodosResponse> listTodos(
    $0.ListTodosRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listTodos, request, options: options);
  }

  // method descriptors

  static final _$createTodo =
      $grpc.ClientMethod<$0.CreateTodoRequest, $0.TodoResponse>(
          '/todo.TodoService/CreateTodo',
          ($0.CreateTodoRequest value) => value.writeToBuffer(),
          $0.TodoResponse.fromBuffer);
  static final _$getTodo =
      $grpc.ClientMethod<$0.GetTodoRequest, $0.TodoResponse>(
          '/todo.TodoService/GetTodo',
          ($0.GetTodoRequest value) => value.writeToBuffer(),
          $0.TodoResponse.fromBuffer);
  static final _$updateTodo =
      $grpc.ClientMethod<$0.UpdateTodoRequest, $0.TodoResponse>(
          '/todo.TodoService/UpdateTodo',
          ($0.UpdateTodoRequest value) => value.writeToBuffer(),
          $0.TodoResponse.fromBuffer);
  static final _$deleteTodo =
      $grpc.ClientMethod<$0.DeleteTodoRequest, $0.DeleteTodoResponse>(
          '/todo.TodoService/DeleteTodo',
          ($0.DeleteTodoRequest value) => value.writeToBuffer(),
          $0.DeleteTodoResponse.fromBuffer);
  static final _$listTodos =
      $grpc.ClientMethod<$0.ListTodosRequest, $0.ListTodosResponse>(
          '/todo.TodoService/ListTodos',
          ($0.ListTodosRequest value) => value.writeToBuffer(),
          $0.ListTodosResponse.fromBuffer);
}

@$pb.GrpcServiceName('todo.TodoService')
abstract class TodoServiceBase extends $grpc.Service {
  $core.String get $name => 'todo.TodoService';

  TodoServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.CreateTodoRequest, $0.TodoResponse>(
        'CreateTodo',
        createTodo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CreateTodoRequest.fromBuffer(value),
        ($0.TodoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetTodoRequest, $0.TodoResponse>(
        'GetTodo',
        getTodo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetTodoRequest.fromBuffer(value),
        ($0.TodoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateTodoRequest, $0.TodoResponse>(
        'UpdateTodo',
        updateTodo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateTodoRequest.fromBuffer(value),
        ($0.TodoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteTodoRequest, $0.DeleteTodoResponse>(
        'DeleteTodo',
        deleteTodo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.DeleteTodoRequest.fromBuffer(value),
        ($0.DeleteTodoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListTodosRequest, $0.ListTodosResponse>(
        'ListTodos',
        listTodos_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ListTodosRequest.fromBuffer(value),
        ($0.ListTodosResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.TodoResponse> createTodo_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CreateTodoRequest> $request) async {
    return createTodo($call, await $request);
  }

  $async.Future<$0.TodoResponse> createTodo(
      $grpc.ServiceCall call, $0.CreateTodoRequest request);

  $async.Future<$0.TodoResponse> getTodo_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetTodoRequest> $request) async {
    return getTodo($call, await $request);
  }

  $async.Future<$0.TodoResponse> getTodo(
      $grpc.ServiceCall call, $0.GetTodoRequest request);

  $async.Future<$0.TodoResponse> updateTodo_Pre($grpc.ServiceCall $call,
      $async.Future<$0.UpdateTodoRequest> $request) async {
    return updateTodo($call, await $request);
  }

  $async.Future<$0.TodoResponse> updateTodo(
      $grpc.ServiceCall call, $0.UpdateTodoRequest request);

  $async.Future<$0.DeleteTodoResponse> deleteTodo_Pre($grpc.ServiceCall $call,
      $async.Future<$0.DeleteTodoRequest> $request) async {
    return deleteTodo($call, await $request);
  }

  $async.Future<$0.DeleteTodoResponse> deleteTodo(
      $grpc.ServiceCall call, $0.DeleteTodoRequest request);

  $async.Future<$0.ListTodosResponse> listTodos_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ListTodosRequest> $request) async {
    return listTodos($call, await $request);
  }

  $async.Future<$0.ListTodosResponse> listTodos(
      $grpc.ServiceCall call, $0.ListTodosRequest request);
}
