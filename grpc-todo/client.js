// client.js
const grpc = require('@grpc/grpc-js');
const protoLoader = require('@grpc/proto-loader');
const path = require('path');

const PROTO_PATH = path.join(__dirname, 'todo.proto');
const packageDefinition = protoLoader.loadSync(PROTO_PATH, { longs: String, defaults: true, oneofs: true });
const proto = grpc.loadPackageDefinition(packageDefinition).todo;

const client = new proto.TodoService('localhost:50051', grpc.credentials.createInsecure());

function run() {
    client.CreateTodo({ title: 'Learn gRPC', description: 'Make demo' }, (err, res) => {
        if (err) return console.error('CreateTodo error', err);
        console.log('Created:', res.todo);
        const id = res.todo.id;

        client.GetTodo({ id }, (err2, res2) => {
            if (err2) return console.error('GetTodo error', err2);
            console.log('Got:', res2.todo);

            client.UpdateTodo({ id, title: 'Learn gRPC TODAY', completed: true }, (err3, res3) => {
                if (err3) return console.error('UpdateTodo error', err3);
                console.log('Updated:', res3.todo);

                client.ListTodos({}, (err4, res4) => {
                    if (err4) return console.error('ListTodos error', err4);
                    console.log('All todos:', res4.todos);

                    client.DeleteTodo({ id }, (err5, res5) => {
                        if (err5) return console.error('DeleteTodo error', err5);
                        console.log('Deleted success:', res5.success);
                    });
                });
            });
        });
    });
}

run();
