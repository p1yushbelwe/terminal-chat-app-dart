// Code to Connect as a client
import 'dart:io';
import 'dart:convert';

bool isConnected = true;
List<String> messages = [];

// Record for assignment of colors : {'red': '91', 'green': '92', 'yellow': '93', 'blue': '94'};
List<String> colorSchemesList = ['91', '92', '93', '94'];

// Already Connected Ports in the record;
List knownPorts = [];

// Record to which color is assigned to which port;
var assignPortColors = {};

void main() async {
  // Connect to the server
  final socket = await Socket.connect('127.0.0.1', 3000);
  isConnected = true;
  stdout.write('\x1B[2J'); // clear screen

  stdout.write('\x1B[?1049h'); // new screen

  messages.add("Connected to server");

  // Handle data before render algorithm as a terminal UI
  handleData(socket);

  renderUI();

  stdin.listen((data) {
    String msg = String.fromCharCodes(data).trim();

    if (msg.isNotEmpty) {
      if (isConnected) {
        socket.write(msg + '\n');
      }
      // messages.add("You: $msg");
    }
    // Renders the data 
    renderUI(); 
  });
}

void renderUI() {
  stdout.write('\x1B[2J'); // clear screen
  stdout.write('\x1B[H'); // go top

  if (messages.isNotEmpty) {
    for (var eachMessage in messages) {
      // Parsing algroithm again for printing
      List eachMessageList = eachMessage.split(' ');
      String messagePortNumber = eachMessageList[0];

      // Prints the messagse on the screen
      if (assignPortColors.containsKey(messagePortNumber)) {
        stdout.write(
          '\x1b[1;${assignPortColors[messagePortNumber]}m${eachMessage}\x1b[0m\n',
        );
      } else {
        stdout.write('${eachMessage}\n');
      }
    }
  }

  // Cursor Control of the input
  var totalLines = stdout.terminalLines;
  stdout.write('\x1b[${totalLines};1H');

  // Take user stream buffer
  stdout.write('\x1b[1;93mSend A New Message:\x1b[0m ');
}


// Handle Incoming data from the server
void handleData(Socket socket) {
  socket.listen(
    (data) {
      try {
        Map<String, dynamic> fetchedData = jsonDecode(utf8.decode(data));
        messages.clear();
        fetchedData.forEach((key, value) {

          // Heavy Parsing Algorithm
          String valueString = value.toString();
          List splValueString = valueString.split(' ');
          String portNumberParsed = splValueString[0];
          assignColorAlgo(portNumberParsed);

          messages.add(value.toString());
        });
      } catch (e) {
        throw e;
        // messages.add("${e}");
      }

      renderUI(); // Redraw on incoming message
    },
    onDone: () {
      // Updated client status
      isConnected = false;
    },
  );
}

// Color Assignment Algorithm
var colorCounter = 0;
void assignColorAlgo(String portNumber) {
  // Check condition for available colors and if duplicate portNumber
  if (colorCounter <= 4 && (knownPorts.contains(portNumber) == false)) {
    // Main Assignment 
    assignPortColors[portNumber] = colorSchemesList[colorCounter];
    colorCounter++;

    // Updater knowPort List;
    knownPorts.add(portNumber);
  } else {

  }
}
