import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../components"

Rectangle {
    id: root
    color: "#FAF9F6"

    property string resultText: "Wybierz rodzaj średniej, aby zobaczyć wynik."

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 26
        spacing: 25
        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 150

            Text {
                text: "Kalkulator"
                font.pixelSize: 44
                font.bold: true
                color: "#091B15"
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true


            radius: 14
            color: "#FFFDFC"
            border.color: "#DBE2DD"

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true

                AppButton {
                    label: "Średnia Wszystkiego"
                    symbol: ""
                    primary: false

                    onClicked: {
                        root.resultText =
                            "Średnia wszystkich wpisów: " +
                            String(backend.obliczSrednia())
                    }
                }

                AppButton {
                    label: "Średnia Przychodów"
                    symbol: ""
                    primary: false

                    onClicked: {
                        root.resultText =
                            "Średnia wszystkich przychodów: " +
                            String(backend.obliczSredniaPrzychody())
                    }
                }

                AppButton {
                    label: "Średnia Wydatków"
                    symbol: ""
                    primary: false

                    onClicked: {
                        root.resultText =
                            "Średnia wszystkich wydatków: " +
                            String(backend.obliczSredniaWydatki())
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true

            radius: 10
            color: "#F4F6F3"
            border.color: "#DBE2DD"

            Text {
                anchors.fill: parent
                anchors.margins: 24

                text: root.resultText
                font.pixelSize: 24
                font.bold: true
                color: "#091B15"
                wrapMode: Text.WordWrap
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }

        }
}
