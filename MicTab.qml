import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Services
import qs.DCommon.Widgets
import qs.Modules.Plugins

Column {
    id: tabMic
    required property var root
    property alias sidetoneToggle: sidetoneToggle
    property alias sidetoneSlider: sidetoneSlider
    property alias micNoiseGateToggle: micNoiseGateToggle
    property alias micNoiseGateSlider: micNoiseGateSlider
    property alias micClearVoiceToggle: micClearVoiceToggle
    property alias micNormToggle: micNormToggle
    width: parent ? parent.width : 0
    visible: root.selectedTab === 2
    spacing: Theme.spacingL

    function loadValue() {
        root.reloadTab(tabMic);
    }

    // Section: Самопрослушивание микрофона (Post-DSP Sidetone)
    Rectangle {
        id: sidetoneCard
        width: parent.width
        implicitHeight: stCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            sidetoneToggle.value = root.loadValue("sidetoneEnabled", false);
            sidetoneSlider.value = root.loadValue("sidetoneLevel", 10);
        }

        Column {
            id: stCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingS

            Row {
                width: parent.width
                spacing: Theme.spacingM

                Column {
                    width: parent.width - sidetoneToggle.width - Theme.spacingM
                    spacing: 2
                    anchors.verticalCenter: parent.verticalCenter

                    StyledText {
                        text: root.tr("Самопрослушивание (Post-DSP Sidetone)")
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Font.Medium
                        color: Theme.surfaceText
                        width: parent.width
                    }

                    StyledText {
                        text: root.tr("Мониторинг собственного голоса в наушниках после всех фильтров в реальном времени")
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.surfaceVariantText
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }
                }

                DToggle {
                    id: sidetoneToggle
                    anchors.verticalCenter: parent.verticalCenter
                    property bool value: root.loadValue("sidetoneEnabled", false)
                    checked: value
                    onValueChanged: checked = value
                    function loadValue() {
                        value = root.loadValue("sidetoneEnabled", false);
                    }
                    onToggled: isChecked => {
                        value = isChecked;
                        checked = isChecked;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "sidetone", isChecked ? "on" : "off"]);
                        root.saveSetting("sidetoneEnabled", isChecked);
                    }
                }
            }

            Item {
                width: parent.width
                implicitHeight: sidetoneSlider.implicitHeight
                opacity: sidetoneToggle.checked ? 1.0 : 0.35
                enabled: sidetoneToggle.checked
                Behavior on opacity { NumberAnimation { duration: 150 } }

                DSlider {
                    id: sidetoneSlider
                    width: parent.width
                    minimum: 0
                    maximum: 15
                    unit: " / 15"
                    startIcon: "hearing"
                    wheelEnabled: false
                    upDownKeysStep: false
                    value: root.loadValue("sidetoneLevel", 10)
                    function loadValue() {
                        value = root.loadValue("sidetoneLevel", 10);
                    }
                    onSliderValueChanged: newValue => {
                        value = newValue;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "sidetone-vol", String(newValue)]);
                        root.saveSetting("sidetoneLevel", newValue);
                    }
                }
            }
        }
    }

    // Section: Улучшения микрофона (Razer Synapse Style)
    StyledText {
        width: parent.width
        text: root.tr("Улучшения микрофона (Стиль Razer Synapse)")
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Medium
        color: Theme.surfaceText
    }

    Rectangle {
        id: micNoiseGateCard
        width: parent.width
        implicitHeight: mgCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            micNoiseGateToggle.value = root.loadValue("micNoiseGateEnabled", false);
            micNoiseGateSlider.value = root.loadValue("micNoiseGateThreshold", 50);
        }

        Column {
            id: mgCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingS

            Row {
                width: parent.width
                spacing: Theme.spacingM

                Column {
                    width: parent.width - micNoiseGateToggle.width - Theme.spacingM
                    spacing: 2
                    anchors.verticalCenter: parent.verticalCenter

                    StyledText {
                        text: root.tr("Шумовой порог микрофона (Voice Gate)")
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Font.Medium
                        color: Theme.surfaceText
                        width: parent.width
                    }

                    StyledText {
                        text: root.tr("Отсекает фоновый шум, звуки дыхания и щелчки клавиш, когда вы молчите")
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.surfaceVariantText
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }
                }

                DToggle {
                    id: micNoiseGateToggle
                    anchors.verticalCenter: parent.verticalCenter
                    property bool value: root.loadValue("micNoiseGateEnabled", false)
                    checked: value
                    onValueChanged: checked = value
                    function loadValue() {
                        value = root.loadValue("micNoiseGateEnabled", false);
                    }
                    onToggled: isChecked => {
                        value = isChecked;
                        checked = isChecked;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "mic-gate", isChecked ? "on" : "off"]);
                        root.saveSetting("micNoiseGateEnabled", isChecked);
                    }
                }
            }

            Item {
                width: parent.width
                implicitHeight: micNoiseGateSlider.implicitHeight
                opacity: micNoiseGateToggle.checked ? 1.0 : 0.35
                enabled: micNoiseGateToggle.checked
                Behavior on opacity { NumberAnimation { duration: 150 } }

                DSlider {
                    id: micNoiseGateSlider
                    width: parent.width
                    minimum: 0
                    maximum: 100
                    unit: " %"
                    startIcon: "tune"
                    wheelEnabled: false
                    upDownKeysStep: false
                    value: root.loadValue("micNoiseGateThreshold", 50)
                    function loadValue() {
                        value = root.loadValue("micNoiseGateThreshold", 50);
                    }
                    onSliderValueChanged: newValue => {
                        value = newValue;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "mic-gate-threshold", String(Math.round(newValue))]);
                        root.saveSetting("micNoiseGateThreshold", newValue);
                    }
                }
            }
        }
    }

    Rectangle {
        width: parent.width
        implicitHeight: cvCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            micClearVoiceToggle.value = root.loadValue("micClearVoiceEnabled", false);
        }

        Row {
            id: cvCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingM

            Column {
                width: parent.width - micClearVoiceToggle.width - Theme.spacingM
                spacing: 2
                anchors.verticalCenter: parent.verticalCenter

                StyledText {
                    text: root.tr("Очистка голоса (AI Clear Voice / RNNoise)")
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Medium
                    color: Theme.surfaceText
                    width: parent.width
                }

                StyledText {
                    text: root.tr("Интеллектуальная фильтрация шума вентиляторов, клавиатуры и комнатного эха")
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.surfaceVariantText
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
            }

            DToggle {
                id: micClearVoiceToggle
                anchors.verticalCenter: parent.verticalCenter
                property bool value: root.loadValue("micClearVoiceEnabled", false)
                checked: value
                onValueChanged: checked = value
                function loadValue() {
                    value = root.loadValue("micClearVoiceEnabled", false);
                }
                onToggled: isChecked => {
                    value = isChecked;
                    checked = isChecked;
                    if (root.isSyncingFromDisk) return;
                    Quickshell.execDetached([root.ctlBin, "mic-clarity", isChecked ? "on" : "off"]);
                    root.saveSetting("micClearVoiceEnabled", isChecked);
                }
            }
        }
    }

    Rectangle {
        width: parent.width
        implicitHeight: mnCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            micNormToggle.value = root.loadValue("micNormalizationEnabled", false);
        }

        Row {
            id: mnCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingM

            Column {
                width: parent.width - micNormToggle.width - Theme.spacingM
                spacing: 2
                anchors.verticalCenter: parent.verticalCenter

                StyledText {
                    text: root.tr("Авто-нормализация речи (Mic Normalization)")
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Medium
                    color: Theme.surfaceText
                    width: parent.width
                }

                StyledText {
                    text: root.tr("Автоматическое выравнивание громкости тихой и громкой речи без искажений")
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.surfaceVariantText
                    width: parent.width
                    wrapMode: Text.WordWrap
                }
            }

            DToggle {
                id: micNormToggle
                anchors.verticalCenter: parent.verticalCenter
                property bool value: root.loadValue("micNormalizationEnabled", false)
                checked: value
                onValueChanged: checked = value
                function loadValue() {
                    value = root.loadValue("micNormalizationEnabled", false);
                }
                onToggled: isChecked => {
                    value = isChecked;
                    checked = isChecked;
                    if (root.isSyncingFromDisk) return;
                    Quickshell.execDetached([root.ctlBin, "mic-norm", isChecked ? "on" : "off"]);
                    root.saveSetting("micNormalizationEnabled", isChecked);
                }
            }
        }
    }

    // Section: Профили эквалайзера микрофона (Mic EQ Profiles)
    StyledText {
        width: parent.width
        text: root.tr("Профили эквалайзера микрофона (Mic EQ Profiles)")
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Medium
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: root.tr("10-полосный эквалайзер микрофона (32 Hz – 16 kHz, от -12 dB до +12 dB). Создавайте свои профили под стримы, игры или общение, настраивайте частоты в реальном времени с контролем через самопрослушивание или импортируйте готовые профили из файлов.")
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    Row {
        width: parent.width
        spacing: Theme.spacingS

        DButton {
            text: root.tr("Создать свой профиль")
            iconName: "add"
            variant: "filled"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                root.isCreatingMicPreset = !root.isCreatingMicPreset;
            }
        }

        DButton {
            text: root.tr("Импорт из файлов EQ")
            iconName: "file_open"
            variant: "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                root.micImportDialogProc.running = true;
            }
        }

        DButton {
            text: root.tr("Открыть EasyEffects")
            iconName: "tune"
            variant: "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                Quickshell.execDetached([root.ctlBin, "mic-sync"]);
                Quickshell.execDetached([root.ctlBin, "open-easyeffects"]);
                if (typeof ToastService !== "undefined") {
                    ToastService.showInfo("EasyEffects", root.tr("Открыт микрофонный процессор EasyEffects"), "", "tune");
                }
            }
        }

        DButton {
            text: root.tr("Считать из EasyEffects")
            iconName: "sync"
            variant: "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                root.syncFromEEMicProc.command = [root.ctlBin, "mic-eq-sync-ee", root.currentActiveMicPreset || ""];
                root.syncFromEEMicProc.running = true;
            }
        }
    }

    // Форма создания нового профиля микрофона
    Rectangle {
        visible: root.isCreatingMicPreset
        width: parent.width
        implicitHeight: createMicCol.implicitHeight + Theme.spacingM * 2
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.color: Theme.primary
        border.width: 1

        Column {
            id: createMicCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingS

            StyledText {
                text: root.tr("Создание нового профиля микрофона")
                font.pixelSize: Theme.fontSizeMedium
                font.weight: Font.Medium
                color: Theme.surfaceText
            }

            DTextField {
                id: newMicPresetInput
                width: parent.width
                placeholderText: root.tr("Введите название (например: Стрим, Радио, Подкаст, Теплый голос...)")
                onAccepted: {
                    root.createNewMicPreset(newMicPresetInput.text);
                    newMicPresetInput.text = "";
                }
            }

            Row {
                spacing: Theme.spacingS

                DButton {
                    text: root.tr("Создать и настроить")
                    iconName: "check"
                    variant: "filled"
                    buttonHeight: Theme.buttonHeightS
                    onClicked: {
                        root.createNewMicPreset(newMicPresetInput.text);
                        newMicPresetInput.text = "";
                    }
                }

                DButton {
                    text: root.tr("Отмена")
                    iconName: "close"
                    variant: "tonal"
                    buttonHeight: Theme.buttonHeightS
                    onClicked: {
                        root.isCreatingMicPreset = false;
                        newMicPresetInput.text = "";
                    }
                }
            }
        }
    }

    // Список профилей эквалайзера микрофона
    Column {
        width: parent.width
        spacing: Theme.spacingS

        Repeater {
            model: root.currentMicPresetConfig

            Rectangle {
                id: micPresetCard
                readonly property int pIdx: index
                readonly property bool isCurrentActive: root.isMicPresetActive(modelData.id, modelData.label)
                readonly property bool isEditingThis: root.editingMicIndex === index

                width: parent.width
                implicitHeight: isEditingThis ? (cardMicCol.implicitHeight + Theme.spacingM * 2) : 48
                radius: Theme.cornerRadius
                color: Theme.surfaceContainer
                border.color: isEditingThis ? Theme.primary : (isCurrentActive ? Theme.primary : Theme.surfaceContainerHighest)
                border.width: isEditingThis ? 2 : 1
                clip: true

                Behavior on implicitHeight {
                    NumberAnimation { duration: 250; easing.type: Easing.OutQuad }
                }

                Column {
                    id: cardMicCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.margins: micPresetCard.isEditingThis ? Theme.spacingM : Theme.spacingS
                    spacing: Theme.spacingM

                    // Верхняя строка пресета
                    Item {
                        width: parent.width
                        height: 32

                        Row {
                            anchors.left: parent.left
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: Theme.spacingS

                            DIcon {
                                name: "mic"
                                size: Theme.fontSizeSmall
                                color: micPresetCard.isCurrentActive ? Theme.primary : Theme.surfaceTextAlpha
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            StyledText {
                                text: root.tr(modelData.label ? modelData.label : modelData.id)
                                font.pixelSize: Theme.fontSizeSmall
                                font.weight: Font.Medium
                                color: Theme.surfaceText
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            // Бейдж типа: Заводской или Пользовательский
                            Rectangle {
                                anchors.verticalCenter: parent.verticalCenter
                                height: 18
                                width: micBadgeLabel.implicitWidth + 8
                                radius: 4
                                color: modelData.builtin ? Theme.surfaceContainerHighest : Theme.primaryContainer

                                StyledText {
                                    id: micBadgeLabel
                                    anchors.centerIn: parent
                                    text: modelData.builtin ? root.tr("Заводской") : root.tr("Пользовательский")
                                    font.pixelSize: Theme.fontSizeXSmall - 1
                                    font.weight: Font.Medium
                                    color: modelData.builtin ? Theme.surfaceVariantText : Theme.primaryText
                                }
                            }

                            // Бейдж активности (Зеленый)
                            Rectangle {
                                visible: micPresetCard.isCurrentActive
                                anchors.verticalCenter: parent.verticalCenter
                                height: 18
                                width: activeMicBadgeLabel.implicitWidth + 8
                                radius: 4
                                color: Theme.primaryContainer

                                StyledText {
                                    id: activeMicBadgeLabel
                                    anchors.centerIn: parent
                                    text: root.tr("Активен")
                                    font.pixelSize: Theme.fontSizeXSmall - 1
                                    font.weight: Font.Bold
                                    color: Theme.onPrimaryContainer
                                }
                            }
                        }

                        Row {
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: Theme.spacingS

                            DButton {
                                visible: !micPresetCard.isCurrentActive
                                text: root.tr("Выбрать")
                                iconName: "play_arrow"
                                variant: "filled"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.setActiveMicPreset(modelData.id)
                            }

                            DButton {
                                iconName: micPresetCard.isEditingThis ? "expand_less" : "tune"
                                text: micPresetCard.isEditingThis ? root.tr("Свернуть") : root.tr("Настроить")
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.openMicPresetEditor(index)
                            }

                            DButton {
                                iconName: "restore"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.resetMicPreset(index)
                            }

                            DButton {
                                visible: !modelData.builtin
                                iconName: "delete"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.deleteMicPreset(index)
                            }
                        }
                    }

                    // Раскрывающийся детальный 10-полосный редактор эквалайзера микрофона
                    Column {
                        width: parent.width
                        spacing: Theme.spacingS
                        visible: micPresetCard.isEditingThis

                        Rectangle {
                            id: micEqBox
                            width: parent.width
                            height: 140
                            radius: Theme.cornerRadius
                            color: Theme.surfaceContainerHighest
                            clip: true

                            // Линия 0 dB (центр)
                            Rectangle {
                                x: 0
                                y: 16 + 74 * 0.5
                                width: parent.width
                                height: 1
                                color: Theme.surfaceContainerHigh
                                opacity: 0.6
                            }

                            StyledText {
                                x: 4
                                y: 16 + 74 * 0.5 - 10
                                text: "0"
                                font.pixelSize: Theme.fontSizeXSmall - 1
                                color: Theme.surfaceTextAlpha
                                opacity: 0.5
                            }

                            Canvas {
                                id: cardMicCanvas
                                Connections { target: root; function onMicCanvasRepaintRequested() { cardMicCanvas.requestPaint(); } }
                                anchors.fill: parent
                                renderStrategy: Canvas.Threaded

                                Connections {
                                    target: root
                                    function onEditingMicBandsChanged() {
                                        cardMicCanvas.requestPaint();
                                    }
                                }

                                onPaint: {
                                    var ctx = getContext("2d");
                                    ctx.reset();

                                    var trackHeight = 74;
                                    var topY = 16;
                                    var zeroY = topY + trackHeight * 0.5;
                                    var colW = width / 10;

                                    var pts = [];
                                    for (var i = 0; i < 10; i++) {
                                        var db = (root.editingMicBands && root.editingMicBands.length === 10) ? root.editingMicBands[i] : 0;
                                        var px = (i + 0.5) * colW;
                                        var py = topY + trackHeight * ((12.0 - db) / 24.0);
                                        pts.push({ x: px, y: py });
                                    }

                                    ctx.beginPath();
                                    ctx.moveTo(pts[0].x, pts[0].y);

                                    for (var j = 0; j < pts.length - 1; j++) {
                                        var p0 = (j > 0) ? pts[j - 1] : pts[0];
                                        var p1 = pts[j];
                                        var p2 = pts[j + 1];
                                        var p3 = (j < pts.length - 2) ? pts[j + 2] : p2;

                                        var cp1x = p1.x + (p2.x - p0.x) / 6;
                                        var cp1y = p1.y + (p2.y - p0.y) / 6;
                                        var cp2x = p2.x - (p3.x - p1.x) / 6;
                                        var cp2y = p2.y - (p3.y - p1.y) / 6;

                                        ctx.bezierCurveTo(cp1x, cp1y, cp2x, cp2y, p2.x, p2.y);
                                    }

                                    ctx.strokeStyle = Theme.primary;
                                    ctx.lineWidth = 2.5;
                                    ctx.lineCap = "round";
                                    ctx.lineJoin = "round";
                                    ctx.stroke();

                                    ctx.lineTo(pts[pts.length - 1].x, zeroY);
                                    ctx.lineTo(pts[0].x, zeroY);
                                    ctx.closePath();

                                    var grad = ctx.createLinearGradient(0, topY, 0, topY + trackHeight);
                                    grad.addColorStop(0, Qt.rgba(Theme.primary.r, Theme.primary.g, Theme.primary.b, 0.25));
                                    grad.addColorStop(1, Qt.rgba(Theme.primary.r, Theme.primary.g, Theme.primary.b, 0.02));
                                    ctx.fillStyle = grad;
                                    ctx.fill();
                                }
                            }

                            Row {
                                anchors.fill: parent

                                Repeater {
                                    model: 10

                                    Item {
                                        id: micColItem
                                        readonly property int bandIdx: index
                                        width: micEqBox.width / 10
                                        height: micEqBox.height

                                        readonly property real bandVal: (root.editingMicBands && root.editingMicBands.length === 10) ? root.editingMicBands[bandIdx] : 0
                                        readonly property real trackH: 74
                                        readonly property real topY: 16

                                        StyledText {
                                            anchors.top: parent.top
                                            anchors.topMargin: 2
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: (micColItem.bandVal > 0 ? "+" : "") + micColItem.bandVal
                                            font.pixelSize: Theme.fontSizeXSmall
                                            font.bold: micColItem.bandVal !== 0
                                            color: micColItem.bandVal !== 0 ? Theme.primary : Theme.surfaceTextAlpha
                                        }

                                        Rectangle {
                                            x: parent.width / 2 - 1
                                            y: micColItem.topY
                                            width: 2
                                            height: micColItem.trackH
                                            radius: 1
                                            color: Theme.surfaceContainer
                                            opacity: 0.8
                                        }

                                        Rectangle {
                                            width: 14
                                            height: 14
                                            radius: 7
                                            x: parent.width / 2 - 7
                                            y: micColItem.topY + micColItem.trackH * ((12.0 - micColItem.bandVal) / 24.0) - 7
                                            color: Theme.surface
                                            border.color: micColItem.bandVal !== 0 ? Theme.primary : Theme.surfaceVariantText
                                            border.width: 2

                                            Rectangle {
                                                anchors.centerIn: parent
                                                width: 4
                                                height: 4
                                                radius: 2
                                                color: micColItem.bandVal !== 0 ? Theme.primary : Theme.surfaceVariantText
                                            }
                                        }

                                        StyledText {
                                            anchors.bottom: parent.bottom
                                            anchors.bottomMargin: 4
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: root.micFreqLabels[bandIdx]
                                            font.pixelSize: Theme.fontSizeXSmall - 1
                                            color: Theme.surfaceVariantText
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: Qt.PointingHandCursor

                                            function applyMouse(my) {
                                                var rawDb = 12.0 - ((my - micColItem.topY) / micColItem.trackH) * 24.0;
                                                root.setMicBandValue(micColItem.bandIdx, rawDb);
                                            }

                                            onPositionChanged: mouse => {
                                                if (pressed) applyMouse(mouse.y);
                                            }

                                            onPressed: mouse => {
                                                applyMouse(mouse.y);
                                            }

                                            onDoubleClicked: {
                                                root.setMicBandValue(micColItem.bandIdx, 0);
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        Row {
                            width: parent.width
                            spacing: Theme.spacingS

                            DButton {
                                text: root.tr("Сохранить профиль")
                                iconName: "save"
                                variant: "filled"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.saveEditedMicPreset()
                            }

                            DButton {
                                text: root.tr("Настроить в EasyEffects...")
                                iconName: "tune"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: {
                                    if (!micPresetCard.isCurrentActive) {
                                        root.setActiveMicPreset(modelData.id);
                                    }
                                    Quickshell.execDetached([root.ctlBin, "mic-sync"]);
                                    Quickshell.execDetached([root.ctlBin, "open-easyeffects"]);
                                    if (typeof ToastService !== "undefined") {
                                        ToastService.showInfo("EasyEffects", root.tr("Открыт микрофон в EasyEffects. Настройте эквалайзер и нажмите «Считать из EasyEffects»."), "", "tune");
                                    }
                                }
                            }

                            DButton {
                                text: root.tr("Считать из EasyEffects")
                                iconName: "sync"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: {
                                    root.syncFromEEMicProc.command = [root.ctlBin, "mic-eq-sync-ee", modelData.id];
                                    root.syncFromEEMicProc.running = true;
                                }
                            }

                            DButton {
                                text: modelData.builtin ? root.tr("Сбросить к заводским") : root.tr("Сбросить в 0 dB")
                                iconName: "restore"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.resetMicPreset(micPresetCard.pIdx)
                            }

                            DButton {
                                text: root.tr("Все в 0 dB")
                                iconName: "restart_alt"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.zeroAllMicBands()
                            }

                            DButton {
                                text: root.tr("Свернуть")
                                iconName: "expand_less"
                                variant: "text"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.openMicPresetEditor(micPresetCard.pIdx)
                            }
                        }
                    }
                }
            }
        }
    }

    // Section: Системные аудиоинструменты микрофона
    StyledText {
        width: parent.width
        text: root.tr("Системные аудиоинструменты микрофона")
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Medium
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: root.tr("Для расширенной обработки микрофона (нейросетевое шумоподавление RNNoise, параметрический эквалайзер PipeWire, VST-плагины компрессора) используйте EasyEffects или системный микшер Pavucontrol.")
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    Row {
        spacing: Theme.spacingS
        width: parent.width

        DButton {
            text: root.tr("Открыть EasyEffects (Микрофон)")
            iconName: "tune"
            variant: "filled"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                Quickshell.execDetached([root.ctlBin, "open-easyeffects"]);
            }
        }

        DButton {
            text: root.tr("Микшер звука Pavucontrol (Входы)")
            iconName: "settings_voice"
            variant: "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                Quickshell.execDetached(["dms", "ipc", "call", "settings", "openWith", "audio"]);
            }
        }
    }
}
