import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tabiat_assessment/presentation/viewmodels/todo_view_model.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TodoViewModel>();
    final controller = TextEditingController(text: vm.input);
    controller.selection = TextSelection.collapsed(
      offset: controller.text.length,
    );

    void onAdd() {
      final success = vm.add();
      if (success) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Task added')));
      } else {
        if (vm.input.trim().isEmpty) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Duplicate or invalid task')),
        );
      }
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;
        final bg = const Color(0xFFF2F3F5);
        final card = const Color(0xFFC9CACC);
        final inputBg = const Color(0xFF3E4050);
        final iconColor = const Color(0xFF6B7380);

        final inputField = Expanded(
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: inputBg,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: controller,
              onChanged: vm.updateInput,
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              maxLines: 1,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              decoration: const InputDecoration(
                hintText: 'Add a new task',
                hintStyle: TextStyle(color: Color(0xFFBFC3CC), fontSize: 18),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
              ),
            ),
          ),
        );

        final addButton = SizedBox(
          height: 56,
          width: 56,
          child: InkWell(
            onTap: vm.canAdd ? onAdd : null,
            borderRadius: BorderRadius.circular(18),
            child: Opacity(
              opacity: vm.canAdd ? 1 : 0.5,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7C8CFB), Color(0xFF8D74EE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 28),
              ),
            ),
          ),
        );

        final inputCard = Container(
          width: 200,
          height: isWide ? 80 : null,
          padding: EdgeInsets.all(isWide ? 20 : 16),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(16),
          ),
          child: isWide
              ? Row(
                  children: [inputField, const SizedBox(width: 12), addButton],
                )
              : SizedBox(
                  width: double.infinity,
                  height: 140,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      inputField,
                      const SizedBox(height: 12),
                      Align(alignment: Alignment.centerRight, child: addButton),
                    ],
                  ),
                ),
        );

        Widget buildItem(int index) {
          final item = vm.items[index];
          return Container(
            decoration: BoxDecoration(
              color: card,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    item.name,
                    style: const TextStyle(fontSize: 18),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline, color: iconColor, size: 28),
                  onPressed: () {
                    final removed = vm.remove(item.id);
                    if (removed) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        snackBarAnimationStyle: AnimationStyle(
                          curve: Curves.easeInOut,
                          duration: const Duration(milliseconds: 300),
                        ),
                        const SnackBar(content: Text('Task removed')),
                      );
                    }
                  },
                ),
              ],
            ),
          );
        }

        return Scaffold(
          backgroundColor: bg,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 6),
                  const Center(
                    child: Text(
                      'My Tasks',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        // color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  inputCard,
                  const SizedBox(height: 20),
                  Expanded(
                    child: vm.items.isEmpty
                        ? const Center(
                            child: Text(
                              'No tasks yet',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black54,
                              ),
                            ),
                          )
                        : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: vm.items.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) => buildItem(index),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
