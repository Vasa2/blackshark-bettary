import QtQuick
import Quickshell
import Quickshell.Io
import qs.Common
import qs.Services
import qs.DCommon.Widgets
import qs.Modules.Plugins

Column {
    id: tabAudio
    required property var root
    property alias bassBoostToggle: bassBoostToggle
    property alias bassBoostSlider: bassBoostSlider
    property alias voiceClarityToggle: voiceClarityToggle
    property alias voiceClaritySlider: voiceClaritySlider
    property alias soundNormToggle: soundNormToggle
    property alias soundNormSlider: soundNormSlider
    property alias spatialAudioToggle: spatialAudioToggle
    width: parent ? parent.width : 0
    visible: root.selectedTab === 1
    spacing: Theme.spacingL

    function loadValue() {
        root.reloadTab(tabAudio);
    }

    // Section: Улучшения звука гарнитуры (Razer Synapse Enhancements)
    StyledText {
        width: parent.width
        text: root.tr("Улучшения звука гарнитуры (Стиль Razer Synapse)")
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Medium
        color: Theme.surfaceText
    }

    // --- 1. Bass Boost ---
    Rectangle {
        id: bassBoostCard
        width: parent.width
        implicitHeight: bbCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            bassBoostToggle.value = root.loadValue("bassBoostEnabled", false);
            bassBoostSlider.value = root.loadValue("bassBoostLevel", 5);
        }

        Column {
            id: bbCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingS

            Row {
                width: parent.width
                spacing: Theme.spacingM

                Column {
                    width: parent.width - bassBoostToggle.width - Theme.spacingM
                    spacing: 2
                    anchors.verticalCenter: parent.verticalCenter

                    StyledText {
                        text: root.tr("Bass Boost (Насыщение басов)")
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Font.Medium
                        color: Theme.surfaceText
                        width: parent.width
                    }

                    StyledText {
                        text: root.tr("Студийное насыщение суб-баса гармониками до 100 Гц без искажения средних и высоких частот")
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.surfaceVariantText
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }
                }

                DToggle {
                    id: bassBoostToggle
                    anchors.verticalCenter: parent.verticalCenter
                    property bool value: root.loadValue("bassBoostEnabled", false)
                    checked: value
                    onValueChanged: checked = value
                    function loadValue() {
                        value = root.loadValue("bassBoostEnabled", false);
                    }
                    onToggled: isChecked => {
                        value = isChecked;
                        checked = isChecked;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "bass-boost", isChecked ? "on" : "off"]);
                        root.saveSetting("bassBoostEnabled", isChecked);
                    }
                }
            }

            Item {
                width: parent.width
                implicitHeight: bassBoostSlider.implicitHeight
                opacity: bassBoostToggle.checked ? 1.0 : 0.35
                enabled: bassBoostToggle.checked
                Behavior on opacity { NumberAnimation { duration: 150 } }

                DSlider {
                    id: bassBoostSlider
                    width: parent.width
                    minimum: 1
                    maximum: 15
                    unit: root.tr(" дБ")
                    startIcon: "graphic_eq"
                    wheelEnabled: false
                    upDownKeysStep: false
                    value: root.loadValue("bassBoostLevel", 5)
                    function loadValue() {
                        value = root.loadValue("bassBoostLevel", 5);
                    }
                    onSliderValueChanged: newValue => {
                        value = newValue;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "bass-boost", "set", String(newValue)]);
                        root.saveSetting("bassBoostLevel", newValue);
                    }
                }
            }
        }
    }

    // --- 2. Voice Clarity ---
    Rectangle {
        id: voiceClarityCard
        width: parent.width
        implicitHeight: vcCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            voiceClarityToggle.value = root.loadValue("voiceClarityEnabled", false);
            voiceClaritySlider.value = root.loadValue("voiceClarityLevel", 4);
        }

        Column {
            id: vcCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingS

            Row {
                width: parent.width
                spacing: Theme.spacingM

                Column {
                    width: parent.width - voiceClarityToggle.width - Theme.spacingM
                    spacing: 2
                    anchors.verticalCenter: parent.verticalCenter

                    StyledText {
                        text: root.tr("Voice Clarity (Четкость речи тиммейтов)")
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Font.Medium
                        color: Theme.surfaceText
                        width: parent.width
                    }

                    StyledText {
                        text: root.tr("Студийное выделение диапазона человеческой речи (1–4 кГц) в играх и Discord")
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.surfaceVariantText
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }
                }

                DToggle {
                    id: voiceClarityToggle
                    anchors.verticalCenter: parent.verticalCenter
                    property bool value: root.loadValue("voiceClarityEnabled", false)
                    checked: value
                    onValueChanged: checked = value
                    function loadValue() {
                        value = root.loadValue("voiceClarityEnabled", false);
                    }
                    onToggled: isChecked => {
                        value = isChecked;
                        checked = isChecked;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "voice-clarity", isChecked ? "on" : "off"]);
                        root.saveSetting("voiceClarityEnabled", isChecked);
                    }
                }
            }

            Item {
                width: parent.width
                implicitHeight: voiceClaritySlider.implicitHeight
                opacity: voiceClarityToggle.checked ? 1.0 : 0.35
                enabled: voiceClarityToggle.checked
                Behavior on opacity { NumberAnimation { duration: 150 } }

                DSlider {
                    id: voiceClaritySlider
                    width: parent.width
                    minimum: 1
                    maximum: 15
                    unit: root.tr(" дБ")
                    startIcon: "record_voice_over"
                    wheelEnabled: false
                    upDownKeysStep: false
                    value: root.loadValue("voiceClarityLevel", 4)
                    function loadValue() {
                        value = root.loadValue("voiceClarityLevel", 4);
                    }
                    onSliderValueChanged: newValue => {
                        value = newValue;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "voice-clarity", "set", String(newValue)]);
                        root.saveSetting("voiceClarityLevel", newValue);
                    }
                }
            }
        }
    }

    // --- 3. Sound Normalization ---
    Rectangle {
        id: soundNormCard
        width: parent.width
        implicitHeight: snCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            soundNormToggle.value = root.loadValue("soundNormalizationEnabled", false);
            soundNormSlider.value = root.normalizeSoundNormLevel(root.loadValue("soundNormalizationLevel", 8));
        }

        Column {
            id: snCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingS

            Row {
                width: parent.width
                spacing: Theme.spacingM

                Column {
                    width: parent.width - soundNormToggle.width - Theme.spacingM
                    spacing: 2
                    anchors.verticalCenter: parent.verticalCenter

                    StyledText {
                        text: root.tr("Sound Normalization (Нормализация звука)")
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Font.Medium
                        color: Theme.surfaceText
                        width: parent.width
                    }

                    StyledText {
                        text: root.tr("Сглаживает динамический диапазон: тихие шаги отчетливее, громкие взрывы мягче")
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.surfaceVariantText
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }
                }

                DToggle {
                    id: soundNormToggle
                    anchors.verticalCenter: parent.verticalCenter
                    property bool value: root.loadValue("soundNormalizationEnabled", false)
                    checked: value
                    onValueChanged: checked = value
                    function loadValue() {
                        value = root.loadValue("soundNormalizationEnabled", false);
                    }
                    onToggled: isChecked => {
                        value = isChecked;
                        checked = isChecked;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "sound-normalization", isChecked ? "on" : "off"]);
                        root.saveSetting("soundNormalizationEnabled", isChecked);
                    }
                }
            }

            Item {
                width: parent.width
                implicitHeight: soundNormSlider.implicitHeight
                opacity: soundNormToggle.checked ? 1.0 : 0.35
                enabled: soundNormToggle.checked
                Behavior on opacity { NumberAnimation { duration: 150 } }

                DSlider {
                    id: soundNormSlider
                    width: parent.width
                    minimum: 1
                    maximum: 15
                    unit: root.tr(" дБ")
                    startIcon: "compress"
                    wheelEnabled: false
                    upDownKeysStep: false
                    value: root.normalizeSoundNormLevel(root.loadValue("soundNormalizationLevel", 8))
                    function loadValue() {
                        value = root.normalizeSoundNormLevel(root.loadValue("soundNormalizationLevel", 8));
                    }
                    onSliderValueChanged: newValue => {
                        value = newValue;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "sound-normalization", "set", String(newValue)]);
                        root.saveSetting("soundNormalizationLevel", newValue);
                    }
                }
            }
        }
    }

    // --- 4. 7.1 Virtual Surround / Spatial Audio ---
    Rectangle {
        id: spatialAudioCard
        width: parent.width
        implicitHeight: spatialCol.implicitHeight + Theme.spacingM * 2
        height: implicitHeight
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.width: 1
        border.color: Theme.outlineVariant

        function loadValue() {
            spatialAudioToggle.value = root.loadValue("spatialAudioEnabled", false);
        }

        Column {
            id: spatialCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingM

            Row {
                width: parent.width
                spacing: Theme.spacingM

                Column {
                    width: parent.width - spatialAudioToggle.width - Theme.spacingM
                    spacing: 2
                    anchors.verticalCenter: parent.verticalCenter

                    StyledText {
                        text: root.tr("7.1 Spatial Audio (Виртуальный объёмный звук)")
                        font.pixelSize: Theme.fontSizeMedium
                        font.weight: Font.Medium
                        color: Theme.surfaceText
                        width: parent.width
                    }

                    StyledText {
                        text: root.tr("Аппаратная 8-канальная бинауральная виртуализация (HeSuVi Convolver) для позиционирования шагов в играх")
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.surfaceVariantText
                        width: parent.width
                        wrapMode: Text.WordWrap
                    }
                }

                DToggle {
                    id: spatialAudioToggle
                    anchors.verticalCenter: parent.verticalCenter
                    property bool value: root.loadValue("spatialAudioEnabled", false)
                    checked: value
                    onValueChanged: checked = value
                    function loadValue() {
                        value = root.loadValue("spatialAudioEnabled", false);
                    }
                    onToggled: isChecked => {
                        value = isChecked;
                        checked = isChecked;
                        if (root.isSyncingFromDisk) return;
                        Quickshell.execDetached([root.ctlBin, "spatial", isChecked ? "on" : "off"]);
                        root.saveSetting("spatialAudioEnabled", isChecked);
                    }
                }
            }

            Item {
                width: parent.width
                implicitHeight: spatialBodyCol.implicitHeight
                opacity: spatialAudioToggle.checked ? 1.0 : 0.35
                enabled: spatialAudioToggle.checked
                Behavior on opacity { NumberAnimation { duration: 150 } }

                Column {
                    id: spatialBodyCol
                    width: parent.width
                    spacing: Theme.spacingS

                    Row {
                        width: parent.width
                        spacing: Theme.spacingS

                        StyledText {
                            anchors.verticalCenter: parent.verticalCenter
                            text: root.tr("Профиль пространственного звука (HRIR):")
                            font.pixelSize: Theme.fontSizeSmall
                            font.weight: Font.Medium
                            color: Theme.surfaceText
                        }

                        Item {
                            width: Math.max(1, parent.width - 430)
                            height: 1
                        }

                        DButton {
                            text: root.tr("Тест каналов 7.1")
                            iconName: "surround_sound"
                            variant: "tonal"
                            buttonHeight: Theme.buttonHeightS
                            onClicked: {
                                Quickshell.execDetached([root.ctlBin, "spatial-test"]);
                            }
                        }
                    }

                    Flow {
                        width: parent.width
                        spacing: Theme.spacingXS

                        Repeater {
                            model: [
                                { id: "razer_thx", label: root.tr("Razer THX Spatial (Игровой)") },
                                { id: "gsx",       label: root.tr("Sennheiser GSX (CS2/Киберспорт)") },
                                { id: "atmos",     label: root.tr("Dolby Atmos (Кино/Музыка)") },
                                { id: "dtshx",     label: "DTS Headphone:X" },
                                { id: "sbx100",    label: root.tr("Sound BlasterX (Сцена)") },
                                { id: "cmss",      label: "Creative CMSS-3D" },
                                { id: "waves",     label: root.tr("Waves Nx (Студийное 3D)") },
                                { id: "sonic",     label: "Windows Sonic" }
                            ]

                            DButton {
                                required property var modelData
                                text: modelData.label
                                variant: root.activeSpatialProfile === modelData.id ? "filled" : "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: {
                                    root.selectSpatialProfile(modelData.id);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Section: Управление эквалайзером (DSP & Studio EQ)
    StyledText {
        width: parent.width
        text: root.tr("Управление эквалайзером (DSP & Studio EQ)")
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Medium
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: root.tr("Выберите режим эквалайзера: аппаратный DSP чипа гарнитуры (0 мс задержки, 10 полос) или программный студийный 64-bit EQ в EasyEffects (Hi-Res IIR фильтры, шаг 0.5 dB). Режимы взаимно исключают друг друга во избежание фазовых искажений и клиппинга.")
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    // Карточки выбора глобального режима EQ
    Row {
        width: parent.width
        spacing: Theme.spacingM

        // Карточка: Аппаратный DSP
        Rectangle {
            visible: root.hasHwEq
            width: (parent.width - Theme.spacingM) / 2
            implicitHeight: hwCardCol.implicitHeight + Theme.spacingM * 2
            radius: Theme.cornerRadius
            color: root.currentEqMode === "hardware" ? Theme.primaryContainer : Theme.surfaceContainer
            border.color: root.currentEqMode === "hardware" ? Theme.primary : Theme.surfaceContainerHighest
            border.width: root.currentEqMode === "hardware" ? 2 : 1

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: root.setEqMode("hardware")
            }

            Column {
                id: hwCardCol
                anchors.fill: parent
                anchors.margins: Theme.spacingM
                spacing: Theme.spacingS

                Item {
                    width: parent.width
                    height: 24

                    Row {
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: Theme.spacingS

                        DIcon {
                            name: "memory"
                            size: 18
                            color: root.currentEqMode === "hardware" ? Theme.primary : Theme.surfaceVariantText
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        StyledText {
                            text: root.tr("Аппаратный DSP (Чип)")
                            font.pixelSize: Theme.fontSizeMedium
                            font.weight: Font.Medium
                            color: Theme.surfaceText
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    Rectangle {
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        height: 20
                        width: hwActiveBadge.implicitWidth + 10
                        radius: 10
                        color: root.currentEqMode === "hardware" ? Theme.primaryContainer : Theme.surfaceContainerHighest

                        StyledText {
                            id: hwActiveBadge
                            anchors.centerIn: parent
                            text: root.currentEqMode === "hardware" ? root.tr("АКТИВЕН") : root.tr("ВЫКЛ")
                            font.pixelSize: Theme.fontSizeXSmall - 1
                            font.weight: Font.Bold
                            color: root.currentEqMode === "hardware" ? Theme.onPrimaryContainer : Theme.surfaceTextAlpha
                        }
                    }
                }

                StyledText {
                    width: parent.width
                    text: root.tr("Обработка напрямую в чипе гарнитуры. Нулевая задержка (0 мс), диапазон -9..+6 dB с шагом 1 dB. Идеально для соревновательных игр (CS2, Apex) и экономии ресурсов.")
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.surfaceVariantText
                    wrapMode: Text.WordWrap
                }
            }
        }

        // Карточка: Студийный EQ (EasyEffects)
        Rectangle {
            width: root.hasHwEq ? (parent.width - Theme.spacingM) / 2 : parent.width
            implicitHeight: swCardCol.implicitHeight + Theme.spacingM * 2
            radius: Theme.cornerRadius
            color: root.currentEqMode === "software" ? Theme.primaryContainer : Theme.surfaceContainer
            border.color: root.currentEqMode === "software" ? Theme.primary : Theme.surfaceContainerHighest
            border.width: root.currentEqMode === "software" ? 2 : 1

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: root.setEqMode("software")
            }

            Column {
                id: swCardCol
                anchors.fill: parent
                anchors.margins: Theme.spacingM
                spacing: Theme.spacingS

                Item {
                    width: parent.width
                    height: 24

                    Row {
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: Theme.spacingS

                        DIcon {
                            name: "equalizer"
                            size: 18
                            color: root.currentEqMode === "software" ? Theme.primary : Theme.surfaceVariantText
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        StyledText {
                            text: root.tr("Студийный 64-bit EQ")
                            font.pixelSize: Theme.fontSizeMedium
                            font.weight: Font.Medium
                            color: Theme.surfaceText
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    Rectangle {
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        height: 20
                        width: swActiveBadge.implicitWidth + 10
                        radius: 10
                        color: root.currentEqMode === "software" ? Theme.primaryContainer : Theme.surfaceContainerHighest

                        StyledText {
                            id: swActiveBadge
                            anchors.centerIn: parent
                            text: root.currentEqMode === "software" ? root.tr("АКТИВЕН") : root.tr("ВЫКЛ")
                            font.pixelSize: Theme.fontSizeXSmall - 1
                            font.weight: Font.Bold
                            color: root.currentEqMode === "software" ? Theme.onPrimaryContainer : Theme.surfaceTextAlpha
                        }
                    }
                }

                StyledText {
                    width: parent.width
                    text: root.tr("64-bit IIR фильтрация в PipeWire через EasyEffects. Точная коррекция AutoEQ, диапазон -15..+15 dB с шагом 0.5 dB. Максимальное Hi-Fi качество музыки и фильмов.")
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.surfaceVariantText
                    wrapMode: Text.WordWrap
                }
            }
        }
    }

    // Информационный баннер взаимного исключения
    Rectangle {
        width: parent.width
        implicitHeight: bannerCol.implicitHeight + Theme.spacingS * 2
        radius: Theme.cornerRadius
        color: root.currentEqMode === "software" ? Qt.rgba(Theme.primary.r, Theme.primary.g, Theme.primary.b, 0.12) : Theme.surfaceContainer
        border.color: root.currentEqMode === "software" ? Theme.primary : Theme.surfaceContainerHighest
        border.width: 1

        Row {
            id: bannerCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.margins: Theme.spacingM
            spacing: Theme.spacingS

            DIcon {
                name: root.currentEqMode === "software" ? "tune" : "speed"
                size: Theme.fontSizeMedium
                color: Theme.primary
                anchors.verticalCenter: parent.verticalCenter
            }

            StyledText {
                width: parent.width - 32
                text: root.currentEqMode === "software"
                    ? root.tr("Студийный режим активен: чип гарнитуры зафиксирован в Flat (0 dB) для чистейшего исходного сигнала. Вся эквализация выполняется в 64-bit float EasyEffects.")
                    : root.tr("Аппаратный режим активен: эквалайзер в EasyEffects полностью отключён. Звук обрабатывается встроенным DSP гарнитуры с нулевой задержкой.")
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceText
                wrapMode: Text.WordWrap
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    // Вкладки переключения пресетов (Аппаратный чип / Студийный EQ)
    Row {
        width: parent.width
        spacing: Theme.spacingS
        visible: root.hasHwEq

        DButton {
            text: root.tr("Пресеты аппаратного DSP ({count})", { count: root.currentPresetConfig.length })
            iconName: "memory"
            variant: root.selectedEqTab === 0 ? "filled" : "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: root.selectedEqTab = 0
        }

        DButton {
            text: root.tr("Пресеты студийного EQ ({count})", { count: root.currentSoftwarePresetConfig.length })
            iconName: "equalizer"
            variant: root.selectedEqTab === 1 ? "filled" : "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: root.selectedEqTab = 1
        }
    }

    // =====================================================================
    // ВКЛАДКА АППАРАТНЫХ ПРЕСЕТОВ (selectedEqTab === 0)
    // =====================================================================
    Column {
        width: parent.width
        spacing: Theme.spacingS
        visible: root.hasHwEq && root.selectedEqTab === 0

        Row {
            width: parent.width
            spacing: Theme.spacingS

            DButton {
                text: root.tr("Создать аппаратный пресет")
                iconName: "add"
                variant: "filled"
                buttonHeight: Theme.buttonHeightS
                onClicked: {
                    root.isCreatingPreset = !root.isCreatingPreset;
                }
            }

            DButton {
                text: root.tr("Импорт в Аппаратный EQ (Чип)...")
                iconName: "file_open"
                variant: "tonal"
                buttonHeight: Theme.buttonHeightS
                onClicked: {
                    root.importDialogProc.running = true;
                }
            }
        }

        // Форма создания нового аппаратного пресета
        Rectangle {
            visible: root.isCreatingPreset
            width: parent.width
            implicitHeight: createCol.implicitHeight + Theme.spacingM * 2
            radius: Theme.cornerRadius
            color: Theme.surfaceContainer
            border.color: Theme.primary
            border.width: 1

            Column {
                id: createCol
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.margins: Theme.spacingM
                spacing: Theme.spacingS

                StyledText {
                    text: root.tr("Создание нового профиля аппаратного эквалайзера")
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Medium
                    color: Theme.surfaceText
                }

                DTextField {
                    id: newPresetInput
                    width: parent.width
                    placeholderText: root.tr("Введите название (например: Рок, Вокал, CS2 Bass...)")
                    onAccepted: {
                        root.createNewPreset(newPresetInput.text);
                        newPresetInput.text = "";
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
                            root.createNewPreset(newPresetInput.text);
                            newPresetInput.text = "";
                        }
                    }

                    DButton {
                        text: root.tr("Отмена")
                        iconName: "close"
                        variant: "tonal"
                        buttonHeight: Theme.buttonHeightS
                        onClicked: {
                            root.isCreatingPreset = false;
                            newPresetInput.text = "";
                        }
                    }
                }
            }
        }

        // Список аппаратных пресетов
        Repeater {
            model: root.currentPresetConfig

            Rectangle {
                id: presetCard
                width: parent.width
                implicitHeight: (root.editingIndex === index) ? (cardCol.implicitHeight + Theme.spacingM * 2) : 48
                radius: Theme.cornerRadius
                color: Theme.surfaceContainer
                border.color: (root.editingIndex === index) ? Theme.primary : (modelData.visible ? Theme.primary : Theme.surfaceContainerHighest)
                border.width: (root.editingIndex === index) ? 2 : 1
                clip: true

                Behavior on implicitHeight {
                    NumberAnimation { duration: 250; easing.type: Easing.OutQuad }
                }

                Column {
                    id: cardCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.margins: (root.editingIndex === index) ? Theme.spacingM : Theme.spacingS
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
                                name: modelData.visible ? root.getPresetIcon(modelData.id, modelData.label) : "visibility_off"
                                size: Theme.fontSizeSmall
                                color: modelData.visible ? Theme.primary : Theme.surfaceTextAlpha
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            StyledText {
                                text: root.tr(((modelData.label ? modelData.label : modelData.id) || "").replace(/[🎯🎮🎬🎵🎧]/g, "").trim())
                                font.pixelSize: Theme.fontSizeSmall
                                font.weight: Font.Medium
                                color: modelData.visible ? Theme.surfaceText : Theme.surfaceTextAlpha
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            // Бейдж типа: Заводской или Пользовательский
                            Rectangle {
                                anchors.verticalCenter: parent.verticalCenter
                                height: 18
                                width: badgeLabel.implicitWidth + 8
                                radius: 4
                                color: modelData.builtin ? Theme.surfaceContainerHighest : Theme.primaryContainer

                                StyledText {
                                    id: badgeLabel
                                    anchors.centerIn: parent
                                    text: modelData.builtin ? root.tr("Заводской") : root.tr("Пользовательский")
                                    font.pixelSize: Theme.fontSizeXSmall - 1
                                    font.weight: Font.Medium
                                    color: modelData.builtin ? Theme.surfaceVariantText : Theme.primaryText
                                }
                            }

                            // Бейдж активности (Зеленый)
                            Rectangle {
                                visible: root.isPresetActive(modelData.id, modelData.label)
                                anchors.verticalCenter: parent.verticalCenter
                                height: 18
                                width: activeBadgeLabel.implicitWidth + 8
                                radius: 4
                                color: Theme.primaryContainer

                                StyledText {
                                    id: activeBadgeLabel
                                    anchors.centerIn: parent
                                    text: root.tr("Активен в чипе")
                                    font.pixelSize: Theme.fontSizeXSmall - 1
                                    font.weight: Font.Bold
                                    color: Theme.onPrimaryContainer
                                }
                            }
                        }

                        Row {
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: Theme.spacingXS

                            DButton {
                                text: root.isPresetActive(modelData.id, modelData.label) ? root.tr("Активен") : root.tr("Выбрать")
                                iconName: root.isPresetActive(modelData.id, modelData.label) ? "check_circle" : "play_arrow"
                                variant: root.isPresetActive(modelData.id, modelData.label) ? "filled" : "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.setActivePreset(modelData.id)
                            }

                            DButton {
                                text: (root.editingIndex === index) ? root.tr("Свернуть") : root.tr("Настроить")
                                iconName: (root.editingIndex === index) ? "expand_less" : "tune"
                                variant: (root.editingIndex === index) ? "filled" : "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.openPresetEditor(index)
                            }

                            DButton {
                                text: modelData.visible ? root.tr("В трее") : root.tr("Скрыт")
                                iconName: modelData.visible ? "visibility" : "visibility_off"
                                variant: modelData.visible ? "filled" : "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.togglePresetVisibility(index)
                            }

                            DButton {
                                iconName: "keyboard_arrow_up"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                enabled: index > 0
                                onClicked: root.movePresetUp(index)
                            }

                            DButton {
                                iconName: "keyboard_arrow_down"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                enabled: index < root.currentPresetConfig.length - 1
                                onClicked: root.movePresetDown(index)
                            }

                            DButton {
                                visible: !modelData.builtin
                                iconName: "delete"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.deleteCustomPreset(index)
                            }
                        }
                    }

                    // Раскрывающийся детальный 10-полосный редактор аппаратного эквалайзера
                    Column {
                        width: parent.width
                        spacing: Theme.spacingS
                        visible: root.editingIndex === index

                        Rectangle {
                            id: eqBox
                            width: parent.width
                            height: 140
                            radius: Theme.cornerRadius
                            color: Theme.surfaceContainerHighest
                            clip: true

                            Rectangle {
                                x: 0
                                y: 16 + 74 * (6.0 / 15.0)
                                width: parent.width
                                height: 1
                                color: Theme.surfaceContainerHigh
                                opacity: 0.6
                            }

                            StyledText {
                                x: 4
                                y: 16 + 74 * (6.0 / 15.0) - 10
                                text: "0"
                                font.pixelSize: Theme.fontSizeXSmall - 1
                                color: Theme.surfaceTextAlpha
                                opacity: 0.5
                            }

                            Canvas {
                                id: cardCanvas
                                anchors.fill: parent
                                renderStrategy: Canvas.Threaded

                                Connections {
                                    target: root
                                    function onEditingBandsChanged() {
                                        cardCanvas.requestPaint();
                                    }
                                }

                                onPaint: {
                                    var ctx = getContext("2d");
                                    ctx.reset();

                                    var trackHeight = 74;
                                    var topY = 16;
                                    var zeroY = topY + trackHeight * (6.0 / 15.0);
                                    var colW = width / 10;

                                    var pts = [];
                                    for (var i = 0; i < 10; i++) {
                                        var db = (root.editingBands && root.editingBands.length === 10) ? root.editingBands[i] : 0;
                                        var px = (i + 0.5) * colW;
                                        var py = topY + trackHeight * ((6.0 - db) / 15.0);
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
                                        id: colItem
                                        width: eqBox.width / 10
                                        height: eqBox.height

                                        readonly property int bandVal: (root.editingBands && root.editingBands.length === 10) ? root.editingBands[index] : 0
                                        readonly property real trackH: 74
                                        readonly property real topY: 16

                                        StyledText {
                                            anchors.top: parent.top
                                            anchors.topMargin: 2
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: (colItem.bandVal > 0 ? "+" : "") + colItem.bandVal
                                            font.pixelSize: Theme.fontSizeXSmall
                                            font.bold: colItem.bandVal !== 0
                                            color: colItem.bandVal !== 0 ? Theme.primary : Theme.surfaceTextAlpha
                                        }

                                        Rectangle {
                                            x: parent.width / 2 - 1
                                            y: colItem.topY
                                            width: 2
                                            height: colItem.trackH
                                            radius: 1
                                            color: Theme.surfaceContainer
                                            opacity: 0.8
                                        }

                                        Rectangle {
                                            width: 14
                                            height: 14
                                            radius: 7
                                            x: parent.width / 2 - 7
                                            y: colItem.topY + colItem.trackH * ((6.0 - colItem.bandVal) / 15.0) - 7
                                            color: Theme.surface
                                            border.color: colItem.bandVal !== 0 ? Theme.primary : Theme.surfaceVariantText
                                            border.width: 2

                                            Rectangle {
                                                anchors.centerIn: parent
                                                width: 4
                                                height: 4
                                                radius: 2
                                                color: colItem.bandVal !== 0 ? Theme.primary : Theme.surfaceVariantText
                                            }
                                        }

                                        StyledText {
                                            anchors.bottom: parent.bottom
                                            anchors.bottomMargin: 4
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: root.bandFreqLabels[index]
                                            font.pixelSize: Theme.fontSizeXSmall - 1
                                            color: Theme.surfaceVariantText
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: Qt.PointingHandCursor

                                            function applyMouse(my) {
                                                var rawDb = 6.0 - ((my - colItem.topY) / colItem.trackH) * 15.0;
                                                root.setBandValue(index, rawDb);
                                            }

                                            onPositionChanged: mouse => {
                                                if (pressed) applyMouse(mouse.y);
                                            }

                                            onPressed: mouse => {
                                                applyMouse(mouse.y);
                                            }

                                            onDoubleClicked: {
                                                root.setBandValue(index, 0);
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
                                text: root.tr("Сохранить и применить")
                                iconName: "save"
                                variant: "filled"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.saveEditedPreset()
                            }

                            DButton {
                                text: modelData.builtin ? root.tr("Сбросить к заводским") : root.tr("Сбросить в 0 dB")
                                iconName: "restore"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.resetEditedPreset()
                            }

                            DButton {
                                text: root.tr("Все в 0 dB")
                                iconName: "restart_alt"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.zeroAllBands()
                            }

                            DButton {
                                text: root.tr("Свернуть")
                                iconName: "expand_less"
                                variant: "text"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.openPresetEditor(index)
                            }
                        }
                    }
                }
            }
        }
    }

    // =====================================================================
    // ВКЛАДКА СТУДИЙНЫХ ПРЕСЕТОВ (selectedEqTab === 1)
    // =====================================================================
    Column {
        width: parent.width
        spacing: Theme.spacingS
        visible: !root.hasHwEq || root.selectedEqTab === 1

        Row {
            width: parent.width
            spacing: Theme.spacingS

            DButton {
                text: root.tr("Создать студийный пресет")
                iconName: "add"
                variant: "filled"
                buttonHeight: Theme.buttonHeightS
                onClicked: {
                    root.isCreatingSoftwarePreset = !root.isCreatingSoftwarePreset;
                }
            }

            DButton {
                text: root.tr("Импорт в Студийный EQ...")
                iconName: "file_open"
                variant: "tonal"
                buttonHeight: Theme.buttonHeightS
                onClicked: {
                    root.softwareImportDialogProc.running = true;
                }
            }

            DButton {
                text: root.tr("Открыть EasyEffects")
                iconName: "tune"
                variant: "tonal"
                buttonHeight: Theme.buttonHeightS
                onClicked: {
                    Quickshell.execDetached([root.ctlBin, "open-easyeffects"]);
                    if (typeof ToastService !== "undefined") {
                        ToastService.showInfo("EasyEffects", root.tr("Открыто окно EasyEffects"), "", "tune");
                    }
                }
            }

            DButton {
                text: root.tr("Считать из EasyEffects")
                iconName: "sync"
                variant: "tonal"
                buttonHeight: Theme.buttonHeightS
                onClicked: {
                    root.syncFromEEProc.command = [root.ctlBin, "software-eq-sync-ee", root.currentActiveSoftwarePreset || ""];
                    root.syncFromEEProc.running = true;
                }
            }
        }

        // Форма создания нового студийного пресета
        Rectangle {
            visible: root.isCreatingSoftwarePreset
            width: parent.width
            implicitHeight: createSwCol.implicitHeight + Theme.spacingM * 2
            radius: Theme.cornerRadius
            color: Theme.surfaceContainer
            border.color: Theme.primary
            border.width: 1

            Column {
                id: createSwCol
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.margins: Theme.spacingM
                spacing: Theme.spacingS

                StyledText {
                    text: root.tr("Создание нового профиля студийного эквалайзера (EasyEffects 64-bit)")
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Medium
                    color: Theme.surfaceText
                }

                DTextField {
                    id: newSoftwarePresetInput
                    width: parent.width
                    placeholderText: root.tr("Введите название (например: AutoEQ Harman, Jazz Master, Hi-Fi Bass...)")
                    onAccepted: {
                        root.createNewSoftwarePreset(newSoftwarePresetInput.text);
                        newSoftwarePresetInput.text = "";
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
                            root.createNewSoftwarePreset(newSoftwarePresetInput.text);
                            newSoftwarePresetInput.text = "";
                        }
                    }

                    DButton {
                        text: root.tr("Отмена")
                        iconName: "close"
                        variant: "tonal"
                        buttonHeight: Theme.buttonHeightS
                        onClicked: {
                            root.isCreatingSoftwarePreset = false;
                            newSoftwarePresetInput.text = "";
                        }
                    }
                }
            }
        }

        // Список студийных пресетов
        Repeater {
            model: root.currentSoftwarePresetConfig

            Rectangle {
                id: swPresetCard
                width: parent.width
                implicitHeight: (root.editingSoftwareIndex === index) ? (swCardColItem.implicitHeight + Theme.spacingM * 2) : 48
                radius: Theme.cornerRadius
                color: Theme.surfaceContainer
                border.color: (root.editingSoftwareIndex === index) ? Theme.primary : (modelData.visible ? Theme.primary : Theme.surfaceContainerHighest)
                border.width: (root.editingSoftwareIndex === index) ? 2 : 1
                clip: true

                Behavior on implicitHeight {
                    NumberAnimation { duration: 250; easing.type: Easing.OutQuad }
                }

                Column {
                    id: swCardColItem
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.margins: (root.editingSoftwareIndex === index) ? Theme.spacingM : Theme.spacingS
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
                                name: modelData.visible ? root.getSoftwarePresetIcon(modelData.id, modelData.label) : "visibility_off"
                                size: Theme.fontSizeSmall
                                color: modelData.visible ? Theme.primary : Theme.surfaceTextAlpha
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            StyledText {
                                text: root.tr(((modelData.label ? modelData.label : modelData.id) || "").replace(/[🎯🎮🎬🎵🎧]/g, "").trim())
                                font.pixelSize: Theme.fontSizeSmall
                                font.weight: Font.Medium
                                color: modelData.visible ? Theme.surfaceText : Theme.surfaceTextAlpha
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            // Бейдж типа: Заводской или Пользовательский
                            Rectangle {
                                anchors.verticalCenter: parent.verticalCenter
                                height: 18
                                width: swBadgeLabel.implicitWidth + 8
                                radius: 4
                                color: modelData.builtin ? Theme.surfaceContainerHighest : Theme.primaryContainer

                                StyledText {
                                    id: swBadgeLabel
                                    anchors.centerIn: parent
                                    text: modelData.builtin ? root.tr("Заводской") : root.tr("Пользовательский")
                                    font.pixelSize: Theme.fontSizeXSmall - 1
                                    font.weight: Font.Medium
                                    color: modelData.builtin ? Theme.surfaceVariantText : Theme.primaryText
                                }
                            }

                            // Бейдж активности (Зеленый)
                            Rectangle {
                                visible: root.isSoftwarePresetActive(modelData.id, modelData.label)
                                anchors.verticalCenter: parent.verticalCenter
                                height: 18
                                width: swActiveBadgeLabel.implicitWidth + 8
                                radius: 4
                                color: Theme.primaryContainer

                                StyledText {
                                    id: swActiveBadgeLabel
                                    anchors.centerIn: parent
                                    text: root.tr("Активен в EasyEffects")
                                    font.pixelSize: Theme.fontSizeXSmall - 1
                                    font.weight: Font.Bold
                                    color: Theme.onPrimaryContainer
                                }
                            }
                        }

                        Row {
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: Theme.spacingXS

                            DButton {
                                text: root.isSoftwarePresetActive(modelData.id, modelData.label) ? root.tr("Активен") : root.tr("Выбрать")
                                iconName: root.isSoftwarePresetActive(modelData.id, modelData.label) ? "check_circle" : "play_arrow"
                                variant: root.isSoftwarePresetActive(modelData.id, modelData.label) ? "filled" : "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.setActiveSoftwarePreset(modelData.id)
                            }

                            DButton {
                                text: (root.editingSoftwareIndex === index) ? root.tr("Свернуть") : root.tr("Настроить")
                                iconName: (root.editingSoftwareIndex === index) ? "expand_less" : "tune"
                                variant: (root.editingSoftwareIndex === index) ? "filled" : "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.openSoftwarePresetEditor(index)
                            }

                            DButton {
                                text: modelData.visible ? root.tr("В трее") : root.tr("Скрыт")
                                iconName: modelData.visible ? "visibility" : "visibility_off"
                                variant: modelData.visible ? "filled" : "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.toggleSoftwarePresetVisibility(index)
                            }

                            DButton {
                                iconName: "keyboard_arrow_up"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                enabled: index > 0
                                onClicked: root.moveSoftwarePresetUp(index)
                            }

                            DButton {
                                iconName: "keyboard_arrow_down"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                enabled: index < root.currentSoftwarePresetConfig.length - 1
                                onClicked: root.moveSoftwarePresetDown(index)
                            }

                            DButton {
                                visible: !modelData.builtin
                                iconName: "delete"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightXS
                                onClicked: root.deleteCustomSoftwarePreset(index)
                            }
                        }
                    }

                    // Раскрывающийся 10-полосный редактор студийного эквалайзера (-15..+15 dB) + интеграция с EasyEffects
                    Column {
                        width: parent.width
                        spacing: Theme.spacingM
                        visible: root.editingSoftwareIndex === index

                        // 1. Панель регулировки Pre-Amp (Headroom для компенсации клиппинга)
                        Rectangle {
                            width: parent.width
                            implicitHeight: swPreampRow.implicitHeight + Theme.spacingS * 2
                            radius: Theme.cornerRadius
                            color: Theme.surfaceContainerHighest
                            border.color: (root.editingSoftwarePreamp > 0) ? Theme.error : ((root.editingSoftwarePreamp < 0) ? Theme.primary : Theme.surfaceContainerHigh)
                            border.width: 1

                            Row {
                                id: swPreampRow
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.margins: Theme.spacingS
                                spacing: Theme.spacingS

                                DIcon {
                                    name: "speed"
                                    size: Theme.fontSizeMedium
                                    color: (root.editingSoftwarePreamp > 0) ? Theme.error : ((root.editingSoftwarePreamp < 0) ? Theme.primary : Theme.surfaceText)
                                    anchors.verticalCenter: parent.verticalCenter
                                }

                                StyledText {
                                    text: "Pre-Amp (Headroom):"
                                    font.pixelSize: Theme.fontSizeSmall
                                    font.weight: Font.Medium
                                    color: Theme.surfaceText
                                    anchors.verticalCenter: parent.verticalCenter
                                }

                                Rectangle {
                                    height: 24
                                    width: swPreampValText.implicitWidth + 14
                                    radius: 4
                                    color: (root.editingSoftwarePreamp > 0) ? Theme.errorContainer : ((root.editingSoftwarePreamp < 0) ? Theme.primaryContainer : Theme.surfaceContainer)
                                    anchors.verticalCenter: parent.verticalCenter

                                    StyledText {
                                        id: swPreampValText
                                        anchors.centerIn: parent
                                        text: (root.editingSoftwarePreamp > 0 ? "+" : "") + Number(root.editingSoftwarePreamp).toFixed(1) + " dB"
                                        font.pixelSize: Theme.fontSizeSmall - 1
                                        font.weight: Font.Bold
                                        color: (root.editingSoftwarePreamp > 0) ? Theme.errorContainerText : ((root.editingSoftwarePreamp < 0) ? Theme.onPrimaryContainer : Theme.surfaceText)
                                    }
                                }

                                DButton {
                                    text: "-3 dB"
                                    variant: "tonal"
                                    buttonHeight: Theme.buttonHeightXS
                                    onClicked: root.setEditingSoftwarePreamp(root.editingSoftwarePreamp - 3.0)
                                }

                                DButton {
                                    text: "-1 dB"
                                    variant: "tonal"
                                    buttonHeight: Theme.buttonHeightXS
                                    onClicked: root.setEditingSoftwarePreamp(root.editingSoftwarePreamp - 1.0)
                                }

                                DButton {
                                    text: "+1 dB"
                                    variant: "tonal"
                                    buttonHeight: Theme.buttonHeightXS
                                    onClicked: root.setEditingSoftwarePreamp(root.editingSoftwarePreamp + 1.0)
                                }

                                DButton {
                                    text: "0 dB"
                                    variant: "tonal"
                                    buttonHeight: Theme.buttonHeightXS
                                    onClicked: root.setEditingSoftwarePreamp(0.0)
                                }

                                DButton {
                                    text: root.tr("Авто-Preamp")
                                    iconName: "bolt"
                                    variant: "filled"
                                    buttonHeight: Theme.buttonHeightXS
                                    onClicked: root.autoComputePreamp()
                                }

                                StyledText {
                                    text: root.tr("Компенсация цифрового клиппинга при усилении частот")
                                    font.pixelSize: Theme.fontSizeXSmall - 1
                                    color: Theme.surfaceTextAlpha
                                    anchors.verticalCenter: parent.verticalCenter
                                    elide: Text.ElideRight
                                }
                            }
                        }

                        // 2. Интерактивный 10-полосный эквалайзер с кривой Canvas
                        Rectangle {
                            id: swEqBox
                            width: parent.width
                            height: 140
                            radius: Theme.cornerRadius
                            color: Theme.surfaceContainerHighest
                            clip: true

                            // Линия 0 dB (ровно по центру, так как диапазон -15..+15 dB)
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
                                id: swCardCanvas
                                Connections { target: root; function onSoftwareCanvasRepaintRequested() { swCardCanvas.requestPaint(); } }
                                anchors.fill: parent
                                renderStrategy: Canvas.Threaded

                                Connections {
                                    target: root
                                    function onEditingSoftwareBandsChanged() {
                                        swCardCanvas.requestPaint();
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
                                        var db = (root.editingSoftwareBands && root.editingSoftwareBands.length === 10) ? root.editingSoftwareBands[i] : 0.0;
                                        var px = (i + 0.5) * colW;
                                        var py = topY + trackHeight * ((15.0 - db) / 30.0);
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
                                        id: swColItem
                                        width: swEqBox.width / 10
                                        height: swEqBox.height

                                        readonly property real bandVal: (root.editingSoftwareBands && root.editingSoftwareBands.length === 10) ? root.editingSoftwareBands[index] : 0.0
                                        readonly property real trackH: 74
                                        readonly property real topY: 16

                                        StyledText {
                                            anchors.top: parent.top
                                            anchors.topMargin: 2
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: (swColItem.bandVal > 0 ? "+" : "") + Number(swColItem.bandVal).toFixed(1)
                                            font.pixelSize: Theme.fontSizeXSmall
                                            font.bold: swColItem.bandVal !== 0
                                            color: swColItem.bandVal !== 0 ? Theme.primary : Theme.surfaceTextAlpha
                                        }

                                        Rectangle {
                                            x: parent.width / 2 - 1
                                            y: swColItem.topY
                                            width: 2
                                            height: swColItem.trackH
                                            radius: 1
                                            color: Theme.surfaceContainer
                                            opacity: 0.8
                                        }

                                        Rectangle {
                                            width: 14
                                            height: 14
                                            radius: 7
                                            x: parent.width / 2 - 7
                                            y: swColItem.topY + swColItem.trackH * ((15.0 - swColItem.bandVal) / 30.0) - 7
                                            color: Theme.surface
                                            border.color: swColItem.bandVal !== 0 ? Theme.primary : Theme.surfaceVariantText
                                            border.width: 2

                                            Rectangle {
                                                anchors.centerIn: parent
                                                width: 4
                                                height: 4
                                                radius: 2
                                                color: swColItem.bandVal !== 0 ? Theme.primary : Theme.surfaceVariantText
                                            }
                                        }

                                        StyledText {
                                            anchors.bottom: parent.bottom
                                            anchors.bottomMargin: 4
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: root.bandFreqLabels[index]
                                            font.pixelSize: Theme.fontSizeXSmall - 1
                                            color: Theme.surfaceVariantText
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: Qt.PointingHandCursor

                                            function applyMouse(my) {
                                                var rawDb = 15.0 - ((my - swColItem.topY) / swColItem.trackH) * 30.0;
                                                root.setSoftwareBandValue(index, rawDb);
                                            }

                                            onPositionChanged: mouse => {
                                                if (pressed) applyMouse(mouse.y);
                                            }

                                            onPressed: mouse => {
                                                applyMouse(mouse.y);
                                            }

                                            onDoubleClicked: {
                                                root.setSoftwareBandValue(index, 0.0);
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        // 3. Нижняя панель действий (Сохранить, Настроить в EasyEffects, Считать из EasyEffects, Сбросить, Все в 0 dB, Свернуть)
                        Row {
                            width: parent.width
                            spacing: Theme.spacingS

                            DButton {
                                text: root.tr("Сохранить и применить")
                                iconName: "save"
                                variant: "filled"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.saveEditedSoftwarePreset()
                            }

                            DButton {
                                text: root.tr("Настроить в EasyEffects...")
                                iconName: "tune"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: {
                                    if (!root.isSoftwarePresetActive(modelData.id, modelData.label)) {
                                        root.setActiveSoftwarePreset(modelData.id);
                                    }
                                    Quickshell.execDetached([root.ctlBin, "open-easyeffects"]);
                                    if (typeof ToastService !== "undefined") {
                                        ToastService.showInfo("EasyEffects", root.tr("Открыто окно EasyEffects. Настройте эквалайзер и нажмите «Считать из EasyEffects»."), "", "tune");
                                    }
                                }
                            }

                            DButton {
                                text: root.tr("Считать из EasyEffects")
                                iconName: "sync"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: {
                                    root.syncFromEEProc.command = [root.ctlBin, "software-eq-sync-ee", modelData.id];
                                    root.syncFromEEProc.running = true;
                                }
                            }

                            DButton {
                                text: modelData.builtin ? root.tr("Сбросить к заводским") : root.tr("Сбросить в 0 dB")
                                iconName: "restore"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.resetEditedSoftwarePreset()
                            }

                            DButton {
                                text: root.tr("Все в 0 dB")
                                iconName: "restart_alt"
                                variant: "tonal"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.zeroAllSoftwareBands()
                            }

                            DButton {
                                text: root.tr("Свернуть")
                                iconName: "expand_less"
                                variant: "text"
                                buttonHeight: Theme.buttonHeightS
                                onClicked: root.openSoftwarePresetEditor(index)
                            }
                        }
                    }
                }
            }
        }
    }

    // Общие системные утилиты
    Row {
        spacing: Theme.spacingS
        width: parent.width

        DButton {
            text: root.tr("Папка профилей (~/.config/blackshark)")
            iconName: "folder_open"
            variant: "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                Quickshell.execDetached(["xdg-open", root.configDir]);
            }
        }

        DButton {
            text: "EasyEffects"
            iconName: "tune"
            variant: "tonal"
            buttonHeight: Theme.buttonHeightS
            onClicked: {
                Quickshell.execDetached([root.ctlBin, "open-easyeffects"]);
            }
        }
    }
}
