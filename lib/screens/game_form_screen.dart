import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_model.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';

class GameFormScreen extends ConsumerStatefulWidget {
  final Game? gameToEdit;

  const GameFormScreen({super.key, this.gameToEdit});

  @override
  ConsumerState<GameFormScreen> createState() => _GameFormScreenState();
}

class _GameFormScreenState extends ConsumerState<GameFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _imageCtrl;
  late final TextEditingController _genreCtrl;
  late final TextEditingController _platformCtrl;
  late final TextEditingController _yearCtrl;

  bool get _isEditing => widget.gameToEdit != null;

  @override
  void initState() {
    super.initState();
    final g = widget.gameToEdit;
    _titleCtrl = TextEditingController(text: g?.title ?? '');
    _descCtrl = TextEditingController(text: g?.description ?? '');
    _imageCtrl = TextEditingController(text: g?.imageUrl ?? '');
    _genreCtrl = TextEditingController(text: g?.genre ?? '');
    _platformCtrl = TextEditingController(text: g?.platform ?? '');
    _yearCtrl = TextEditingController(
      text: g != null ? g.releaseYear.toString() : '',
    );
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _imageCtrl.dispose();
    _genreCtrl.dispose();
    _platformCtrl.dispose();
    _yearCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final userId = ref.read(authRepositoryProvider).currentUser?.uid ?? '';
    final game = Game(
      id: widget.gameToEdit?.id ?? '',
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      imageUrl: _imageCtrl.text.trim(),
      genre: _genreCtrl.text.trim(),
      platform: _platformCtrl.text.trim(),
      releaseYear: int.parse(_yearCtrl.text.trim()),
      userId: widget.gameToEdit?.userId ?? userId,
    );

    final notifier = ref.read(gameControllerProvider.notifier);
    final success = _isEditing
        ? await notifier.updateGame(game)
        : await notifier.addGame(game);

    if (success && mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Videojuego actualizado correctamente'
                : 'Videojuego agregado correctamente',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final actionState = ref.watch(gameControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Videojuego' : 'Nuevo Videojuego'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Título del videojuego *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _platformCtrl,
                decoration: const InputDecoration(
                  labelText: 'Plataforma (ej. PS5, PC, Switch) *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _genreCtrl,
                decoration: const InputDecoration(
                  labelText: 'Género (ej. RPG, Acción, Aventura) *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _yearCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Año de lanzamiento *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Campo obligatorio';
                  final year = int.tryParse(v.trim());
                  if (year == null || year < 1950 || year > 2030) {
                    return 'Ingresa un año válido (1950 - 2030)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageCtrl,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'URL de la imagen *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Campo obligatorio';
                  final uri = Uri.tryParse(v.trim());
                  if (uri == null || !uri.hasScheme) {
                    return 'Ingresa una URL válida (http:// o https://)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Descripción *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: actionState.isLoading ? null : _save,
                icon: const Icon(Icons.save),
                label: Text(_isEditing ? 'Guardar Cambios' : 'Crear Videojuego'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}