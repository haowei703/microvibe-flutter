import 'dart:async';
import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:microvibe/core/constants/api_constants.dart';
import 'package:microvibe/core/utils/logger_utils.dart';
import 'package:microvibe/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:microvibe/features/message/data/models/chat_message_model.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

abstract class MessageSocketDataSource {
  Stream<ChatMessageModel> get messageStream;
  void connect();
  void disconnect();
  void dispose();
}

@LazySingleton(as: MessageSocketDataSource)
class MessageSocketDataSourceImpl implements MessageSocketDataSource {
  final AuthLocalDataSource _authLocalDataSource;
  WebSocketChannel? _channel;
  final _messageController = StreamController<ChatMessageModel>.broadcast();
  bool _isDisconnectedManually = false;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 5;

  MessageSocketDataSourceImpl(this._authLocalDataSource);

  @override
  Stream<ChatMessageModel> get messageStream => _messageController.stream;

  @override
  void connect() async {
    _isDisconnectedManually = false;
    final tokenEither = await _authLocalDataSource.getToken().run();

    final token = tokenEither.fold(
      (_) => null,
      (option) => option.fold(() => null, (t) => t),
    );

    if (token == null) {
      LoggerUtils.e('MessageSocketDataSource: No token found, cannot connect');
      return;
    }

    final wsUrl = '${ApiConstants.messageWsUrl}?token=$token';
    LoggerUtils.i('MessageSocketDataSource: Connecting to $wsUrl');

    try {
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      _channel!.stream.listen(
        (data) {
          _reconnectAttempts = 0;
          _handleIncomingData(data);
        },
        onError: (error) {
          LoggerUtils.e('MessageSocketDataSource: WebSocket Error: $error');
          _reconnect();
        },
        onDone: () {
          LoggerUtils.i('MessageSocketDataSource: WebSocket Closed');
          if (!_isDisconnectedManually) {
            _reconnect();
          }
        },
      );
    } catch (e) {
      LoggerUtils.e('MessageSocketDataSource: Connection failed: $e');
      _reconnect();
    }
  }

  void _handleIncomingData(dynamic data) {
    try {
      final Map<String, dynamic> json = jsonDecode(data.toString());
      LoggerUtils.d('MessageSocketDataSource: Received: $json');

      if (json['type'] == 'message') {
        final payload = json['payload'];
        if (payload != null) {
          final model = ChatMessageModel.fromJson(payload);
          _messageController.add(model);
        }
      }
    } catch (e) {
      LoggerUtils.e('MessageSocketDataSource: Error parsing data: $e');
    }
  }

  void _reconnect() {
    if (_isDisconnectedManually ||
        _reconnectAttempts >= _maxReconnectAttempts) {
      if (_reconnectAttempts >= _maxReconnectAttempts) {
        LoggerUtils.w(
          'MessageSocketDataSource: Max reconnect attempts reached',
        );
      }
      return;
    }

    _reconnectTimer?.cancel();
    _reconnectAttempts++;
    final delay = Duration(seconds: _reconnectAttempts * 2);

    LoggerUtils.i(
      'MessageSocketDataSource: Reconnecting in ${delay.inSeconds}s (Attempt $_reconnectAttempts)',
    );

    _reconnectTimer = Timer(delay, () {
      connect();
    });
  }

  @override
  void disconnect() {
    _isDisconnectedManually = true;
    _reconnectTimer?.cancel();
    _channel?.sink.close();
    _channel = null;
    LoggerUtils.i('MessageSocketDataSource: Manually disconnected');
  }

  @override
  @disposeMethod
  void dispose() {
    disconnect();
    _messageController.close();
  }
}
