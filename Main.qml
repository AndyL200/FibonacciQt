import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Window {
    width: 300
    height: 300
    visible: true
    title: qsTr("Fibonacci")
    color: "Dark green"

    ColumnLayout {
        anchors.centerIn: parent
        Text {
            id: enter
            text: qsTr("<html><h1>Enter your nth term:</h1></html>")
            color: "white"
            Layout.alignment: Qt.AlignHCenter
        }
        Rectangle
        {
            id: input
            height: 30
            width: 260
            radius: 20
            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            TextArea
            {
                id: inputT
                width: 260
                height: 25
                anchors.left: parent
                anchors.leftMargin:10
                placeholderText: "Input your nth term"
                color:"black"
                background: Rectangle {
                    color:"transparent"
                }
            }
        }
        Rectangle
        {
            height: 30
            width: 260
            radius: 20
            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            color: ""

            Text {
                id: btnT
                text: qsTr("Calculate")
                anchors.centerIn: parent
                color: "black"
            }
            MouseArea
            {
                anchors.fill: parent
                onClicked:
                {
                    var b = inputT.text
                    //pass b to C++

                    output.text = calc.calculate(b)

                }
            }
        }

        Text {
            id: output
            text: qsTr("Output")
            color: "white"
            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            Layout.topMargin: 20
            wrapMode: Text.Wrap
            width: 300 * 0.8
            Layout.fillWidth: true
        }


    }
}
