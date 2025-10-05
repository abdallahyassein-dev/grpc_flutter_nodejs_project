import 'package:grpc/grpc.dart';
import 'generated/todo.pbgrpc.dart';

class TodoGrpcService {
  late ClientChannel _channel;
  late TodoServiceClient _client;

  // Change this to your server address
  // For Android emulator: use 10.0.2.2
  // For iOS simulator: use localhost or your machine's IP
  // For physical device: use your machine's IP address
  TodoGrpcService({String host = 'localhost', int port = 50051}) {
    _channel = ClientChannel(
      host,
      port: port,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    _client = TodoServiceClient(_channel);
  }

  Future<Todo> createTodo(String title, String description) async {
    final request = CreateTodoRequest()
      ..title = title
      ..description = description;

    try {
      final response = await _client.createTodo(request);
      return response.todo;
    } catch (e) {
      throw Exception('Failed to create todo: $e');
    }
  }

  Future<Todo> getTodo(String id) async {
    final request = GetTodoRequest()..id = id;

    try {
      final response = await _client.getTodo(request);
      return response.todo;
    } catch (e) {
      throw Exception('Failed to get todo: $e');
    }
  }

  Future<Todo> updateTodo({
    required String id,
    String? title,
    String? description,
    bool? completed,
  }) async {
    final request = UpdateTodoRequest()..id = id;

    if (title != null) request.title = title;
    if (description != null) request.description = description;
    if (completed != null) request.completed = completed;

    try {
      final response = await _client.updateTodo(request);
      return response.todo;
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }

  Future<bool> deleteTodo(String id) async {
    final request = DeleteTodoRequest()..id = id;

    try {
      final response = await _client.deleteTodo(request);
      return response.success;
    } catch (e) {
      throw Exception('Failed to delete todo: $e');
    }
  }

  Future<List<Todo>> listTodos() async {
    final request = ListTodosRequest();

    try {
      final response = await _client.listTodos(request);
      return response.todos;
    } catch (e) {
      throw Exception('Failed to list todos: $e');
    }
  }

  Future<void> close() async {
    await _channel.shutdown();
  }
}
