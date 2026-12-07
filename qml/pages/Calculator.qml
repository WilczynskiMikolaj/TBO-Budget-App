import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../components"

Rectangle {
    id: root
    color: "#FAF9F6"

    property string resultTitle: "Wynik"
    property string resultText: "Wybierz obliczenie"

    function pokazWynik(tytul, wartosc, jednostka) {
        resultTitle = tytul
        resultText = isFinite(wartosc)
                ? Number(wartosc).toLocaleString(Qt.locale("pl_PL"), "f", 2) + jednostka
                : (jednostka === "%" ? "Brak przychodów" : "Brak danych")
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 26
        spacing: 16

        Text {
            text: "Kalkulator"
            font.pixelSize: 38
            font.bold: true
            color: "#091B15"
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 100
            radius: 12
            color: "#EAF3EC"
            Column {
                anchors.left: parent.left
                anchors.leftMargin: 20
                anchors.verticalCenter: parent.verticalCenter
                spacing: 4
                Text { text: root.resultTitle; color: "#345744"; font.pixelSize: 16 }
                Text { text: root.resultText; color: "#103E2B"; font.pixelSize: 28; font.bold: true }
            }
        }

        ScrollView {
            id: scroll
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            contentWidth: availableWidth

            ColumnLayout {
                width: scroll.availableWidth
                spacing: 10

                Text {
                    text: "Przychody"
                    Layout.topMargin: 8
                    color: "#103E2B"
                    font.pixelSize: 22
                    font.bold: true
                }
                GridLayout {
                    Layout.fillWidth: true
                    columns: 3
                    columnSpacing: 10
                    rowSpacing: 8
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Suma"
                        onClicked: root.pokazWynik("Suma przychodów", backend.obliczSumaPrzychody(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Minimum"
                        onClicked: root.pokazWynik("Minimum przychodów", backend.obliczMinPrzychody(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Maksimum"
                        onClicked: root.pokazWynik("Maksimum przychodów", backend.obliczMaxPrzychody(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Mediana"
                        onClicked: root.pokazWynik("Mediana przychodów", backend.obliczMedianaPrzychody(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Średnia"
                        onClicked: root.pokazWynik("Średnia przychodów", backend.obliczSredniaPrzychody(), " zł")
                    }
                }

                Text {
                    text: "Wydatki"
                    Layout.topMargin: 8
                    color: "#103E2B"
                    font.pixelSize: 22
                    font.bold: true
                }
                GridLayout {
                    Layout.fillWidth: true
                    columns: 3
                    columnSpacing: 10
                    rowSpacing: 8
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Suma"
                        onClicked: root.pokazWynik("Suma wydatków", backend.obliczSumaWydatki(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Minimum"
                        onClicked: root.pokazWynik("Minimum wydatków", backend.obliczMinWydatki(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Maksimum"
                        onClicked: root.pokazWynik("Maksimum wydatków", backend.obliczMaxWydatki(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Mediana"
                        onClicked: root.pokazWynik("Mediana wydatków", backend.obliczMedianaWydatki(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Średnia"
                        onClicked: root.pokazWynik("Średnia wydatków", backend.obliczSredniaWydatki(), " zł")
                    }
                }

                Text {
                    text: "Cały budżet"
                    Layout.topMargin: 8
                    color: "#103E2B"
                    font.pixelSize: 22
                    font.bold: true
                }
                GridLayout {
                    Layout.fillWidth: true
                    columns: 3
                    columnSpacing: 10
                    rowSpacing: 8
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Bilans"
                        onClicked: root.pokazWynik("Bilans", backend.obliczBilans(), " zł")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Procent oszczędności"
                        onClicked: root.pokazWynik("Procent oszczędności", backend.obliczProcentOszczednosci(), "%")
                    }
                    AppButton {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 250
                        Layout.preferredHeight: 48
                        label: "Średnia wszystkich wpisów"
                        onClicked: root.pokazWynik("Średnia wszystkich wpisów", backend.obliczSrednia(), " zł")
                    }
                }
            }
        }
    }
}
