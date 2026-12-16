// Async and Await in Dart
//
// Some operations take time, like fetching data from the internet
// or reading a file. Dart handles these with Futures:
// a Future is a value that will be ready later.
// 'async' marks a function that works asynchronously,
// and 'await' pauses until a Future finishes, then continues.

// A function that returns a Future<String>.
// It waits 2 seconds with Future.delayed, then returns a message.
Future<String> fetchMessage() async {
  // Future.delayed creates a Future that completes after a delay.
  await Future.delayed(Duration(seconds: 2));

  // After the wait, return a String value.
  // Because the function is async, this value is wrapped in a Future.
  return 'Hello from the future!';
}

// A function that can fail, to show error handling with try/catch.
Future<String> fetchWithError() async {
  await Future.delayed(Duration(seconds: 1));
  throw Exception('Something went wrong while fetching data.');
}

// main() is marked async so it can use await inside it.
Future<void> main() async {
  print('Starting...');

  try {
    // await pauses here until fetchMessage() finishes,
    // then stores its result in 'message'.
    String message = await fetchMessage();
    print(message);
  } catch (e) {
    // This runs if the awaited Future throws an error.
    print('Error: $e');
  }

  try {
    String result = await fetchWithError();
    print(result);
  } catch (e) {
    print('Caught an error: $e');
  }

  print('Done!');
}
