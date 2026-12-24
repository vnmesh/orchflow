# 说明
OrchFlow是一组基于基于KCL的内核可编排组件库. 

# 特点
1. 灵活: 像是搭积木一样, 任意组合拆卸组件, 随时修改
2. 简单: 无需开发, 仅需编写配置文件, 降低内核功能构建难度
3. 兼容: 组件库兼容多个版本的内核
4. 热更新: 不影响整体工作的情况下在线替换组件 
5. 灰度: 可以同时加载不同版本的组件, 并将不同流量引向不同组件, 以进行灰度部署 
6. 稳定: 使用稳定的基础组件构建的服务自然具有很好的稳定性 

# 使用示例
```
# 编译KLC
sudo ./build_klc.sh

# 加载KLC到内核
sudo ./install_klc.sh

# 加载cnip和ipacl两个示例
sudo klctool load orch orch/cnip.orch
sudo klctool load orch orch/ipacl.orch

# 显示当前的组件组合
sudo klctool tree gw -s

# 显示IPACL配置
sudo klctool run ipacl/ipacl -- show rule

# 显示丢包日志
sudo klctool run ipacl/droplog -- show log
sudo klctool run cnip/droplog -- show log

# 可以暂停IPACL
sudo klctool disable group ipacl

# 再次开启IPACL
sudo klctool enable group ipacl

#卸载ipacl功能
sudo klctool unload group ipacl

#卸载cnip功能
sudo klctool unload group cnip

```

# 编排文件
| 名称 | 说明 |
| --- | --- |
| orch/ipacl.orch | IPACl功能 |
| orch/cnip.orch | 仅允许国内IP访问本机 |
| orch/doorbell.orch | 敲门系统. 敲门之后才能访问本机 |
| orch/proc.orch | 仅允许指定名字的进程访问网络 |

# 编排文件格式说明
```
# 全局配置
[.main]
#将组件加载到default命名空间, 如果不存在则创建一个新的命名空间
namespace= default

#工作组名称, 本文件的所有组件实例加载到这个工作组下
group = cnip

#加载完成后自动使能所有实例
enable = 1

#将XDP事件发生器注册到eth0接口, 它会将XDP事件转发到root组件
#xdp_dev = eth0

#XDP注册模式
#xdp_mode = xdpgeneric

# 加载组件实例
[.member]
#加载root实例, 注册到netfilter local in, 组件为root_nf_local_in.sgw
root = root_nf_local_in.sgw

#加载droplog实例, 用于打印丢包日志
droplog = leaf_log_ippkt.sgw

#加载sip_traffic实例, 根据source IP指导报文进入下一个阶段
sip_traffic = traffic_sip_simple.sgw

#加载extract_sip实例, 从报文中提取源IP
extract_sip = pipe_extract_sip.data.sgw

#加载cnip实例, 判断IP是否中国IP
cnip = leaf_cnip_data.sgw

#加载pass实例, 允许报文通过
pass = leaf_pass.sgw

# 将实例进行组合
[.connection]
#将droplog关联到root的1号槽位
droplog = root/1

#将sip_traffic关联到root的0号槽位
sip_traffic = root/0

#将pass关联到sip_traffic的0号槽位
pass = sip_traffic/0

#将extract_sip关联到sip_traffic的1号槽位
extract_sip = sip_traffic/1

#将cnip关联到extract_sip的0号槽位
cnip = extract_sip/0

# 对sip_traffic实例进行配置, 指导不同流量进入不同槽位
[sip_traffic]
cmd = add 192.168.0.0/16 0
cmd = add 172.16.0.0/12 0
cmd = add 10.0.0.0/8 0
cmd = add 127.0.0.0/8 0
cmd = default slot 1
```

