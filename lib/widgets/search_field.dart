import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notesapp/change_notifiers/notes_providers.dart';
import 'package:notesapp/core/constants.dart';
import 'package:provider/provider.dart';

class SearchField extends StatefulWidget {
  const SearchField({
    super.key,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final NotesProviders notesProviders;
  late final TextEditingController searchController;
  @override
  void initState() {
    super.initState();
    notesProviders = context.read();
    searchController = TextEditingController()
      ..addListener(() {
        notesProviders.searchTerm = searchController.text;
      });
  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: searchController,
      decoration: InputDecoration(
        labelText: 'search notes... ',
        hintText: 'Search By Title, Content, Tags',
        hintStyle: TextStyle(fontSize: 12),
        prefixIcon: const Icon(FontAwesomeIcons.magnifyingGlass, size: 16),
        suffixIcon: ListenableBuilder(
            listenable: searchController,
            builder: (context, clearButton) => searchController.text.isNotEmpty
                ? clearButton!
                : const SizedBox.shrink(),
            child: GestureDetector(
                onTap: () {
                  searchController.clear();
                },
                child: Icon(FontAwesomeIcons.circleXmark))),
        fillColor: white,
        filled: true,
        isDense: true,
        contentPadding: EdgeInsets.zero,
        prefixIconConstraints: BoxConstraints(
          minWidth: 42,
          minHeight: 42,
        ),
        suffixIconConstraints: BoxConstraints(
          minWidth: 42,
          minHeight: 42,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primary),
        ),
      ),
    );
  }
}
