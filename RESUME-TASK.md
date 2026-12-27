# BSD45 任务恢复文本（全项目唯一恢复入口）

> ## ★ 唯一恢复入口（2026-12-17 整理，2026-12-26 暂停更新）
>
> 新机器只读本文件即可恢复。**当前未完成的任务只有文末 `### ★ S577` 一处入口**
> （在 BSD45 客机内运行 `hello.exe`（托管运行时）；验收：客机内打印
> `Hello from BSD45 C#` 并退出 0）。**硬约束：一定要用 BSD45 上的 gdb 调试 BSD45 上的 CLR
> 运行 `hello.exe`，用 `kdb` 调试内核来定位问题；执行任务时开启多核编译
> （host `windows make -j6` + guest `bsd45 make -j6`）。**
> 2026-12-24 已完成 [S578](TASKDETAILS.md#s578)：4.3-Reno `kdb` 移植为 BSD45 内核调试器
> （`bsd45/kernel/kdb/` + `kernel/arch/i386/kdb_machdep.c` + `tools/gen_kdb_syms.py`，
> 内嵌 1475 符号，QEMU 串口实测 `kdb` 进入/断点命中/寄存器/栈回溯/表达式/符号解析全通过，
> 提交 `0170dce3` 已推 `origin main`），现在内核态故障可直接用 `kdb` 定位，CLR 仍用客机 gdb-4.7 调试。
> 2026-12-26 已完成 [S579](TASKDETAILS.md#s579)：S577 续做一批修复——`bsd45_dbg_verbose`
> 统一关闭串口刷屏、S577-9 `ptrace` 读错误哨兵并重编 `libc.a`、GC `gmallocHeap` sbrk 桩、
> FJIT/CLR cdecl ABI 批修与 EH/Frame vtable 适配、80 个已补丁 SSCLI 源文件入库、客机 gdb
> `g1..g68` 调试脚本入库。
>
> 任务 2026-12-26 07:00 暂停在 S577 续做现场（正文见 [`TASKDETAILS.md#s577`](TASKDETAILS.md#s577)
> 与 [`TASKDETAILS.md#s579`](TASKDETAILS.md#s579)）：12-24 定位的 `MethodTable::IsClassInited(NULL)`
> 之后，12-26 这一轮已落地 S579 的一批修复并用客机 gdb 继续追踪，最后一份调试脚本是 `g68.cmd`
> （在 `CallDescrWorker` 三个入口下断点看寄存器/栈）；`hello.exe` 仍未打印 `Hello from BSD45 C#`。
> 下一步见文末 ★ S577。
>
> **本文件只保留未完成任务（★ S577）的正文全文与细节**；§六 是全部**已完成任务**的
> 索引，一行一个（`- [Sxxx](TASKDETAILS.md#sxxx) — 摘要（日期）`，格式同 `S572` 行），
> 正文全文在 [`TASKDETAILS.md`](TASKDETAILS.md) 的 `## Sxxx` 小节；更新本文件时必须
> 同步更新 `TASKDETAILS.md`。项目概览见 [`README.md`](README.md)。
>
> 写作约定（仅针对本文件）：用户说“写这个文件”默认指追加写；只有明确说
> “覆盖 / 重写 / 替换全文 / 整理重排”时才允许重排。

### 〇、新机器恢复（克隆 → 构建 → 验收）

1. **克隆**（主仓即完整源码；`alloc` 是独立镜像远端，内容相同，只作备份）：
   ```bash
   git clone https://github.com/moccuishle/BSD45_multi_core_process.git work
   cd work                 # 仓库根：RESUME-TASK.md 在这里，源码在 bsd45/
   git remote add alloc https://github.com/moccuishle/BSD45_multiprocess_allocation.git
   git fetch alloc
   ```
   已配 SSH 时可用 `ssh://ssh.github.com:443/moccuishle/BSD45_multi_core_process.git`。
   只恢复任务而暂不构建时，读本文件 §〇.4 与文末 `★ S577`。

2. **工具链**：
   - Windows：MSYS2 ucrt64（`make`、`gcc`、`objcopy`、`arm-none-eabi-gcc`、
     `qemu-system-*`、`xorriso`）+ PowerShell 5；脚本用 `tools-find.ps1` 找工具。
   - 本机另有 VMware Workstation 17.6.1（6 vCPU 路线，
     `tools\vm_pipe_run.py` 经命名管道 `bsd45_vm_serial` 驱动串口）；
     Python 用 `C:\Users\Administrator\.workbuddy\binaries\python\versions\3.13.12\python.exe`
     或 PATH 里的 `python`。
   - 端口与 QEMU 机器：i386/amd64 → `qemu-system-i386`；ARM →
     `qemu-system-arm -M virt -cpu cortex-a15`；MIPS → `qemu-system-mipsel -M malta`。

3. **构建与快速验收**（生成物都不入库）：
   ```bash
   cd bsd45
   powershell -NoProfile -ExecutionPolicy Bypass -File build_kernel.ps1   # i386
   powershell -NoProfile -ExecutionPolicy Bypass -File tools\test_s3.ps1  # S3: PASSED
   powershell -NoProfile -ExecutionPolicy Bypass -File tools\test_arm.ps1 # arm monitor: PASSED
   bash tools/check-x86-coupling.sh        # 期望 coupling gate: OK（9 项 PASS）
   ```
   需要 ISO 时：`build_iso.ps1`（VM 开着会报被占用，先 `vmrun -T ws stop <vmx> hard`）。
   VMware 6 核客机走 `build\vmware\bsd45\bsd45.vmx`，数据盘 `build\boot.vmdk` → `build\boot.jlfs`
   （1.5 GiB）；启动/停止：`vmrun -T ws start <vmx> nogui` / `vmrun -T ws stop <vmx> hard`；
   起 VM 前删 `build\*.lck`、`build\vmware\bsd45\*.lck`。

4. **从哪继续（唯一未完成任务 ★ S577）**：其余均已完成（含 S576-23/24 与 2026-12-26 的 S579），
   一行一个见 §六；已封板项见 §五，不要重做。S577 已完成正文（S577-1..19）见
   [`TASKDETAILS.md#s577`](TASKDETAILS.md#s577)，12-26 续做正文见
   [`TASKDETAILS.md#s579`](TASKDETAILS.md#s579)，当前现场与未完成清单见文末 `★ S577`。
   新机器从零重建盘/ISO/客机环境：按 `TASKDETAILS.md#s576` 的 I.3 节（放外部源码树→补丁→
   `build_kernel.ps1`/`build_iso.ps1`→`tools\mk_ksrc_jlfs.ps1` 打 1.5 GiB `build/boot.jlfs`），
   再注入 gdb 树（`MSYS2_ARG_CONV_EXCL='*' python tools/jlfs_addtree.py build/boot.jlfs /edg30/gdb-4.7.LBL rootfs_overlay/usr/gdb-4.7.LBL`）。
   **注意**：仓库已跟踪 `rootfs_overlay/usr/shared-source-cli-2.0-master/` 下 80 个已补丁 SSCLI 文件
   （其中 14 个 12-26 手改只在文件里、未并回补丁脚本）；解压桌面 `shared-source-cli-2.0-master.zip`
   时不要覆盖这些已有文件（或解压后 `git checkout -- bsd45/rootfs_overlay/usr/shared-source-cli-2.0-master` 还原），
   再按需跑幂等脚本 `patch_sscli_hdrs.py`→`patch_vm_asm.py`→`strip_asm_comments.py`→`prep_guest_asm.py`。
   客机内 `sh /mnt/edg30/run_w99.sh` 全量重建 `/mnt/tmp/runtime_wks`（`csc_wks`/`hello.exe` 另按
   `build_wave3.sh`/`link_csc.sh`/`test_csc.sh`），之后每次改 stub/CLR 用 `sh /mnt/edg30/relink_rt.sh`
   （改了 `jitinterface`/`vm/i386`/`stublinkerx86`/FJIT/more 时用 `bsd45/build/rebuild_abi_new.sh` 重建 ABI 相关对象）。

5. **提交约定（必须）**：每阶段同时推 `origin main` 与 `alloc main`；本机推送可用
   `GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=accept-new -p 443 -o HostName=ssh.github.com" git push ...`；
   提交身份 `deepseekv4flash`。

> 生成物 `bsd45/build/`、`bsd45/out/`、`bsd45/hdd/BSD45.JLFS`、`BSD45.FFS`、
> `*.iso`、`*.img`、`rootfs_overlay\usr\shared-source-cli-2.0-master`（175 MB）
> 均不入库，克隆后由脚本/素材重建；不要提交它们。

### 一、当前状态（2026-12-26 07:00 暂停点）

- **2026-12-26 已完成（最新）**：[S579](TASKDETAILS.md#s579) — S577 续做一批修复：内核/libc 串口诊断统一归 `bsd45_dbg_verbose`（默认 0）；S577-9 `ptrace` 读错误改 `0x7FF00xxx` 哨兵并重编 `libc.a`（219,672→217,328 B）；新增 GC `gmallocHeap::wsbrk/gcleanup`（32 MiB mmap 模拟 sbrk）；SSCLI 80 个已补丁源文件入库（含 14 个新改动：FJIT/CLR cdecl ABI、快速分配器/字符串分配、`excep.cpp`/`frames.cpp` 适配）；新增 `rebuild_abi_new.sh` 等重链脚本与客机 gdb `g1..g68` 调试脚本。
- **2026-12-24 已完成**：[S578](TASKDETAILS.md#s578) — 4.3-Reno `kdb` 移植为 BSD45 i386 内核调试器（符号表内嵌 1475 符号，QEMU 串口验收，提交 `0170dce3`）；S577 已完成调试定位 S577-19（正文见 `TASKDETAILS.md#s577`）。
- **唯一未完成任务：★ S577（进行中，正文见文末）**：在 BSD45 客机内运行 `hello.exe`（托管运行时），验收为客机打印 `Hello from BSD45 C#` 并退出 0。最新现场为 **2026-12-26 07:00 备份点**（`BSD45_temporary` 提交 `4a242281`）：修复后仍在客机用 gdb 追新崩溃，最后一份脚本 `g68.cmd` 对 `CallDescrWorker` 三个入口下断点；**尚无成功运行记录**，具体现场与下一步见文末 ★ S577 A/B。
- **已完成任务**（正文全文均在 [`TASKDETAILS.md`](TASKDETAILS.md)，一行一个链接见 §六）：
  S579 S577 续做（12-26 修复批与 gdb 调试脚本，`#s579`）、S578 内核 `kdb` 移植（`#s578`）、S577 已完成 S577-1..19（`#s577`）、S576 客机内 CLR 全量链接与 C# 编译器链路（`#s576`）、S575 客机内 SSCLI PAL 构建链（`#s575`）。
- 范围口径：客户机内编译内核、`mkfs.jlfs` 都已做；ISO 打包只在宿主侧做（`build_iso.ps1`；
  VMware 用数据盘 `build\boot.jlfs`，由 `build\boot.vmdk` 指向）。
  **硬约束：所有客机编译必须在 BSD45 客机内完成**（宿主只负责构建内核/ISO/打包 JLFS 盘与驱动 VM）。

### 二、下一步

只做文末 `### ★ S577` 列出的未完成项。内核调试用 [S578](TASKDETAILS.md#s578) 的 `kdb`
（monitor 输入 `kdb`，或 panic/断点自动进入；`:b`/`:d`/`:c`/`:s`/`$r`/`$c`/`?`；地址需 `0x` 前缀），
CLR 调试必须用客机 gdb-4.7，编译必须 host/guest 双端 `make -j6`。当前按 ★ S577 B.1：
**以 `4ecc04ac` 实际状态为准（2026-12-27 07:49 最后一笔；`g69..g116` 已入库）**，最新现场是
`g116` 的 SIGSEGV（`0x4db30db2` `movsbl (%ecx),%eax`，ECX=0，FJIT 代码
`ResourceManager::GetSatelliteAssembliesFromConfig+0x2a`；此前 `AppDomain.get_FusionStore` 返回 NULL；
g116 那次运行 547 个 JITM 里没有 `AppDomain::SetupDomain`/`SetupFusionStore`，怀疑默认域
`_FusionStore` 从未被 SetupDomain 赋值，详见 [S580](TASKDETAILS.md#s580)）。先在新重建的客机里
用 gdb 复核该现场（空检查前是谁返回的 0、get_FusionStore 机器码与 this 字段偏移、SetupDomain 是否被调），
再修到 `hello.exe` 打印 `Hello from BSD45 C#` 并退出 0；随后回归、清理诊断分支、把手工 SSCLI 改动并回
补丁脚本、备份盘并按 §四 推送。
### 三、构建与验证（判据）

```bash
cd bsd45
make arch=x86        # i386：全量编译 + 链接
make arch=arm        # ARM：对象级交叉编译
make arch=amd64      # amd64：对象级交叉编译
make arch=mips       # MIPS：对象 + ELF 链接（lld）
make test-mips       # MIPS：QEMU Malta 启动 + 自动执行 help/mem
bash tools/check-x86-coupling.sh   # 必须 9 项 PASS / coupling gate: OK
```

- i386 判据：输出 `built .../bsd45.elf`，exit 0。
- ARM/amd64 判据：输出 `objects built`，exit 0；`CROSS_LINK=1` 时出 ELF。
- Windows 交叉前置包：`mingw-w64-ucrt-x86_64-clang`、`mingw-w64-ucrt-x86_64-lld`。
- 对象目录：`BSD45_OBJDIR`，默认 i386 `build/obj`，交叉为 `build/obj-<arch>`。
- 客机 EDG/VMware 路线：`tools\vm_pipe_run.py --pipe bsd45_vm_serial --log <log>
  --script-file <txt> --done <MARK>`，脚本开头 `smpon` → `smpuser 1` → `shell`；
  编译临时目录一律 `TMPDIR=/mnt/tmp`；日志在 `build\vmware\bsd45\`。
- 证据提取（从 JLFS 盘取客机文件，Git Bash 下必须带 `MSYS2_ARG_CONV_EXCL='*'`）：
  `MSYS2_ARG_CONV_EXCL='*' python hdd/jlfs_extract.py build/edg30s.jlfs /mnt/tmp/<x> build/guest_artifacts/<x>`

### 四、仓库与提交签名

- 主仓：`git@github.com:moccuishle/BSD45_multi_core_process.git`
- 镜像：`git@github.com:moccuishle/BSD45_multiprocess_allocation.git`（远端名 `alloc`）
- 每阶段：`git push origin main` 后 `git push alloc main`；身份 `deepseekv4flash`。
- **本工作副本（2026-12-26 小时备份仓库）**：`origin` = `git@github.com:moccuishle/BSD45_temporary.git`，无 `alloc` 远端；在本副本内只推 `origin main`（用户 2026-12-26 明确“只上传到 BSD45_temporary.git”），正式合入主仓时再按上面双远端推送。

### 五、已封板（不要重做）

- S0–S17、附录 A（`sig 11 (eip == va)` 已修复）、S500–S531 多架构/解耦/JLFS 系列
  （详见 `TASKDETAILS.md` 与 §六）。
- S532–S547 四端口回归、amd64 长模式、JLFS 双间接等；S548–S557 工具链自举；
  S561–S568 客机内构建链（内核、mkfs.jlfs、ld、文档）。
- [S574](TASKDETAILS.md#s574) — VM 生命周期与 OOM 剩余加固（A–E 五件套封板，`d6cc005`，2026-12-15）
- 全量回归基线：**25 PASSED / 0 FAILED / 1 SKIP**（`test_ipl` SKIP）。
- 明确不做：宿主交叉编译 CLR 产物；回头自举 gcc 2.95.3 / cfront 3.0.3；
  静态放大内核 `.bss`、开 WHPX；把 `build/vmware` 大镜像提交进 git。


### 六、已完成任务索引（一行一个，格式同 S572 行；点链接看 TASKDETAILS.md 正文全文）

**近期（2026-12-15 ~ 2026-12-28）**

- [S580](TASKDETAILS.md#s580) — S577 续做（2026-12-28，新机器从 `4ecc04ac` 重建）：宿主全量重建（`build_all_pcores.ps1 -Jobs 6`、1.5 GiB 数据盘 + gdb 树注入）、`mk_ksrc_jlfs.ps1 -ExtraFile` 目录项修复、VMware 分离式启动器（WMI `Win32_Process.Create`，避开工具 shell 进程树清理）、g116 SIGSEGV 定位（`0x4db30db2` 空检查，`get_FusionStore` 返回 NULL；547 个 JITM 里无 `SetupDomain`）；`hello.exe` 仍未打印目标输出（2026-12-28）
- [S579](TASKDETAILS.md#s579) — S577 续做（2026-12-26 备份点）：内核/libc 串口诊断统一 `bsd45_dbg_verbose`（默认 0）、S577-9 `ptrace` 读错误 `0x7FF00xxx` 哨兵并重编 `libc.a`、GC `gmallocHeap` sbrk 桩、FJIT/CLR cdecl ABI 批修与 `excep.cpp`/`frames.cpp` 适配、80 个已补丁 SSCLI 源文件与客机 gdb `g1..g68` 调试脚本入库；`hello.exe` 仍未打印目标输出（2026-12-26）
- [S578](TASKDETAILS.md#s578) — 4.3-Reno `kdb` 移植为 BSD45 i386 内核调试器（`kernel/kdb/` 9 文件 + `arch/i386/kdb_machdep.c` + `tools/gen_kdb_syms.py` 内嵌 1475 符号；scratch/zcomp 窗口挪到 `0xFE400000`/`0xFE470000`；QEMU 串口实测进入/断点命中/寄存器/栈回溯/表达式/符号解析全通过；2026-12-24）
- [S577](TASKDETAILS.md#s577) — S577 已完成 S577-1..19（2026-12-20 ~ 2026-12-24；12-26 续做见 [S579](#s579)；任务本身进行中，已完成正文见 `TASKDETAILS.md#s577`，唯一未完成现场见文末 ★ S577）：gdb-4.7/lex 源码入库、内核 `ptrace(2)`、GAS helper cdecl 修正、内核 poll/select 按 TCB 唤醒修复、PAL 只读 `MapViewOfFile` 改 `MAP_PRIVATE`、EDG 静态构造 `rt_ctors.c`、`#pragma pack` 工具链修复、247/247 CLR 对象重建与重链、libc pthread TLS 每线程修复、EDG EH 状态每线程化（`eh_tls.*`/`eh_fix.awk` v3/`fix_eh_intc.sh` + 5 个 makefile 钩子，`e92e6c56`）、客机 gdb 与内核 kdb 定位 `JIT_InitClass(NULL)`/`findClass` 返回 NULL 与 `mmap_fault` no-vma（S577-19）
- [S576](TASKDETAILS.md#s576) — 客机内 CLR 全量链接与 C# 编译器链路（S576-1..24：SMP 修复、247/247 对象、`cee_wks`、`csc_wks`、`hello.exe` 2048 B PE32；2026-12-17 ~ 2026-12-20）
- [S575](TASKDETAILS.md#s575) — 客机内 SSCLI PAL 构建链（A 可写 JLFS 盘 + 源码进客机 / B 44 个 PAL C 对象 → `librotor_pal.a` / C EDG 3.0 编出 `cfe` + `hello.cpp` 闭环；2026-12-15 ~ 2026-12-16）
- [S574](TASKDETAILS.md#s574) — VM 生命周期与 OOM 剩余加固（A–E 五件套封板，2026-12-15）

**更早（2026-12-11 ~ 2026-12-13）**

- [S572](TASKDETAILS.md#s572) — fork/VMA/共享映射、zcomp 保守处理、页释放防护、可复用内核堆（2026-12-13）
- [S568](docs/in-guest-kernel-build.md) — 客机构建流程文档 + `hdd/jlfs_extract.py` 入库（2026-12-13）
- [S567](TASKDETAILS.md#s567) — Ubuntu/bash 链路补齐（VMware 实测；`-t sh|test|yacc|flex|pcc`、`hbuild.sh`）（2026-12-13）
- [S566](TASKDETAILS.md#s566) — 客户机内 `mkfs.jlfs`，与宿主产物逐字节相同（2026-12-13）
- [S565](TASKDETAILS.md#s565) — 客户机内编译+链接的内核已能启动（2026-12-13）
- [S564](TASKDETAILS.md#s564) — 修 JLFS 目录三处真 bug；客户机内 `ld` 链接跑通（2026-12-13）
- [S563](TASKDETAILS.md#s563) — 客户机内内核编译 73/73 通过（2026-12-13）
- [S562](TASKDETAILS.md#s562) — `execve` 透传用户环境（修 `gcc: not found`）（2026-12-13）
- [S561](TASKDETAILS.md#s561) — `test`/`[` 内建、`mkdir -p`、`rm -f`（2026-12-13）
- [S557](TASKDETAILS.md#s557) — Windows 全量重建 + P1 压测 17 检查点（2026-12-12）
- [S556](TASKDETAILS.md#s556) — cfront 自举（暂停中）（2026-12-11）
- [S554](TASKDETAILS.md#s554) — libc 收敛为 arch / include / src（2026-12-11）
- [S553](TASKDETAILS.md#s553) — libc 目录重组（通用→src、指令集→arch、程序→userland）（2026-12-11）
- [S552](TASKDETAILS.md#s552) — pcc 进 rootfs、ccom 编成 guest ELF32（2026-12-11）
- [S551](TASKDETAILS.md#s551) — yacc/flex 用真 libc 编成 guest ELF32（2026-12-11）
- [S550](TASKDETAILS.md#s550) — JLFS 多块目录 + gcc-2.3.3 进 rootfs（2026-12-11）
- [S549](TASKDETAILS.md#s549) — lex / yacc / bison / flex 盘点与产出（2026-12-11）
- [S548](TASKDETAILS.md#s548) — 照 pcc 框架新写 i386 后端（ccom.i386）（2026-12-11）

**多架构 / 解耦 / 安装链（2026-12-07 ~ 2026-12-11）**

- [S547–S544](TASKDETAILS.md#status) — gcc-2.3.3 抽取、cfront 3.0.3、i386 真 rootfs 安装、Windows P1 压测（2026-12-07 ~ 2026-12-11）
- [S543–S533](TASKDETAILS.md#status) — 四端口回归、amd64 长模式/用户态实跑、JLFS 双间接（2026-12-07 ~ 2026-12-11）
- [S532–S520](TASKDETAILS.md#status) — 四端口回归、JLFS 大镜像、统一 `make arch=` 入口、MIPS 启动（2026-12-07 ~ 2026-12-11）
- [S519–S506](TASKDETAILS.md#status) — 多架构解耦 P1–P3、端口收口、中性符号迁出（2026-12-07 ~ 2026-12-11）
- [历史归档全文](TASKDETAILS.md#archive) — S0 ~ S505、§0/§1–§7.31、附录 A 逐条记录（2026-11-14 ~ 2026-12-09）

---


### ★ S577（进行中 —— 唯一恢复任务，2026-12-20 新立，2026-12-26 暂停更新）：在 BSD45 客机内运行 `hello.exe`（托管运行时）

**目标（验收判据）**：在 BSD45 客机（VMware，6 vCPU）里执行 `/mnt/tmp/hello.exe`
（或经 host 如 `/mnt/tmp/clix /mnt/tmp/hello.exe`），stdout 打印 `Hello from BSD45 C#`，
退出码 0；不依赖宿主代跑。

> 说明：`hello.exe` 是 **PE32/ECMA-335 托管程序集**（IL + 元数据，不是 BSD45 内核直接执行的
> ELF）；客机里原生运行的是 `csc_wks`/运行时 host 这些 ELF，托管程序集由 CLR EE 加载、
> FJIT 编译后执行。S576 已完成（见 §六 S576 行与 `TASKDETAILS.md#s576`）。
>
> 外部源码仓库（`shared-source-cli-2.0-master`、`4.4BSD-Lite2.tar.gz`、`reno-src-main.zip` 等）
> 由用户下次提供，不入库；我方的编译脚本、补丁、内核/libc/gdb/lex 源码与配置产物均入库。

#### A. 当前现场（2026-12-28 续跑；唯一未完成任务 ★ S577 的现场细节）

> S577-1..19 的**已完成任务正文**一律见 [`TASKDETAILS.md#s577`](TASKDETAILS.md#s577)；
> 2026-12-26 续做（S577 的修复批 + 调试脚本）正文见 [`TASKDETAILS.md#s579`](TASKDETAILS.md#s579)；
> 2026-12-27 备份与 2026-12-28 新机器重建/定位正文见 [`TASKDETAILS.md#s580`](TASKDETAILS.md#s580)；
> [S578](TASKDETAILS.md#s578) 的 `kdb` 内核调试器已上线（monitor `kdb` 或 panic/断点自动进入）。
> 本文件只保留下面这些**尚未完成问题的现场与续做信息**。

- **2026-12-28 当前现场（以 `4ecc04ac` 实际状态为准，正文 [S580](TASKDETAILS.md#s580)）**：
  宿主机从 0 重建 ISO / 1.5 GiB 数据盘 / 客机 gdb；客机 `run_w99.sh` 全量重建 `runtime_wks`。
  **12-27 并非停在 g68**：仓库已有 `g69..g116`（14 笔备份提交，01:51~07:49）+ 5 个新增 SSCLI 补丁文件
  （`clrex.cpp`/`pefile.cpp`/`strongname.cpp`/`bindhelpers.cpp`/`dllimport.cpp`）与 FJIT `JITM` 打印。
  最新崩溃是 **g116 的 SIGSEGV**：`eip=0x4db30db2`（`movsbl (%ecx),%eax`，ECX=0），在 FJIT 代码
  `ResourceManager::GetSatelliteAssembliesFromConfig+0x2a`；上一条指令序列是
  `movl $0x4db8a1b4,%eax; call *%eax; movl %eax,%ecx; movsbl (%ecx),%eax`，
  即 `AppDomain.get_FusionStore`（precode `0x4db8a1b4` / JIT `0x4db31a30`，68 字节）返回 EAX=0。
  该次运行 547 条 `JITM` 中没有 `AppDomain::SetupDomain` / `SetupFusionStore`（只有
  `get_CurrentDomain`→`Thread.GetDomain`→`get_FusionStore`）→ 默认域 `_FusionStore` 很可能从未被赋值
  （`InitializeDomainContext` 在 `GetExposedObject()==NULL` 时静默跳过 `SetupDomain`；或
  `SetupFusionStore` 中途异常）。12-27 的 g101-g116：CultureInfo/COMException 抛出 →
  `DefaultCatchHandlerExceptionMessageWorker`/`GetResourceString` → `ResourceManager.GetString`
  → `TryLookingForSatellite` → `GetSatelliteAssembliesFromConfig` 崩。
  **下一步 gdb 复核**：① 压栈/寄存器里 `get_CurrentDomain` 返回的 X、X 的对象布局、
  `get_FusionStore` 68 字节机器码里的 ldfld 偏移；② 在 `InitializeDomainContext`/`SetupDomain`/
  `SetupFusionStore` 下断点看默认域 setup 是否执行、是否早退；③ 若确未执行，查
  `GetExposedObject()==NULL` 的原因（SSCLI `appdomain.cpp` `InitializeDefaultDomain` /
  `ExecuteMainMethod` 在 `_CorExeMain2` 路径下对 `hMod`/`path` 的处理）。
- **45 分钟自动快照（2026-12-28 起）**：每 45 分钟 `autopush_temporary.ps1` 上库前更新本块与
  `TASKDETAILS.md#s580` 的快照清单（手工进度备注写 `bsd45/build/progress_note.txt`）。
  <!-- AUTO-SNAPSHOT:BEGIN -->
  - 最后自动快照 2026-12-28 02:34：2026-12-28 重建环境完成（ISO/1.5GiB 盘/gdb 树），客机 run_w99.sh 全量重建中（RB_CLR）；g116 定位：SetupDomain/SetupFusionStore 未出现在 547 条 JITM 中，_FusionStore 疑似从未赋值（清单见 [TASKDETAILS.md#s580](TASKDETAILS.md#s580)）
  <!-- AUTO-SNAPSHOT:END -->
- **2026-12-26 历史现场**（备查，已被 12-27/12-28 推进覆盖）：
  - **当前状态（2026-12-26 07:00 备份点，`BSD45_temporary` 提交 `4a242281`）**：12-24 定位的
  `MethodTable::IsClassInited(NULL)`/`findClass` 返回 NULL 之后，12-26 这一轮已落地
  [S579](TASKDETAILS.md#s579) 的一批修复（`dbg_verbose` 降噪、`ptrace` 读错误哨兵 + 重编 `libc.a`、
  GC `gmallocHeap` sbrk、FJIT/CLR cdecl ABI、快速分配器/字符串分配、EH/Frame vtable 适配）
  并用客机 gdb 继续追踪；**没有留下 `hello.exe` 打印 `Hello from BSD45 C#` 的记录**，任务仍未验收。
  12-24 的详细现场（`pc 08422003 va 8`、`0x4b63e0f0..0x4b63e109` JIT 代码、kdb `0xfe11cad0`
  `mmap_fault+244` no-vma 等）已归档在 `TASKDETAILS.md#s577` S577-19，本次未复现/未确认是否彻底消除。
- **客机 gdb 调试现场**：`bsd45/build/g1.cmd`..`g68.cmd` 是本轮 68 组 gdb 批处理脚本（编号无 g43/g56；
  gdb 的 `.out` 日志与 `build/boot.jlfs` 未随仓库入库，`vm_up*.txt`/`vm_run_g*.txt` 只记录到 g29 之前）：
  g1-g4 追 `findClass`/`findClassInternal` 返回 NULL；g5-g24 `__abort_execution`/崩溃回溯；
  g25-g28 跟踪 `M_SYSDOM→M_CDW`（`trace_g25.txt` 停在 `CallDescrWorker` 第 17 次调用）；
  g29-g32 全链路断点（`SYSDOM_MAIN/INITDOM/RUNMAIN/EXECEXE/CRCI/DRCI/JIT`）；g33-g37
  `MonitorEnter`/`AwareLock`；g38-g42 重链后地址漂移复测、`SafeGetGSCookiePtr` 与 hash 插入；
  g44 地址复测；g45-g55 `RaiseException`/EH unwind 记录；g57-g68 JIT 代码/对象/MethodTable/堆单元转储。
  **最后一份脚本是 `g68.cmd`**：在 `CallDescrWorker` 三个入口 `0x0881df5e`/`0x0881df91`/`0x0881dfac`
  下断点，观察 STOP1..STOP4 的寄存器与栈（与 g29/g38/g44 的 `CDW` 断点同族；地址随重链漂移）。
  下一步第一件事是复跑 `g65..g68` 或从 g68 继续，确认当前崩溃点。
- **客机重建/重链脚本（在 `bsd45/build/` 与 `bsd45/rootfs_overlay/usr/edg30/`）**：
  常规重链 `sh /mnt/edg30/relink_rt.sh`；12-26 新增 `bsd45/build/rebuild_abi_new.sh`
  （删并重编 `jitinterface.o`/`vm/i386` 汇编与 stub、FJIT、more，同步 `wave2/asm/asmhelpers.o`，
  调 `link_cee.sh` 重建 `cee_partial.o`，重编 `extra_stubs.o`/`run_host.o`/`rt_ctors.o`，最终链
  `/mnt/tmp/runtime_wks`；同内容副本 `guest_link_cee.sh`/`abi_dir/rebuild_abi.sh`/`rebuild_guest_check.sh`）。
  跑 gdb 用 `chk_run_gdb.sh <cmd文件>`/`run_gdb_console_check.sh`（日志 `/mnt/tmp/<cmd>.out`），
  或 `tools/vm_cmd.py ... --marker ...` 下发。
- **SSCLI 源码树现状**：`rootfs_overlay/usr/shared-source-cli-2.0-master/` 下 80 个已补丁源文件
  已随 S579 入库（其余外部树文件仍不入库）；其中 14 个文件含 12-26 手工改动（cdecl ABI 批修等），
  尚未并回 `tools/patch_sscli_hdrs.py` 等脚本。新机器解压桌面 `shared-source-cli-2.0-master.zip`
  到此目录时**不要覆盖**已有 80 个文件（或解压后
  `git checkout -- bsd45/rootfs_overlay/usr/shared-source-cli-2.0-master` 还原仓库版本），
  再按需跑幂等脚本 `tools/patch_sscli_hdrs.py`→`tools/patch_vm_asm.py`→
  `tools/strip_asm_comments.py`→`tools/prep_guest_asm.py`。
- **工作盘/日志（不入库）**：`build/boot.jlfs`、`out/BSD45-ELF-x86.iso`、`build/rt_out` 等按 §〇.4 重建；
  本轮 `build/` 里入库的是调试脚本/少量转储（`fc_disasm.txt`、`trace_g25/26.txt`、`check_gmheap.txt`），
  完整 gdb `.out` 日志不在仓库内；进入客机后按 C 处命令使用。

#### B. 唯一未完成清单（按顺序做）

1. **P0（进行中）：接着 `4ecc04ac` 的 g116 SIGSEGV（`0x4db30db2`）继续定位，直到 `hello.exe` 打印 `Hello from BSD45 C#` 并退出 0**
   - 已完成（12-26，正文见 [`TASKDETAILS.md#s579`](TASKDETAILS.md#s579)）：`bsd45_dbg_verbose`
     串口降噪、S577-9 `ptrace` 返回值修复、GC `gmallocHeap` sbrk 桩、FJIT/CLR cdecl ABI 批修
     （`CORINFO_FLG_BSD45_CDECL`/`ForceCdeclCall`/helper 参数镜像/`PreStubWorker`/
     `JIT_InternalThrowFromHelper`/`jithelp.s`/`ResolveWorkerAsmStub`/`BackPatchWorkerAsmStub`/
     `fast*Allocator`）、`excep.cpp`/`frames.cpp` 适配；客机 gdb `g1..g68` 已走到 `CallDescrWorker`
     入口断点（`g68.cmd`）。
   - **接下来按顺序做（客机 gdb 调 CLR、kdb 调内核；命令用 `build/vm_cmd.py ... --marker ...` 或
     `tools/vm_pipe_run.py` 下发，日志带显式 marker）**：
     1) 12-27 已把现场推到 `g116`（`g69..g116.cmd` 已入库）：先在新重建的 6 核 SMP 客机复跑
        `/mnt/tmp/runtime_wks /mnt/tmp/hello.exe` 确认仍崩在 `ResourceManager::GetSatelliteAssembliesFromConfig+0x2a`
        （`movsbl (%ecx),%eax`，ECX=0，前一条调用 `get_FusionStore` 返回 0；地址随重链/JIT 顺序会漂移，
        先看 `JITM` 打印的最新地址），再用客机 gdb 写 `g117.cmd` 定向复核：
        空检查前 `get_CurrentDomain` 返回值 X、`get_FusionStore` 的机器码与 ldfld 字段偏移、
        `InitializeDomainContext`/`SetupDomain`/`SetupFusionStore` 是否被 JIT/调用（12-28 静态检查：
        g116 的 547 个 `JITM` 里没有 `SetupDomain`/`SetupFusionStore`，只有 `get_CurrentDomain`/
        `Thread.GetDomain`/`get_FusionStore`）；若确认默认域 `_FusionStore==NULL` 且 `SetupDomain` 未执行，
        查 `GetExposedObject()` 为 NULL 或 `ExecuteMainMethod` 未调 `InitializeDefaultDomain` 的 EE 侧原因。
     2) 重点核对 12-26 的 cdecl 批修是否还有遗漏：FJIT helper 调用镜像 ECX/EDX、FCALL 的 `this`/
        浮点参数回退路径、`JIT_TailCall` 仍禁用、其余 asm stub（`jithelp.s`/`asmhelpers.s`/
        `stublinkerx86.cpp`）里仍按 fastcall/stdcall 读 ECX/EDX 或 `ret $N` 的 helper；有遗漏按同样方式
        改成 cdecl 并在客机重编受影响对象。
     3) 仍要确认 12-24 的两个根因是否彻底消失：`CEEInfo::findClass` 对 `hello.exe`/`mscorlib` token 是否仍返回 NULL
        （`JIT_InitClass(NULL)`）；内核 `mmap_fault` no-vma（`bf8cd000` 栈 VMA 丢失）用 `kdb` 在
        `mmap_fault+244`（`0xfe11cad0`，注意 `0x` 前缀）复查是否还复现。
     4) 修完客机内重编：`sh /mnt/edg30/rebuild_abi_new.sh`（或 `TMPDIR=/mnt/tmp /bin/make -j6 -k -f makefile.clr ...`
        重编受影响对象后 `sh /mnt/edg30/relink_rt.sh`），再跑 `/mnt/tmp/runtime_wks /mnt/tmp/hello.exe`；
        改内核时宿主 `$env:BSD45_JOBS='8'` 跑 `build_kernel.ps1`/`build_iso.ps1`，停 VM 后重打 ISO；
        改盘前备份 `build/boot.jlfs`。
     5) 验收后继续推进 CLR EE 启动收尾（`mscorlib.dll` 加载 → `BindToSystem` → FJIT → `_CorExeMain2` →
        运行期 PAL/GC 路径，见 P1），直到 stdout 打印 `Hello from BSD45 C#`、退出码 0。
2. **P1：剩余缺项（仍未完成）**
   - EE 启动 + 运行期 PAL 缺口：线程/事件/管道（`select`+`fd_poll` 已支撑）、GC 堆
     （`VirtualAlloc`/`VirtualProtect` → `mmap`/`mprotect`；`gmallocHeap` 的 `sbrk` 桩已补）、
     `PAL_RegisterLibrary`、文件映射（只读视图已改 `MAP_PRIVATE`，写视图/可执行视图待实测）、
     信号/异常链路；`port_pal_bsd45.ps1` (13) 旁路 PAL 信号处理只保留内核 fault dump，
     先让无异常 `Console.WriteLine` 跑通。
   - `mscorlib.dll`：CLR 已在打开/映射 `mscorlib`（继续确认其来源与版本）；正路用 `csc_wks`
     编 `clr/src/bcl`（811 个 `.cs`，`clr/src/bcl/mscorlib.txt`，引用
     `prebuilt/asmmeta/mscorlib.asmmeta`），可能需跳过/实现强名校验与 `clr/src/ilasm`。
     确认 stdout 在串口日志可见。
   - FJIT 路径验证（`fjit/*.o` 已进 `runtime_wks` 最终链接）；`CLRLoadSystemLibrary`/`GetProcAddress`
     内建 `mscorejt` → `getJit`；host 入口 `run_host.c` 已进最终链接，若需 `clix` 完整路线再补桩。
3. **P2：把 12-26 手工改的 14 个 SSCLI 源修改并回补丁脚本（幂等）**
   - 目前 `fjit.cpp`/`fjit.h`/`fjitdef.h`/`fjitcompiler.cpp`/`corinfo.h`/`jitinterface.cpp`/
     `cgenx86.cpp`/`stublinkerx86.cpp`/`jitinterfacex86.cpp`/`jithelp.s`/`asmhelpers.s`/
     `virtualcallstubcpu.hpp`/`excep.cpp`/`frames.cpp` 的改动只存在于仓库已跟踪的 SSCLI 文件中，
     `tools/patch_sscli_hdrs.py`/`prep_guest_asm.py` 等尚未同步；新机器重跑脚本/覆盖解压会丢失，
     收尾前把改动写进对应脚本。
4. **回归与收尾**：`test_csc.sh` 不得退化（`H_RC=0`/`O_RC=0`）；`bsd45_dbg_verbose` 默认 0 已关闭主要刷屏，
   收尾时按需移除残余诊断分支（`vm_mmap.c`/`vm_fault.c`/`kern_*.c` 等处的 `if (bsd45_dbg_verbose)` 块，
   以及 `run_host.c` 内调试打印）；把 §六 的 S577/S579 行收成最终验收结论、正文细节进
   `TASKDETAILS.md#s577`，`RESUME-TASK.md` 只保留唯一入口 `★ S577`（不再并存“进行中/已完成”两处入口）；
   备份可用盘；在本仓库推 `origin main`（`BSD45_temporary.git`；正式主仓再推 `origin` + `alloc`）。

#### C. 关键坑与约束（恢复必读）

- **2026-12-28 新增**（详见 [S580](TASKDETAILS.md#s580)）：
  - 宿主全量构建用 `powershell -File tools\build_all_pcores.ps1 -Jobs 6`（P-cores 0-11 affinity 0xFFF）；
    单独跑 `build_iso.ps1` 前必须先有 `out\userland`（`build_all` 会按序 userland→sh→test→make→kernel→iso）。
  - 1.5 GiB 数据盘：`tools\mk_ksrc_jlfs.ps1 -Src rootfs_overlay\usr\edg30 -Dest /edg30 -TreeFile tools\sscli_build\tree-sscli-slim.txt -ExtraFile tools\sscli_build\extra-sscli-fresh.txt -Out build\edg30s.jlfs -Size 1610612736 -Ipg 16384`
    （本轮修了 `-ExtraFile` 中目录项按整树打包）；复制为 `build\boot.jlfs` 后
    `python tools\jlfs_addtree.py build\boot.jlfs /edg30/gdb-4.7.LBL rootfs_overlay\usr\gdb-4.7.LBL`；
    `build\boot.vmdk` 用 monolithicFlat 描述符（`RW 3145728 FLAT "boot.jlfs" 0`，cyl 3120/heads 16/sectors 63）。
  - **VMware 分离启动**：工具 Shell 结束会清理其进程树（直接 `vmrun start` 的 VM 十几秒后被杀）；
    用 `build\vm_launch.ps1`（WMI `Win32_Process.Create` 起 `build\vm_task.ps1`）可脱离进程树常驻，
    串口监听 `vm_pipe_run.py` 与 `vmrun start` 都在其中；日志 `build\vm_rebuild_all.log`、状态 `.status`。
  - vm_probe 脚本必须 ASCII/无 BOM（Set-Content 带 BOM 会让 `vm_pipe_run.py` 打印 \ufeff 时 GBK 崩）。
  - 每 45 分钟自动上库到 `BSD45_temporary.git`；本文件与 `TASKDETAILS.md` 的快照块由
    `autopush_temporary.ps1` 同步更新（手工备注 `bsd45\build\progress_note.txt`）。
- **2026-12-26 新增开关/约定**（详见 [`TASKDETAILS.md#s579`](TASKDETAILS.md#s579)）：
  - 串口诊断打印由 `bsd45_dbg_verbose`（`kernel/vm/vm_mmap.c`，默认 0）统一控制；调试需看
    `DBG PIPE*`/`PTSTOP*`/`WAIT4REAP`/`mmap:`/`mmap_fault` 时改成 1 重编内核。
  - `ptrace(PT_READ_I/D)` 读错误改用 `0x7FF00000|errno` 哨兵（内核 `sys_process.c` + libc `ptrace()`），
    重编 `libc.a` 后 gdb 可读含 `0xffffffff` 的栈字；改了 libc 仍需重打 ISO/重启 VM（见下条）。
  - `rootfs_overlay/usr/shared-source-cli-2.0-master/` 80 个已补丁 SSCLI 文件已入库（14 个为 12-26
    手改，未进补丁脚本）；新机解压 zip 不要覆盖它们（否则
    `git checkout -- bsd45/rootfs_overlay/usr/shared-source-cli-2.0-master`），再按
    `patch_sscli_hdrs.py`→`patch_vm_asm.py`→`strip_asm_comments.py`→`prep_guest_asm.py` 幂等重建其余补丁。
  - 客机重链：常规 `sh /mnt/edg30/relink_rt.sh`；改了 `jitinterface.o`/`vm/i386` 汇编/`stublinkerx86`/
    FJIT/more 后用 `sh /mnt/edg30/rebuild_abi_new.sh`（脚本内容在 `bsd45/build/rebuild_abi_new.sh`，
    按实际注入位置执行）；gdb 批处理脚本在 `bsd45/build/g*.cmd`，用 `chk_run_gdb.sh <cmd>` 跑
    （日志 `/mnt/tmp/<cmd>.out`）。
- 硬约束：所有客机编译在 BSD45 客机内完成；宿主只做内核/ISO/打盘/JLFS 注入/驱动 VM（VMware）；
  缺依赖/源码先问用户，不自行从网上下载（已有外部源码：桌面 `4.4BSD-Lite2.tar.gz`、
  `shared-source-cli-2.0-master` 等）。
- **并行构建**：宿主 PowerShell 先 `$env:BSD45_JOBS='8'` 再跑 `build_kernel.ps1`/`build_sh.ps1`/
  `build_bsdtools_guest.ps1`/`build_iso.ps1`（今天实测主机内核 38.7 s、ISO 24.5 s）；客机统一
  `TMPDIR=/mnt/tmp /bin/make -j6 -k ...`（6 vCPU）。客机仓库路径 `/mnt/edg30`、CLR 对象 `/mnt/tmp/clr`。
- **BSD45 是多线程多进程内核，真正 TCB 是线程（`struct kthread`）**：`kthread_block_tcb()` 对
  多线程进程只挂起当前 TCB、进程 `uk_state` 保持 `P_RUN`（仅单线程进程才置 `P_BLOCKED`）；
  阻塞/唤醒的等待状态必须存在 TCB（`t_pipeidx`/`t_piperw`、每线程 regs：主线程 `proc->uk_regs`、
  其余 `t->t_regs`），按 TCB 唤醒，不能 `proc_wake()` 整进程（会唤醒所有阻塞兄弟线程）。
  `select`/`poll` 走内核 syscall 470 `fd_poll`（`vfs_pipe.c` `pipe_poll`/`pipe_wake_pollers_locked`）。
- **libc pthread TLS 已改每线程**（S577-16，`libc/src/pthread.c`）：`key_value[NTHREADS+1]`
  按线程行存，主线程用额外行 `NTHREADS`，`pthread_exit` 对当前线程行跑 key 析构器。
  改 libc 后必须重建 `libc.a`（`build_sh.ps1 -Target test` + `build_bsdtools_guest.ps1 -Tool libc`，
  产物 `rootfs_overlay/usr/lib/libc.a`）→ **重打 ISO**（libc.a 在 ISO rootfs，不在 JLFS 数据盘）→
  重启 VM 才生效。
- **客机 `execve` 参数上限 4096 B**：一次 `rm -f` 展开 247 个 `.o`（4553 B）会静默失败，`make`
  于是误判对象齐全直接返回。删大批文件用 shell 循环 `for f in ...; do rm -f "$f"; done`；
  其它长参数命令同样注意。
- **客机 `/tmp` 是 64 KiB tmpfs**：所有编译/临时目录必须 `TMPDIR=/mnt/tmp`（`make ... TMPDIR=/mnt/tmp`
  或 `export TMPDIR=/mnt/tmp`），日志放 `/mnt/tmp` 或直接串口 stdout；否则 gcc/as 会报
  `parse error at end of input`/`I/O error` 或文件被截断到 65536 B。
- **串口命令**：`tools/vm_cmd.py --log build/vmNN.log --cmd '...' --marker XXX --timeout 900
  --pace 0.05`（逐字节慢发 + 等显式 marker，串口 RX FIFO 只有 16 B，快发会截断命令）；
  串口刷屏大量 `DBG PIPEWR`/`DBG POLL*`/`mmap_fault`/`DBG KBLK` 的情况自 2026-12-26 起默认被
  `bsd45_dbg_verbose=0` 关闭（需调试时改成 1 重编内核，见上），遇到旧盘/旧内核仍可 `grep -a -v` 过滤。
  开机用 `tools/vm_pipe_run.py --pipe bsd45_vm_serial --log build/vmNN.log --script-file build/vmNN.txt`
  （`!wait 3 / smpon / !wait 8 / smpuser 1 / !wait 1 / !shell / !wait 1 / ...`，后台起）再
  `vmrun -T ws start <vmx> nogui`；收尾 `vmrun -T ws stop <vmx> hard`。
- **JLFS 热补**：Git Bash 必须 `MSYS2_ARG_CONV_EXCL='*'`，否则 `/edg30/...` 被转成
  `C:/Program Files/Git/...`（会建出垃圾树）；`jlfs_put.py` 只改已有文件，`jlfs_add.py` 只加新文件
  不建目录，整树用 `tools/jlfs_addtree.py`（跳过断链 `kgdb_proto.h`/`remote-sl.h`）；读回/校验用
  `tools/jlfs_get.py`；改盘前备份 `build/boot.jlfs`（含 `/tmp` 编译产物，是恢复关键；已有备份
  `boot_before_ehtls.jlfs`/`boot_before_tlsfix.jlfs`/`boot_before_packfix.jlfs`）。
- **VMware/ISO**：`build_iso.ps1` 必须保留 UTF-8 BOM；ISO 上限 `kernel LBA 70000`（143,360,000 B），
  `$skipSub` 对 `usr` 跳过 `edg30`/`shared-source-cli-2.0-master`/`gdb-4.7.LBL`/`src`，所以 gdb 源码
  只进 JLFS 盘不进 ISO；VM 开着时 `build_iso.ps1` 报 ISO 被占用，先 `vmrun stop hard`；起 VM 前删
  `build/*.lck`、`build/vmware/bsd45/*.lck`。`hdd/make_rootfs_jlfs.sh` 设 `BSD45_PYTHON` 时走
  `hdd/mkjlfs.py` 快速路径（Qoder 实测约 85 s；PowerShell 先 `$env:BSD45_PYTHON='<python.exe>'`）；
  `build_iso.ps1` 走 `make_rootfs_jlfs.ps1` 本机约 25 s。
- **EDG/gcc 工具链（S577-14 起）**：gcc 2.3.3 的 `tm.h`/`config/i386bsd.h` 已 `#define
  HANDLE_SYSV_PRAGMA 1`（`rootfs_overlay/usr/bin/cc1` 为新版，`build_gcc233.ps1` 重编，libc 子集含
  `bcmp.c`）；EDG 的 `build_edg.sh`/`src/makefile.edg` CFLAGS 已加
  `-DUSER_CONTROL_OF_STRUCT_PACKING=1`（`pshpack1.h` 才会输出 `#pragma pack(n)`）；客机内改 EDG 后
  重编 `cfe` 用 `sh /mnt/edg30/build_edg.sh`，运行库用 `sh /mnt/edg30/build_rt.sh`，CLR 对象用
  `makefile.clr`，最后 `sh /mnt/edg30/relink_rt.sh`。`lib_src`/`src` 改动需同步进 `rootfs_overlay`
  （`/sscli` 是盘上共享源码，不入库）。
- **EDG EH 每线程化（S577-18 起）**：cfe 产出的每个 `.int.c` 在给 gcc 前必须先跑
  `/bin/sh /mnt/edg30/fix_eh_intc.sh <file.int.c>`（`makefile.rt/.clr/.fjit/.more/.wave2` 已内建；
  若新增/手工跑 cfe 编译路径，别忘了这一步，否则会重新引入 4 个全局 EH 符号）。`eh_tls.c` 由 gcc
  直接编译进 `libedgrt.a`，不走 cfe；`fix_eh_intc.sh` 依赖盘上 `/mnt/edg30/eh_fix.awk` 与
  `/usr/bin/awk`（已移植）。改了 `eh_tls.*`/`eh_fix.awk`/`fix_eh_intc.sh` 后，所有 cfe 产出的对象
  （CLR/FJIT/more/wave2）都要按 B.1 步骤删旧重编，只重链不够。
- **客机命令小坑**：`/bin/ls` 不支持 `-l` 等选项（`ls -l` 报 `ls: -l: No such file or directory`），
  `wc -l` 同样不可用，查看状态用无选项 `ls` 或 `/usr/bin/ar t`；`ar` 不在 PATH，要用 `/usr/bin/ar`；
  观察 `/mnt/edg30/libedgrt.a` 成员用 `/usr/bin/ar t`。
- **客机 make**：已修 `.c.o` 后缀规则（模式 `%.o`/`%.c`）与空 recipe 规则（`.always.` 视为满足）；
  `-j6`、大量 GNU make 函数可用但不支持 `VPATH`/`eval`/归档成员语法。
- **gdb/bfd/ptrace**：客机 gdb-4.7 在 `/mnt/edg30/gdb-4.7.LBL/gdb/gdb`，`Makefile` 已从 `Makefile.in`
  补全并在客机重编；可用 `file`/`break *addr`/`run`/`bt`/`info functions`，无 `set pagination off`
  （用 `set height 0`）。BSD45 可执行是 ELF32；bfd 的 `i386bsd_vec` 只是 a.out，所以
  `bfd/config/i386-bsd.mt` 已设 `SELECT_VECS='&elf_little_vec,&i386bsd_vec,&trad_core_vec'` 等；
  `gdb/i386b-nat.c` 用 `PT_GETREGS`/`PT_SETREGS`（16 寄存器顺序 `eax ecx edx ebx esp ebp esi edi eip
  eflags cs ss ds es fs gs`）；ptrace 读写是“从精确地址起的 4 字节小端字”（允许非对齐/跨页）；
  `PT_READ_I/D` 返回字本身、`PT_WRITE_I/D` 写整字；普通请求要求 tracee `P_STOPPED` 否则 `-EBUSY`；
  `PT_CONTINUE` 的 `addr=1` 表示不改 eip；libc `ptrace()` 原把返回值 `[-4095,-1]` 当 `-errno`，
  读到合法字 `0xffffffff` 会误判 `EPERM`（S577-9；**2026-12-26 已在 S579 修复**：内核读失败改
  `0x7FF00000|errno` 哨兵，libc 对应识别并重编 `libc.a`）。
  宿主侧快速定位可用 `jlfs_get.py` 抽 `/mnt/tmp/runtime_wks` 后 `/c/msys64/mingw32/bin/nm.exe -n`。
- **libc/工具链**：`build_bsdtools_guest.ps1` 的 libc 子集含 `wait.c`/`waitpid.c`（133 成员）；
  ucrt64 `ar` 吃 130+ 绝对路径会 0xC0000409 崩溃，已改为 `Push-Location $elfobj` 后传相对成员名。
- **仓库边界**：外部源码（SSCLI/4.4BSD-Lite2/reno-src）不入库，由用户下次提供；我方所有脚本/
  补丁/内核/libc/gdb/lex/make 改动与配置产物必须入库（身份 `deepseekv4flash`）。正式主仓按 §四
  推 `origin main` + `alloc main`；本工作副本 `origin` 是 `BSD45_temporary.git`，只推该仓库
  （用户 2026-12-26 明确“只上传到 git@github.com:moccuishle/BSD45_temporary.git”）。

#### D. 收尾约束（用户 2026-12-20 明确要求）

- **本文件与 `TASKDETAILS.md` 配合**：本文件只保留**未完成任务**的正文全文与细节；**已完成**
  任务一律写成一行 `- [Sxxx](TASKDETAILS.md#sxxx) — 摘要（日期）`（格式同 §六 `S572` 行），
  正文全文放 `TASKDETAILS.md` 的 `## Sxxx` 小节；每次更新本文件时同步更新 `TASKDETAILS.md`。
- **任务最终完成时全文只保留一个恢复任务入口**：S577 验收通过后，把 ★ S577 收成最终验收
  结论（唯一入口），正文细节按上面约定进 `TASKDETAILS.md`（`#s577`），不再保留多个
  `★ Sxxx` 入口或“进行中/唯一恢复入口”并存的写法。
- 触发时机：`hello.exe` 在客机打印 `Hello from BSD45 C#` 并退出 0、回归通过、收尾清理完成后，
  在最后一次提交里同步做这次文档收敛。
