<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE TS>
<TS version="2.1" language="zh_CN">
    <context>
        <name>AboutDialog</name>
        <message>
            <source>Lenovo Legion Linux Toolkit</source>
            <translation>联想拯救者工具箱 Linux 版</translation>
        </message>
        <message>
            <source>Version %1</source>
            <translation>版本 %1</translation>
        </message>
        <message>
            <source>Unofficial control application for Lenovo Legion notebooks on Linux</source>
            <translation>面向 Linux 的联想拯救者笔记本控制与调校工具箱（非官方增强分支）</translation>
        </message>
        <message>
            <source>What it does</source>
            <translation>核心功能</translation>
        </message>
        <message>
            <source>Power profiles</source>
            <translation>性能模式</translation>
        </message>
        <message>
            <source>Power limits</source>
            <translation>功耗墙与偏移</translation>
        </message>
        <message>
            <source>Fan curve</source>
            <translation>风扇曲线</translation>
        </message>
        <message>
            <source>CPU control</source>
            <translation>分核/分 CCD 控制</translation>
        </message>
        <message>
            <source>CPU and GPU frequencies</source>
            <translation>CPU 与 GPU 调频</translation>
        </message>
        <message>
            <source>Undervolt</source>
            <translation>降压偏移</translation>
        </message>
        <message>
            <source>NVIDIA GPU</source>
            <translation>NVIDIA 显卡</translation>
        </message>
        <message>
            <source>RGB keyboard</source>
            <translation>RGB 键盘灯效</translation>
        </message>
        <message>
            <source>Power assistant</source>
            <translation>功耗诊断助手</translation>
        </message>
        <message>
            <source>HW monitoring</source>
            <translation>实时监控</translation>
        </message>
        <message>
            <source>Battery</source>
            <translation>电池</translation>
        </message>
        <message>
            <source>Profiles</source>
            <translation>配置方案</translation>
        </message>
        <message>
            <source>Tested on</source>
            <translation>适配与测试机型</translation>
        </message>
        <message>
            <source>Feedback from other notebooks is welcome – please attach the diagnostics (below) to an issue.</source>
            <translation>欢迎其他机型用户反馈——提交 Issue 时请附上诊断报告（见下方）。</translation>
        </message>
        <message>
            <source>Diagnostics</source>
            <translation>诊断信息导出</translation>
        </message>
        <message>
            <source>Exporting…</source>
            <translation>正在导出…</translation>
        </message>
        <message>
            <source>Export Diagnostics…</source>
            <translation>导出诊断压缩包…</translation>
        </message>
        <message>
            <source>Export Diagnostics
One archive (.tar.gz) to attach to a bug report: the logs of the application and of the daemon, the settings and the profiles, the state of all settings, the data the kernel module read from the firmware, dmesg, the journal, the kernel modules, the PCI devices and the CPU frequencies.

The serial numbers, the UUID, the host name and the user name are replaced by ***.</source>
            <translation>导出诊断信息
生成一份 .tar.gz 压缩包用于反馈问题：包含应用和守护进程日志、配置方案、内核模块读取的固件状态、dmesg、journal、PCI 设备及 CPU 频率信息。

序列号、UUID、主机名和用户名均会自动脱敏替换为 ***。</translation>
        </message>
        <message>
            <source>Include firmware tables (ACPI, WMI)</source>
            <translation>包含固件表（ACPI、WMI）</translation>
        </message>
        <message>
            <source>Firmware tables
The ACPI tables (DSDT, SSDT, …) and the descriptions of the WMI interfaces of the BIOS: they show how the firmware of the notebook works, needed for a new model or an older firmware. The tables with the Windows license (MSDM, SLIC) are never included.</source>
            <translation>固件表
包含 ACPI 表（DSDT、SSDT 等）与 BIOS 的 WMI 接口描述，用于分析本机固件工作方式（适配新机型或旧版固件时很有用）。绝不会包含 Windows 许可证表（MSDM、SLIC）。</translation>
        </message>
        <message>
            <source>Open the folder</source>
            <translation>打开所在文件夹</translation>
        </message>
        <message>
            <source>License</source>
            <translation>开源许可</translation>
        </message>
        <message>
            <source>© Jaroslav Bolek · GPL-2.0 · This program comes with absolutely no warranty.
This project is not affiliated with Lenovo in any way.</source>
            <translation>© Jaroslav Bolek · GPL-2.0 协议 · 本软件按现状提供，不附带任何担保。
本项目与联想集团无任何官方隶属关系。</translation>
        </message>
        <message>
            <source>Report a Bug</source>
            <translation>反馈问题</translation>
        </message>
        <message>
            <source>Close</source>
            <translation>关闭</translation>
        </message>
    </context>
    <context>
        <name>Advisor</name>
        <message>
            <source>1 conflict</source>
            <translation>1 个冲突</translation>
        </message>
        <message>
            <source>%1 conflicts</source>
            <translation>%1 个冲突</translation>
        </message>
        <message>
            <source>1 warning</source>
            <translation>1 条警告</translation>
        </message>
        <message>
            <source>%1 warnings</source>
            <translation>%1 条警告</translation>
        </message>
        <message>
            <source>1 note</source>
            <translation>1 条提示</translation>
        </message>
        <message>
            <source>%1 notes</source>
            <translation>%1 条提示</translation>
        </message>
        <message>
            <source>No problems found in the settings</source>
            <translation>当前配置未发现问题</translation>
        </message>
        <message>
            <source>%1 caused by changes not applied yet</source>
            <translation>%1 项由尚未应用的更改引起</translation>
        </message>
        <message>
            <source>%1 fixed by changes not applied yet</source>
            <translation>%1 项将由尚未应用的更改修复</translation>
        </message>
        <message>
            <source>On</source>
            <translation>开启</translation>
        </message>
        <message>
            <source>Off</source>
            <translation>关闭</translation>
        </message>
        <message>
            <source>above %1</source>
            <translation>高于%1</translation>
        </message>
        <message>
            <source>below %1</source>
            <translation>低于%1</translation>
        </message>
        <message>
            <source>Heavy work on the CPU: compiling, rendering, encoding, simulations.</source>
            <translation>适合 CPU 重负载场景：代码编译、渲染、视频编码与科学仿真。</translation>
        </message>
        <message>
            <source>Quiet everyday work: office, web, video; low noise and heat.</source>
            <translation>适合安静日常使用：办公、网页浏览与影音播放，低噪音、低发热。</translation>
        </message>
        <message>
            <source>Everyday work and lighter demanding tasks with a moderate noise.</source>
            <translation>适合日常办公与轻中度负载任务，风扇噪音适中。</translation>
        </message>
        <message>
            <source>Gaming and heavy work loading the CPU and the GPU together; the most noise and heat.</source>
            <translation>适合大型游戏及 CPU+GPU 双重高负载任务；性能最强，但噪音与发热最高。</translation>
        </message>
        <message>
            <source>Work on the CPU (compiling, rendering, encoding); games are limited by the GPU.</source>
            <translation>适合 CPU 密集型任务（编译、渲染、编码）；游戏性能会受限于 GPU 功耗。</translation>
        </message>
        <message>
            <source>Games and GPU computing limited by the GPU; CPU heavy tasks and CPU bound games are slower.</source>
            <translation>适合偏重 GPU 的游戏与显卡计算；CPU 重负载及吃 CPU 的游戏表现会偏慢。</translation>
        </message>
        <message>
            <source>Gaming with a balanced CPU; good for most games with less heat of the CPU.</source>
            <translation>适合大多数游戏，CPU 保持均衡释放，发热与温度控制更佳。</translation>
        </message>
        <message>
            <source>Quiet everyday work: office, web, video; low noise and heat, not for games.</source>
            <translation>适合安静日常使用：办公、网页浏览与影音播放，低噪音低发热，不适合游戏。</translation>
        </message>
        <message>
            <source>Everyday work and light games with a moderate noise.</source>
            <translation>适合日常使用与轻度游戏，噪音与发热较为均衡。</translation>
        </message>
        <message>
            <source>On the battery the firmware lowers the power, the result is lower than the limits say.</source>
            <translation>电池供电时固件会自动压低功耗，实际表现会低于上方功耗墙数值。</translation>
        </message>
        <message>
            <source>The turbo / boost is off: the CPU does not use its power limits for short tasks.</source>
            <translation>睿频 / 加速（Turbo / Boost）已关闭：短时任务下 CPU 无法吃满功耗上限。</translation>
        </message>
        <message>
            <source>%1 threads are disabled: multi-threaded work is slower.</source>
            <translation>已禁用 %1 个线程：多线程任务性能会下降。</translation>
        </message>
        <message>
            <source>the battery (the firmware lowers the power)</source>
            <translation>电池供电（固件自动限制功耗）</translation>
        </message>
        <message>
            <source>the low wattage power adapter (the firmware lowers the power)</source>
            <translation>小功率电源适配器（固件自动限制功耗）</translation>
        </message>
        <message>
            <source>Highest frequency</source>
            <translation>最高频率</translation>
        </message>
        <message>
            <source>up to %1</source>
            <translation>最高 %1</translation>
        </message>
        <message>
            <source>the Max frequency of the threads (CPU Freq Control)</source>
            <translation>线程最大频率限制（CPU 频率控制）</translation>
        </message>
        <message>
            <source>the turbo / boost switched off</source>
            <translation>睿频 / 加速（Turbo / Boost）已关闭</translation>
        </message>
        <message>
            <source>the MAX Performance limit (%1 %)</source>
            <translation>最大性能上限（%1%）</translation>
        </message>
        <message>
            <source>The hardware can reach %1</source>
            <translation>硬件最高可达 %1</translation>
        </message>
        <message>
            <source>Threads</source>
            <translation>在线线程</translation>
        </message>
        <message>
            <source>all %1</source>
            <translation>全部 %1 个</translation>
        </message>
        <message>
            <source>%1 of %2</source>
            <translation>%1 / %2</translation>
        </message>
        <message>
            <source>%1 disabled threads (CPU Control)</source>
            <translation>已禁用 %1 个线程（CPU 核心控制）</translation>
        </message>
        <message>
            <source>SMT (Hyper-Threading) is off</source>
            <translation>SMT（超线程）已关闭</translation>
        </message>
        <message>
            <source>Sustained power</source>
            <translation>持续功耗（长时）</translation>
        </message>
        <message>
            <source>CPU %1 sustained</source>
            <translation>CPU 持续 %1</translation>
        </message>
        <message>
            <source>the Short Term power limit</source>
            <translation>短时功耗上限（PL2 / Slow PPT）</translation>
        </message>
        <message>
            <source>While the GPU is loaded as well: %1 (Cross Loading limit)</source>
            <translation>双烤/GPU 同时负载时：%1（交叉负载功耗墙）</translation>
        </message>
        <message>
            <source>Short term power</source>
            <translation>短时功耗</translation>
        </message>
        <message>
            <source>the Peak power limit</source>
            <translation>峰值功耗上限（Peak / Fast PPT）</translation>
        </message>
        <message>
            <source>Throttling temperature</source>
            <translation>温控降频阈值</translation>
        </message>
        <message>
            <source>the TCC offset (TjMax %1 °C - %2 °C)</source>
            <translation>TCC 温度偏移（TjMax %1 °C - %2 °C）</translation>
        </message>
        <message>
            <source>Measured</source>
            <translation>实测统计</translation>
        </message>
        <message>
            <source>dGPU awake, 10 min</source>
            <translation>独显唤醒占比（10 分钟）</translation>
        </message>
        <message>
            <source>collecting…</source>
            <translation>采集中…</translation>
        </message>
        <message>
            <source>No samples yet, the daemon is collecting</source>
            <translation>暂无样本，守护进程正在采集中</translation>
        </message>
        <message>
            <source>%1 % of the time</source>
            <translation>占 %1% 时间</translation>
        </message>
        <message>
            <source>Powered down (runtime power management works)</source>
            <translation>已休眠断电（运行时电源管理工作正常）</translation>
        </message>
        <message>
            <source>Collected for %1 s</source>
            <translation>已采集 %1 秒</translation>
        </message>
        <message>
            <source>dGPU power, last minute</source>
            <translation>独显功耗（最近 1 分钟）</translation>
        </message>
        <message>
            <source>not measured</source>
            <translation>未采样</translation>
        </message>
        <message>
            <source>Measured only while the GPU is awake and the application runs (NVML is not opened for it, it would keep the GPU awake)</source>
            <translation>仅在独显已唤醒且客户端运行时采样（不会主动打开 NVML，以免阻止独显休眠）</translation>
        </message>
        <message>
            <source>avg %1, max %2</source>
            <translation>均值 %1，峰值 %2</translation>
        </message>
        <message>
            <source>Clocks limited by %1 for %2 % of the time</source>
            <translation>频率有 %2% 时间受限于 %1</translation>
        </message>
        <message>
            <source>Clocks not limited</source>
            <translation>频率未受限</translation>
        </message>
        <message>
            <source>Highest power</source>
            <translation>最高功耗</translation>
        </message>
        <message>
            <source>GPU %1</source>
            <translation>GPU %1</translation>
        </message>
        <message>
            <source>TGP %1 + Dynamic Boost %2 (when the CPU does not need it)</source>
            <translation>基础 TGP %1 + 动态加速 %2（CPU 富余时分配给 GPU）</translation>
        </message>
        <message>
            <source>Temperature limit</source>
            <translation>温度上限</translation>
        </message>
        <message>
            <source>CPU power, last minute</source>
            <translation>CPU 功耗（最近 1 分钟）</translation>
        </message>
        <message>
            <source>avg %1</source>
            <translation>均值 %1</translation>
        </message>
        <message>
            <source>Sustained limit %1</source>
            <translation>持续功耗上限 %1</translation>
        </message>
        <message>
            <source>Core</source>
            <translation>核心</translation>
        </message>
        <message>
            <source>CPUs</source>
            <translation>逻辑线程</translation>
        </message>
        <message>
            <source>Throttle events</source>
            <translation>降频次数</translation>
        </message>
        <message>
            <source>Throttled ms</source>
            <translation>降频时长 (ms)</translation>
        </message>
        <message>
            <source>Max °C</source>
            <translation>最高 °C</translation>
        </message>
        <message>
            <source>Avg °C</source>
            <translation>平均 °C</translation>
        </message>
        <message>
            <source>CPU thermal throttling, 10 min</source>
            <translation>CPU 温控降频（10 分钟）</translation>
        </message>
        <message>
            <source>%1 % at the limit</source>
            <translation>%1% 时间触达上限</translation>
        </message>
        <message>
            <source>not reported</source>
            <translation>硬件未上报</translation>
        </message>
        <message>
            <source>The CPU has no throttling counters (e.g. AMD). </source>
            <translation>该 CPU 未提供硬件降频计数器（如 AMD 平台）。</translation>
        </message>
        <message>
            <source>%1× the whole CPU (its temperature or the PROCHOT signal: the notebook tells the CPU to slow down, e.g. for a hot GPU or the power supply at its limit)</source>
            <translation>整颗 CPU 触发 %1 次（封装温度或 PROCHOT 信号：例如 GPU 过热或电源达上限时主板要求降频）</translation>
        </message>
        <message>
            <source>%1× single cores (short temperature peaks)</source>
            <translation>单核触发 %1 次（瞬时温度尖峰）</translation>
        </message>
        <message>
            <source>No short throttles · </source>
            <translation>无瞬时降频 · </translation>
        </message>
        <message>
            <source>Short throttles: %1 · </source>
            <translation>瞬时降频：%1 · </translation>
        </message>
        <message>
            <source>Temperature up to %1 °C</source>
            <translation>最高温度 %1 °C</translation>
        </message>
        <message>
            <source>, average %1 °C</source>
            <translation>，平均 %1 °C</translation>
        </message>
        <message>
            <source>throttles at %1 °C</source>
            <translation>降频阈值 %1 °C</translation>
        </message>
        <message>
            <source>collected for %1 s</source>
            <translation>已采集 %1 秒</translation>
        </message>
        <message>
            <source>iGPU throttling, 10 min</source>
            <translation>核显降频（10 分钟）</translation>
        </message>
        <message>
            <source>iGPU idle</source>
            <translation>核显空闲</translation>
        </message>
        <message>
            <source>Measured only while the integrated GPU works (graphics, video on the iGPU)</source>
            <translation>仅在核显处于工作状态时统计（如核显图形渲染或视频解码）</translation>
        </message>
        <message>
            <source>none</source>
            <translation>无</translation>
        </message>
        <message>
            <source>The iGPU worked %1 s</source>
            <translation>核显已工作 %1 秒</translation>
        </message>
        <message>
            <source>%1 % of its work</source>
            <translation>占工作时间的 %1%</translation>
        </message>
        <message>
            <source>Most often by %1 · the iGPU worked %2 s</source>
            <translation>最常见原因为 %1 · 核显工作 %2 秒</translation>
        </message>
        <message>
            <source>Quiet</source>
            <translation>安静模式</translation>
        </message>
        <message>
            <source>Balanced</source>
            <translation>均衡模式</translation>
        </message>
        <message>
            <source>Performance</source>
            <translation>野兽模式</translation>
        </message>
        <message>
            <source>Extreme</source>
            <translation>极速模式</translation>
        </message>
        <message>
            <source>Custom</source>
            <translation>自定义模式</translation>
        </message>
        <message>
            <source>Unknown</source>
            <translation>未知模式</translation>
        </message>
        <message>
            <source>PCIe power saving is off on the battery</source>
            <translation>电池供电下未开启 PCIe 节能</translation>
        </message>
        <message>
            <source>The PCIe ASPM policy is performance: the links of the GPU, the disk and the Wi-Fi never go to their low power states, which costs battery time.</source>
            <translation>当前 PCIe ASPM 策略为 performance：GPU、固态硬盘与无线网卡链路无法进入低功耗状态，会显著缩短续航。</translation>
        </message>
        <message>
            <source>Use the default policy (the setting of the BIOS) or powersave on the battery.</source>
            <translation>电池供电时建议改用 default（跟随 BIOS 默认）或 powersave 策略。</translation>
        </message>
        <message>
            <source>Set the PCIe ASPM policy to default</source>
            <translation>将 PCIe ASPM 策略设为 default</translation>
        </message>
        <message>
            <source>The discrete GPU never powers down</source>
            <translation>独立显卡空闲时不会断电休眠</translation>
        </message>
        <message>
            <source>The runtime power management of the discrete GPU is off: the GPU stays powered also when no application uses it, which costs 5 - 15 W on the battery.</source>
            <translation>独显运行时电源管理已关闭：即使无程序调用独显也会持续通电，电池供电时会额外消耗 5–15 W。</translation>
        </message>
        <message>
            <source>Switch on Power down when idle.</source>
            <translation>请开启“空闲时自动断电”。</translation>
        </message>
        <message>
            <source>Switch on Power down when idle</source>
            <translation>开启“空闲时自动断电”</translation>
        </message>
        <message>
            <source>Only the discrete GPU is used on the battery</source>
            <translation>电池供电下正在使用独显直连模式</translation>
        </message>
        <message>
            <source>In the dGPU only mode the discrete GPU drives the display all the time, the battery time is much shorter than in the hybrid mode.</source>
            <translation>独显直连模式下屏幕全程由独显驱动，续航会远短于混合输出模式。</translation>
        </message>
        <message>
            <source>Use the Hybrid mode for the battery (the change needs a restart).</source>
            <translation>需要续航时请切换为混合输出模式（修改显卡模式需重启生效）。</translation>
        </message>
        <message>
            <source>The minimal frequency of the integrated GPU is raised</source>
            <translation>核显最低频率被抬高</translation>
        </message>
        <message>
            <source>integrated GPU</source>
            <translation>核显</translation>
        </message>
        <message>
            <source>The minimal uncore frequency is raised</source>
            <translation>Uncore 最低频率被抬高</translation>
        </message>
        <message>
            <source>uncore (ring bus, cache, memory controller)</source>
            <translation>Uncore（环形总线、缓存与内存控制器）</translation>
        </message>
        <message>
            <source>The %1 does not go below %2 MHz (the hardware can %3 MHz), which costs some battery time in idle.</source>
            <translation>%1 最低频率不会低于 %2 MHz（硬件最低支持 %3 MHz），待机时会增加额外电池功耗。</translation>
        </message>
        <message>
            <source>Set the minimal frequency to %1 MHz on the battery.</source>
            <translation>电池供电时建议将最低频率设为 %1 MHz。</translation>
        </message>
        <message>
            <source>Set the minimal frequency to %1 MHz</source>
            <translation>将最低频率设为 %1 MHz</translation>
        </message>
        <message>
            <source>The battery charges to about 80 % only</source>
            <translation>电池养护模式已开启（充电上限约 80%）</translation>
        </message>
        <message>
            <source>The battery conservation mode is on: it extends the life of the battery when the notebook is mostly on the charger, but the battery is never full.</source>
            <translation>当前已开启电池养护模式：长期插电使用时可有效延缓电池老化，但电量不会充至 100%。</translation>
        </message>
        <message>
            <source>Switch it off before you need the full battery (a trip), then on again.</source>
            <translation>外出需要满电续航前可临时关闭，日常插电时再重新开启即可。</translation>
        </message>
        <message>
            <source>Switch off the battery conservation mode</source>
            <translation>关闭电池养护模式</translation>
        </message>
        <message>
            <source> In the %1 mode the power limits are not used, the notebook gives less performance than it could.</source>
            <translation> 在%1下无法发挥完整功耗上限，整机性能会低于应有水平。</translation>
        </message>
        <message>
            <source> It saves power and heat.</source>
            <translation> 这有助于降低功耗和发热。</translation>
        </message>
        <message>
            <source>Turbo Boost is disabled</source>
            <translation>睿频加速（Turbo Boost）已禁用</translation>
        </message>
        <message>
            <source>The CPU runs at most at its base frequency.</source>
            <translation>CPU 最高仅能运行在基础频率。</translation>
        </message>
        <message>
            <source>Enable the turbo (Disable Turbo off) for the full performance.</source>
            <translation>如需完整性能，请开启睿频（关闭“禁用睿频”）。</translation>
        </message>
        <message>
            <source>Enable the turbo</source>
            <translation>开启睿频</translation>
        </message>
        <message>
            <source>Maximal CPU performance is limited</source>
            <translation>CPU 最大性能百分比受限</translation>
        </message>
        <message>
            <source>The maximal performance of the CPU is limited to %1 % of its highest frequency.</source>
            <translation>CPU 最大性能被限制在最高频率的 %1%。</translation>
        </message>
        <message>
            <source>Set the MAX Performance limit to 100 % for the full performance.</source>
            <translation>如需完整性能，请将最大性能上限设为 100%。</translation>
        </message>
        <message>
            <source>Set the MAX Performance limit to 100 %</source>
            <translation>将最大性能上限设为 100%</translation>
        </message>
        <message>
            <source>Precision Boost is disabled</source>
            <translation>精准加速（Precision Boost）已禁用</translation>
        </message>
        <message>
            <source>Enable the Boost for the full performance.</source>
            <translation>如需完整性能，请开启 Boost 加速。</translation>
        </message>
        <message>
            <source>Enable the Boost</source>
            <translation>开启 Boost 加速</translation>
        </message>
        <message>
            <source>The energy preference saves power in a high power mode</source>
            <translation>高功耗模式下能效偏好（EPP）偏节能</translation>
        </message>
        <message>
            <source>The energy performance preference is %1: the CPU raises its frequency slowly and stays lower, the %2 mode does not give its performance.</source>
            <translation>当前能效偏好（EPP）为 %1：CPU 升频较慢且频率偏低，%2无法发挥全部性能。</translation>
        </message>
        <message>
            <source>Use balance_performance (or performance for the fastest response).</source>
            <translation>建议改为 balance_performance（或设为 performance 获取最快响应；若你主动为副 CCD 做了节能调优，可点“忽略”）。</translation>
        </message>
        <message>
            <source>Set the energy performance preference to balance_performance</source>
            <translation>将能效偏好（EPP）设为 balance_performance</translation>
        </message>
        <message>
            <source>The energy preference is performance on the battery</source>
            <translation>电池供电下能效偏好（EPP）设为 performance</translation>
        </message>
        <message>
            <source>The CPU runs at high frequencies also for light work, which shortens the battery time and warms the notebook.</source>
            <translation>轻负载时 CPU 也会维持高频运行，会明显缩短续航并增加发热。</translation>
        </message>
        <message>
            <source>Use balance_power (or default) on the battery.</source>
            <translation>电池供电时建议使用 balance_power（或 default）。</translation>
        </message>
        <message>
            <source>Set the energy performance preference to balance_power</source>
            <translation>将能效偏好（EPP）设为 balance_power</translation>
        </message>
        <message>
            <source>The fans run at the full speed</source>
            <translation>风扇处于全速运转状态</translation>
        </message>
        <message>
            <source>Fan full speed is on: the best cooling, but the most noise all the time.</source>
            <translation>风扇全速模式已开启：散热能力最强，但风扇会持续保持最大噪音。</translation>
        </message>
        <message>
            <source>Switch it off when you do not need the maximal cooling, the fan curve then controls the fans.</source>
            <translation>不需要极限散热时可关闭全速模式，恢复由风扇曲线自动控速。</translation>
        </message>
        <message>
            <source>Switch off Fan full speed</source>
            <translation>关闭风扇全速模式</translation>
        </message>
        <message>
            <source>point %1 (%2, minimum %3)</source>
            <translation>第 %1 点（当前 %2，固件下限 %3）</translation>
        </message>
        <message>
            <source>The fan curve is below the minimum of the firmware</source>
            <translation>风扇曲线低于固件允许下限</translation>
        </message>
        <message>
            <source>Some points are lower than the firmware allows: %1. The embedded controller does not check it, the fans then stay at the minimal speed also under a high load.</source>
            <translation>以下档位低于固件最低要求：%1。嵌入式控制器（EC）不会自动校验，可能导致高负载时风扇卡在最低转速不提速。</translation>
        </message>
        <message>
            <source>Raise the points at least to the minimum of the firmware.</source>
            <translation>请将这些档位至少提高到固件允许的最低值。</translation>
        </message>
        <message>
            <source>Raise the points to the minimum of the firmware</source>
            <translation>将低于下限的档位提升至固件最低值</translation>
        </message>
        <message>
            <source>The fan curve is too low for the power limits</source>
            <translation>风扇曲线偏低，与当前高功耗墙不匹配</translation>
        </message>
        <message>
            <source>The CPU may take %1 W for a long time (the Performance mode has %2 W), but the upper part of the fan curve is lowered. The fans react late, the CPU reaches its temperature limit and throttles, so the high limits do not give more performance.</source>
            <translation>CPU 持续功耗上限高达 %1 W（野兽模式默认为 %2 W），但风扇曲线高档位被调低。风扇响应滞后会导致 CPU 迅速撞温度墙降频，高功耗墙反而无法带来更高性能。</translation>
        </message>
        <message>
            <source>Raise the points 6 - 10 at least to the default curve, or lower the power limits.</source>
            <translation>建议将第 6–10 档至少恢复到默认曲线，或适当调低功耗上限。</translation>
        </message>
        <message>
            <source>Raise the points 6 - 10 to the default curve</source>
            <translation>将风扇曲线第 6–10 档恢复至默认曲线</translation>
        </message>
        <message>
            <source>The power adapter limits the performance</source>
            <translation>电源适配器功率不足，限制了性能释放</translation>
        </message>
        <message>
            <source>A low wattage power adapter is connected (e.g. USB-C or a smaller adapter). The firmware limits the power of the CPU and GPU, so the %1 mode does not reach its power limits.</source>
            <translation>当前连接的是小功率适配器（如 USB-C PD 或小瓦数电源）。固件会自动限制 CPU 与 GPU 功耗，因此%1无法达到设定功耗墙。</translation>
        </message>
        <message>
            <source>Connect the original power adapter of the notebook for the full performance. With this adapter the Balanced mode gives about the same performance with less heat.</source>
            <translation>如需满血性能请接入原装大功率电源；使用当前电源时，均衡模式即可提供接近的性能且发热更低。</translation>
        </message>
        <message>
            <source>The discrete GPU is kept awake on the battery</source>
            <translation>电池供电下独立显卡持续处于唤醒状态</translation>
        </message>
        <message>
            <source>In the last 10 minutes the discrete GPU was awake for %1 % of the time on the battery, which costs 5 - 15 W. An application running on it (a browser, a game launcher, a monitoring tool) or switched off runtime power management keeps it awake.</source>
            <translation>过去 10 分钟内，电池供电时独显有 %1% 的时间处于唤醒状态，会额外消耗 5–15 W。通常是有程序占用了独显（浏览器、游戏启动器、监控工具等）或关闭了运行时电源管理所致。</translation>
        </message>
        <message>
            <source>Check which applications use the GPU (nvidia-smi) and close them, or start them on the integrated GPU; Power down when idle must be on.</source>
            <translation>请用 nvidia-smi 检查占用独显的进程并将其关闭或改用核显运行；同时确保“空闲时自动断电”已开启。</translation>
        </message>
        <message>
            <source>The discrete GPU runs at its power limit</source>
            <translation>独立显卡持续触达功耗上限</translation>
        </message>
        <message>
            <source>In the last 10 minutes the clocks of the GPU were limited by its power cap for %1 % of the measured time%2: the power limit, not the temperature, sets its performance.</source>
            <translation>过去 10 分钟的采样中，独显有 %1% 的时间受功耗墙限制%2：当前决定显卡性能的是功耗上限而非温度。</translation>
        </message>
        <message>
            <source>For more GPU performance use a mode with a higher TGP, or raise the Configurable TGP in the Custom mode.</source>
            <translation>如需更高显卡性能，请切换至更高 TGP 的模式，或在自定义模式中提高可配置 TGP。</translation>
        </message>
        <message>
            <source>The CPU throttles at the temperature lowered by the TCC offset</source>
            <translation>CPU 因 TCC 温度偏移触发温控降频</translation>
        </message>
        <message>
            <source>In the last 10 minutes the CPU was throttled for %1 % of the time, its average power was %2 W of the sustained limit %3 W. The TCC offset %4 °C makes it throttle already at %5 °C (TjMax %6 °C).</source>
            <translation>过去 10 分钟内 CPU 有 %1% 时间处于降频状态，平均功耗为 %2 W（持续功耗墙 %3 W）。当前 TCC 偏移为 %4 °C，导致在 %5 °C 即提前降频（TjMax %6 °C）。</translation>
        </message>
        <message>
            <source>If you want a cooler notebook, this is the expected result (a lower sustained limit gives the same with steadier clocks). For the full performance lower the TCC offset.</source>
            <translation>如果你刻意追求更低机身温度，这是符合预期的（适当降低持续功耗墙也能达到类似效果且频率更稳）；如需满血性能请调小 TCC 偏移。</translation>
        </message>
        <message>
            <source>Set the TCC offset to 0 °C</source>
            <translation>将 TCC 温度偏移设为 0 °C</translation>
        </message>
        <message>
            <source>The CPU throttles by the temperature below its power limit</source>
            <translation>CPU 尚未吃满功耗墙即发生高温降频</translation>
        </message>
        <message>
            <source>In the last 10 minutes the CPU was throttled by the temperature for %1 % of the time, its average power was %2 W of the sustained limit %3 W. The cooling, not the limit, sets the performance: the higher limit only gives more heat.</source>
            <translation>过去 10 分钟内 CPU 有 %1% 时间发生温控降频，平均功耗仅 %2 W（远低于持续功耗墙 %3 W）。当前瓶颈在散热而非功耗墙，继续拉高功耗上限只会徒增发热。</translation>
        </message>
        <message>
            <source>Raise the upper part of the fan curve, or lower the sustained limit near the measured power (less heat and noise for the same performance). Check also the cooler (dust, a hard surface under the notebook).</source>
            <translation>建议拉高风扇曲线高档位转速，或将持续功耗上限下调至接近实测功耗（性能不变且更安静凉爽）；同时检查散热风道（清灰、垫高进风）。</translation>
        </message>
        <message>
            <source>Use a mode with a higher fan speed, or the Custom mode with a higher fan curve. Check also the cooler (dust, a hard surface under the notebook).</source>
            <translation>建议切换到风扇转速更高的性能模式，或在自定义模式中提高风扇曲线；同时检查散热风道（清灰、避免堵塞进风口）。</translation>
        </message>
        <message>
            <source>The integrated GPU is limited by the power budget</source>
            <translation>核显受封装总功耗预算限制</translation>
        </message>
        <message>
            <source>In the last 10 minutes the integrated GPU was limited by PL1 for %1 % of the time it worked: it shares the power limit of the package with the CPU cores.</source>
            <translation>过去 10 分钟内核显工作时有 %1% 的时间受限于 PL1：核显与 CPU 核心共享封装总功耗上限。</translation>
        </message>
        <message>
            <source>For graphics on the integrated GPU a higher sustained limit or a lower maximal frequency of the CPU leaves it more power; with the discrete GPU this does not matter.</source>
            <translation>若主要使用核显图形性能，提高持续功耗上限或适当限制 CPU 最高频率可为核显留出更多功耗；若使用独显则无需在意。</translation>
        </message>
        <message>
            <source>Short Term</source>
            <translation>短时</translation>
        </message>
        <message>
            <source>Long Term</source>
            <translation>持续（长时）</translation>
        </message>
        <message>
            <source>Peak</source>
            <translation>峰值</translation>
        </message>
        <message>
            <source>%1 power limit is below the %2 power limit</source>
            <translation>%1功耗上限低于%2功耗上限</translation>
        </message>
        <message>
            <source>The %1 power limit (%2 W) is lower than the %3 power limit (%4 W). The CPU never goes above %2 W, so the %3 limit is effectively %2 W.</source>
            <translation>%1功耗上限（%2 W）低于%3功耗上限（%4 W）。CPU 功耗永远不会超过 %2 W，导致%3上限实际上也被限制在 %2 W。</translation>
        </message>
        <message>
            <source>Set the %1 power limit at least to %2 W, or lower the %3 power limit if %4 W is what you want.</source>
            <translation>请将%1功耗上限至少设为 %2 W；如果你确实希望限制在 %4 W，则同步调低%3功耗上限。</translation>
        </message>
        <message>
            <source>Set the %1 power limit to %2 W</source>
            <translation>将%1功耗上限设为 %2 W</translation>
        </message>
    </context>
    <context>
        <name>AdvisorBanner</name>
        <message>
            <source>1 conflict</source>
            <translation>1 个冲突</translation>
        </message>
        <message>
            <source>%1 conflicts</source>
            <translation>%1 个冲突</translation>
        </message>
        <message>
            <source>1 warning</source>
            <translation>1 个警告</translation>
        </message>
        <message>
            <source>%1 warnings</source>
            <translation>%1 个警告</translation>
        </message>
        <message>
            <source>1 note</source>
            <translation>1 条提示</translation>
        </message>
        <message>
            <source>%1 notes</source>
            <translation>%1 条提示</translation>
        </message>
        <message>
            <source>No problems</source>
            <translation>运行正常</translation>
        </message>
        <message>
            <source>Power assistant</source>
            <translation>功耗诊断助手</translation>
        </message>
    </context>
    <context>
        <name>AdvisorPanel</name>
        <message>
            <source>Note</source>
            <translation>提示</translation>
        </message>
        <message>
            <source>Warning</source>
            <translation>警告</translation>
        </message>
        <message>
            <source>Conflict</source>
            <translation>冲突</translation>
        </message>
        <message>
            <source>Good for</source>
            <translation>适用场景评估</translation>
        </message>
        <message>
            <source>CPU like %1 · GPU like %2</source>
            <translation>CPU 相当于%1 · GPU 相当于%2</translation>
        </message>
        <message>
            <source>CPU like %1</source>
            <translation>CPU 相当于%1</translation>
        </message>
        <message>
            <source>The effective power limits compared with the default values of the modes of the firmware of this notebook</source>
            <translation>将当前实际生效的功耗上限与本机固件各预设模式的默认功耗档位进行对比</translation>
        </message>
        <message>
            <source>After Apply</source>
            <translation>应用后生效</translation>
        </message>
        <message>
            <source>Effective settings</source>
            <translation>当前有效配置</translation>
        </message>
        <message>
            <source>Measured</source>
            <translation>实测统计</translation>
        </message>
        <message>
            <source>What really happened, collected by the daemon every second (the last 10 minutes)</source>
            <translation>守护进程每秒采样的真实运行数据（保留最近 10 分钟）</translation>
        </message>
        <message>
            <source>Reset All Measured</source>
            <translation>重置全部统计</translation>
        </message>
        <message>
            <source>The daemon drops the collected statistics and starts again, e.g. before a new test</source>
            <translation>清空守护进程已采集的统计数据并重新开始统计（例如新一轮烤机/游戏测试前）</translation>
        </message>
        <message>
            <source>Findings</source>
            <translation>诊断结果</translation>
        </message>
        <message>
            <source>No problems found in the settings.</source>
            <translation>当前配置未发现冲突或异常。</translation>
        </message>
        <message>
            <source>Fixed by your changes</source>
            <translation>已由当前改动修复</translation>
        </message>
        <message>
            <source>Recommendation: </source>
            <translation>建议：</translation>
        </message>
        <message>
            <source>Help Me</source>
            <translation>一键修复</translation>
        </message>
        <message>
            <source>Shows what would be changed, nothing is changed without your confirmation</source>
            <translation>预览即将修改的参数，未经确认不会改动任何设置</translation>
        </message>
        <message>
            <source>Show</source>
            <translation>跳转查看</translation>
        </message>
        <message>
            <source>Ignore</source>
            <translation>忽略</translation>
        </message>
        <message>
            <source>Do not show this finding any more (Settings: Power assistant)</source>
            <translation>不再提示此项诊断（可在“设置 → 功耗诊断助手”中恢复）</translation>
        </message>
        <message>
            <source>Reset this measurement: the daemon starts to collect it again</source>
            <translation>重置此项实测统计，守护进程将重新开始采集</translation>
        </message>
        <message>
            <source>Limited by %1</source>
            <translation>受限于：%1</translation>
        </message>
        <message>
            <source>Details ▸</source>
            <translation>查看详情 ▸</translation>
        </message>
        <message>
            <source>Close</source>
            <translation>关闭</translation>
        </message>
    </context>
    <context>
        <name>ApplyBar</name>
        <message>
            <source>Preset</source>
            <translation>预设</translation>
        </message>
        <message>
            <source>Cancel</source>
            <translation>取消</translation>
        </message>
        <message>
            <source>Apply</source>
            <translation>应用</translation>
        </message>
    </context>
    <context>
        <name>BatteryIndicator</name>
        <message>
            <source>Low wattage adapter, </source>
            <translation>低功率电源，</translation>
        </message>
        <message>
            <source>No battery</source>
            <translation>未检测到电池</translation>
        </message>
        <message>
            <source>Charging, %1 to full</source>
            <translation>充电中，约 %1 充满</translation>
        </message>
        <message>
            <source>Charging</source>
            <translation>充电管理</translation>
        </message>
        <message>
            <source>Fully charged</source>
            <translation>已充满</translation>
        </message>
        <message>
            <source>Plugged in, not charging</source>
            <translation>已接通电源（未充电）</translation>
        </message>
        <message>
            <source>Battery low, </source>
            <translation>电量偏低，</translation>
        </message>
        <message>
            <source>%1 left</source>
            <translation>剩余约 %1</translation>
        </message>
        <message>
            <source>On battery</source>
            <translation>电池供电中</translation>
        </message>
        <message>
            <source>Unknown</source>
            <translation>未知</translation>
        </message>
        <message>
            <source>Battery</source>
            <translation>电池</translation>
        </message>
        <message>
            <source>Status</source>
            <translation>状态</translation>
        </message>
        <message>
            <source>Power source</source>
            <translation>供电来源</translation>
        </message>
        <message>
            <source>AC adapter (low wattage, performance limited)</source>
            <translation>交流电源（低功率，性能受限）</translation>
        </message>
        <message>
            <source>AC adapter</source>
            <translation>交流电源适配器</translation>
        </message>
        <message>
            <source>Energy</source>
            <translation>当前电量</translation>
        </message>
        <message>
            <source>Health</source>
            <translation>电池健康度</translation>
        </message>
        <message>
            <source>design</source>
            <translation>设计容量</translation>
        </message>
        <message>
            <source>Power</source>
            <translation>功耗</translation>
        </message>
        <message>
            <source>in</source>
            <translation>输入</translation>
        </message>
        <message>
            <source>out</source>
            <translation>输出</translation>
        </message>
        <message>
            <source>Voltage</source>
            <translation>电压</translation>
        </message>
        <message>
            <source>Cycles</source>
            <translation>循环次数</translation>
        </message>
        <message>
            <source>Level</source>
            <translation>电量等级</translation>
        </message>
        <message>
            <source>Technology</source>
            <translation>电池类型</translation>
        </message>
        <message>
            <source>Model</source>
            <translation>型号</translation>
        </message>
    </context>
    <context>
        <name>ConfirmDialog</name>
        <message>
            <source>OK</source>
            <translation>确定</translation>
        </message>
        <message>
            <source>Cancel</source>
            <translation>取消</translation>
        </message>
    </context>
    <context>
        <name>CpuControlPage</name>
        <message>
            <source>CPU Control</source>
            <translation>CPU 核心控制</translation>
        </message>
    </context>
    <context>
        <name>CpuFrequencyPage</name>
        <message>
            <source>CPU Freq Control</source>
            <translation>CPU 频率控制</translation>
        </message>
    </context>
    <context>
        <name>CpuFrequencyWindow</name>
        <message>
            <source>CPU Details</source>
            <translation>CPU 详细监控</translation>
        </message>
        <message>
            <source>Now</source>
            <translation>实时状态</translation>
        </message>
        <message>
            <source>Average</source>
            <translation>平均频率</translation>
        </message>
        <message>
            <source>Fastest</source>
            <translation>最高频率</translation>
        </message>
        <message>
            <source>Slowest</source>
            <translation>最低频率</translation>
        </message>
        <message>
            <source>Power</source>
            <translation>功耗</translation>
        </message>
        <message>
            <source>Temperature</source>
            <translation>温度</translation>
        </message>
        <message>
            <source>Processor</source>
            <translation>处理器</translation>
        </message>
        <message>
            <source>Cache</source>
            <translation>缓存</translation>
        </message>
    </context>
    <context>
        <name>CpuGrid</name>
        <message>
            <source>Cores, Governor &amp; Energy Performance Preference</source>
            <translation>核心开关、调速器与能效偏好（EPP）</translation>
        </message>
        <message>
            <source>All Threads</source>
            <translation>全部线程</translation>
        </message>
        <message>
            <source>Performance</source>
            <translation>性能核 (P)</translation>
        </message>
        <message>
            <source>Efficiency</source>
            <translation>能效核 (E)</translation>
        </message>
        <message>
            <source>Enabled</source>
            <translation>已启用</translation>
        </message>
        <message>
            <source>Disabled</source>
            <translation>已禁用</translation>
        </message>
        <message>
            <source>Threads</source>
            <translation>线程状态</translation>
        </message>
        <message>
            <source>No threads</source>
            <translation>无匹配线程</translation>
        </message>
        <message>
            <source>Mixed</source>
            <translation>混合</translation>
        </message>
        <message>
            <source>Enable or disable all threads in the active filter (CPU 0 stays online).</source>
            <translation>批量启用或禁用当前筛选范围内的所有线程（CPU 0 始终保持在线）。</translation>
        </message>
        <message>
            <source>Governor</source>
            <translation>调速器</translation>
        </message>
        <message>
            <source>EPP</source>
            <translation>能效偏好 (EPP)</translation>
        </message>
        <message>
            <source>performance (locked)</source>
            <translation>performance（已锁定）</translation>
        </message>
        <message>
            <source>All shown threads use the performance governor, which locks EPP to performance. Switch Governor to powersave first.</source>
            <translation>当前筛选的所有线程均处于 performance 调速器，内核会锁定 EPP 为 performance。请先将调速器切换为 powersave。</translation>
        </message>
        <message>
            <source>Batch Energy Performance Preference for shown threads (threads using performance governor remain locked to performance).</source>
            <translation>为当前筛选的线程批量设置能效偏好 EPP（处于 performance 调速器的线程保持锁定为 performance）。</translation>
        </message>
        <message>
            <source>CCD %1 · %2 threads</source>
            <translation>CCD %1 · %2 个线程</translation>
        </message>
        <message>
            <source>Core %1</source>
            <translation>核心 %1</translation>
        </message>
    </context>
    <context>
        <name>CpuPowerPage</name>
        <message>
            <source>CPU Power</source>
            <translation>CPU 功耗</translation>
        </message>
        <message>
            <source>CPU Power State Control</source>
            <translation>Intel P-State 控制</translation>
        </message>
        <message>
            <source>AMD P-State</source>
            <translation>AMD P-State 控制</translation>
        </message>
        <message>
            <source>Per-CPU / per-CCD EPP values are active. Changing EPP here will apply uniformly to all non-performance threads.</source>
            <translation>当前已启用分核 / 分 CCD 独立 EPP 配置。在此修改全局 EPP 将统一覆盖所有非 performance 调速器的线程。</translation>
        </message>
        <message>
            <source>Uncore Frequency</source>
            <translation>Uncore 环形总线频率</translation>
        </message>
        <message>
            <source>Temperature Limit (TCC)</source>
            <translation>温度墙偏移（TCC）</translation>
        </message>
        <message>
            <source>CPU Voltage</source>
            <translation>CPU 电压偏移（降压）</translation>
        </message>
        <message>
            <source>Preset undervolting configuration</source>
            <translation>预设降压方案</translation>
        </message>
        <message>
            <source>None</source>
            <translation>无</translation>
        </message>
        <message>
            <source>Conservative</source>
            <translation>保守</translation>
        </message>
        <message>
            <source>Moderate</source>
            <translation>适中</translation>
        </message>
        <message>
            <source>Aggressive</source>
            <translation>激进</translation>
        </message>
        <message>
            <source>Reset</source>
            <translation>重置</translation>
        </message>
    </context>
    <context>
        <name>DevicePage</name>
        <message>
            <source>Device</source>
            <translation>设备</translation>
        </message>
        <message>
            <source>Restart required</source>
            <translation>需要重启系统</translation>
        </message>
        <message>
            <source>The new GPU mode takes effect only after a restart of the system, until then the current mode stays active. The firmware may dim the display until the restart (the brightness keys do not change it). Save your work in other applications first.</source>
            <translation>新的显卡工作模式将在系统重启后生效，重启前仍保持当前模式。部分固件在重启前可能降低屏幕亮度，请先保存其他应用中的工作。</translation>
        </message>
        <message>
            <source>The restart failed: %1</source>
            <translation>重启失败：%1</translation>
        </message>
        <message>
            <source>Restart Now</source>
            <translation>立即重启</translation>
        </message>
        <message>
            <source>Restart the System</source>
            <translation>重启系统</translation>
        </message>
        <message>
            <source>Restart the system now to switch the GPU mode? Unsaved work in other applications is lost.</source>
            <translation>确定立即重启系统以切换显卡工作模式吗？未保存的工作将会丢失。</translation>
        </message>
        <message>
            <source>Restart</source>
            <translation>重启</translation>
        </message>
        <message>
            <source>Hardware Control</source>
            <translation>硬件开关</translation>
        </message>
        <message>
            <source>Power On</source>
            <translation>开机与唤醒</translation>
        </message>
        <message>
            <source>Charging</source>
            <translation>充电管理</translation>
        </message>
        <message>
            <source>GPU Control</source>
            <translation>显卡模式控制</translation>
        </message>
        <message>
            <source>GPU Working Mode</source>
            <translation>显卡工作模式</translation>
        </message>
        <message>
            <source>Dynamic – both GPUs, the integrated one drives the display</source>
            <translation>混合模式（Dynamic）— 双显卡协同，由核显输出画面</translation>
        </message>
        <message>
            <source>The display is connected to the integrated GPU, the discrete GPU renders on demand (games, PRIME offload). How the discrete GPU is used is set below. Takes effect after a restart when switching from Dedicated.</source>
            <translation>屏幕连接至核显，独显按需渲染（游戏 / PRIME 卸载）。具体独显策略可在下方选择。从独显直连切换时需重启生效。</translation>
        </message>
        <message>
            <source>Dedicated – the discrete GPU only (G-Sync)</source>
            <translation>独显直连（Dedicated）— 仅使用独立显卡（支持 G-Sync）</translation>
        </message>
        <message>
            <source>The display is connected to the discrete GPU through the MUX: G-Sync, the lowest latency, the highest power. Takes effect after a restart of the system.</source>
            <translation>屏幕通过硬件 MUX 直连独立显卡：支持 G-Sync、延迟最低、功耗最高。需重启系统生效。</translation>
        </message>
        <message>
            <source>Integrated – the integrated GPU only (set in the BIOS)</source>
            <translation>纯核显模式（Integrated）— 仅核显（在 BIOS 中设置）</translation>
        </message>
        <message>
            <source>The discrete GPU is switched off in the BIOS. Dedicated takes effect after a restart, Dynamic is set back in the BIOS setup (F2).</source>
            <translation>独立显卡已在 BIOS 中关闭。切换到独显直连需重启生效，恢复混合模式请在 BIOS（F2）中设置。</translation>
        </message>
        <message>
            <source>A change of the working mode takes effect after a restart.</source>
            <translation>切换显卡工作模式需重启系统后生效。</translation>
        </message>
        <message>
            <source>Dynamic Mode</source>
            <translation>混合子模式</translation>
        </message>
        <message>
            <source>Default – the discrete GPU used on demand</source>
            <translation>默认（Default）— 独显按需唤醒</translation>
        </message>
        <message>
            <source>The discrete GPU is powered down when no application uses it and wakes up for games and other applications which need it.</source>
            <translation>无程序使用时独显自动断电休眠，运行游戏或 GPU 应用时自动唤醒。</translation>
        </message>
        <message>
            <source>Auto – the discrete GPU off on the battery</source>
            <translation>自动（Auto）— 电池供电时关闭独显</translation>
        </message>
        <message>
            <source>On the charger the same as Default, on the battery the firmware switches the discrete GPU off.</source>
            <translation>插电时与默认模式一致，电池供电时由固件自动关闭独显以延长续航。</translation>
        </message>
        <message>
            <source>iGPU – the discrete GPU off</source>
            <translation>纯核显（iGPU）— 关闭独立显卡</translation>
        </message>
        <message>
            <source>The firmware switches the discrete GPU off, applications use the integrated GPU only. On Linux the GPU stays in the system and sleeps (it is not ejected as on Windows).</source>
            <translation>固件关闭独显，所有应用仅使用核显。在 Linux 下独显会保持休眠状态（不会像 Windows 那样从总线热拔除）。</translation>
        </message>
        <message>
            <source>Set at once, no restart.</source>
            <translation>立即生效，无需重启。</translation>
        </message>
    </context>
    <context>
        <name>FanCurveEditor</name>
        <message>
            <source>Maximum</source>
            <translation>全速</translation>
        </message>
        <message>
            <source>Custom</source>
            <translation>自定义</translation>
        </message>
        <message>
            <source>Fan curve</source>
            <translation>风扇曲线</translation>
        </message>
    </context>
    <context>
        <name>FanCurvePage</name>
        <message>
            <source>Fan Curve</source>
            <translation>风扇曲线</translation>
        </message>
    </context>
    <context>
        <name>FixDialog</name>
        <message>
            <source>Apply Now sends the values at once. Fill In only fills them in on the page, you can change them and send them by Apply.</source>
            <translation>“立即应用”会马上写入硬件；“填入页面”仅将建议值填至对应控件，供您检查后再手动应用。</translation>
        </message>
        <message>
            <source>Apply Now sends the values at once.</source>
            <translation>点击“立即应用”将马上把建议值写入硬件。</translation>
        </message>
        <message>
            <source>Cancel</source>
            <translation>取消</translation>
        </message>
        <message>
            <source>Fill In</source>
            <translation>填入页面</translation>
        </message>
        <message>
            <source>Apply Now</source>
            <translation>立即应用</translation>
        </message>
    </context>
    <context>
        <name>FrequencyGrid</name>
        <message>
            <source>CPU Frequency Limits</source>
            <translation>CPU 频率上下限</translation>
        </message>
        <message>
            <source>Full range</source>
            <translation>完整硬件范围</translation>
        </message>
        <message>
            <source>Base frequency (no boost)</source>
            <translation>基准频率（关闭睿频）</translation>
        </message>
        <message>
            <source>Up to %1 GHz</source>
            <translation>最高 %1 GHz</translation>
        </message>
        <message>
            <source>Fixed %1 GHz</source>
            <translation>锁定 %1 GHz</translation>
        </message>
        <message>
            <source>All Threads</source>
            <translation>全部线程</translation>
        </message>
        <message>
            <source>Performance</source>
            <translation>性能核 (P)</translation>
        </message>
        <message>
            <source>Efficiency</source>
            <translation>能效核 (E)</translation>
        </message>
        <message>
            <source>Preset</source>
            <translation>预设</translation>
        </message>
        <message>
            <source>Custom</source>
            <translation>自定义</translation>
        </message>
        <message>
            <source>Quick frequency limits for the active filter (e.g. cap CCD 2 independently while keeping CCD 1 unlocked).</source>
            <translation>为当前筛选的线程组快速设置频率上限（例如单独限制 CCD 2 频率而保持 CCD 1 满血睿频）。</translation>
        </message>
        <message>
            <source>All</source>
            <translation>全部</translation>
        </message>
        <message>
            <source>Min</source>
            <translation>下限</translation>
        </message>
        <message>
            <source>Max</source>
            <translation>上限</translation>
        </message>
        <message>
            <source>CCD %1 · %2 threads</source>
            <translation>CCD %1 · %2 个线程</translation>
        </message>
        <message>
            <source>Core %1</source>
            <translation>核心 %1</translation>
        </message>
        <message>
            <source> · base %1 MHz</source>
            <translation> · 基频 %1 MHz</translation>
        </message>
    </context>
    <context>
        <name>GpuDetailsWindow</name>
        <message>
            <source>GPU Details</source>
            <translation>GPU 详细监控</translation>
        </message>
        <message>
            <source>Suspended</source>
            <translation>已休眠</translation>
        </message>
        <message>
            <source>Active</source>
            <translation>运行中</translation>
        </message>
        <message>
            <source>Now</source>
            <translation>实时状态</translation>
        </message>
        <message>
            <source>Clocks</source>
            <translation>频率</translation>
        </message>
        <message>
            <source>Core [%1 MHz]</source>
            <translation>核心频率 [%1 MHz]</translation>
        </message>
        <message>
            <source>Core clock: %1 MHz
Range: %2</source>
            <translation>核心频率：%1 MHz
范围：%2</translation>
        </message>
        <message>
            <source>SM [%1 MHz]</source>
            <translation>SM 频率 [%1 MHz]</translation>
        </message>
        <message>
            <source>Streaming multiprocessor clock: %1 MHz
Range: %2</source>
            <translation>流多处理器（SM）频率：%1 MHz
范围：%2</translation>
        </message>
        <message>
            <source>Memory [%1 MHz]</source>
            <translation>显存频率 [%1 MHz]</translation>
        </message>
        <message>
            <source>Memory clock: %1 MHz
Range: %2</source>
            <translation>显存频率：%1 MHz
范围：%2</translation>
        </message>
        <message>
            <source>Load and memory</source>
            <translation>负载与显存</translation>
        </message>
        <message>
            <source>GPU load [%1 %]</source>
            <translation>GPU 占用 [%1 %]</translation>
        </message>
        <message>
            <source>GPU utilization: %1 % (time a kernel was running)</source>
            <translation>GPU 核心占用率：%1%（计算核运行时间占比）</translation>
        </message>
        <message>
            <source>Memory controller [%1 %]</source>
            <translation>显存控制器 [%1 %]</translation>
        </message>
        <message>
            <source>Memory utilization: %1 % (time the memory was read or written)</source>
            <translation>显存控制器占用率：%1%（显存读写时间占比）</translation>
        </message>
        <message>
            <source>VRAM used [%1 MB]</source>
            <translation>已用显存 [%1 MB]</translation>
        </message>
        <message>
            <source>Memory used: %1 MB of %2 MB</source>
            <translation>已用显存：%1 MB / %2 MB</translation>
        </message>
        <message>
            <source>Thermal, power and PCIe</source>
            <translation>温度、功耗与 PCIe</translation>
        </message>
        <message>
            <source>Temperature [%1 °C]</source>
            <translation>温度 [%1 °C]</translation>
        </message>
        <message>
            <source>Temperature: %1 °C
Slowdown: %2 °C
Shutdown: %3 °C</source>
            <translation>当前温度：%1 °C
降频阈值：%2 °C
关机保护：%3 °C</translation>
        </message>
        <message>
            <source>Power [%1 W]</source>
            <translation>功耗 [%1 W]</translation>
        </message>
        <message>
            <source>Power: %1 W
Limit: %2 W
Range: %3 – %4 W</source>
            <translation>当前功耗：%1 W
功耗上限：%2 W
可调范围：%3 – %4 W</translation>
        </message>
        <message>
            <source>PCIe RX [%1 MB/s]</source>
            <translation>PCIe 接收 [%1 MB/s]</translation>
        </message>
        <message>
            <source>PCIe receive throughput: %1 MB/s of %2 MB/s</source>
            <translation>PCIe 接收吞吐：%1 MB/s / %2 MB/s</translation>
        </message>
        <message>
            <source>PCIe TX [%1 MB/s]</source>
            <translation>PCIe 发送 [%1 MB/s]</translation>
        </message>
        <message>
            <source>PCIe transmit throughput: %1 MB/s of %2 MB/s</source>
            <translation>PCIe 发送吞吐：%1 MB/s / %2 MB/s</translation>
        </message>
        <message>
            <source>Clocks and memory</source>
            <translation>频率与显存</translation>
        </message>
        <message>
            <source>Core clock</source>
            <translation>核心频率</translation>
        </message>
        <message>
            <source>SM clock</source>
            <translation>SM 频率</translation>
        </message>
        <message>
            <source>Memory clock</source>
            <translation>显存频率</translation>
        </message>
        <message>
            <source>Core clock offset</source>
            <translation>核心频率偏移</translation>
        </message>
        <message>
            <source>GPU page</source>
            <translation>位于 GPU 页面</translation>
        </message>
        <message>
            <source>Memory clock offset</source>
            <translation>显存频率偏移</translation>
        </message>
        <message>
            <source>VRAM</source>
            <translation>显存容量</translation>
        </message>
        <message>
            <source>Power, thermal and PCIe</source>
            <translation>功耗、温度与 PCIe</translation>
        </message>
        <message>
            <source>Power limit</source>
            <translation>功耗上限</translation>
        </message>
        <message>
            <source>%1 W (default %2 W)</source>
            <translation>%1 W（默认 %2 W）</translation>
        </message>
        <message>
            <source>Enforced power limit of the driver and its default value</source>
            <translation>驱动当前强制执行的功耗墙及其默认值</translation>
        </message>
        <message>
            <source>Power range</source>
            <translation>功耗范围</translation>
        </message>
        <message>
            <source>Slowdown at</source>
            <translation>降频温度</translation>
        </message>
        <message>
            <source>Shutdown at</source>
            <translation>过热关机温度</translation>
        </message>
        <message>
            <source>PCIe link</source>
            <translation>PCIe 链路</translation>
        </message>
        <message>
            <source>Gen %1 x%2 (max Gen %3 x%4)</source>
            <translation>Gen %1 x%2（最高 Gen %3 x%4）</translation>
        </message>
        <message>
            <source>The link slows down when the GPU is idle</source>
            <translation>GPU 空闲时 PCIe 链路会自动降速节能</translation>
        </message>
        <message>
            <source>PCIe max throughput</source>
            <translation>PCIe 理论峰值带宽</translation>
        </message>
    </context>
    <context>
        <name>GpuPage</name>
        <message>
            <source>GPU</source>
            <translation>显卡</translation>
        </message>
        <message>
            <source>GPU Clock</source>
            <translation>NVIDIA 显卡频率偏移</translation>
        </message>
        <message>
            <source>Preset offsets configuration</source>
            <translation>预设超频方案</translation>
        </message>
        <message>
            <source>None</source>
            <translation>无</translation>
        </message>
        <message>
            <source>Conservative</source>
            <translation>保守</translation>
        </message>
        <message>
            <source>Moderate</source>
            <translation>适中</translation>
        </message>
        <message>
            <source>Aggressive</source>
            <translation>激进</translation>
        </message>
        <message>
            <source>Reset</source>
            <translation>重置</translation>
        </message>
        <message>
            <source>Integrated GPU Frequency</source>
            <translation>集成显卡频率限制</translation>
        </message>
        <message>
            <source>Power Management</source>
            <translation>独显运行时电源管理</translation>
        </message>
        <message>
            <source>⚠ The discrete GPU is never powered down: it uses power also when no application needs it. The NVIDIA driver normally enables the power management itself; enable it above unless you debug the GPU.</source>
            <translation>⚠ 独立显卡当前不会自动断电休眠，空闲时也会持续耗电。NVIDIA 驱动通常会自行启用动态电源管理，除非正在调试显卡，否则建议保持开启。</translation>
        </message>
    </context>
    <context>
        <name>HomePage</name>
        <message>
            <source>Hybrid (Default)</source>
            <translation>混合模式（默认）</translation>
        </message>
        <message>
            <source>iGPU Only</source>
            <translation>纯集显模式</translation>
        </message>
        <message>
            <source>Hybrid (Auto)</source>
            <translation>混合模式（自动）</translation>
        </message>
        <message>
            <source>dGPU Only (G-Sync)</source>
            <translation>独显直连（G-Sync）</translation>
        </message>
        <message>
            <source>Integrated (BIOS)</source>
            <translation>仅集显（BIOS 设置）</translation>
        </message>
        <message>
            <source>Unknown</source>
            <translation>未知</translation>
        </message>
        <message>
            <source>Dashboard</source>
            <translation>仪表盘</translation>
        </message>
        <message>
            <source>Live hardware telemetry, power modes and quick laptop controls</source>
            <translation>实时硬件监控、性能模式切换与快捷控制</translation>
        </message>
        <message>
            <source>Power &amp; Thermal →</source>
            <translation>功耗与散热 →</translation>
        </message>
        <message>
            <source>CPU Tuning →</source>
            <translation>CPU 调校 →</translation>
        </message>
        <message>
            <source>Battery &amp; Charging</source>
            <translation>电池与充电</translation>
        </message>
        <message>
            <source>Quick Hardware Controls</source>
            <translation>快捷硬件开关</translation>
        </message>
        <message>
            <source>Graphics &amp; Processor</source>
            <translation>显卡与处理器快捷入口</translation>
        </message>
        <message>
            <source>GPU Working Mode</source>
            <translation>显卡工作模式</translation>
        </message>
        <message>
            <source> · Restart pending</source>
            <translation> · 重启后生效</translation>
        </message>
        <message>
            <source>Configure</source>
            <translation>配置</translation>
        </message>
        <message>
            <source>SMT (Hyper-Threading)</source>
            <translation>SMT（同步多线程 / 超线程）</translation>
        </message>
        <message>
            <source>All logical threads active</source>
            <translation>全部逻辑线程已启用</translation>
        </message>
        <message>
            <source>Sibling threads disabled</source>
            <translation>已关闭同核超线程</translation>
        </message>
        <message>
            <source>Cores &amp; EPP</source>
            <translation>核心与 EPP</translation>
        </message>
        <message>
            <source>Freq Limits</source>
            <translation>频率上下限</translation>
        </message>
        <message>
            <source>Fan Curve</source>
            <translation>风扇曲线</translation>
        </message>
        <message>
            <source>GPU Clocks</source>
            <translation>显卡超频</translation>
        </message>
    </context>
    <context>
        <name>HwMonitorPage</name>
        <message>
            <source>HW Monitoring</source>
            <translation>硬件实时监控</translation>
        </message>
        <message>
            <source>Live Telemetry</source>
            <translation>实时监控</translation>
        </message>
        <message>
            <source>CPU Details ↗</source>
            <translation>CPU 详情 ↗</translation>
        </message>
        <message>
            <source>GPU Details ↗</source>
            <translation>GPU 详情 ↗</translation>
        </message>
        <message>
            <source>1 min (live)</source>
            <translation>1 分钟（实时）</translation>
        </message>
        <message>
            <source>10 min</source>
            <translation>10 分钟</translation>
        </message>
        <message>
            <source>30 min</source>
            <translation>30 分钟</translation>
        </message>
        <message>
            <source>Time window of the telemetry charts (1 min live samples, or 10 / 30 min peak-preserving daemon history).</source>
            <translation>监控曲线的时间窗口（1 分钟实时采样，或 10 / 30 分钟保留峰值的守护进程历史记录）。</translation>
        </message>
        <message>
            <source>CPU Clock</source>
            <translation>CPU 频率</translation>
        </message>
        <message>
            <source>P-Core</source>
            <translation>性能核频率</translation>
        </message>
        <message>
            <source>E-Core</source>
            <translation>能效核频率</translation>
        </message>
        <message>
            <source>CPU Power</source>
            <translation>CPU 功耗</translation>
        </message>
        <message>
            <source>GPU Power</source>
            <translation>GPU 功耗</translation>
        </message>
        <message>
            <source>iGPU Load</source>
            <translation>核显负载</translation>
        </message>
    </context>
    <context>
        <name>InfoSection</name>
        <message>
            <source>Copy %1</source>
            <translation>复制%1</translation>
        </message>
    </context>
    <context>
        <name>InformationPage</name>
        <message>
            <source>Manufacturer</source>
            <translation>制造商</translation>
        </message>
        <message>
            <source>Model</source>
            <translation>型号</translation>
        </message>
        <message>
            <source>Machine type</source>
            <translation>机器类型</translation>
        </message>
        <message>
            <source>Product family</source>
            <translation>产品系列</translation>
        </message>
        <message>
            <source>SKU</source>
            <translation>SKU 编号</translation>
        </message>
        <message>
            <source>Vendor</source>
            <translation>厂商</translation>
        </message>
        <message>
            <source>Version</source>
            <translation>版本</translation>
        </message>
        <message>
            <source>Release</source>
            <translation>发行版</translation>
        </message>
        <message>
            <source>Date</source>
            <translation>发布日期</translation>
        </message>
        <message>
            <source>Board</source>
            <translation>主板型号</translation>
        </message>
        <message>
            <source>Board vendor</source>
            <translation>主板厂商</translation>
        </message>
        <message>
            <source>Board version</source>
            <translation>主板版本</translation>
        </message>
        <message>
            <source>Chassis type</source>
            <translation>机身类型</translation>
        </message>
        <message>
            <source>Chassis vendor</source>
            <translation>机身厂商</translation>
        </message>
        <message>
            <source>Chassis version</source>
            <translation>机身版本</translation>
        </message>
        <message>
            <source>Generation</source>
            <translation>处理器代际</translation>
        </message>
        <message>
            <source>Architecture</source>
            <translation>架构</translation>
        </message>
        <message>
            <source>Logical CPUs</source>
            <translation>逻辑处理器数</translation>
        </message>
        <message>
            <source>Family / model</source>
            <translation>家族 / 型号</translation>
        </message>
        <message>
            <source>Cache</source>
            <translation>缓存</translation>
        </message>
        <message>
            <source>Name</source>
            <translation>名称</translation>
        </message>
        <message>
            <source>Video memory</source>
            <translation>显存容量</translation>
        </message>
        <message>
            <source>Default power limit</source>
            <translation>默认功耗墙</translation>
        </message>
        <message>
            <source>Power limit range</source>
            <translation>功耗墙范围</translation>
        </message>
        <message>
            <source>Enforced power limit</source>
            <translation>当前生效功耗墙</translation>
        </message>
        <message>
            <source>PCIe link</source>
            <translation>PCIe 链路</translation>
        </message>
        <message>
            <source>Max GPU clock</source>
            <translation>最高核心频率</translation>
        </message>
        <message>
            <source>Max memory clock</source>
            <translation>最高显存频率</translation>
        </message>
        <message>
            <source>Copy All</source>
            <translation>复制全部信息</translation>
        </message>
        <message>
            <source>All information copied to the clipboard</source>
            <translation>已将全部系统信息复制到剪贴板</translation>
        </message>
        <message>
            <source>Copy all information as text (e.g. for a bug report)</source>
            <translation>以纯文本格式复制全部硬件信息（便于提交问题报告）</translation>
        </message>
        <message>
            <source>Processor</source>
            <translation>处理器</translation>
        </message>
        <message>
            <source>Processor information is not available</source>
            <translation>无法获取处理器信息</translation>
        </message>
        <message>
            <source>Graphics</source>
            <translation>显卡</translation>
        </message>
        <message>
            <source>NVIDIA GPU information is not available</source>
            <translation>无法获取 NVIDIA 显卡信息</translation>
        </message>
        <message>
            <source>The GPU is sleeping (runtime suspend), the values are from the last query.</source>
            <translation>独立显卡当前处于运行时休眠状态，显示的为上次唤醒时的参数。</translation>
        </message>
        <message>
            <source>System</source>
            <translation>系统</translation>
        </message>
        <message>
            <source>System information is not available</source>
            <translation>无法获取系统信息</translation>
        </message>
        <message>
            <source>BIOS</source>
            <translation>BIOS</translation>
        </message>
        <message>
            <source>BIOS information is not available</source>
            <translation>无法获取 BIOS 信息</translation>
        </message>
        <message>
            <source>Board &amp; Chassis</source>
            <translation>主板与机身</translation>
        </message>
        <message>
            <source>Board information is not available</source>
            <translation>无法获取主板信息</translation>
        </message>
    </context>
    <context>
        <name>LenovoLegionGui::Application</name>
        <message>
            <source>Lenovo Legion Linux Toolkit</source>
            <translation>联想拯救者工具箱 Linux 版</translation>
        </message>
        <message>
            <source>Open Lenovo Legion Toolkit</source>
            <translation>打开联想拯救者工具箱</translation>
        </message>
        <message>
            <source>About</source>
            <translation>关于</translation>
        </message>
        <message>
            <source>Quit</source>
            <translation>退出</translation>
        </message>
    </context>
    <context>
        <name>LenovoLegionGui::MainWindow</name>
        <message>
            <source>Lenovo Legion Linux Toolkit</source>
            <translation>联想拯救者工具箱 Linux 版</translation>
        </message>
    </context>
    <context>
        <name>PowerPage</name>
        <message>
            <source>Power</source>
            <translation>功耗</translation>
        </message>
        <message>
            <source>None</source>
            <translation>无</translation>
        </message>
        <message>
            <source>Viewing preset defaults of the active power mode. Switch to Custom mode (Dashboard or Fn+Q) to edit power limits and range offsets.</source>
            <translation>当前仅预览所选性能模式的默认功耗墙。切换至“自定义模式”（仪表盘或按 Fn+Q）即可编辑各项功耗限制与范围偏移。</translation>
        </message>
        <message>
            <source>CPU Power Control</source>
            <translation>CPU 功耗墙控制</translation>
        </message>
        <message>
            <source>Preset default configuration</source>
            <translation>载入模式默认预设</translation>
        </message>
        <message>
            <source>GPU Power Control</source>
            <translation>GPU 功耗墙控制</translation>
        </message>
        <message>
            <source>Advanced · Power Limit Range Offsets</source>
            <translation>高级 · 功耗墙范围偏移（Min/Max Value Offset）</translation>
        </message>
        <message>
            <source>Shifts the minimum and maximum bounds of continuous Custom Mode CPU/GPU sliders (matching Lenovo Legion Toolkit GodMode Min/Max Value Offset). Applies after clicking Apply; hardware and EC safeguards still enforce absolute safety ceilings.</source>
            <translation>偏移自定义模式下连续型 CPU/GPU 功耗与温控滑块的最小值与最大值范围（等效于 Windows 版 LLT 自定义模式高级偏移）。点击“应用”后立即生效；底层硬件与 EC 保护机制仍会强制执行安全上限，请谨慎调整。</translation>
        </message>
    </context>
    <context>
        <name>PowerProfilesPanel</name>
        <message>
            <source>Power Mode</source>
            <translation>性能模式</translation>
        </message>
        <message>
            <source>Requires the Lenovo Legion kernel driver</source>
            <translation>需要联想拯救者内核驱动（lenovo_legion）</translation>
        </message>
        <message>
            <source>Active mode</source>
            <translation>当前模式</translation>
        </message>
        <message>
            <source>Custom Settings →</source>
            <translation>自定义参数 →</translation>
        </message>
        <message>
            <source>Needs the AC power adapter</source>
            <translation>需要连接交流电源适配器</translation>
        </message>
        <message>
            <source>On battery — dimmed modes require the AC adapter.</source>
            <translation>当前为电池供电 — 置灰的性能模式需要连接交流电源。</translation>
        </message>
    </context>
    <context>
        <name>PreferencesPage</name>
        <message>
            <source>Daemon</source>
            <translation>守护进程</translation>
        </message>
        <message>
            <source>The daemon did not accept the settings</source>
            <translation>守护进程未接受该设置</translation>
        </message>
        <message>
            <source>Fluent Dark</source>
            <translation>Fluent 深色（默认）</translation>
        </message>
        <message>
            <source>Modern dark with sky-blue accents (LLT style)</source>
            <translation>现代深炭灰与天蓝强调色（仿新版 LLT）</translation>
        </message>
        <message>
            <source>Legion Dark</source>
            <translation>拯救者暗金</translation>
        </message>
        <message>
            <source>Deep dark with warm amber accents</source>
            <translation>深邃暗色搭配暖橙强调色</translation>
        </message>
        <message>
            <source>Fluent Light</source>
            <translation>Fluent 浅色</translation>
        </message>
        <message>
            <source>Clean light with blue accents</source>
            <translation>清爽浅灰白与经典蓝强调色</translation>
        </message>
        <message>
            <source>Slate</source>
            <translation>岩板灰</translation>
        </message>
        <message>
            <source>Soft slate gray with emerald accents</source>
            <translation>柔和深灰与祖母绿强调色</translation>
        </message>
        <message>
            <source>System</source>
            <translation>系统</translation>
        </message>
        <message>
            <source>Follow desktop system palette</source>
            <translation>跟随系统桌面配色</translation>
        </message>
        <message>
            <source>Settings</source>
            <translation>设置</translation>
        </message>
        <message>
            <source>Appearance and behavior of this application and the configuration of the daemon. Changes are saved at once.</source>
            <translation>管理界面主题、语言、应用行为与守护进程配置，修改后会立即保存。</translation>
        </message>
        <message>
            <source>Daemon connected</source>
            <translation>守护进程已连接</translation>
        </message>
        <message>
            <source>Daemon not connected</source>
            <translation>守护进程未连接</translation>
        </message>
        <message>
            <source>Appearance &amp; Language</source>
            <translation>外观与语言</translation>
        </message>
        <message>
            <source>Language</source>
            <translation>界面语言</translation>
        </message>
        <message>
            <source>Display language of the user interface (switches immediately without restarting).</source>
            <translation>设置工具箱界面的显示语言（切换后立即生效，无需重启）。</translation>
        </message>
        <message>
            <source>System default</source>
            <translation>跟随系统语言</translation>
        </message>
        <message>
            <source>Application</source>
            <translation>应用程序</translation>
        </message>
        <message>
            <source>Start minimized</source>
            <translation>启动时最小化到托盘</translation>
        </message>
        <message>
            <source>Start in the system tray without showing the window.</source>
            <translation>程序启动后直接驻留系统托盘，不自动弹出主窗口。</translation>
        </message>
        <message>
            <source>Minimize to tray on close</source>
            <translation>关闭窗口时最小化到托盘</translation>
        </message>
        <message>
            <source>Closing the window keeps the application running in the system tray.</source>
            <translation>点击关闭按钮时隐藏至系统托盘而不是退出程序。</translation>
        </message>
        <message>
            <source>Debug logging</source>
            <translation>调试日志（Debug）</translation>
        </message>
        <message>
            <source>More messages in the log of the application.</source>
            <translation>在应用日志中输出更详细的调试信息。</translation>
        </message>
        <message>
            <source>Trace logging</source>
            <translation>跟踪日志（Trace）</translation>
        </message>
        <message>
            <source>All messages in the log of the application (large logs, for bug reports).</source>
            <translation>记录应用全部详细日志（体积较大，仅建议排查问题时开启）。</translation>
        </message>
        <message>
            <source>Apply saved settings on start</source>
            <translation>启动时自动应用已保存配置</translation>
        </message>
        <message>
            <source>The daemon applies the saved hardware configuration when it starts (after a reboot).</source>
            <translation>守护进程开机启动时自动恢复上次保存的硬件配置。</translation>
        </message>
        <message>
            <source>Save settings on exit</source>
            <translation>退出时自动保存当前配置</translation>
        </message>
        <message>
            <source>The daemon saves the current hardware configuration when it stops.</source>
            <translation>守护进程停止或关机时自动保存当前硬件状态。</translation>
        </message>
        <message>
            <source>More messages in the log of the daemon (journalctl -u lenovo-legion-daemon.service).</source>
            <translation>在守护进程日志中输出详细调试信息（journalctl -u lenovo-legion-daemon.service）。</translation>
        </message>
        <message>
            <source>All messages in the log of the daemon.</source>
            <translation>记录守护进程全部详细跟踪日志。</translation>
        </message>
        <message>
            <source>Save Current Configuration</source>
            <translation>保存当前硬件配置</translation>
        </message>
        <message>
            <source>Save Configuration</source>
            <translation>保存配置</translation>
        </message>
        <message>
            <source>Save the current hardware configuration (power profile, power limits, fan curve, CPU and GPU settings) to the configuration of the daemon?</source>
            <translation>是否将当前硬件状态（性能模式、功耗墙、风扇曲线、CPU 与 GPU 设置）立即保存到守护进程配置文件？</translation>
        </message>
        <message>
            <source>Save</source>
            <translation>保存</translation>
        </message>
        <message>
            <source>Current configuration saved</source>
            <translation>当前硬件配置已保存</translation>
        </message>
        <message>
            <source>Reconnect</source>
            <translation>重新连接</translation>
        </message>
        <message>
            <source>Connecting to the daemon again</source>
            <translation>正在重新连接守护进程</translation>
        </message>
        <message>
            <source>Notification Agent</source>
            <translation>桌面通知代理</translation>
        </message>
        <message>
            <source>Desktop notifications</source>
            <translation>启用桌面通知</translation>
        </message>
        <message>
            <source>The agent of your session shows notifications of the desktop, also when the application is not running. Changes made in the application or by a profile are not told.</source>
            <translation>即使主界面未运行，后台会话代理也会在硬件状态变化时发送桌面通知（应用内或自动方案触发的变更不重复提示）。</translation>
        </message>
        <message>
            <source>Power mode</source>
            <translation>性能模式切换</translation>
        </message>
        <message>
            <source>Fn+Q or the firmware (e.g. the power adapter) changed the power mode.</source>
            <translation>通过 Fn+Q 或固件（如插拔电源）切换性能模式时通知。</translation>
        </message>
        <message>
            <source>Keyboard lighting</source>
            <translation>键盘背光</translation>
        </message>
        <message>
            <source>Fn+Space and the backlight keys: the preset or the brightness.</source>
            <translation>通过 Fn+Space 或背光快捷键调整亮度/灯效时通知。</translation>
        </message>
        <message>
            <source>Camera</source>
            <translation>摄像头</translation>
        </message>
        <message>
            <source>The camera switch turned the camera on or off.</source>
            <translation>物理摄像头开关开启或关闭时通知。</translation>
        </message>
        <message>
            <source>Fn lock</source>
            <translation>Fn 锁定</translation>
        </message>
        <message>
            <source>Fn+Esc.</source>
            <translation>按下 Fn+Esc 切换 Fn 锁定时通知。</translation>
        </message>
        <message>
            <source>Touchpad and Windows key</source>
            <translation>触控板与 Win 键锁定</translation>
        </message>
        <message>
            <source>Their keys enabled or disabled them.</source>
            <translation>快捷键启用或禁用触控板 / Win 键时通知。</translation>
        </message>
        <message>
            <source>Logo light</source>
            <translation>A 面 Logo 灯</translation>
        </message>
        <message>
            <source>The key of the logo light.</source>
            <translation>切换机身 Logo 灯光时通知。</translation>
        </message>
        <message>
            <source>Automatic profiles</source>
            <translation>自动切换配置方案</translation>
        </message>
        <message>
            <source>A profile loaded by the automatic switching.</source>
            <translation>自动规则触发并加载配置方案时通知。</translation>
        </message>
        <message>
            <source>Low wattage power adapter</source>
            <translation>低功率电源适配器</translation>
        </message>
        <message>
            <source>The performance of the notebook is limited.</source>
            <translation>接入低功率电源导致性能受限时通知。</translation>
        </message>
        <message>
            <source>Power adapter</source>
            <translation>电源适配器</translation>
        </message>
        <message>
            <source>Connected or disconnected (the desktop usually tells it itself).</source>
            <translation>电源适配器插拔时通知（桌面环境通常已有自带提示）。</translation>
        </message>
        <message>
            <source>Power Assistant</source>
            <translation>功耗诊断助手</translation>
        </message>
        <message>
            <source>Show the power assistant</source>
            <translation>显示功耗诊断助手栏</translation>
        </message>
        <message>
            <source>The bar under the pages tells what the settings really give and warns of conflicts, also of changes not applied yet.</source>
            <translation>在窗口底部显示当前实际有效功耗配置与潜在冲突提示（包含未应用的待定改动）。</translation>
        </message>
        <message>
            <source>Collect power statistics</source>
            <translation>采集硬件功耗统计</translation>
        </message>
        <message>
            <source>The daemon samples the CPU power, temperature and throttling (and the NVIDIA GPU power while the application runs) and keeps the last 10 minutes in memory. The assistant compares them with the settings, the HW monitor shows its history right when it opens. The default is on.</source>
            <translation>守护进程每秒采样一次 CPU 功耗、温度和降频信息并缓存在内存中，供诊断助手比对与实时监控图表展示历史曲线（默认开启）。</translation>
        </message>
        <message>
            <source>Sampling interval</source>
            <translation>采样间隔</translation>
        </message>
        <message>
            <source>How often the daemon takes a sample. Shorter catches shorter peaks with a little more work of the daemon; a change starts the collection again.</source>
            <translation>守护进程的统计采样频率，间隔越短越能捕捉瞬时峰值，修改后会重新开始采集。</translation>
        </message>
        <message>
            <source>0.5 s</source>
            <translation>0.5 秒</translation>
        </message>
        <message>
            <source>1 s (default)</source>
            <translation>1 秒（默认）</translation>
        </message>
        <message>
            <source>2 s</source>
            <translation>2 秒</translation>
        </message>
        <message>
            <source>5 s</source>
            <translation>5 秒</translation>
        </message>
        <message>
            <source>History of the HW monitor</source>
            <translation>监控图表历史时长</translation>
        </message>
        <message>
            <source>How long the daemon keeps the history of the charts of the HW monitor (a sample every second); the charts show it when the page opens.</source>
            <translation>守护进程在内存中保留实时监控曲线历史数据的时长（每秒采样一次）。</translation>
        </message>
        <message>
            <source>10 min (default)</source>
            <translation>10 分钟（默认）</translation>
        </message>
        <message>
            <source>30 min</source>
            <translation>30 分钟</translation>
        </message>
        <message>
            <source>Refresh of the measured values</source>
            <translation>诊断助手刷新频率</translation>
        </message>
        <message>
            <source>How often the power assistant reads the statistics of the daemon while the application runs.</source>
            <translation>应用打开期间，功耗诊断助手读取守护进程统计数据的频率。</translation>
        </message>
        <message>
            <source>1 s</source>
            <translation>1 秒</translation>
        </message>
        <message>
            <source>5 s (default)</source>
            <translation>5 秒（默认）</translation>
        </message>
        <message>
            <source>10 s</source>
            <translation>10 秒</translation>
        </message>
        <message>
            <source>30 s</source>
            <translation>30 秒</translation>
        </message>
        <message>
            <source>Collected %1 s of the last 10 minutes.</source>
            <translation>已采集最近 10 分钟内的 %1 秒数据。</translation>
        </message>
        <message>
            <source>Reset Statistics</source>
            <translation>重置统计</translation>
        </message>
        <message>
            <source>The collected statistics were reset</source>
            <translation>已清空历史统计数据</translation>
        </message>
        <message>
            <source>%1 ignored findings are not shown.</source>
            <translation>已隐藏 %1 条被忽略的诊断提示。</translation>
        </message>
        <message>
            <source>No ignored findings.</source>
            <translation>当前无被忽略的诊断提示。</translation>
        </message>
        <message>
            <source>Show Ignored Again</source>
            <translation>恢复全部已忽略提示</translation>
        </message>
        <message>
            <source>Reset</source>
            <translation>重置</translation>
        </message>
        <message>
            <source>Reset the settings of the application (theme, language, tray, logging), of the power assistant and of the daemon to their defaults. Hardware settings and saved profiles are not changed.</source>
            <translation>将应用设置（主题、语言、托盘、日志）、功耗诊断助手及守护进程选项恢复为默认值。不会影响当前硬件参数与已保存的配置方案。</translation>
        </message>
        <message>
            <source>Reset to Defaults</source>
            <translation>恢复默认设置</translation>
        </message>
        <message>
            <source>Reset the settings of the application, of the power assistant and of the daemon to their default values?</source>
            <translation>确定要将应用、功耗诊断助手和守护进程的选项全部恢复为默认值吗？</translation>
        </message>
        <message>
            <source>Settings reset to defaults</source>
            <translation>已恢复全部默认设置</translation>
        </message>
        <message>
            <source>Settings of the application reset to defaults
The daemon is not connected, its settings were not reset.</source>
            <translation>应用设置已恢复默认
由于未连接守护进程，守护进程配置未重置。</translation>
        </message>
    </context>
    <context>
        <name>ProfilesPage</name>
        <message>
            <source>Power profile</source>
            <translation>性能模式</translation>
        </message>
        <message>
            <source>CPU power</source>
            <translation>CPU 功耗墙</translation>
        </message>
        <message>
            <source>GPU power</source>
            <translation>GPU 功耗墙</translation>
        </message>
        <message>
            <source>Fan curve</source>
            <translation>风扇曲线</translation>
        </message>
        <message>
            <source>Fan</source>
            <translation>风扇模式</translation>
        </message>
        <message>
            <source>CPU threads</source>
            <translation>CPU 核心与调速器</translation>
        </message>
        <message>
            <source>SMT</source>
            <translation>SMT 超线程</translation>
        </message>
        <message>
            <source>CPU frequency</source>
            <translation>CPU 频率限制</translation>
        </message>
        <message>
            <source>P-State</source>
            <translation>Intel P-State</translation>
        </message>
        <message>
            <source>AMD P-State</source>
            <translation>AMD P-State 控制</translation>
        </message>
        <message>
            <source>Uncore</source>
            <translation>Uncore 频率</translation>
        </message>
        <message>
            <source>TCC offset</source>
            <translation>TCC 温控偏移</translation>
        </message>
        <message>
            <source>CPU voltage</source>
            <translation>CPU 电压偏移</translation>
        </message>
        <message>
            <source>NVIDIA GPU</source>
            <translation>NVIDIA 显卡</translation>
        </message>
        <message>
            <source>iGPU</source>
            <translation>集成显卡</translation>
        </message>
        <message>
            <source>PCIe ASPM</source>
            <translation>PCIe ASPM</translation>
        </message>
        <message>
            <source>Device</source>
            <translation>设备</translation>
        </message>
        <message>
            <source>Keyboard</source>
            <translation>键盘灯效</translation>
        </message>
        <message>
            <source>Statistics</source>
            <translation>功耗统计</translation>
        </message>
        <message>
            <source>HW monitor</source>
            <translation>硬件监控</translation>
        </message>
        <message>
            <source>Save Current Configuration</source>
            <translation>保存当前硬件配置</translation>
        </message>
        <message>
            <source>Name</source>
            <translation>名称</translation>
        </message>
        <message>
            <source>e.g. Gaming, Silent, Battery</source>
            <translation>例如：游戏、静音、离电续航</translation>
        </message>
        <message>
            <source>Description</source>
            <translation>描述</translation>
        </message>
        <message>
            <source>Optional</source>
            <translation>可选</translation>
        </message>
        <message>
            <source>Clear</source>
            <translation>清空</translation>
        </message>
        <message>
            <source>Overwrite</source>
            <translation>覆盖</translation>
        </message>
        <message>
            <source>Save</source>
            <translation>保存</translation>
        </message>
        <message>
            <source>Automatic Switching</source>
            <translation>自动场景切换</translation>
        </message>
        <message>
            <source>Load a saved profile when the power source changes. The daemon does it also without this application and when the notebook starts; a profile you load yourself stays until the next change.</source>
            <translation>在电源状态或特定程序启动时由守护进程自动切换方案（即使主窗口未运行也照常生效）。</translation>
        </message>
        <message>
            <source>⚡ On the charger</source>
            <translation>⚡ 插电时</translation>
        </message>
        <message>
            <source>— nothing —</source>
            <translation>— 不自动切换 —</translation>
        </message>
        <message>
            <source>🔋 On the battery</source>
            <translation>🔋 电池供电时</translation>
        </message>
        <message>
            <source>🪫 Battery at or below</source>
            <translation>🪫 电量低于或等于</translation>
        </message>
        <message>
            <source>Applications</source>
            <translation>按应用程序触发</translation>
        </message>
        <message>
            <source>Presets</source>
            <translation>内置预设</translation>
        </message>
        <message>
            <source>Typical settings of the power mode, the CPU and the GPU. Only what the hardware supports is set; power limits, the fan curve and the voltage offsets stay as they are. Save the result as your own profile to tune it.</source>
            <translation>内置常见场景预设，仅应用本机硬件支持的项目（不会覆盖功耗墙、风扇曲线和降压设置）。加载后可保存为自定义方案进一步微调。</translation>
        </message>
        <message>
            <source>Saved Profiles (%1)</source>
            <translation>已保存方案（%1）</translation>
        </message>
        <message>
            <source>No saved profiles</source>
            <translation>暂无已保存方案</translation>
        </message>
        <message>
            <source>Set the hardware as you like it and save it above.</source>
            <translation>调校好硬件参数后，在上方输入名称即可保存为方案。</translation>
        </message>
    </context>
    <context>
        <name>ProtoUi</name>
        <message>
            <source>on</source>
            <translation>开启</translation>
        </message>
        <message>
            <source>off</source>
            <translation>关闭</translation>
        </message>
        <message>
            <source>The hardware is not available</source>
            <translation>当前硬件不可用</translation>
        </message>
        <message>
            <source>Base</source>
            <translation>基准频率</translation>
        </message>
        <message>
            <source>Current</source>
            <translation>当前频率</translation>
        </message>
        <message>
            <source>Min</source>
            <translation>最低频率</translation>
        </message>
        <message>
            <source>The lowest frequency of the thread. The default is the lowest frequency of the hardware (cpuinfo_min_freq).</source>
            <translation>该线程允许运行的最低频率。默认值为硬件最低频率（cpuinfo_min_freq）。</translation>
        </message>
        <message>
            <source>Max</source>
            <translation>最高频率</translation>
        </message>
        <message>
            <source>The highest frequency of the thread. The default is the highest frequency of the hardware (cpuinfo_max_freq).</source>
            <translation>该线程允许运行的最高频率。默认值为硬件最高频率（cpuinfo_max_freq）。</translation>
        </message>
        <message>
            <source>CoreId</source>
            <translation>物理核心 ID</translation>
        </message>
        <message>
            <source>DieId</source>
            <translation>Die / CCD ID</translation>
        </message>
        <message>
            <source>PackageId</source>
            <translation>封装 ID</translation>
        </message>
        <message>
            <source>ClusterId</source>
            <translation>簇 ID</translation>
        </message>
        <message>
            <source>Governor</source>
            <translation>调速器</translation>
        </message>
        <message>
            <source>The policy of the frequency of the thread.

intel_pstate / amd-pstate in the active mode offer performance and powersave (powersave follows the energy performance preference); the default is powersave. In the passive / guided mode the kernel governors are offered, the default is schedutil.</source>
            <translation>该线程的频率调度策略。

intel_pstate / amd-pstate 在 active 模式下提供 performance 与 powersave（powersave 遵循 EPP 能效偏好），默认为 powersave；在 passive / guided 模式下提供常规内核调速器，默认为 schedutil。</translation>
        </message>
        <message>
            <source>Enabled</source>
            <translation>启用</translation>
        </message>
        <message>
            <source>EPP</source>
            <translation>能效偏好 (EPP)</translation>
        </message>
        <message>
            <source>Per-thread Energy Performance Preference (active mode only). When the governor is performance, the kernel locks EPP to performance.</source>
            <translation>单线程能效偏好（仅在 active 模式下生效）。当调速器为 performance 时，内核会强制将 EPP 锁定为 performance。</translation>
        </message>
        <message>
            <source>Prefcore</source>
            <translation>优选核心排名</translation>
        </message>
        <message>
            <source>SMT</source>
            <translation>SMT 超线程</translation>
        </message>
        <message>
            <source>Simultaneous multithreading (Hyper-Threading): two threads per core. Off: fewer threads, lower power, lower performance under a multithreaded load. The default is on.</source>
            <translation>同步多线程（超线程）：每个物理核心运行两个逻辑线程。关闭可减少线程数并降低多核功耗，但会降低多线程性能。默认开启。</translation>
        </message>
        <message>
            <source>MIN Performance limit</source>
            <translation>最低性能下限</translation>
        </message>
        <message>
            <source>This file dictates the minimum allowed frequency (P-state) that the intel_pstate driver can drop to, expressed as a percentage of the maximum hardware capability.

The default is the lowest value of the hardware.</source>
            <translation>设置 intel_pstate 驱动允许下降到的最低性能百分比（相对硬件最大能力）。默认为硬件最低值。</translation>
        </message>
        <message>
            <source>MAX Performance limit</source>
            <translation>最高性能上限</translation>
        </message>
        <message>
            <source>Maximum performance limit for your CPU, working hand-in-hand with the no_turbo switch.
Controls the maximum allowed frequency (P-state) as a percentage of the total hardware capability.

The default is 100 %.</source>
            <translation>设置 intel_pstate 允许达到的最高性能百分比（与关闭睿频联动）。默认 100 %。</translation>
        </message>
        <message>
            <source>Disable Turbo</source>
            <translation>关闭睿频（Turbo）</translation>
        </message>
        <message>
            <source>Is the standard, used in the Linux kernel to control Turbo Boost.

The default is off (turbo allowed).</source>
            <translation>Linux 内核标准睿频开关。默认关闭（允许睿频加速）。</translation>
        </message>
        <message>
            <source>HWP Dynamic boost</source>
            <translation>HWP 动态加速</translation>
        </message>
        <message>
            <source>When enabled, this feature briefly and dynamically boosts processor performance (P-state) the moment a task resumes after waiting for disk or network operations to complete (I/O wait).

The Goal: To speed up system responsiveness. While the processor is waiting for data from the disk, it runs at a low frequency to save power. As soon as the disk delivers the data, HWP Dynamic Boost immediately "pushes" the processor to a higher clock speed so the data can be processed without any stutter.

When it is useful: It helps primarily with applications that read and write heavily to the disk, or network services where the lowest possible response time (latency) matters.

The default is off.</source>
            <translation>开启后，当任务从磁盘/网络 I/O 等待恢复时短暂拉升处理器性能状态（P-state），提高系统响应速度。默认关闭。</translation>
        </message>
        <message>
            <source>Mode</source>
            <translation>驱动模式</translation>
        </message>
        <message>
            <source>🟢 Active Mode (Default for Modern CPUs) - In this mode, the Linux kernel hands over frequency scaling control directly to the processor's hardware (HWP - Hardware P-States).
🔵 Passive Mode - In this mode, the driver operates similarly to older, generic scaling drivers (like acpi-cpufreq).</source>
            <translation>🟢 Active 主动模式（现代 CPU 默认）：由处理器硬件（HWP）自主控制调频。
🔵 Passive 被动模式：由内核通用调速器（类似 acpi-cpufreq）控制频率。</translation>
        </message>
        <message>
            <source>Energy Performance Preference</source>
            <translation>能效偏好（EPP）</translation>
        </message>
        <message>
            <source>Energy Performance Preference (EPP): a hint for the processor how to balance the performance and the power when it selects the frequency itself (active mode, HWP / CPPC).
🔴 performance - the highest frequencies at once, the fastest response, the highest power and temperature.
🟠 balance_performance - fast, but saves power while idle (a good default on the charger).
🟢 balance_power - noticeably lower power and temperature, a slightly slower response (a good default on the battery).
🔵 power - the lowest power, the CPU runs slower.
⚪ default - the value of the firmware.
🔄 dynamic - the kernel changes the EPP by the platform profile and the power source (newer kernels).

Only in the active mode, applied to all threads. With the governor performance the kernel allows only performance, the other values need the governor powersave (CPU Freq Control).

Grayed out while the governor is performance: it keeps the EPP at performance.</source>
            <translation>能效偏好（EPP）：在 active 模式下指导处理器硬件（HWP / CPPC）权衡性能与能耗。
🔴 performance — 瞬时拉满高频，响应最快，功耗与温度最高。
🟠 balance_performance — 响应敏捷且空闲节能（插电推荐）。
🟢 balance_power — 显著降温降功耗，响应略缓（电池或降噪推荐）。
🔵 power — 极致省电，频率偏低。
⚪ default — 使用固件默认值。
🔄 dynamic — 内核根据电源模式动态切换。

当调速器为 performance 时内核锁定 EPP 为 performance，需切换为 powersave 才可修改。</translation>
        </message>
        <message>
            <source>🟢 Active - the processor selects the frequency itself (CPPC autonomous mode) guided by the energy performance preference.
🔵 Guided - the kernel governor sets the minimum and maximum performance, the processor selects the frequency in this range.
⚪ Passive - the kernel governor (schedutil, ...) selects the performance level.</source>
            <translation>🟢 Active 主动模式：处理器按 EPP 能效偏好自主选频（CPPC 自主模式）。
🔵 Guided 引导模式：内核调速器给出上下限，处理器在范围内选频。
⚪ Passive 被动模式：完全由内核调速器（如 schedutil）指定性能档位。</translation>
        </message>
        <message>
            <source>Boost</source>
            <translation>精准频率提升（Precision Boost）</translation>
        </message>
        <message>
            <source>The processor may run above its base frequency (Precision Boost). Disabled: lower power and temperature, lower performance.

The default is on.</source>
            <translation>允许处理器运行在基准频率之上（睿频）。关闭可显著降温降功耗，但会损失性能。默认开启。</translation>
        </message>
        <message>
            <source>Preferred Core</source>
            <translation>优选核心调度（Prefcore）</translation>
        </message>
        <message>
            <source>The scheduler prefers the fastest cores of the processor (amd_pstate prefcore, read only).</source>
            <translation>调度器优先将单核负载分配至体质排名更高的核心（amd_pstate prefcore，只读）。</translation>
        </message>
        <message>
            <source>Minimal uncore frequency</source>
            <translation>最低 Uncore 频率</translation>
        </message>
        <message>
            <source>The lowest frequency of the uncore: the ring bus between the cores, the last level cache (L3) and the memory controller.

A higher minimum lowers the latency of the memory and the cache (games, audio) at the cost of a higher power in idle. The default is the lowest value of the hardware.</source>
            <translation>Uncore（环形总线、L3 缓存与内存控制器）的最低频率。提高下限可降低游戏/音频内存延迟，但会增加待机功耗。</translation>
        </message>
        <message>
            <source>Maximal uncore frequency</source>
            <translation>最高 Uncore 频率</translation>
        </message>
        <message>
            <source>The highest frequency of the uncore (ring bus, L3 cache, memory controller).

A lower maximum saves several watts which the cores can use instead (more boost within the same power limit) or which save the battery; memory and cache heavy work gets slower. The default is the highest value of the hardware.</source>
            <translation>Uncore 的最高频率。适当降低上限可为 CPU 核心省出数瓦功耗预算，但会降低重内存/缓存任务速度。</translation>
        </message>
        <message>
            <source>Current uncore frequency</source>
            <translation>当前 Uncore 频率</translation>
        </message>
        <message>
            <source>The frequency the uncore runs now (read when the page was loaded).</source>
            <translation>当前 Uncore 运行频率（加载页面时读取）。</translation>
        </message>
        <message>
            <source>TCC offset</source>
            <translation>TCC 温度墙偏移</translation>
        </message>
        <message>
            <source>Thermal Control Circuit offset: the processor starts to throttle (lowers its frequency) at TjMax minus this offset instead of at TjMax.

A higher offset keeps the CPU cooler and the fans quieter at the cost of the performance under a long load; 0 lets the CPU reach TjMax. It works independently of the power limits and of the temperature limit of the power mode.

The offset stays when the power mode changes (Fn+Q); the daemon sets it again after a reboot with the saved settings.

The default is 0 (set by the BIOS, some models use a higher value).</source>
            <translation>热控制电路偏移量：处理器将在 TjMax 减去该偏移量时开始降频控温。数值越大温度越低、风扇越安静，默认为 0。</translation>
        </message>
        <message>
            <source>Throttling temperature</source>
            <translation>触发降频温度</translation>
        </message>
        <message>
            <source>TjMax - TCC offset: the temperature at which the processor starts to throttle.</source>
            <translation>TjMax 减去 TCC 偏移：处理器开始降频保护的温度阈值。</translation>
        </message>
        <message>
            <source>TjMax</source>
            <translation>最高允许结温（TjMax）</translation>
        </message>
        <message>
            <source>The highest allowed temperature of the processor (Tj max, coretemp).</source>
            <translation>处理器硬件允许的最高温度上限。</translation>
        </message>
        <message>
            <source>Voltage offset of the plane, a negative value undervolts (lower power and temperature, too much makes the system unstable). The default is 0 mV.

Only the planes verified on this CPU model are offered (the kernel module parameter allow_unverified=1 offers the others at your own risk). Grayed out: the CPU ignored a write, undervolting is locked by the BIOS.</source>
            <translation>该电压域的偏移量（负值为降压，可降温降功耗，过低会导致蓝屏/死机；默认 0 mV）。置灰表示 BIOS 已锁定降压功能。</translation>
        </message>
        <message>
            <source>AnalogIo</source>
            <translation>模拟 I/O（AnalogIO）</translation>
        </message>
        <message>
            <source>Cache</source>
            <translation>缓存（Cache）</translation>
        </message>
        <message>
            <source>Core</source>
            <translation>核心（Core）</translation>
        </message>
        <message>
            <source>GPU</source>
            <translation>核显（GPU）</translation>
        </message>
        <message>
            <source>Uncore</source>
            <translation>非核心（Uncore）</translation>
        </message>
        <message>
            <source>APU sPPT Power Limit</source>
            <translation>APU 短时功耗墙（sPPT）</translation>
        </message>
        <message>
            <source>Slow package power tracking limit of the APU (AMD): the power the processor may consume over a short averaging period.</source>
            <translation>AMD APU 慢速封装功耗追踪上限（sPPT）：处理器在较短时间窗口内允许消耗的功率。</translation>
        </message>
        <message>
            <source>Long Term Power Limit (Cross Loading)</source>
            <translation>双烤长时功耗墙（Cross Loading）</translation>
        </message>
        <message>
            <source>The setting value of maximum CPU power consumption when CPU and GPU are simultaneously fully loaded; the higher the value, the stronger the CPU performance, and the greater heat dissipation capacity required.

AMD: sets the sustained power limit (SPL / STAPM) while the firmware uses its cross loading table (CPU and GPU loaded), otherwise the Platform Long Term Power Limit sets it. Use the same value for both for a predictable limit.</source>
            <translation>CPU 与 GPU 同时满载（双烤）时的 CPU 最大持续功耗上限。AMD 平台在触发双烤表时控制 SPL/STAPM，建议与“平台长时功耗墙”保持一致以获得稳定预期。</translation>
        </message>
        <message>
            <source>Platform Long Term Power Limit</source>
            <translation>平台长时功耗墙（PL1 / SPL）</translation>
        </message>
        <message>
            <source>The setting value of maximum power consumption during continuous operation with pure CPU or AMD Smart Shift System load. The higher the value, the greater the performance of the CPU or System and the greater heat dissipation capacity required.

AMD: the sustained power limit (SPL / STAPM), averaged by the processor over minutes (the power may stay at the short term limit for minutes); while the firmware uses its cross loading table (CPU and GPU loaded) the Cross Loading limit sets it instead. Use the same value for both for a predictable limit.</source>
            <translation>纯 CPU 持续高负载时的长时功耗上限（Intel PL1 / AMD SPL·STAPM）。数值越高持续性能越强，但发热与风扇噪音越高。</translation>
        </message>
        <message>
            <source>PL1 Tau</source>
            <translation>PL1 时间窗口（Tau）</translation>
        </message>
        <message>
            <source>PL1 power consumption start time.</source>
            <translation>短时爆发功率回落至长时功耗墙（PL1）的持续时间窗口。</translation>
        </message>
        <message>
            <source>Peak Power Limit</source>
            <translation>峰值瞬时功耗墙（Fast PPT）</translation>
        </message>
        <message>
            <source>The highest power the CPU may reach for a very short time (above the short term power limit).

AMD: the fast package power tracking limit (fast PPT).</source>
            <translation>CPU 在极短时间内允许触及的最高峰值功耗（AMD Fast PPT）。</translation>
        </message>
        <message>
            <source>Platform Short Term Power Limit</source>
            <translation>平台短时功耗墙（PL2 / Slow PPT）</translation>
        </message>
        <message>
            <source>The peak power consumption that can be reached within a short time with pure CPU or AMD Smart Shift System load. The higher the value, the higher the instantaneous performance of the CPU or System.

AMD: the slow package power tracking limit (slow PPT).</source>
            <translation>纯 CPU 短时爆发负载可达到的功耗上限（Intel PL2 / AMD Slow PPT），数值越高瞬时响应与短跑性能越强。</translation>
        </message>
        <message>
            <source>Temperature limit</source>
            <translation>温度墙上限</translation>
        </message>
        <message>
            <source>When the core reaches the temperature set in the thermal wall, it will automatically limit the frequency to control the temperature; this option can be used to limit the power consumption of the CPU.

AMD: the Tctl temperature limit.</source>
            <translation>当核心达到该温度墙时自动降频控温（AMD 平台对应 Tctl 温度上限）。</translation>
        </message>
        <message>
            <source>GPU to CPU Dynamic Boost</source>
            <translation>GPU 至 CPU 动态功耗分配</translation>
        </message>
        <message>
            <source>This is the maximum additional power that can be allocated to the CPU from the GPU based on CPU usage. The higher the value, the better the performance of applications that use the CPU.</source>
            <translation>根据负载从 GPU 动态借调分配给 CPU 的最大额外功率。</translation>
        </message>
        <message>
            <source>Total Processor Power Target In AC</source>
            <translation>交流供电整机处理器总功耗目标</translation>
        </message>
        <message>
            <source>The point at which the CPU triggers dynamic power consumption adjustment for the graphics card. Use this point as the setting value at which CPU and GPU dynamic power allocation begins.</source>
            <translation>插电状态下触发 CPU 与显卡动态功耗分配的总功率目标阈值。</translation>
        </message>
        <message>
            <source>Min Value Offset</source>
            <translation>最小值范围偏移（Min Value Offset）</translation>
        </message>
        <message>
            <source>Signed offset added to the minimum value of custom mode limits (e.g. -15 lowers the minimum by 15). Hardware/EC safeguards still apply.</source>
            <translation>叠加到自定义模式各项连续限制最小值上的带符号偏移量（例如填 -15 可将下限降低 15）。硬件与 EC 保护机制仍生效。</translation>
        </message>
        <message>
            <source>Max Value Offset</source>
            <translation>最大值范围偏移（Max Value Offset）</translation>
        </message>
        <message>
            <source>Signed offset added to the maximum value of custom mode limits (e.g. +30 raises the maximum by 30). Hardware/EC safeguards still apply.</source>
            <translation>叠加到自定义模式各项连续限制最大值上的带符号偏移量（例如填 +30 可将上限提高 30）。硬件与 EC 保护机制仍生效。</translation>
        </message>
        <message>
            <source>Fan full speed</source>
            <translation>风扇全速模式</translation>
        </message>
        <message>
            <source>Low</source>
            <translation>低</translation>
        </message>
        <message>
            <source>20%</source>
            <translation>20%</translation>
        </message>
        <message>
            <source>30%</source>
            <translation>30%</translation>
        </message>
        <message>
            <source>40%</source>
            <translation>40%</translation>
        </message>
        <message>
            <source>50%</source>
            <translation>50%</translation>
        </message>
        <message>
            <source>60%</source>
            <translation>60%</translation>
        </message>
        <message>
            <source>70%</source>
            <translation>70%</translation>
        </message>
        <message>
            <source>80%</source>
            <translation>80%</translation>
        </message>
        <message>
            <source>90%</source>
            <translation>90%</translation>
        </message>
        <message>
            <source>High</source>
            <translation>高</translation>
        </message>
        <message>
            <source>Fan curve</source>
            <translation>风扇曲线</translation>
        </message>
        <message>
            <source>Configurable TGP</source>
            <translation>可配置显卡功耗墙（cTGP）</translation>
        </message>
        <message>
            <source>The power of the graphics card (TGP) set by the firmware: the higher the power, the stronger the graphics card performance and the greater the heat dissipation required.

Newer firmware (e.g. Legion Pro 7 Gen 10): the TGP itself.
Older firmware (e.g. Legion 5 Gen 7): the additional power on top of the base TGP of the card (up to 10, 20 or 35 W by the card, the default is 0 W).</source>
            <translation>由固件控制的独立显卡目标功耗上限（cTGP）。数值越高游戏性能越强，发热也越大。</translation>
        </message>
        <message>
            <source>CPU to GPU Dynamic Boost</source>
            <translation>CPU 至 GPU 动态加速（Dynamic Boost）</translation>
        </message>
        <message>
            <source>This is the maximum additional power that can be allocated to the GPU from the CPU based on CPU usage. The higher the value, the better the performance of applications that use the GPU.</source>
            <translation>根据负载从 CPU 动态分配给独立显卡的最大额外功耗（NVIDIA Dynamic Boost）。</translation>
        </message>
        <message>
            <source>When the graphics card reaches the temperature set in the thermal wall, it will automatically limit the frequency to control the temperature; this option can be used to limit the power consumption of the GPU.</source>
            <translation>当独立显卡核心达到该温度墙时自动降频控温。</translation>
        </message>
        <message>
            <source>No NVIDIA GPU or the proprietary NVIDIA driver (NVML) is not installed</source>
            <translation>未检测到 NVIDIA 显卡，或未安装专有 NVIDIA 驱动（NVML）</translation>
        </message>
        <message>
            <source>Requires the Intel P-State driver (intel_pstate), not used by this CPU</source>
            <translation>需要 Intel P-State 驱动（intel_pstate），当前 CPU 未使用该驱动</translation>
        </message>
        <message>
            <source>Requires the AMD P-State driver (amd-pstate), not used by this CPU</source>
            <translation>需要 AMD P-State 驱动（amd-pstate），当前 CPU 未使用该驱动</translation>
        </message>
        <message>
            <source>No 4-zone RGB keyboard was found</source>
            <translation>未检测到 4 分区 RGB 键盘</translation>
        </message>
        <message>
            <source>Requires the Intel uncore frequency driver (intel_uncore_frequency)</source>
            <translation>需要 Intel Uncore 频率驱动（intel_uncore_frequency）</translation>
        </message>
        <message>
            <source>Requires the Intel processor thermal device (TCC offset)</source>
            <translation>需要 Intel 处理器温控设备（TCC 偏移）</translation>
        </message>
        <message>
            <source>No discrete NVIDIA GPU was found</source>
            <translation>未检测到独立 NVIDIA 显卡</translation>
        </message>
        <message>
            <source>No integrated GPU with a frequency control was found (Intel i915 / xe, AMD amdgpu)</source>
            <translation>未检测到支持调频的集成显卡（Intel i915 / xe、AMD amdgpu）</translation>
        </message>
        <message>
            <source>The BIOS keeps the control of PCIe ASPM (ACPI FADT) or the kernel has it disabled, the policy can not be changed</source>
            <translation>BIOS 锁定了 PCIe ASPM 控制权（ACPI FADT）或内核已禁用该功能，无法修改策略</translation>
        </message>
        <message>
            <source>Clock offset of the NVIDIA GPU, a higher value overclocks (too much makes the GPU unstable). The default is 0 MHz.</source>
            <translation>NVIDIA 显卡频率偏移量，正值超频（过高会导致画面花屏或驱动崩溃），默认 0 MHz。</translation>
        </message>
        <message>
            <source>GPU Clock Offset</source>
            <translation>显卡核心频率偏移</translation>
        </message>
        <message>
            <source>Memory Clock Offset</source>
            <translation>显存频率偏移</translation>
        </message>
        <message>
            <source>Power down when idle</source>
            <translation>空闲时自动断电休眠</translation>
        </message>
        <message>
            <source>Runtime power management of the discrete GPU (PCI power/control = auto): in the hybrid mode the GPU is powered down when no application uses it, which saves 5 - 15 W on the battery.

The NVIDIA driver enables it itself (DynamicPowerManagement); disabled (on) the GPU stays powered all the time. Keep it enabled unless you debug a problem of the GPU. The default is on.</source>
            <translation>独立显卡运行时电源管理（PCI power/control = auto）：在混合模式下无任务时自动断电休眠，离电可节省 5–15 W 功耗。默认开启。</translation>
        </message>
        <message>
            <source>State</source>
            <translation>运行状态</translation>
        </message>
        <message>
            <source>active: the GPU is powered (an application uses it, or the power management is disabled)
suspended: the GPU is powered down (saves power)
In the dGPU only mode (G-Sync) the GPU drives the display and is always active.</source>
            <translation>active：独显正在供电工作；suspended：独显已断电休眠省电。独显直连模式下始终为 active。</translation>
        </message>
        <message>
            <source>PCI device</source>
            <translation>PCI 设备地址</translation>
        </message>
        <message>
            <source>PCI address of the discrete GPU.</source>
            <translation>独立显卡的 PCI 总线地址。</translation>
        </message>
        <message>
            <source>Minimal frequency</source>
            <translation>最低频率</translation>
        </message>
        <message>
            <source>The lowest frequency of the integrated GPU.

A higher minimum makes the desktop and video smoother and the GPU faster to react, at the cost of a higher power in idle. The default is the lowest value of the driver.</source>
            <translation>集成显卡最低运行频率。适当提高可使桌面动画更顺滑，但会略微增加待机功耗。</translation>
        </message>
        <message>
            <source>Maximal frequency</source>
            <translation>最高频率</translation>
        </message>
        <message>
            <source>The highest frequency of the integrated GPU.

A lower maximum saves power and heat (the CPU and the iGPU share the power limit and the cooler: more boost is left for the CPU), the graphics gets slower. The default is the highest value of the hardware (RP0).</source>
            <translation>集成显卡最高运行频率。适当限制可把更多功耗预算留给 CPU 核心或延长续航。</translation>
        </message>
        <message>
            <source>Boost frequency</source>
            <translation>睿频加速频率</translation>
        </message>
        <message>
            <source>The frequency the i915 driver uses at once for a waiting client (e.g. a frame of a game which comes late). Usually the same as the maximum.

The default is the highest value of the hardware (RP0).</source>
            <translation>核显驱动面对突发渲染请求时瞬时拉升的加速频率。</translation>
        </message>
        <message>
            <source>Most efficient frequency</source>
            <translation>最佳能效频率</translation>
        </message>
        <message>
            <source>The frequency with the best performance per watt (RP1 / RPe): a good maximum for the battery.</source>
            <translation>能效比最高的甜点频率（RP1 / RPe），非常适合作为电池供电时的上限。</translation>
        </message>
        <message>
            <source>Current frequency</source>
            <translation>当前频率</translation>
        </message>
        <message>
            <source>The frequency the GPU runs now (0 when it is idle, read when the page was loaded).</source>
            <translation>当前核显运行频率（空闲时可能为 0，打开页面时读取）。</translation>
        </message>
        <message>
            <source>Driver</source>
            <translation>内核驱动</translation>
        </message>
        <message>
            <source>Disable Touchpad</source>
            <translation>禁用触控板</translation>
        </message>
        <message>
            <source>When enabled, the touchpad will be disabled. The default is off.</source>
            <translation>开启后将锁定并禁用触控板，防止游戏误触。默认关闭。</translation>
        </message>
        <message>
            <source>Disable Windows Key</source>
            <translation>禁用 Win / Super 键</translation>
        </message>
        <message>
            <source>When enabled, the Windows key will be disabled. The default is off.</source>
            <translation>开启后将禁用 Windows / Super 键，防止游戏误按切出桌面。默认关闭。</translation>
        </message>
        <message>
            <source>Battery Conservation Mode</source>
            <translation>电池养护模式（限制充电至 80%）</translation>
        </message>
        <message>
            <source>Charging stops at about 80 % to extend the battery life (rapid charge is switched off). The default is off.</source>
            <translation>将电池电量上限限制在约 80% 以延缓老化（同时关闭快充）。长期插电强烈建议开启。</translation>
        </message>
        <message>
            <source>Rapid Charge</source>
            <translation>极速快充</translation>
        </message>
        <message>
            <source>Faster charging of the battery (the conservation mode is switched off). The default is off.</source>
            <translation>提高电池充电功率以快速补电（会自动关闭电池养护模式）。默认关闭。</translation>
        </message>
        <message>
            <source>USB Charging When Off</source>
            <translation>关机 USB 供电（Always-On USB）</translation>
        </message>
        <message>
            <source>The USB port charges devices also when the notebook is off or sleeping</source>
            <translation>笔记本关机或睡眠状态下仍允许 USB 接口为手机等外设充电。</translation>
        </message>
        <message>
            <source>Fn Lock</source>
            <translation>Fn 功能键锁定</translation>
        </message>
        <message>
            <source>F1 - F12 work as function keys without Fn (the same as Fn+Esc). The default is off.</source>
            <translation>开启后无需按住 Fn 即可直接使用 F1–F12 标准功能键（等同于 Fn+Esc）。</translation>
        </message>
        <message>
            <source>Camera Power</source>
            <translation>摄像头电源</translation>
        </message>
        <message>
            <source>Turns the camera on or off</source>
            <translation>开启或关闭摄像头模块供电。</translation>
        </message>
        <message>
            <source>Instant Boot (Charger)</source>
            <translation>插电自动开机（电源适配器）</translation>
        </message>
        <message>
            <source>The notebook turns on when the charger is connected</source>
            <translation>连接交流电源适配器时自动开机。</translation>
        </message>
        <message>
            <source>Instant Boot (USB-C)</source>
            <translation>插电自动开机（USB-C PD）</translation>
        </message>
        <message>
            <source>The notebook turns on when a USB-C power delivery charger is connected</source>
            <translation>连接 USB-C PD 充电器时自动开机。</translation>
        </message>
        <message>
            <source>Flip to Start</source>
            <translation>开盖自动开机</translation>
        </message>
        <message>
            <source>The notebook turns on when the lid is opened</source>
            <translation>打开笔记本屏幕盖子时自动开机。</translation>
        </message>
        <message>
            <source>Display Overdrive</source>
            <translation>屏幕超频响应（OverDrive）</translation>
        </message>
        <message>
            <source>Faster response of the display (less motion blur)</source>
            <translation>加快屏幕灰阶响应速度，减少高速画面拖影。</translation>
        </message>
        <message>
            <source>Y Logo Light</source>
            <translation>A 面拯救者 Y 灯</translation>
        </message>
        <message>
            <source>The light of the Y logo on the lid</source>
            <translation>控制顶盖拯救者 Y 字标识灯开关。</translation>
        </message>
        <message>
            <source>Ports Light</source>
            <translation>尾部接口指示灯</translation>
        </message>
        <message>
            <source>The light of the ports on the back</source>
            <translation>控制机身背部 I/O 接口区域背光灯开关。</translation>
        </message>
        <message>
            <source>Keyboard Backlight</source>
            <translation>键盘白色背光</translation>
        </message>
        <message>
            <source>The white backlight of the keyboard, the same as Fn+Space</source>
            <translation>固件控制的白色键盘背光档位（等同于 Fn+Space）。</translation>
        </message>
        <message>
            <source>GPU mode</source>
            <translation>显卡工作模式</translation>
        </message>
        <message>
            <source>Switching to or from dGPU only (G-Sync) requires a system restart.</source>
            <translation>在混合模式与独显直连（G-Sync）之间切换需要重启系统。</translation>
        </message>
        <message>
            <source>PCIe power saving (ASPM)</source>
            <translation>PCIe 链路节能策略（ASPM）</translation>
        </message>
        <message>
            <source>Active State Power Management of the PCIe links (GPU, NVMe disk, Wi-Fi, ...): the links go to low power states when they are idle.

⚪ default - the setting of the BIOS (recommended)
🔴 performance - ASPM off: the lowest latency, the highest power
🟢 powersave - L0s / L1 states: lower power in idle
🔵 powersupersave - also the L1 substates: the lowest power in idle

The power saving states can cause problems with some devices (a disk or a Wi-Fi card not responding): if it happens, set default again.</source>
            <translation>控制 PCIe 总线设备（显卡、NVMe 硬盘、网卡等）空闲时的低功耗状态。

⚪ default — 跟随 BIOS 默认策略（推荐）
🔴 performance — 关闭 ASPM，延迟最低、功耗最高
🟢 powersave — 启用 L0s / L1 节能状态
🔵 powersupersave — 启用深度 L1 子状态，待机最省电

若出现网卡或硬盘断连异常，请切回 default。</translation>
        </message>
        <message>
            <source>Off</source>
            <translation>关闭</translation>
        </message>
        <message>
            <source>Hybrid Mode (Default)</source>
            <translation>混合模式（默认）</translation>
        </message>
        <message>
            <source>Both iGPU and dGPU are available, automatic switching</source>
            <translation>核显与独显均启用，按需自动切换</translation>
        </message>
        <message>
            <source>Hybrid Mode (Auto)</source>
            <translation>混合模式（自动节能）</translation>
        </message>
        <message>
            <source>Automatic GPU switching with power optimization</source>
            <translation>自动显卡切换，电池供电时关闭独显省电</translation>
        </message>
        <message>
            <source>iGPU Only</source>
            <translation>纯集显模式</translation>
        </message>
        <message>
            <source>Only integrated GPU is active, discrete GPU is disabled</source>
            <translation>仅启用集成显卡，关闭独立显卡</translation>
        </message>
        <message>
            <source>dGPU Only (G-Sync)</source>
            <translation>独显直连（G-Sync）</translation>
        </message>
        <message>
            <source>Only discrete GPU is active, G-Sync enabled</source>
            <translation>仅启用独立显卡直连屏幕，支持 G-Sync</translation>
        </message>
        <message>
            <source>Integrated Only (BIOS)</source>
            <translation>纯核显（BIOS 设置）</translation>
        </message>
        <message>
            <source>The discrete GPU is switched off in the BIOS (GPU Working Mode: Integrated), it is not in the system. Set in the BIOS setup (F2).</source>
            <translation>独立显卡已在 BIOS 中关闭，如需恢复请进入 BIOS（F2）修改。</translation>
        </message>
        <message>
            <source>Power Profile</source>
            <translation>性能模式</translation>
        </message>
        <message>
            <source>Custom - Toggle Fn+Q</source>
            <translation>允许 Fn+Q 切换到自定义模式</translation>
        </message>
        <message>
            <source>UNKNOWN</source>
            <translation>未知模式</translation>
        </message>
        <message>
            <source>QUIET</source>
            <translation>安静模式</translation>
        </message>
        <message>
            <source>BALANCED</source>
            <translation>均衡模式</translation>
        </message>
        <message>
            <source>PERFORMANCE</source>
            <translation>野兽模式</translation>
        </message>
        <message>
            <source>EXTREME</source>
            <translation>极速模式</translation>
        </message>
        <message>
            <source>CUSTOM</source>
            <translation>自定义模式</translation>
        </message>
        <message>
            <source>Collect power statistics</source>
            <translation>采集硬件功耗统计</translation>
        </message>
        <message>
            <source>The daemon samples the CPU power, temperature and throttling and the throttling of the integrated GPU every second and keeps the last 10 minutes in memory. The power assistant compares them with the settings (e.g. the CPU throttles by the temperature below its power limit). Nothing is saved, the cost is a few file reads per second. The default is on.</source>
            <translation>守护进程每秒采样 CPU 功耗、温度及降频状态并保留最近 10 分钟内存记录，供功耗诊断助手分析。不写盘、开销极低，默认开启。</translation>
        </message>
        <message>
            <source>Effect</source>
            <translation>灯效模式</translation>
        </message>
        <message>
            <source>Speed</source>
            <translation>动画速度</translation>
        </message>
        <message>
            <source>Speed of the breath, wave and smooth effects</source>
            <translation>呼吸、波浪与渐变灯效的变换速度</translation>
        </message>
        <message>
            <source>Brightness</source>
            <translation>背光亮度</translation>
        </message>
        <message>
            <source>Direction</source>
            <translation>波浪方向</translation>
        </message>
        <message>
            <source>Direction of the wave effect</source>
            <translation>波浪灯效的流动方向</translation>
        </message>
        <message>
            <source>Zone 1</source>
            <translation>分区 1</translation>
        </message>
        <message>
            <source>Zone 2</source>
            <translation>分区 2</translation>
        </message>
        <message>
            <source>Zone 3</source>
            <translation>分区 3</translation>
        </message>
        <message>
            <source>Zone 4</source>
            <translation>分区 4</translation>
        </message>
        <message>
            <source>Preset</source>
            <translation>灯效预设</translation>
        </message>
        <message>
            <source>Static</source>
            <translation>常亮</translation>
        </message>
        <message>
            <source>Breath</source>
            <translation>呼吸</translation>
        </message>
        <message>
            <source>Wave</source>
            <translation>波浪</translation>
        </message>
        <message>
            <source>Smooth</source>
            <translation>渐变</translation>
        </message>
        <message>
            <source>Left to right</source>
            <translation>从左到右</translation>
        </message>
        <message>
            <source>Right to left</source>
            <translation>从右到左</translation>
        </message>
    </context>
    <context>
        <name>SavedProfilesPanel</name>
        <message>
            <source>Saved Profiles</source>
            <translation>已保存方案</translation>
        </message>
        <message>
            <source>No saved profiles yet — create one on the Profiles page.</source>
            <translation>尚无已保存方案 — 可在“配置方案”页面创建。</translation>
        </message>
        <message>
            <source>Load</source>
            <translation>加载</translation>
        </message>
    </context>
    <context>
        <name>Section</name>
        <message>
            <source>Preset</source>
            <translation>预设</translation>
        </message>
        <message>
            <source>Not connected to the daemon</source>
            <translation>未连接到守护进程</translation>
        </message>
        <message>
            <source>Requires the Lenovo Legion kernel driver (lenovo_legion)</source>
            <translation>需要联想拯救者内核驱动（lenovo_legion）</translation>
        </message>
        <message>
            <source>The daemon provides no data for this group</source>
            <translation>守护进程未提供该分组数据</translation>
        </message>
        <message>
            <source>All values are at defaults</source>
            <translation>全部参数均为默认值</translation>
        </message>
        <message>
            <source>Reset to defaults (applied by Apply)</source>
            <translation>恢复为默认值（需点击“应用”生效）</translation>
        </message>
        <message>
            <source>Not available</source>
            <translation>不可用</translation>
        </message>
    </context>
    <context>
        <name>SettingsPage</name>
        <message>
            <source>1 change not applied</source>
            <translation>有 1 项修改尚未应用</translation>
        </message>
        <message>
            <source>%1 changes not applied</source>
            <translation>有 %1 项修改尚未应用</translation>
        </message>
        <message>
            <source>Cancel</source>
            <translation>取消</translation>
        </message>
        <message>
            <source>Apply</source>
            <translation>应用</translation>
        </message>
    </context>
    <context>
        <name>Shell</name>
        <message>
            <source>Dashboard</source>
            <translation>仪表盘</translation>
        </message>
        <message>
            <source>Power &amp; Thermal</source>
            <translation>功耗与散热</translation>
        </message>
        <message>
            <source>CPU Tuning</source>
            <translation>CPU 调校</translation>
        </message>
        <message>
            <source>GPU &amp; Device</source>
            <translation>显卡与设备</translation>
        </message>
        <message>
            <source>Profiles</source>
            <translation>配置方案</translation>
        </message>
        <message>
            <source>Keyboard</source>
            <translation>键盘灯效</translation>
        </message>
        <message>
            <source>Settings</source>
            <translation>设置</translation>
        </message>
        <message>
            <source>Information</source>
            <translation>系统信息</translation>
        </message>
        <message>
            <source>Help</source>
            <translation>帮助</translation>
        </message>
        <message>
            <source>Power adapter</source>
            <translation>电源适配器</translation>
        </message>
        <message>
            <source>Low wattage power adapter connected
The performance of the notebook is limited.</source>
            <translation>已连接低功率电源适配器
笔记本性能将受到限制。</translation>
        </message>
        <message>
            <source>Profile '%1' loaded automatically
%2.</source>
            <translation>已自动加载方案“%1”
%2。</translation>
        </message>
        <message>
            <source>Camera</source>
            <translation>摄像头</translation>
        </message>
        <message>
            <source>Camera shutter is open</source>
            <translation>摄像头物理开关已打开</translation>
        </message>
        <message>
            <source>Camera shutter is closed</source>
            <translation>摄像头物理开关已关闭</translation>
        </message>
        <message>
            <source>No supported RGB keyboard (per-key USB 048d:c1xx, c6xx, c9xx or 4-zone) was found</source>
            <translation>未检测到受支持的 RGB 键盘（单键 USB 048d:c1xx/c6xx/c9xx 或 4 分区键盘）</translation>
        </message>
        <message>
            <source>Legion Toolkit</source>
            <translation>拯救者工具箱</translation>
        </message>
        <message>
            <source>Linux Edition</source>
            <translation>Linux 增强版</translation>
        </message>
        <message>
            <source>About Lenovo Legion Linux Toolkit</source>
            <translation>关于联想拯救者工具箱 Linux 版</translation>
        </message>
        <message>
            <source>Quit</source>
            <translation>退出</translation>
        </message>
        <message>
            <source>Not connected to the daemon</source>
            <translation>未连接到守护进程</translation>
        </message>
        <message>
            <source>The page %1 needs LenovoLegion-Daemon. Check that the service runs (systemctl status lenovo-legion-daemon.service) and that your user is in the group legion.</source>
            <translation>页面“%1”需要 LenovoLegion-Daemon 服务。请检查服务是否运行（systemctl status lenovo-legion-daemon.service）且当前用户已加入 legion 用户组。</translation>
        </message>
        <message>
            <source>Reconnect</source>
            <translation>重新连接</translation>
        </message>
        <message>
            <source>Open Help</source>
            <translation>打开帮助</translation>
        </message>
        <message>
            <source>Daemon connected</source>
            <translation>守护进程已连接</translation>
        </message>
        <message>
            <source>Daemon disconnected</source>
            <translation>守护进程未连接</translation>
        </message>
        <message>
            <source>Restart needed</source>
            <translation>需要重启系统</translation>
        </message>
        <message>
            <source>Profile: &lt;b&gt;%1&lt;/b&gt;</source>
            <translation>当前方案：&lt;b&gt;%1&lt;/b&gt;</translation>
        </message>
        <message>
            <source>Active profile
The saved profile loaded last; all its settings are still active.</source>
            <translation>当前生效的配置方案
最后加载的已保存方案，其全部设置当前均处于生效状态。</translation>
        </message>
        <message>
            <source>Custom mode CPU/GPU power limits, range offsets and fan curve</source>
            <translation>自定义模式 CPU/GPU 功耗墙、上下限偏移与风扇转速曲线</translation>
        </message>
        <message>
            <source>Power Limits</source>
            <translation>功耗墙与偏移</translation>
        </message>
        <message>
            <source>Fan Curve</source>
            <translation>风扇曲线</translation>
        </message>
        <message>
            <source>Per-core &amp; per-CCD governor, EPP, frequency caps and P-State controls</source>
            <translation>分核与分 CCD 调速器、EPP 能效偏好、频率上限与 P-State 控制</translation>
        </message>
        <message>
            <source>Cores, Governor &amp; EPP</source>
            <translation>核心、调速器与 EPP</translation>
        </message>
        <message>
            <source>Frequency Limits</source>
            <translation>频率上下限</translation>
        </message>
        <message>
            <source>P-State &amp; Voltage</source>
            <translation>P-State 与电压</translation>
        </message>
        <message>
            <source>Graphics mode, NVIDIA clocks, hardware toggles and PCIe power saving</source>
            <translation>显卡工作模式、NVIDIA 频率偏移、硬件开关与 PCIe 节能</translation>
        </message>
        <message>
            <source>GPU</source>
            <translation>显卡</translation>
        </message>
        <message>
            <source>Device</source>
            <translation>设备</translation>
        </message>
        <message>
            <source>System</source>
            <translation>系统</translation>
        </message>
    </context>
    <context>
        <name>SystemPage</name>
        <message>
            <source>System</source>
            <translation>系统</translation>
        </message>
        <message>
            <source>PCIe Power Saving</source>
            <translation>PCIe 链路节能（ASPM）</translation>
        </message>
    </context>
    <context>
        <name>UnavailableCard</name>
        <message>
            <source>Not available</source>
            <translation>不可用</translation>
        </message>
    </context>
    <context>
        <name>VersionCheck</name>
        <message>
            <source>the daemon %1</source>
            <translation>守护进程 %1</translation>
        </message>
        <message>
            <source>the kernel module %1 %2</source>
            <translation>内核模块 %1 %2</translation>
        </message>
        <message>
            <source>Restart the system after the update: the application is %1, %2 (the daemon and the kernel modules are loaded at the boot).</source>
            <translation>更新后请重启系统：客户端为 %1，而当前运行的是 %2（守护进程与内核模块通常在开机时加载）。</translation>
        </message>
    </context>
</TS>
