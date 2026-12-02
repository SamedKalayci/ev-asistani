import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/user_provider.dart';

/// Firebase Storage görsellerini kimlik doğrulamalı SDK üzerinden (`getData`)
/// indirip gösteren widget. Yetkisiz erişimlerde veya hatalarda asla herkese açık
/// URL'e düşmez; [fallback] bileşenini gösterir.
class AuthenticatedStorageImage extends ConsumerStatefulWidget {
  const AuthenticatedStorageImage({
    super.key,
    required this.pathOrUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    required this.fallback,
  });

  final String pathOrUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget fallback;

  @override
  ConsumerState<AuthenticatedStorageImage> createState() =>
      _AuthenticatedStorageImageState();
}

class _AuthenticatedStorageImageState
    extends ConsumerState<AuthenticatedStorageImage> {
  Uint8List? _bytes;
  bool _isManaged = false;
  bool _isLoading = false;
  int _loadToken = 0;

  @override
  void initState() {
    super.initState();
    _resolveAndLoad();
  }

  @override
  void didUpdateWidget(covariant AuthenticatedStorageImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pathOrUrl != widget.pathOrUrl) {
      _resolveAndLoad();
    }
  }

  void _resolveAndLoad() {
    final token = ++_loadToken;
    final storageService = ref.read(storageServiceProvider);
    final isManaged = storageService.isManagedStorageRef(widget.pathOrUrl);

    if (!isManaged) {
      setState(() {
        _isManaged = false;
        _bytes = null;
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isManaged = true;
      _bytes = null;
      _isLoading = true;
    });

    storageService.downloadBytes(widget.pathOrUrl).then((data) {
      if (!mounted || token != _loadToken) return;
      setState(() {
        _bytes = data;
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isManaged) {
      if (_isLoading || _bytes == null) {
        return SizedBox(
          width: widget.width,
          height: widget.height,
          child: Center(child: widget.fallback),
        );
      }
      return Image.memory(
        _bytes!,
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        errorBuilder: (_, _, _) => widget.fallback,
      );
    }

    if (widget.pathOrUrl.startsWith('http://') ||
        widget.pathOrUrl.startsWith('https://')) {
      return Image.network(
        widget.pathOrUrl,
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        errorBuilder: (_, _, _) => widget.fallback,
      );
    }

    return widget.fallback;
  }
}
