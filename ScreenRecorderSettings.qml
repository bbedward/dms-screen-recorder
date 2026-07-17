import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "screenRecorderX"

    StyledText {
        width: parent.width
        text: "Screen Recorder X"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: "These settings are also available from the widget's popout. Both stay in sync."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    SelectionSetting {
        settingKey: "langIndex"
        label: "Language"
        description: "Popout interface language"
        options: [
            { label: "English", value: 1 },
            { label: "中文", value: 0 }
        ]
        defaultValue: 1
    }

    ToggleSetting {
        settingKey: "hideCursor"
        label: "Hide Cursor"
        description: "Exclude the mouse cursor from recordings"
        defaultValue: false
    }

    ToggleSetting {
        settingKey: "recordAudio"
        label: "Record Audio"
        description: "Capture system/microphone audio"
        defaultValue: false
    }

    SelectionSetting {
        settingKey: "codecIndex"
        label: "Codec"
        description: "libx264 (CPU · universal) · h264_vaapi (Intel HW · low CPU) · libx265 (H.265 · high compression)"
        options: [
            { label: "libx264", value: 0 },
            { label: "h264_vaapi", value: 1 },
            { label: "libx265", value: 2 }
        ]
        defaultValue: 0
    }

    SelectionSetting {
        settingKey: "framerateIndex"
        label: "Framerate"
        description: "Frames per second"
        options: [
            { label: "24 fps", value: 0 },
            { label: "30 fps", value: 1 },
            { label: "48 fps", value: 2 },
            { label: "60 fps", value: 3 },
            { label: "90 fps", value: 4 },
            { label: "120 fps", value: 5 },
            { label: "144 fps", value: 6 },
            { label: "240 fps", value: 7 }
        ]
        defaultValue: 0
    }

    SelectionSetting {
        settingKey: "qualityIndex"
        label: "Quality"
        description: "Low (CRF 28 · small) · Medium (CRF 23 · balanced) · High (CRF 18 · high quality)"
        options: [
            { label: "Low", value: 0 },
            { label: "Medium", value: 1 },
            { label: "High", value: 2 }
        ]
        defaultValue: 1
    }

    SelectionSetting {
        settingKey: "resolutionIndex"
        label: "Resolution"
        description: "Output resolution"
        options: [
            { label: "Native", value: 0 },
            { label: "4K (3840×2160)", value: 1 },
            { label: "2K (2560×1440)", value: 2 },
            { label: "1080p (1920×1080)", value: 3 },
            { label: "720p (1280×720)", value: 4 }
        ]
        defaultValue: 0
    }

    SelectionSetting {
        settingKey: "formatIndex"
        label: "Format"
        description: "Output container/format"
        options: [
            { label: "mp4", value: 0 },
            { label: "mkv", value: 1 },
            { label: "webm", value: 2 },
            { label: "gif", value: 3 }
        ]
        defaultValue: 0
    }

    SelectionSetting {
        settingKey: "savePathIndex"
        label: "Save Path"
        description: "Directory where recordings are saved"
        options: [
            { label: "~/Videos", value: 0 },
            { label: "~/Desktop", value: 1 },
            { label: "~/Documents", value: 2 },
            { label: "~/Downloads", value: 3 }
        ]
        defaultValue: 0
    }
}
