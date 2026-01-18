import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Kalkulator simple")

    Item {
        anchors.fill: parent

        ColumnLayout {
            anchors.centerIn: parent
            spacing: 20

            RowLayout {
                spacing: 10
                Layout.alignment: Qt.AlignHCenter

                Rectangle {
                    Layout.preferredWidth: 80
                    Layout.preferredHeight: 40
                    border.color: "gray"
                    clip: true

                    TextInput {
                        id: num1
                        anchors.fill: parent
                        anchors.margins: 5
                        text: "0"
                        font.pixelSize: 18
                        validator: DoubleValidator {}
                        inputMethodHints: Qt.ImhDigitsOnly
                    }
                }

                ComboBox {
                    id: operatorBox
                    Layout.preferredWidth: 80
                    Layout.preferredHeight: 40
                    model: ["+", "-", "*", "/"]
                }

                Rectangle {
                    Layout.preferredWidth: 80
                    Layout.preferredHeight: 40
                    border.color: "gray"
                    clip: true

                    TextInput {
                        id: num2
                        anchors.fill: parent
                        anchors.margins: 5
                        text: "0"
                        font.pixelSize: 18
                        validator: DoubleValidator {}
                        inputMethodHints: Qt.ImhDigitsOnly
                    }
                }
            }

            Button {
                text: "Calculate"
                Layout.preferredWidth: 150
                Layout.preferredHeight: 40
                Layout.alignment: Qt.AlignHCenter
                onClicked: {
                    var n1 = parseFloat(num1.text)
                    var n2 = parseFloat(num2.text)
                    var result = 0

                    switch(operatorBox.currentText) {
                        case "+": result = n1 + n2; break
                        case "-": result = n1 - n2; break
                        case "*": result = n1 * n2; break
                        case "/": result = n2 !== 0 ? n1 / n2 : "Error"; break
                    }

                    resultText.text = "Result: " + result
                }
            }

            Text {
                id: resultText
                text: "Result:"
                font.pixelSize: 20
                horizontalAlignment: Text.AlignHCenter
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }
}
