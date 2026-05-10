import QtQuick
import QtQuick.Window

Window {
    id: topWindow
    width: 100
    height: 50
    visible: true
    title: "blink dialog"

    Text {
        id: name
        text: qsTr("blink dialog")
        anchors.centerIn: parent
        anchors.fill: parent
        fontSizeMode: Text.Fit
        minimumPixelSize: 0
        font.pixelSize: system_window_y_max
        horizontalAlignment:  Text.AlignHCenter
        verticalAlignment:  Text.AlignVCenter
    }

    property var s: Screen
    property int system_window_x_max: s.width-100
    property int system_window_y_max: s.height-100
    property var static_component_array: []
    property var output_text_list: [
        "你今天还好吗？",
        "记得吃早餐哦～",
        "外面冷了，注意保暖。",
        "早点休息，不要太晚睡。",
        "喝点水，别总喝咖啡啦。",
        "最近心情怎么样？",
        "我有点想你。",
        "今天开心吗？",
        "有没有按时吃饭？",
        "别让自己太累了。",
        "多笑一笑，心情会更好～",
        "你的小困倦治好了吗？",
        "最近工作顺利吗？",
        "有没有喝可乐？",
        "你是不是又熬夜啦？",
        "想吃什么好吃的？",
        "多穿点衣服别感冒。",
        "今天有没有遇到什么开心的事？",
        "记得伸伸懒腰放松一下。",
        "天气不错，出去走走吧。",
        "要多照顾自己哦。",
        "想你是不是一种习惯？",
        "我在想你呢。",
        "别太担心，一切都会好的。",
        "听首喜欢的歌吧。",
        "看到阳光了吗？",
        "喝杯热茶暖暖胃。",
        "今天辛苦啦～",
        "最近睡得好吗？",
        "要不要我请你喝奶茶？",
        "放轻松，一切慢慢来。",
        "别忘了吃水果。",
        "你的小目标完成了吗？",
        "要开心哦。",
        "今天有被温柔对待吗？",
        "记得带伞，别被雨淋到。",
        "我很关心你。",
        "有空多休息一下吧。",
        "笑一个，好不好？",
        "你喜欢的剧更新了吗？",
        "有没有偷懒一下？",
        "多和朋友聊聊天。",
        "最近有没有新发现？",
        "要相信自己。",
        "你值得被好好对待。",
        "做点让自己开心的小事。",
        "别总熬夜看手机啦～",
        "今天有被夸奖吗？",
        "我在为你加油。",
        "要对自己温柔一点。",
        "今天也要元气满满！",
        "天气好像变凉了～",
        "要不要一起去散步？",
        "我希望你一切顺利。",
        "记得放空一下脑袋。",
        "别为小事烦恼。",
        "你的小情绪我都懂。",
        "要对生活有点期待。",
        "别忘了吃药。",
        "有好好照顾自己吗？",
        "有想我吗？",
        "希望你今天也被温柔对待。",
        "今天有没有笑出声？",
        "吃饱了才有力气加油呀！",
        "看到可爱的猫猫了吗？",
        "最近在听什么歌？",
        "天气好冷，记得戴围巾。",
        "我真的很在意你。",
        "工作太累的话，歇一歇。",
        "今天有没有阳光照到你？",
        "给自己一点掌声吧。",
        "要勇敢一点哦！",
        "希望你每天都能睡个好觉。",
        "我在想，要是你在就好了。",
        "别总一个人扛着。",
        "你真棒，别忘了夸夸自己。",
        "今天有好吃的吗？",
        "最近有没有新的喜欢？",
        "多笑笑，烦恼会少一点。",
        "希望你的心情像晴天一样。",
        "想你一定是我最温柔的事。",
        "别被生活的小情绪打败～",
        "有空看看星星吧。",
        "晚安，做个好梦。",
        "别忘了好好休息。",
        "希望明天的你更开心。",
        "我给你传递一点元气！",
        "要多吃蔬菜水果哦～",
        "今天也要保持笑容！",
        "你的快乐对我很重要。",
        "希望你一切都顺顺利利的。",
        "要多照顾自己。",
        "好想听你说说今天的故事。",
        "你的小手是不是又冷了？",
        "记得常联系我。",
        "希望你一直幸福。",
        "别害怕，我在。",
        "今天也要好好爱自己。",
        "我在心里默默祝你平安。"
    ]

    onClosing: {
        autoCreateObjectTimer.running = false
        for (var i = 0; i < static_component_array.length; i++) {
            var created_object = static_component_array[i]
            if (typeof created_object.destroy === 'function') {
                created_object.destroy()
            }

        }
    }

    Component {
        id: autoCreateTemplate

        Window {
            id: templateWindow
            visible: true
            width:topWindow.randomCoordinate(Math.floor(s.width/25), Math.floor(s.width/20))
            height: topWindow.randomCoordinate(Math.floor(s.width/30), Math.floor(s.width/25))
            x: topWindow.randomCoordinate(0, system_window_x_max - width)
            y: topWindow.randomCoordinate(0, system_window_y_max - height)
            flags: Qt.FramelessWindowHint

            Rectangle {
                visible: true
                anchors.fill: parent
                color: Qt.rgba(Math.random(), Math.random(), Math.random(), 0.3)
            }

            Text {
                id: textInWindow
                text: {
                    var ret
                    do {
                        ret = output_text_list[topWindow.randomCoordinate(0, 100)]
                    } while ( ret === '')
                    return ret
                }
                anchors.centerIn: parent
                anchors.fill: parent
                fontSizeMode: Text.Fit
                wrapMode: Text.WordWrap
                minimumPixelSize: 0
                font.pixelSize: system_window_y_max
                horizontalAlignment:  Text.AlignHCenter
                verticalAlignment:  Text.AlignVCenter
            }
        }
    }

    Timer {
        id: autoCreateObjectTimer
        running: true
        interval: 200
        repeat: true

        property int count: 0
        onTriggered: {
            if (count >= 50 ) {
                running = false
            }
            var component_object = autoCreateTemplate.createObject(null)
            topWindow.static_component_array.push(component_object)
            interval = topWindow.randomCoordinate(200, 500)
        }
    }

// ret [min, max)
    function randomCoordinate(min, max) {
        return Math.floor(Math.random()*(max-min)+min)
    }
}
