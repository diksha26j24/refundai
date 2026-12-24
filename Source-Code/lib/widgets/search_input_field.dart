import 'package:material_ui/material_ui.dart';

/// Reusable search input widget stub (expanded in Milestone M2).
class SearchInputField extends StatelessWidget {
  const SearchInputField({
    super.key,
    required this.hintText,
    this.onChanged,
    this.onSubmitted,
  });

  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search),
      ),
    );
  }
}
