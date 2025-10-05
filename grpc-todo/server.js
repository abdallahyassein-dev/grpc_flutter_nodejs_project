// server.js
const grpc = require('@grpc/grpc-js');
const protoLoader = require('@grpc/proto-loader');
const path = require('path');

const PROTO_PATH = path.join(__dirname, 'todo.proto');

const packageDefinition = protoLoader.loadSync(PROTO_PATH, {
    keepCase: false,
    longs: String,
    enums: String,
    defaults: true,
    oneofs: true,
});
const protoDescriptor = grpc.loadPackageDefinition(packageDefinition).todo;

const todos = new Map();
let nextId = 1;
function now() { return Date.now(); }

function makeTodo({ id, title, description, completed = false }) {
    const ts = now();
    return {
        id: String(id),
        title: title || '',
        description: description || '',
        completed: !!completed,
        created_at: ts,
        updated_at: ts,
    };
}

function CreateTodo(call, callback) {
    const { title, description } = call.request;
    const id = nextId++;
    const todo = makeTodo({ id, title, description, completed: false });
    todos.set(todo.id, todo);
    callback(null, { todo });
}

function GetTodo(call, callback) {
    const { id } = call.request;
    if (!id || !todos.has(id)) {
        return callback({ code: grpc.status.NOT_FOUND, message: `Todo with id=${id} not found` });
    }
    callback(null, { todo: todos.get(id) });
}

function UpdateTodo(call, callback) {
    const { id, title, description, completed } = call.request;
    if (!id || !todos.has(id)) {
        return callback({ code: grpc.status.NOT_FOUND, message: `Todo with id=${id} not found` });
    }
    const existing = todos.get(id);
    const updated = {
        ...existing,
        title: title !== undefined && title !== '' ? title : existing.title,
        description: description !== undefined ? description : existing.description,
        completed: typeof completed === 'boolean' ? completed : existing.completed,
        updated_at: now(),
    };
    todos.set(id, updated);
    callback(null, { todo: updated });
}

function DeleteTodo(call, callback) {
    const { id } = call.request;
    const ok = todos.delete(id);
    callback(null, { success: ok });
}

function ListTodos(call, callback) {
    callback(null, { todos: Array.from(todos.values()) });
}

function getServer() {
    const server = new grpc.Server();
    server.addService(protoDescriptor.TodoService.service, {
        CreateTodo, GetTodo, UpdateTodo, DeleteTodo, ListTodos,
    });
    return server;
}

const server = getServer();
const bindAddress = '0.0.0.0:50051';
server.bindAsync(bindAddress, grpc.ServerCredentials.createInsecure(), (err, port) => {
    if (err) {
        console.error('Server bind error:', err);
        return;
    }
    console.log(`gRPC Todo server running at ${bindAddress}`);
    server.start();
});
