no-links =
    .text = 无链路
    .tts = 没有已连接的链路
    .morse = WU LIANJIE

incoming-text =
    .text = { $source }说：{ $body }
    .tts = { $kind ->
        [node] 节点 { $source } 发来消息：{ $body }
       *[callsign] { $source }说：{ $body }
        }
    .morse = { $source } SHUO { $body }

peer-connected-local =
    .text = { $peer } 已连接
    .tts = { $peer } 已连接
    .morse = { $peer } YI LIANJIE

peer-disconnected-local =
    .text = { $peer } 已断开
    .tts = { $peer } 已断开
    .morse = { $peer } YI DUANXIAN

link-status =
    .text = { $count ->
        [1] 链路 { $peer } { $mode ->
            [transceive] 收发
            [monitor] 仅接收
           *[local] 本地
        }
       *[other] { $count }条链路。{ $peer } { $mode ->
            [transceive] 收发
            [monitor] 仅接收
           *[local] 本地
        }
    }
    .tts = { $count ->
        [1] 已连接 { $peer }。{ $mode ->
            [transceive] 收发
            [monitor] 仅接收
           *[local] 本地
        }
       *[other] 共有 { $count } 条链路。{ $peer } { $mode ->
            [transceive] 收发
            [monitor] 仅接收
           *[local] 本地
        }
    }
    .morse = { $count ->
        [1] LIANJIE { $peer } { $mode ->
            [transceive] SHOUFA
            [monitor] JIN JIESHOU
           *[local] BENDI
        }
       *[other] { $count } TIAO LIANJIE { $peer } { $mode ->
            [transceive] SHOUFA
            [monitor] JIN JIESHOU
           *[local] BENDI
        }
    }

last-keyed-none =
    .text = 无最近发射记录
    .tts = 没有最近发射的电台
    .morse = WU SHANGCI FASHE

last-keyed =
    .text = 最近发射：{ $peer }
    .tts = 最近发射的节点是 { $peer }
    .morse = SHANGCI FASHE { $peer }

peer-connected-third-party =
    .text = { $first } 已连接到 { $second }
    .tts = { $first } 已连接到 { $second }
    .morse = { $first } YI LIANJIE { $second }

peer-disconnected-third-party =
    .text = { $first } 已断开与 { $second } 的连接
    .tts = { $first } 已断开与 { $second } 的连接
    .morse = { $first } YI DUANKAI { $second }

day-of-week =
    .text = { $day ->
        [sunday] 星期日
        [monday] 星期一
        [tuesday] 星期二
        [wednesday] 星期三
        [thursday] 星期四
        [friday] 星期五
        *[saturday] 星期六
    }
    .tts = { $day ->
        [sunday] 星期日
        [monday] 星期一
        [tuesday] 星期二
        [wednesday] 星期三
        [thursday] 星期四
        [friday] 星期五
        *[saturday] 星期六
    }
    .morse = { $day ->
        [sunday] XINGQI RI
        [monday] XINGQI YI
        [tuesday] XINGQI ER
        [wednesday] XINGQI SAN
        [thursday] XINGQI SI
        [friday] XINGQI WU
        *[saturday] XINGQI LIU
    }

greeting-morning =
    .text = 早上好
    .tts = 早上好
    .morse = ZAO AN

greeting-afternoon =
    .text = 下午好
    .tts = 下午好
    .morse = WU AN

greeting-evening =
    .text = 晚上好
    .tts = 晚上好
    .morse = WANSHANG HAO

time-announcement =
    .text = { $greeting_text }。现在是 { $time }。
    .tts = { $greeting_tts }。现在是 { $time }。
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $period ->
        [am] 上午
       *[pm] 下午
    }{ $join }{ $hour }点{ $join }{ $exact_hour ->
        [yes] 整
       *[no] { $minute }分{ $include_seconds ->
            [yes] { $join }{ $second }{ $second_number ->
                [1] 秒
               *[other] 秒
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }点{ $join }{ $exact_hour ->
        [yes] 整
       *[no] { $minute }分{ $include_seconds ->
            [yes] { $join }{ $second }{ $second_number ->
                [1] 秒
               *[other] 秒
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = { $join }{ $number ->
        [0] 零
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] 零
        [1] 一
        [2] 二
        [3] 三
        [4] 四
        [5] 五
        [6] 六
        [7] 七
        [8] 八
        [9] 九
        [10] 十
        [11] 十一
        [12] 十二
        [13] 十三
        [14] 十四
        [15] 十五
        [16] 十六
        [17] 十七
        [18] 十八
        [19] 十九
        [20] 二十
        [21] 二十一
        [22] 二十二
        [23] 二十三
        [24] 二十四
        [25] 二十五
        [26] 二十六
        [27] 二十七
        [28] 二十八
        [29] 二十九
        [30] 三十
        [31] 三十一
        [32] 三十二
        [33] 三十三
        [34] 三十四
        [35] 三十五
        [36] 三十六
        [37] 三十七
        [38] 三十八
        [39] 三十九
        [40] 四十
        [41] 四十一
        [42] 四十二
        [43] 四十三
        [44] 四十四
        [45] 四十五
        [46] 四十六
        [47] 四十七
        [48] 四十八
        [49] 四十九
        [50] 五十
        [51] 五十一
        [52] 五十二
        [53] 五十三
        [54] 五十四
        [55] 五十五
        [56] 五十六
        [57] 五十七
        [58] 五十八
        [59] 五十九
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = 节点，{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = 现在是 { $time }。
    .morse = { $time }

site-temperature =
    .text = 温度：{ $temperature }
    .tts = 温度为 { $temperature }。
    .morse = WENDU { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } 不可用
    .tts = 无法获取 { $label }。
    .morse = { $label } WUFA HUOQU

site-query-unavailable =
    .text = 无法获取所请求的站点读数
    .tts = 无法获取所请求的站点读数。
    .morse = WUFA HUOQU DUSHU

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label } 为 { $value }{ $unit }。
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } 激活
    .tts = { $label } 处于激活状态。
    .morse = { $label } QIDONG

site-input-inactive =
    .text = { $label } 未激活
    .tts = { $label } 未激活。
    .morse = { $label } WEI QIDONG

site-unit-volts =
    .text = 伏
    .tts = 伏
    .morse = V

site-unit-amps =
    .text = 安
    .tts = 安
    .morse = A

site-unit-celsius =
    .text = 摄氏度
    .tts = 摄氏度
    .morse = C

site-unit-watts =
    .text = 瓦
    .tts = 瓦
    .morse = W

site-unit-joules =
    .text = 焦耳
    .tts = 焦耳
    .morse = J

site-unit-rpm =
    .text = 转每分钟
    .tts = 转每分
    .morse = RPM

site-unit-percent =
    .text = 百分比
    .tts = 百分比
    .morse = BAIFENBI

loop-rejected =
    .text = 拒绝连接节点 { $node }：会形成环路
    .tts = 连接 { $node } 会形成环路，已拒绝。
    .morse = JUJUE LIANJIE { $node } HUI YOU HUILU

remote-command-unsupported =
    .text = 节点 { $node } 不支持远程命令
    .tts = { $node } 不支持远程命令
    .morse = JIEDIAN { $node } BU ZHIYUAN YUANDUAN MINGLING

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] 节点 { $node } { $callsign }
       *[node] 节点 { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] 节点 { $node } { $callsign }
       *[node] 节点 { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] JIEDIAN { $node } { $callsign }
       *[node] JIEDIAN { $node }
    }

priority-group-selected =
    .text = { $group }：节点 { $peer } 已连接
    .tts = { $group }。{ $peer } 已连接
    .morse = { $group } JIEDIAN { $peer } YI LIANJIE

priority-group-unavailable =
    .text = { $group } 不可用
    .tts = { $group } 不可用
    .morse = { $group } BU KE YONG

scheduled-link-change =
    .text = { $direction ->
        [connect] { $time_remaining }后连接 { $target }
       *[disconnect] { $time_remaining }后断开与 { $target } 的连接
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] { $time_remaining } HOU LIANJIE { $target }
       *[disconnect] { $time_remaining } HOU DUANKAI { $target }
        }

repeater-timed-out =
    .text = 中继台在 { $duration }后发射超时。
    .tts = 中继台在 { $duration }后发射超时。
    .morse = ZHONGJITAI { $duration } HOU YUSHI

repeater-timeout-cleared =
    .text = 中继台发射超时已解除。
    .tts = 中继台发射超时已解除。
    .morse = ZHONGJITAI YUSHI YI JIECHU

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count }个月
           *[other] { $count }个月
            }
        [week] { $count ->
            [one] { $count }周
           *[other] { $count }周
            }
        [day] { $count ->
            [one] { $count }天
           *[other] { $count }天
            }
        [hour] { $count ->
            [one] { $count }小时
           *[other] { $count }小时
            }
        [minute] { $count ->
            [one] { $count }分钟
           *[other] { $count }分钟
            }
       *[second] { $count ->
            [one] { $count }秒
           *[other] { $count }秒
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head }，{ $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = 峰值 { $peak_dbfs } 满刻度分贝。均方根电平 { $rms_dbfs } 满刻度分贝。
    .tts = 峰值 { $peak_dbfs } 满刻度分贝。均方根电平 { $rms_dbfs } 满刻度分贝。
    .morse = FENGZHI { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = 没有输入数字
    .tts = 没有输入数字
    .morse = WU SHUZI
pad-test-overflow =
    .text = 输入数字过多
    .tts = 输入数字过多
    .morse = SHUZI GUODUO
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] 星号键
        [pound] 井号键
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] XINGHAO
        [pound] JINGHAO
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = 远程电台命令已执行。
    .morse = YUANDUAN MINGLING WANCHENG
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] 远程电台正忙，请重试。
        [stopped] 远程电台不可用。
        [stale_source] 远程电台命令已取消。
       *[rejected] 远程电台命令失败。错误 { $code }。
        }
    .morse = YUANDUAN { $reason ->
        [busy] ZHENG MANG
        [stopped] BU KE YONG
        [stale_source] QUXIAO
       *[rejected] SHIBAI { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] 赫兹
        [2] 毫瓦
        [3] D C S
        [4] 分贝
        [5] 每分钟字数
        [6] 比值
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] BILU
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] 接收频率
        [2] 发射频率
        [3] 模式
        [4] 通带宽度
        [5] 接收 V F O
        [6] 发射 V F O
        [7] 异频收发
        [8] 中继频差
        [9] 接收微调
        [10] 发射微调
        [11] 发射功率
        [12] 发射 C T C S S
        [13] 接收 C T C S S
        [14] 发射 D C S
        [15] 接收 D C S
        [16] C T C S S 编码
        [17] C T C S S 解码
        [20] 按键发射
        [21] 载波检测
        [100] 音频增益
        [101] 射频增益
        [102] 话筒增益
        [103] 静噪
        [104] 压缩
        [105] 自动增益控制
        [106] 中频偏移
        [107] 前置放大器
        [108] 衰减器
        [109] 降噪
        [110] 陷波
        [111] 电子键速度
        [200] 天线
        [300] 脉冲噪声抑制
        [301] 降噪已启用
        [302] 自动陷波
        [303] 手动陷波
        [304] 压缩器已启用
        [305] 天线调谐器已启用
        [306] 监听
        [307] 接收微调已启用
        [308] 发射微调已启用
        [400] 编码来源
        [401] 解码信号来源
        [402] 解码配置来源
        [403] 发射 D C S 反相
        [404] 接收 D C S 反相
       *[other] 设置 { $selector }
        }
    .morse = SET { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts } 为 { $value } { remote-unit.tts }。
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] 已请求的设置。
        [applied] 已应用的设置。
        [observed] 读回的设置。
       *[memory] 存储设置。
        } { $available ->
        [0] 不可用。
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] REQ
        [applied] APPL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] 接收频率，赫兹
        [tx_hz] 发射频率，赫兹
        [mode] 模式
        [bandwidth_hz] 通带宽度，赫兹
        [rx_vfo] 接收 V F O
        [tx_vfo] 发射 V F O
        [split] 异频收发已启用
        [offset_hz] 频差，赫兹
        [rit_hz] 接收微调，赫兹
        [rit_enabled] 接收微调已启用
        [xit_hz] 发射微调，赫兹
        [xit_enabled] 发射微调已启用
        [power_mw] 功率，毫瓦
        [channel] 信道
        [encode_source] 编码器来源
        [encode_control_source] 编码器控制来源
        [encode_enabled] 编码器已启用
        [encode_ctcss_tenths_hz] 编码 C T C S S，赫兹
        [encode_dcs_bits] 编码 D C S 代码
        [encode_inverted] 编码反相
        [decode_source] 解码器来源
        [decode_control_source] 解码器控制来源
        [decode_enabled] 解码器已启用
        [decode_ctcss_tenths_hz] 解码 C T C S S，赫兹
        [decode_dcs_bits] 解码 D C S 代码
        [decode_inverted] 解码反相
        [tx_inhibited] 禁止发射
        [receive_permitted] 允许接收
        [serviced_ptt] 已执行的发射键状态
        [running] 正在扫描
        [paused] 扫描已暂停
        [list] 扫描列表
        [activity_hold] 有信号时暂停扫描
        [direction] 扫描方向
        [priority] 优先存储信道
        [failed_memory] 故障存储信道
        [last_error] 最近的扫描错误
        [deadline_ms] 下次操作时间，毫秒
        [skipped] 已跳过的项目
        [dwell_ms] 停留时间，毫秒
        [resume_delay_ms] 恢复延时，毫秒
       *[memory] 当前存储信道
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] 调频
            [2] 调幅
            [3] 上边带
            [4] 下边带
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] 控制器数字信号处理
            [2] 外部
            [3] 电台
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] 控制器数字信号处理
            [2] 外部
            [3] 电台
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] 不可用
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] 存储信道
       *[scans] 扫描列表
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }，编号 { $selector }。读 { $read }，写 { $write }。范围 { $minimum } 至 { $maximum } { remote-unit.tts }，小数 { $places } 位。
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = 编号 { $selector }，选项 { $value }。
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = 没有更多{ $catalog ->
        [capabilities] 设置
        [memories] 存储信道
       *[scans] 扫描列表
        }.
    .morse = JIESHU { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = 命令宏已停止
    .tts = 命令宏已停止
    .morse = MINGLING HONG YI TINGZHI

phone-authentication =
    .text = { $state ->
        [login] 输入语音信箱号码后按井号键
        [password] 输入密码后按井号键
        [authenticated] 语音信箱验证成功
        [unavailable] 所请求的操作不可用
        [failed] 命令失败
       *[retry] 登录失败。输入语音信箱号码后按井号键
        }
    .tts = { $state ->
        [login] 输入您的语音信箱号码后按井号键
        [password] 输入您的访问码后按井号键
        [authenticated] 语音信箱验证成功
        [unavailable] 所请求的操作不可用
        [failed] 命令失败
       *[retry] 登录失败。输入语音信箱号码后按井号键
        }
    .morse = { $state ->
        [login] XINXIANG HAOMA JINGHAO
        [password] MIMA JINGHAO
        [authenticated] YANZHENG CHENGGONG
        [unavailable] WUFA CAOZUO
        [failed] MINGLING SHIBAI
       *[retry] DENGLU SHIBAI XINXIANG HAOMA JINGHAO
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] 所请求的操作不可用
        [muted] 已静音
        [unmuted] 已取消静音
        [failed] 命令失败
       *[completed] 命令已完成
        }
    .morse = { $result ->
        [unavailable] WUFA CAOZUO
        [muted] JINGYIN
        [unmuted] QUXIAO JINGYIN
        [failed] MINGLING SHIBAI
       *[completed] MINGLING WANCHENG
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] 线路正忙。
        [unanswered] 无人接听。
        [declined] 对方拒接。
       *[failed] 无法接通。
        }
    .morse = TONGHUA SHIBAI

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] 输入语音信箱号码后按 { $terminator }。
        [pin] 输入访问码后按 { $terminator }。{ voice-menu-back.tts }
        [retry] 登录失败。输入语音信箱号码后按 { $terminator }。
        [menu] { $voice ->
                [shown] 收听按一，留言按二。
               *[hidden] { "" }
            } { $phone ->
                [shown] 电话接入电台请按三。
               *[hidden] { "" }
            } { $announcement ->
                [shown] 公告按四。
               *[hidden] { "" }
            } 选好后按 { $terminator }。
        [folders] 收件箱按一，已保存按二。{ voice-menu-back.tts }
        [inbox] 播放按一，跳过按二，保存按三，删除按四。{ voice-menu-back.tts }
        [empty] 没有更多留言。{ voice-menu-back.tts }
        [destination] 输入收件人信箱号码后按 { $terminator }。{ voice-menu-back.tts }
        [record-rf] 按住发射键录音，松开结束。{ voice-menu-back.tts }
        [record-phone] 提示音后录音。按 { $terminator }结束。{ voice-menu-back.tts }
        [review] 录音完成。播放按一，重录按二，{ $review_action ->
                [send] 发送按三
               *[save] 保存按三
            }. { voice-menu-back.tts }
        [saved] 已保存。
        [full] 留言存储已满。
        [interval] 输入间隔分钟数后按 { $terminator }。{ voice-menu-back.tts }
        [announcement] 新公告按零，浏览现有公告按一。{ voice-menu-back.tts }
       *[unavailable] 所请求的操作不可用。
        }
    .morse = { $state ->
        [mailbox] XINXIANG HAOMA ZAI AN { $terminator }
        [pin] FANGWEN MA ZAI AN { $terminator } { voice-menu-back.morse }
        [retry] DENGLU SHIBAI XINXIANG HAOMA ZAI AN { $terminator }
        [menu] { $voice ->
                [shown] SHOUTING 1 LIUYAN 2
               *[hidden] { "" }
            } { $phone ->
                [shown] DIANHUA JIERU DIANTAI 3
               *[hidden] { "" }
            } { $announcement ->
                [shown] GONGGAO 4
               *[hidden] { "" }
            } XUANZE HOU AN { $terminator }
        [folders] SHOUJIANXIANG 1 YI BAOCUN 2 { voice-menu-back.morse }
        [inbox] BOFANG 1 TIAOGUO 2 BAOCUN 3 SHANCHU 4 { voice-menu-back.morse }
        [empty] MEIYOU GENG DUO LIUYAN { voice-menu-back.morse }
        [destination] SHOUJIANREN XINXIANG HAOMA ZAI AN { $terminator } { voice-menu-back.morse }
        [record-rf] ANZHU PTT LUYIN SONGKAI JIESHU { voice-menu-back.morse }
        [record-phone] TISHI YIN HOU LUYIN AN { $terminator } JIESHU { voice-menu-back.morse }
        [review] LUYIN WANBI BOFANG 1 CHONGLU 2 { $review_action ->
                [send] FASONG 3
               *[save] BAOCUN 3
            }. { voice-menu-back.morse }
        [saved] YI BAOCUN
        [full] LIUYAN KONGJIAN YI MAN
        [interval] JIANGE FENZHONG ZAI AN { $terminator } { voice-menu-back.morse }
        [announcement] XIN GONGGAO 0 JIYOU GONGGAO 1 { voice-menu-back.morse }
       *[unavailable] WUFA CAOZUO
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = 返回请按 { $back }、零，再按 { $terminator }。
    .morse = FANHUI AN { $back } 0 { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } 有一条新留言。
       *[other] { $callsign } 有 { $count } 条新留言。
        }
    .morse = { $count ->
        [one] { $callsign } YOU YI TIAO XIN LIUYAN
       *[other] { $callsign } YOU { $count } TIAO XIN LIUYAN
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }。下一条按一，间隔按二，重录按三。{ voice-menu-back.tts }
    .morse = { $name } XIAYI TIAO 1 JIANGE 2 CHONGLU 3 { voice-menu-back.morse }
