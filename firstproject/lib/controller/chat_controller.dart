import 'dart:async';
import 'package:firstproject/model/chat_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChatController {
  final supabase = Supabase.instance.client;

  // Stream controller for real-time updates
  final _messagesController = StreamController<List<Message>>.broadcast();
  Stream<List<Message>> get messagesStream => _messagesController.stream;

  List<Message> _messages = [];
  RealtimeChannel? _channel;

  // Load initial messages
  Future<void> loadMessages() async {
    try {
      final data = await supabase
          .from('messages')
          .select()
          .order('created_at', ascending: true);

      _messages = List<Message>.from(
        data.map((item) => Message.fromMap(item as Map<String, dynamic>)),
      );
      _messagesController.add(_messages);
      print('Loaded ${_messages.length} messages');
    } catch (e) {
      print('Error loading messages: $e');
      // Initialize with empty list if loading fails
      _messages = [];
      _messagesController.add(_messages);
    }
  }

  // Subscribe to real-time updates
  void subscribeToMessages() {
    try {
      _channel = supabase
          .channel('messages')
          .on(
            RealtimeListenTypes.postgresChanges,
            ChannelFilter(
              event: 'INSERT',
              schema: 'public',
              table: 'messages',
            ),
            (payload, [_]) {
              try {
                print('Received new message: ${payload.newRecord}');
                final newMessage = Message.fromMap(payload.newRecord as Map<String, dynamic>);
                
                // Check if message already exists (to avoid duplicates from optimistic update)
                final exists = _messages.any((m) => 
                  m.username == newMessage.username && 
                  m.message == newMessage.message &&
                  (m.createdAt?.isAtSameMomentAs(newMessage.createdAt ?? DateTime.now()) ?? false)
                );
                
                if (!exists) {
                  _messages.add(newMessage);
                  _messagesController.add(_messages);
                  print('Message added to list');
                }
              } catch (e) {
                print('Error processing message: $e');
              }
            },
          );
      _channel!.subscribe();
      print('Subscribed to messages');
    } catch (e) {
      print('Error subscribing to messages: $e');
    }
  }

  // Send a message
  Future<void> sendMessage(String username, String message) async {
    try {
      final newMessage = Message(username: username, message: message);
      
      // Add message to local list immediately (optimistic update)
      _messages.add(newMessage);
      _messagesController.add(_messages);
      
      // Then send to database
      await supabase
          .from('messages')
          .insert(newMessage.toMap())
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw Exception('Send timeout'),
          );
      print('Message sent successfully');
    } catch (e) {
      print('Error sending message: $e');
      // Don't rethrow - silently handle errors
    }
  }

  // Clean up
  void dispose() {
    _channel?.unsubscribe();
    _messagesController.close();
  }
}
