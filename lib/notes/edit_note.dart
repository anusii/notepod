/// A stateful widget to edit notes owned by the user.
///
// Time-stamp: <Wednesday 2025-07-16 14:37:09 +1000 Graham Williams>
///
/// Copyright (C) 2023-2025, Software Innovation Institute, ANU
///
/// Licensed under the GNU General Public License, Version 3 (the "License");
///
/// License: https://opensource.org/license/gpl-3-0
//
// This program is free software: you can redistribute it and/or modify it under
// the terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
// FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU General Public License along with
// this program.  If not, see <https://opensource.org/license/gpl-3-0>.
///
/// Authors: Anushka Vidanage, Graham Williams, Jess Moore

library;

import 'package:flutter/services.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solidui/solidui.dart';

import 'package:notepod/common/rest_api/file_helper.dart';
import 'package:notepod/models/note.dart';
import 'package:notepod/notes/view_note.dart';
import 'package:notepod/widgets/note_edit_scroll_view.dart';

/// A [StatefulWidget] to edit notes owned by the user.
///
/// Arguments:
///   [note] - is the data of that note.
///   [scaffoldController] - Controller for the Solid scaffold.

class EditNote extends StatefulWidget {
  /// Data object for the selected note.
  final Note note;
  final SolidScaffoldController scaffoldController;

  const EditNote({
    super.key,
    required this.note,
    required this.scaffoldController,
  });

  @override
  EditNoteState createState() => EditNoteState();
}

class EditNoteState extends State<EditNote> {
  final formKey = GlobalKey<FormBuilderState>();

  TextEditingController? _textController;

  /// Scroll controller for single child scroll view.
  late final ScrollController _scrollController;

  /// Scaffold controller
  late final SolidScaffoldController _scaffoldController;

  /// Focus node for note title text field.
  late final FocusNode _focusTitle;

  /// Focus node for note content text field.
  late final FocusNode _focusContent;

  /// Note
  late final Note _note;

  /// Note text content
  String data = '';

  @override
  void initState() {
    super.initState();
    _note = widget.note;
    _scaffoldController = widget.scaffoldController;
    // Initialise note content field
    _textController = TextEditingController();
    _textController!.text = _note.content!.noteContent;
    // Start listening to changes.
    _textController!.addListener(_renderMarkdown);
    _scrollController = ScrollController();
    // Focus node for the title text field
    // If 'TAB' key press, move to note content text field
    _focusTitle = FocusNode(
      onKeyEvent: (FocusNode node, KeyEvent evt) {
        if (evt.logicalKey == LogicalKeyboardKey.tab) {
          if (evt is KeyDownEvent) {
            // Move focus
            _focusContent.requestFocus();
          }
          return KeyEventResult.handled;
        } else {
          return KeyEventResult.ignored;
        }
      },
    );
    // Focus node for the note content markdown editor
    _focusContent = FocusNode();
    // To enable the ENTER => SAVE functionality within a note, replace the
    // above line with the following. For now we will stay with current
    // behaviour. (20250714 gjw).
    //
    // _focusNode = FocusNode(
    //   onKeyEvent: (FocusNode node, KeyEvent evt) {
    //     if (!HardwareKeyboard.instance.isShiftPressed &&
    //         evt.logicalKey.keyLabel == 'Enter') {
    //       if (evt is KeyDownEvent) {
    //         // Save note when enter (not shift-enter) pressed
    //         NoteFileHelper().saveNote(context, _textController!, formKey, widget.note);
    //       }
    //       return KeyEventResult.handled;
    //     } else {
    //       return KeyEventResult.ignored;
    //     }
    //   },
    // );
  }

  @override
  void dispose() {
    _textController!.dispose(); // Dispose the TextEditingController
    _scrollController.dispose(); // Dispose the ScrollController
    _focusTitle.dispose(); // Dispose the title focus node
    _focusContent.dispose(); // Dispose the content focus node
    super.dispose();
  }

  void _renderMarkdown() {
    setState(() {
      data = _textController!.text;
    });
  }

  /// Write the edited note back to the Pod it came from.
  ///
  /// Awaited by the editor's Save button, its Back button and the desktop
  /// window-close guard, so the write is never left in flight. Returns whether
  /// the write landed, so the guard does not close the window over a failed
  /// save.

  Future<bool> _save() => NoteFileHelper().saveNote(
        context: context,
        textController: _textController!,
        formKey: formKey,
        scaffoldController: _scaffoldController,
        prevNote: _note,
        isExisting: true,
        isExternal: _note.isExternalRes,
      );

  @override
  Widget build(BuildContext context) {
    return NoteEditScrollView(
      formKey: formKey,
      textController: _textController,
      scaffoldController: _scaffoldController,
      focusTitle: _focusTitle,
      focusContent: _focusContent,
      childPage: ViewNote(
        note: _note,
        scaffoldController: _scaffoldController,
      ),
      data: data,
      onSave: _save,
      noteTitle: _note.content!.noteTitle,
      isExisting: true,
    );
  }
}
