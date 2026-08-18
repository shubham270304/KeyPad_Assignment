import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true

    width: 320
    height: 560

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

        // Show Keypad button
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

            // =====================================
            // ALPHABET LAYOUT
            // =====================================

            GridLayout {
                visible: keyboardMode === Main.KeypadSelectModel.Alphabet

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: uiConstants.keypadColumns

                uniformCellWidths: uiConstants.uniformCellWidths
                uniformCellHeights: uiConstants.uniformCellHeights

                columnSpacing: uiConstants.layoutSpacing
                rowSpacing: uiConstants.layoutSpacing

                // Row 1
                KeyButton {
                    text: shiftEnabled ? "ABC" : "abc"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "ABC" : "abc"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: shiftEnabled ? "DEF" : "def"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "DEF" : "def"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: shiftEnabled ? "GHI" : "ghi"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "GHI" : "ghi"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: "Delete"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition > 0) {
                            editor.remove(
                                editor.cursorPosition - 1,
                                editor.cursorPosition
                            )
                        }

                        editor.forceActiveFocus()
                    }
                }

                // Row 2
                KeyButton {
                    text: shiftEnabled ? "JKL" : "jkl"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "JKL" : "jkl"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: shiftEnabled ? "MNO" : "mno"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "MNO" : "mno"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: shiftEnabled ? "PQRS" : "pqrs"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "PQRS" : "pqrs"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: "Enter"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            "\n"
                        )

                        editor.forceActiveFocus()
                    }
                }

                // Row 3
                KeyButton {
                    text: shiftEnabled ? "TUV" : "tuv"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "TUV" : "tuv"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: shiftEnabled ? "WXYZ" : "wxyz"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        alphabetPopup.letters =
                                shiftEnabled ? "WXYZ" : "wxyz"

                        alphabetPopup.open()
                    }
                }

                KeyButton {
                    text: "123"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keyboardMode =
                                Main.KeypadSelectModel.Number

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "!@#"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keyboardMode =
                                Main.KeypadSelectModel.Special

                        editor.forceActiveFocus()
                    }
                }

                // Row 4
                KeyButton {
                    text: "Spacebar"

                    Layout.columnSpan: 3
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            " "
                        )

                        editor.forceActiveFocus()
                    }
                }

                // Alphabet specific: Shift
                KeyButton {
                    text: "Shift"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        shiftEnabled = !shiftEnabled
                        editor.forceActiveFocus()
                    }
                }

                // Row 5
                KeyButton {
                    text: "←"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition > 0) {
                            editor.cursorPosition--
                        }
                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "→"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition < editor.length) {
                            editor.cursorPosition++
                        }

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "Dismiss"

                    Layout.columnSpan: 2
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keypad.visible = false
                        editor.forceActiveFocus()
                    }
                }
            }

            // =====================================
            // NUMBER LAYOUT
            // =====================================

            GridLayout {
                visible: keyboardMode === Main.KeypadSelectModel.Number

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: uiConstants.keypadColumns

                uniformCellWidths: uiConstants.uniformCellWidths
                uniformCellHeights: uiConstants.uniformCellHeights

                columnSpacing: uiConstants.layoutSpacing
                rowSpacing: uiConstants.layoutSpacing

                // Row 1
                KeyButton {
                    text: "1"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "2"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "3"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "Delete"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition > 0) {
                            editor.remove(
                                editor.cursorPosition - 1,
                                editor.cursorPosition
                            )
                        }

                        editor.forceActiveFocus()
                    }
                }

                // Row 2
                KeyButton {
                    text: "4"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "5"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "6"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "Enter"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            "\n"
                        )

                        editor.forceActiveFocus()
                    }
                }

                // Row 3
                KeyButton {
                    text: "7"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "8"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "9"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "ABC"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keyboardMode =
                                Main.KeypadSelectModel.Alphabet

                        editor.forceActiveFocus()
                    }
                }

                // Row 4
                KeyButton {
                    text: "*"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "0"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "#"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "!@#"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keyboardMode =
                                Main.KeypadSelectModel.Special

                        editor.forceActiveFocus()
                    }
                }

                // Row 5
                KeyButton {
                    text: "Spacebar"

                    Layout.columnSpan: 4
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            " "
                        )

                        editor.forceActiveFocus()
                    }
                }

                // Row 6
                KeyButton {
                    text: "←"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition > 0) {
                            editor.cursorPosition--
                        }

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "→"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition < editor.length) {
                            editor.cursorPosition++
                        }

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "Dismiss"

                    Layout.columnSpan: 2
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keypad.visible = false
                        editor.forceActiveFocus()
                    }
                }
            }

            // =====================================
            // SPECIAL CHARACTER LAYOUT
            // =====================================

            GridLayout {
                visible: keyboardMode === Main.KeypadSelectModel.Special

                Layout.fillWidth: true
                Layout.fillHeight: true

                columns: uiConstants.keypadColumns

                uniformCellWidths: uiConstants.uniformCellWidths
                uniformCellHeights: uiConstants.uniformCellHeights

                columnSpacing: uiConstants.layoutSpacing
                rowSpacing: uiConstants.layoutSpacing

                // Row 1
                KeyButton {
                    text: "!"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "@"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "#"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }
                KeyButton {
                    text: "Delete"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition > 0) {
                            editor.remove(
                                editor.cursorPosition - 1,
                                editor.cursorPosition
                            )
                        }

                        editor.forceActiveFocus()
                    }
                }

                // Row 2
                KeyButton {
                    text: "$"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "%"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "^"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "ABC"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keyboardMode =
                                Main.KeypadSelectModel.Alphabet

                        editor.forceActiveFocus()
                    }
                }

                // Row 3
                KeyButton {
                    text: "&"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "*"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "("

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }
                KeyButton {
                    text: "Enter"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            "\n"
                        )

                        editor.forceActiveFocus()
                    }
                }

                // Row 4
                KeyButton {
                    text: ")"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "-"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "+"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            text
                        )

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "123"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keyboardMode =
                                Main.KeypadSelectModel.Number

                        editor.forceActiveFocus()
                    }
                }

                // Row 5
                KeyButton {
                    text: "Spacebar"

                    Layout.columnSpan: 4
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        editor.insert(
                            editor.cursorPosition,
                            " "
                        )

                        editor.forceActiveFocus()
                    }
                }

                // Row 6
                KeyButton {
                    text: "←"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition > 0) {
                            editor.cursorPosition--
                        }

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "→"

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        if (editor.cursorPosition < editor.length) {
                            editor.cursorPosition++
                        }

                        editor.forceActiveFocus()
                    }
                }

                KeyButton {
                    text: "Dismiss"

                    Layout.columnSpan: 2
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    onClicked: {
                        keypad.visible = false
                        editor.forceActiveFocus()
                    }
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