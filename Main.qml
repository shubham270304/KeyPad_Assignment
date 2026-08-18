import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root

    visible: true

    width: uiConstants.windowWidth
    height: uiConstants.windowHeight

    title: "KeyPad"

    UiConstants {
        id: uiConstants
    }

    enum KeypadSelectModel {
        Alphabet,
        Number,
        Special
    }

    property bool shiftEnabled: false
    property int keyboardMode: Main.KeypadSelectModel.Alphabet

    // Reusable key components
    component InsertKey: KeyButton {
        property var targetEditor

        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            targetEditor.insert(
                targetEditor.cursorPosition,
                text
            )

            targetEditor.forceActiveFocus()
        }
    }

    component AlphaKey: KeyButton {
        property string letters
        property var popup
        property bool uppercase: false

        text: uppercase ? letters.toUpperCase() : letters

        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            popup.letters = text
            popup.open()
        }
    }

    component DeleteKey: KeyButton {
        property var targetEditor

        text: "Delete"

        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            if (targetEditor.cursorPosition > 0) {
                targetEditor.remove(
                    targetEditor.cursorPosition - 1,
                    targetEditor.cursorPosition
                )
            }

            targetEditor.forceActiveFocus()
        }
    }

    component EnterKey: KeyButton {
        property var targetEditor

        text: "Enter"

        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            targetEditor.insert(
                targetEditor.cursorPosition,
                "\n"
            )

            targetEditor.forceActiveFocus()
        }
    }

    component SpaceKey: KeyButton {
        property var targetEditor
        property int columnSpan: 1

        text: "Spacebar"

        Layout.columnSpan: columnSpan
        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            targetEditor.insert(
                targetEditor.cursorPosition,
                " "
            )

            targetEditor.forceActiveFocus()
        }
    }

    component ModeKey: KeyButton {
        property var targetWindow
        property int targetMode

        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            targetWindow.keyboardMode = targetMode
            targetWindow.editor.forceActiveFocus()
        }
    }

    component ShiftKey: KeyButton {
        property var targetWindow

        text: "Shift"
        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            targetWindow.shiftEnabled =
                    !targetWindow.shiftEnabled

            targetWindow.editor.forceActiveFocus()
        }
    }

    component LeftKey: KeyButton {
        property var targetEditor

        text: "←"
        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            if (targetEditor.cursorPosition > 0) {
                targetEditor.cursorPosition--
            }

            targetEditor.forceActiveFocus()
        }
    }

    component RightKey: KeyButton {
        property var targetEditor

        text: "→"
        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            if (targetEditor.cursorPosition < targetEditor.length) {
                targetEditor.cursorPosition++
            }

            targetEditor.forceActiveFocus()
        }
    }

    component DismissKey: KeyButton {
        property var targetKeypad
        property var targetEditor
        property int columnSpan: 1

        text: "Dismiss"
        Layout.columnSpan: columnSpan
        Layout.fillWidth: true
        Layout.fillHeight: true

        onClicked: {
            targetKeypad.visible = false
            targetEditor.forceActiveFocus()
        }
    }

    // Main UI

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: uiConstants.windowMargin
        spacing: uiConstants.layoutSpacing

        TextArea {
            id: editor

            focus: true
            Layout.fillWidth: true
            Layout.preferredHeight: uiConstants.editorHeight

            placeholderText: "Enter text..."
        }

        KeyButton {
            text: "Show Keypad"

            Layout.fillWidth: true
            visible: !keypad.visible

            onClicked: {
                keypad.visible = true
                editor.forceActiveFocus()
            }
        }

        ColumnLayout {
            id: keypad
            Layout.fillWidth: true
            Layout.fillHeight: true

            spacing: uiConstants.layoutSpacing

            // Alphabet layout
            GridLayout {
                visible:keyboardMode === Main.KeypadSelectModel.Alphabet

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: uiConstants.keypadColumns

                uniformCellWidths:uiConstants.uniformCellWidths
                uniformCellHeights: uiConstants.uniformCellHeights

                columnSpacing: uiConstants.layoutSpacing
                rowSpacing: uiConstants.layoutSpacing

                Repeater {
                    model: ["abc", "def", "ghi"]

                    delegate: AlphaKey {
                        letters: modelData
                        popup: alphabetPopup
                        uppercase: shiftEnabled
                    }
                }

                DeleteKey {
                    targetEditor: editor
                }

                Repeater {
                    model: ["jkl", "mno", "pqrs"]

                    delegate: AlphaKey {
                        letters: modelData
                        popup: alphabetPopup
                        uppercase: shiftEnabled
                    }
                }

                EnterKey {
                    targetEditor: editor
                }

                AlphaKey {
                    letters: "tuv"
                    popup: alphabetPopup
                    uppercase: shiftEnabled
                }

                AlphaKey {
                    letters: "wxyz"
                    popup: alphabetPopup
                    uppercase: shiftEnabled
                }

                ModeKey {
                    text: "123"
                    targetWindow: root
                    targetMode:
                        Main.KeypadSelectModel.Number
                }

                ModeKey {
                    text: "!@#"
                    targetWindow: root
                    targetMode:Main.KeypadSelectModel.Special
                }

                SpaceKey {
                    targetEditor: editor
                    columnSpan: 3
                }

                ShiftKey {
                    targetWindow: root
                }

                LeftKey {
                    targetEditor: editor
                }

                RightKey {
                    targetEditor: editor
                }

                DismissKey {
                    targetKeypad: keypad
                    targetEditor: editor
                    columnSpan: 2
                }
            }

            // Number layout
            GridLayout {
                visible:
                    keyboardMode ===
                    Main.KeypadSelectModel.Number

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: uiConstants.keypadColumns

                uniformCellWidths:uiConstants.uniformCellWidths
                uniformCellHeights:uiConstants.uniformCellHeights

                columnSpacing:uiConstants.layoutSpacing
                rowSpacing:uiConstants.layoutSpacing

                Repeater {
                    model: ["1", "2", "3"]

                    delegate: InsertKey {
                        text: modelData
                        targetEditor: editor
                    }
                }

                DeleteKey {
                    targetEditor: editor
                }

                Repeater {
                    model: ["4", "5", "6"]

                    delegate: InsertKey {
                        text: modelData
                        targetEditor: editor
                    }
                }

                EnterKey {
                    targetEditor: editor
                }

                Repeater {
                    model: ["7", "8", "9"]

                    delegate: InsertKey {
                        text: modelData
                        targetEditor: editor
                    }
                }

                ModeKey {
                    text: "ABC"
                    targetWindow: root
                    targetMode:Main.KeypadSelectModel.Alphabet
                }

                InsertKey {
                    text: "*"
                    targetEditor: editor
                }

                InsertKey {
                    text: "0"
                    targetEditor: editor
                }

                InsertKey {
                    text: "#"
                    targetEditor: editor
                }

                ModeKey {
                    text: "!@#"
                    targetWindow: root
                    targetMode:
                        Main.KeypadSelectModel.Special
                }

                SpaceKey {
                    targetEditor: editor
                    columnSpan: 4
                }

                LeftKey {
                    targetEditor: editor
                }

                RightKey {
                    targetEditor: editor
                }

                DismissKey {
                    targetKeypad: keypad
                    targetEditor: editor
                    columnSpan: 2
                }
            }

            // Special character layout
            GridLayout {
                visible:keyboardMode ===Main.KeypadSelectModel.Special

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: uiConstants.keypadColumns

                uniformCellWidths:uiConstants.uniformCellWidths
                uniformCellHeights:uiConstants.uniformCellHeights
                columnSpacing:uiConstants.layoutSpacing

                rowSpacing:uiConstants.layoutSpacing

                Repeater {
                    model: ["!", "@", "#"]
                    delegate: InsertKey {
                        text: modelData
                        targetEditor: editor
                    }
                }

                DeleteKey {
                    targetEditor: editor
                }

                Repeater {
                    model: ["$", "%", "^"]

                    delegate: InsertKey {
                        text: modelData
                        targetEditor: editor
                    }
                }

                ModeKey {
                    text: "ABC"
                    targetWindow: root
                    targetMode:Main.KeypadSelectModel.Alphabet
                }

                Repeater {
                    model: ["&", "*", "("]

                    delegate: InsertKey {
                        text: modelData
                        targetEditor: editor
                    }
                }

                EnterKey {
                    targetEditor: editor
                }

                Repeater {
                    model: [")", "-", "+"]

                    delegate: InsertKey {
                        text: modelData
                        targetEditor: editor
                    }
                }

                ModeKey {
                    text: "123"
                    targetWindow: root
                    targetMode:Main.KeypadSelectModel.Number
                }

                SpaceKey {
                    targetEditor: editor
                    columnSpan: 4
                }

                LeftKey {
                    targetEditor: editor
                }

                RightKey {
                    targetEditor: editor
                }

                DismissKey {
                    targetKeypad: keypad
                    targetEditor: editor
                    columnSpan: 2
                }
            }
        }
    }

    // Alphabet popup
    AlphabetPopup {
        id: alphabetPopup

        onLetterSelected: {
            editor.insert(
                editor.cursorPosition,
                letter
            )

            editor.forceActiveFocus()
        }
    }
}