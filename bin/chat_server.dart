import 'dart:io';
import 'dart:convert';

// Stores all chat messages 
Map<String, dynamic> chatMessages = {};

// Record of client connections 
var clientConnections = [];

// Start Server Main Function
Future<void> startServer() async {
  final server = await ServerSocket.bind('127.0.0.1', 3000);
  print('Server running on port 3000');


  // Check for clients to get connected!;
  server.listen((Socket client) {
    print('Client connected with port: ${client.remotePort}');
    clientConnections.add(client);


    // Treats Message from client as String decoded from utf8 decoder;
    client
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen(
          (message) {
            print(
              'Message: $message of type ${message.runtimeType} from ${client.remotePort}',
            );

            // Do not change format unless changed in client as involves split();
            addNewMessages('${client.remotePort} sent ${message}');

            // Encodes Chat Messages after listening and send it to every client
            String jsonString = json.encode(chatMessages);
            for (var eachClient in clientConnections) {
              eachClient.write(jsonString);
              print('send ${jsonString}');
            }


          },
          onDone: () {
            print('Client Disconnected with id ${client.remotePort}');
            clientConnections.remove(client);
          },

          onError: (error) {
            print('Error Ocurred:\n ${error}');
          },
        );
  });
}


// Algorithm to add new message in the chatMessages List array
var indexCounter = 0;
void addNewMessages(dynamic messageText) {
  chatMessages.addAll({indexCounter.toString(): messageText});
  indexCounter++;
}
