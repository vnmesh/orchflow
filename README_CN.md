# 说明
OrchFlow是一款基于基于KCL的内核可编排组件库. 

# 特点
1. 灵活编排: 像是搭积木一样构建内核功能 
2. 热更新: 不影响整体工作的情况下替换组件 
3. 灰度更新: 可以同时加载不同版本的组件, 并将不同流量引向不同组件, 以进行灰度部署 
4. 隔离: 可创建多个命名空间和工作组共同工作 
5. 稳定: 使用稳定的基础组件构建的服务自然具有很好的稳定性 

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

# 可以暂停IPACL
sudo klctool disable group ipacl

# 再次开启IPACL
sudo klctool enable group ipacl

#卸载ipacl功能
sudo klctool unload group ipacl

#卸载cnip功能
sudo klctool unload group cnip

```

# 说明
| 名称 | 说明 |
| --- | --- |
| orch/ipacl.orch | IPACl功能 |
| orch/cnip.orch | 仅允许国内IP访问本机 |
| orch/doorbell.orch | 敲门系统. 敲门之后才能访问本机 |
| orch/proc.orch | 仅允许指定名字的进程访问网络 |

