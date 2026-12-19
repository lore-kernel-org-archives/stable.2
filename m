Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685855;
	b=tzqSbJDadhMsPgF0k64Rpy3RSfXsw4yQZnz5svseExM6AlB/7cHhbcLFzvWCNMwk+OZ9
	 c4HAntSgB8EP0Z3DqGvHsUBLjZQ5aIQqy3WUB3F4+vrHnk8GvUd4VNPwbZ4U4gc2ckvli
	 fROrrVSEeFeuDHuBOoZtCq3h167TKCUWnWhK38AKBB8eBFFRpHF4jaKAQ04+s2G/0FtZW
	 80DkWWppEtm8mnpQm6NHQ7vGantlkykWbqt+LirnhGbFwo0a9YUxu7l3/jTQYWngFVIkP
	 wexAwyyp6iBp+UB+KZsHUi9vzJzfDZjtiJq7QsBaOuucrGK1Zpz/fbxMm4Dgc3NG5MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=50CJ2qmq9WJ8ns11KBarqa4zb8XqO63tM6NwsVS9kGI=;
	b=za5J823dAUTBOeLUNd/ycT1yhVpZfH7GHxSsthsWmwKzuEDh7z99Wm88rvrfctJG4kAp
	 kd8IOPuE6OdsOYDIdPt8VdyQ5c2Rx29D0XSYlgAv/b5xxFRj9pZrxYrlWV0sx0Nlm4QAW
	 tkfCxKp6oYLk1hQ3zFVT2NGZ4xp6KCELYXLLVretALmPcVxrujynq/RbhKjIoYFnl2LkK
	 IrqzdBRDSOKO9lBdm6Ny5DPs7+Uld7BI7jjK8E86DMCjvAzh+TyxI/2ykhAEGGteJQvXf
	 u+9CeTcpfjOrreBGgjLxOWVIqCawbwOciDBEay4h7hSN/8PaMJyDrY5cVe8UVNG41Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gEkAW9n6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64096606A332;
	Sat, 19 Dec 2026 13:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gEkAW9n6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1021F000DC;
	Sat, 19 Dec 2026 13:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797685855;
	bh=50CJ2qmq9WJ8ns11KBarqa4zb8XqO63tM6NwsVS9kGI=;
	h=From:To:Cc:Subject:Date;
	b=gEkAW9n627h/8vsMUQIYWefW5UuB5/rPrBJGsCy3SNVnyE6Td267yLkY9hLOYezdX
	 jobljdbRjFD7H03u5bCE9Ex5tkrrSCdIUGLGHLF+rjz4lLtP6bXyoAILCqKr9TSlC5
	 Fh9VaI+TOh+3kd1CraIPz7bZj2XfTjUdrBJXj5JE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.18.69
Date: Sat, 19 Dec 2026 14:02:14 +0100
Message-ID: <2026121915-dusk-stainable-c345@gregkh>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm announcing the release of the 6.18.69 kernel.

All users of the 6.18 kernel series must upgrade.

The updated 6.18.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.18.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 .clang-format                                                    |    1 
 Documentation/admin-guide/cgroup-v2.rst                          |    4 
 Documentation/admin-guide/kernel-parameters.txt                  |    2 
 Documentation/bpf/map_sockmap.rst                                |    4 
 Documentation/security/keys/core.rst                             |    7 
 Documentation/sound/codecs/cs35l56.rst                           |    2 
 Documentation/watchdog/watchdog-parameters.rst                   |    7 
 Makefile                                                         |    2 
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts                   |    4 
 arch/arm/boot/dts/samsung/exynos4210-trats.dts                   |   16 
 arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts          |   18 
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi                 |    1 
 arch/arm64/boot/dts/nvidia/tegra194.dtsi                         |    3 
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts                          |    2 
 arch/arm64/include/asm/kernel-pgtable.h                          |   13 
 arch/arm64/include/asm/module.h                                  |    3 
 arch/arm64/include/asm/neon-intrinsics.h                         |   24 
 arch/arm64/kernel/image-vars.h                                   |   11 
 arch/arm64/kernel/module-plts.c                                  |   23 
 arch/arm64/kernel/module.c                                       |   59 
 arch/arm64/kernel/pi/map_kernel.c                                |    1 
 arch/arm64/lib/Makefile                                          |    3 
 arch/arm64/lib/xor-neon-init.c                                   |   40 
 arch/arm64/lib/xor-neon.c                                        |   46 
 arch/arm64/lib/xor-neon.h                                        |   37 
 arch/arm64/mm/fixmap.c                                           |   17 
 arch/arm64/mm/proc.S                                             |    1 
 arch/parisc/boot/compressed/vmlinux.lds.S                        |    3 
 arch/parisc/include/asm/uaccess.h                                |    5 
 arch/parisc/kernel/smp.c                                         |   11 
 arch/parisc/kernel/traps.c                                       |    2 
 arch/parisc/kernel/unaligned.c                                   |    2 
 arch/parisc/kernel/unwind.c                                      |   17 
 arch/powerpc/perf/vpa-dtl.c                                      |    2 
 arch/powerpc/platforms/pasemi/pasemi.h                           |    6 
 arch/powerpc/platforms/pasemi/pci.c                              |    5 
 arch/powerpc/platforms/pasemi/setup.c                            |   12 
 arch/riscv/include/asm/pgtable.h                                 |    1 
 arch/s390/Kconfig                                                |    1 
 arch/s390/boot/vmem.c                                            |   32 
 arch/s390/include/asm/hugetlb.h                                  |    2 
 arch/s390/include/asm/page.h                                     |    2 
 arch/s390/include/asm/pci.h                                      |    5 
 arch/s390/include/asm/pgtable.h                                  |   60 
 arch/s390/kernel/machine_kexec.c                                 |    7 
 arch/s390/kernel/perf_cpum_cf.c                                  |    1 
 arch/s390/mm/cmm.c                                               |    2 
 arch/s390/mm/hugetlbpage.c                                       |   12 
 arch/s390/mm/pageattr.c                                          |   97 
 arch/s390/mm/pgalloc.c                                           |    1 
 arch/s390/mm/vmem.c                                              |   86 
 arch/s390/pci/pci.c                                              |   10 
 arch/s390/pci/pci_bus.c                                          |  116 
 arch/s390/pci/pci_bus.h                                          |   15 
 arch/s390/pci/pci_irq.c                                          |  341 +
 arch/x86/Makefile                                                |    2 
 arch/x86/kernel/cpu/hygon.c                                      |   23 
 arch/x86/kernel/kprobes/opt.c                                    |    2 
 arch/x86/kvm/mmu/mmu.c                                           |   12 
 drivers/accel/qaic/qaic_data.c                                   |   16 
 drivers/accel/rocket/rocket_core.c                               |    4 
 drivers/accel/rocket/rocket_core.h                               |   10 
 drivers/accel/rocket/rocket_drv.c                                |    8 
 drivers/accel/rocket/rocket_drv.h                                |    1 
 drivers/accel/rocket/rocket_job.c                                |   57 
 drivers/android/binder/error.rs                                  |    6 
 drivers/android/binder/node.rs                                   |   50 
 drivers/android/binder/process.rs                                |   15 
 drivers/android/binder/rust_binder_main.rs                       |    5 
 drivers/android/binder/thread.rs                                 |   32 
 drivers/ata/ahci.c                                               |   14 
 drivers/ata/libata-core.c                                        |    4 
 drivers/block/ublk_drv.c                                         |   10 
 drivers/bluetooth/btintel.c                                      |   11 
 drivers/bluetooth/btrtl.c                                        |    9 
 drivers/bluetooth/hci_mrvl.c                                     |   14 
 drivers/bluetooth/hci_qca.c                                      |   33 
 drivers/bluetooth/hci_serdev.c                                   |   89 
 drivers/bluetooth/hci_vhci.c                                     |    5 
 drivers/clk/samsung/clk-exynos-audss.c                           |   33 
 drivers/clk/samsung/clk-exynos5-subcmu.c                         |   27 
 drivers/cpuidle/cpuidle-psci-domain.c                            |   10 
 drivers/cxl/core/region.c                                        |   11 
 drivers/dma-buf/dma-fence.c                                      |   25 
 drivers/edac/versalnet_edac.c                                    |   14 
 drivers/firewire/ohci.c                                          |   10 
 drivers/firmware/efi/efi-pstore.c                                |   39 
 drivers/firmware/efi/efi.c                                       |    6 
 drivers/firmware/efi/libstub/arm64.c                             |    1 
 drivers/firmware/efi/vars.c                                      |    4 
 drivers/gpio/gpio-arizona.c                                      |    3 
 drivers/gpio/gpio-cadence.c                                      |    6 
 drivers/gpio/gpio-cros-ec.c                                      |   26 
 drivers/gpio/gpio-mpsse.c                                        |   33 
 drivers/gpio/gpio-mvebu.c                                        |  182 
 drivers/gpio/gpio-mxs.c                                          |    8 
 drivers/gpio/gpio-omap.c                                         |   12 
 drivers/gpio/gpio-pca953x.c                                      |   15 
 drivers/gpio/gpio-tps6586x.c                                     |    3 
 drivers/gpio/gpio-tps65910.c                                     |    3 
 drivers/gpio/gpio-twl6040.c                                      |    3 
 drivers/gpio/gpio-virtuser.c                                     |    4 
 drivers/gpio/gpio-wm831x.c                                       |    3 
 drivers/gpio/gpiolib-cdev.c                                      |  158 
 drivers/gpio/gpiolib-of.c                                        |   15 
 drivers/gpio/gpiolib-sysfs.c                                     |    1 
 drivers/gpio/gpiolib.c                                           |   28 
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                              |    7 
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c                          |    6 
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c                         |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c                          |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c                       |  125 
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c                          |   32 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c                          |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c                          |   13 
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h                        |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                           |    5 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c                           |    3 
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c                       |    8 
 drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c                           |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                         |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c                           |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_events.c                          |  119 
 drivers/gpu/drm/amd/amdkfd/kfd_events.h                          |    6 
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c                         |   21 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                            |    8 
 drivers/gpu/drm/amd/amdkfd/kfd_process.c                         |  116 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                             |   57 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h                             |    4 
 drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c             |    6 
 drivers/gpu/drm/amd/display/dc/link/link_detection.c             |   15 
 drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c           |    4 
 drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c         |    4 
 drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c           |    4 
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c                              |   21 
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h                          |    2 
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c                        |   39 
 drivers/gpu/drm/ast/Kconfig                                      |    9 
 drivers/gpu/drm/ast/ast_mm.c                                     |   13 
 drivers/gpu/drm/bridge/nwl-dsi.c                                 |    6 
 drivers/gpu/drm/bridge/tc358762.c                                |    6 
 drivers/gpu/drm/drm_edid.c                                       |    8 
 drivers/gpu/drm/etnaviv/etnaviv_drv.c                            |    4 
 drivers/gpu/drm/i915/display/intel_alpm.c                        |   15 
 drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c            |   42 
 drivers/gpu/drm/i915/display/intel_dp_link_training.c            |   16 
 drivers/gpu/drm/i915/display/intel_hdmi.c                        |   17 
 drivers/gpu/drm/i915/display/intel_quirks.c                      |    1 
 drivers/gpu/drm/i915/display/intel_vdsc.c                        |   10 
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c                   |    4 
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c                        |  111 
 drivers/gpu/drm/i915/gt/intel_gt_pm.h                            |   24 
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c                |   31 
 drivers/gpu/drm/i915/i915_pmu.c                                  |   11 
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c                         |    7 
 drivers/gpu/drm/imagination/pvr_hwrt.c                           |    2 
 drivers/gpu/drm/imagination/pvr_hwrt.h                           |    2 
 drivers/gpu/drm/imagination/pvr_power.c                          |    3 
 drivers/gpu/drm/imagination/pvr_rogue_fwif_client.h              |    2 
 drivers/gpu/drm/mediatek/mtk_crtc.c                              |   12 
 drivers/gpu/drm/mediatek/mtk_drm_drv.c                           |    1 
 drivers/gpu/drm/mediatek/mtk_dsi.c                               |    6 
 drivers/gpu/drm/meson/meson_dw_hdmi.c                            |    4 
 drivers/gpu/drm/msm/Makefile                                     |    1 
 drivers/gpu/drm/msm/adreno/a2xx_catalog.c                        |    7 
 drivers/gpu/drm/msm/adreno/a2xx_gpu.c                            |   50 
 drivers/gpu/drm/msm/adreno/a2xx_gpu.h                            |    2 
 drivers/gpu/drm/msm/adreno/a3xx_catalog.c                        |   13 
 drivers/gpu/drm/msm/adreno/a3xx_gpu.c                            |   52 
 drivers/gpu/drm/msm/adreno/a3xx_gpu.h                            |    2 
 drivers/gpu/drm/msm/adreno/a4xx_catalog.c                        |    7 
 drivers/gpu/drm/msm/adreno/a4xx_gpu.c                            |   54 
 drivers/gpu/drm/msm/adreno/a4xx_gpu.h                            |    2 
 drivers/gpu/drm/msm/adreno/a5xx_catalog.c                        |   17 
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c                            |   61 
 drivers/gpu/drm/msm/adreno/a5xx_gpu.h                            |    1 
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c                        |   48 
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c                            |   48 
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h                            |    1 
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c                            |  246 -
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h                            |    4 
 drivers/gpu/drm/msm/adreno/a6xx_gpu_state.h                      |   18 
 drivers/gpu/drm/msm/adreno/a6xx_hfi.c                            |    2 
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c                        |   24 
 drivers/gpu/drm/msm/adreno/adreno_device.c                       |    2 
 drivers/gpu/drm/msm/adreno/adreno_gen7_0_0_snapshot.h            |  420 -
 drivers/gpu/drm/msm/adreno/adreno_gen7_2_0_snapshot.h            |  332 -
 drivers/gpu/drm/msm/adreno/adreno_gen7_9_0_snapshot.h            |  470 +-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h                          |   13 
 drivers/gpu/drm/msm/msm_gpu.h                                    |   24 
 drivers/gpu/drm/msm/msm_gpu_devfreq.c                            |    3 
 drivers/gpu/drm/msm/msm_submitqueue.c                            |    2 
 drivers/gpu/drm/msm/registers/adreno/a6xx.xml                    | 2199 +++++++---
 drivers/gpu/drm/msm/registers/adreno/a6xx_enums.xml              |    2 
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml                |    1 
 drivers/gpu/drm/msm/registers/adreno/a7xx_enums.xml              |    7 
 drivers/gpu/drm/msm/registers/adreno/a8xx_descriptors.xml        |  121 
 drivers/gpu/drm/msm/registers/adreno/a8xx_enums.xml              |  299 +
 drivers/gpu/drm/msm/registers/adreno/adreno_common.xml           |   12 
 drivers/gpu/drm/msm/registers/adreno/adreno_pm4.xml              |  361 +
 drivers/gpu/drm/msm/registers/gen_header.py                      |    6 
 drivers/gpu/drm/nouveau/dispnv50/disp.c                          |    2 
 drivers/gpu/drm/nouveau/nouveau_fence.c                          |    1 
 drivers/gpu/drm/nouveau/nvkm/core/intr.c                         |    4 
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c                  |   10 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c                 |    3 
 drivers/gpu/drm/scheduler/sched_main.c                           |   15 
 drivers/gpu/drm/stm/Kconfig                                      |    1 
 drivers/gpu/drm/ttm/ttm_bo_util.c                                |   20 
 drivers/gpu/drm/v3d/v3d_drv.h                                    |    6 
 drivers/gpu/drm/v3d/v3d_sched.c                                  |   40 
 drivers/gpu/drm/v3d/v3d_submit.c                                 |  172 
 drivers/gpu/drm/vc4/vc4_dsi.c                                    |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                              |    6 
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c                             |   17 
 drivers/gpu/drm/xe/xe_bb.c                                       |    6 
 drivers/gpu/drm/xe/xe_bb.h                                       |    8 
 drivers/gpu/drm/xe/xe_bo.c                                       |   15 
 drivers/gpu/drm/xe/xe_gt_pagefault.c                             |    6 
 drivers/gpu/drm/xe/xe_guc_buf.c                                  |    4 
 drivers/gpu/drm/xe/xe_guc_hwconfig.c                             |   19 
 drivers/gpu/drm/xe/xe_guc_submit.c                               |   16 
 drivers/gpu/drm/xe/xe_hwmon.c                                    |   16 
 drivers/gpu/drm/xe/xe_irq.c                                      |    6 
 drivers/gpu/drm/xe/xe_oa.c                                       |    9 
 drivers/gpu/drm/xe/xe_sa.c                                       |    6 
 drivers/gpu/drm/xe/xe_sa.h                                       |    9 
 drivers/gpu/drm/xe/xe_vm.c                                       |   35 
 drivers/hwmon/Kconfig                                            |    4 
 drivers/hwmon/aquacomputer_d5next.c                              |    5 
 drivers/hwmon/cgbc-hwmon.c                                       |    1 
 drivers/hwmon/da9052-hwmon.c                                     |   44 
 drivers/hwmon/emc2305.c                                          |    2 
 drivers/hwmon/gpd-fan.c                                          |    3 
 drivers/hwmon/it87.c                                             |   55 
 drivers/hwmon/pmbus/Kconfig                                      |    5 
 drivers/hwmon/pmbus/ltc4286.c                                    |    1 
 drivers/hwmon/pmbus/max34440.c                                   |    9 
 drivers/hwmon/pmbus/pmbus_core.c                                 |   21 
 drivers/hwmon/pmbus/xdp710.c                                     |    1 
 drivers/hwmon/tmp513.c                                           |    9 
 drivers/hwmon/vexpress-hwmon.c                                   |    4 
 drivers/i2c/busses/i2c-cgbc.c                                    |   43 
 drivers/i2c/busses/i2c-imx-lpi2c.c                               |    4 
 drivers/i2c/busses/i2c-octeon-core.c                             |    4 
 drivers/i2c/busses/i2c-qcom-geni.c                               |    2 
 drivers/i2c/busses/i2c-riic.c                                    |   36 
 drivers/i2c/busses/i2c-rtl9300.c                                 |    7 
 drivers/i2c/busses/i2c-sh_mobile.c                               |    5 
 drivers/iio/accel/Kconfig                                        |    2 
 drivers/iio/adc/mcp3564.c                                        |    3 
 drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c             |    5 
 drivers/iio/dac/ad5758.c                                         |    4 
 drivers/iio/light/hid-sensor-als.c                               |   16 
 drivers/infiniband/core/nldev.c                                  |    5 
 drivers/infiniband/hw/bnxt_re/ib_verbs.c                         |    4 
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c                       |   73 
 drivers/infiniband/hw/irdma/verbs.c                              |    3 
 drivers/infiniband/hw/mlx4/mr.c                                  |    3 
 drivers/infiniband/hw/mthca/mthca_memfree.c                      |    2 
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c                    |   13 
 drivers/input/joystick/xpad.c                                    |    1 
 drivers/input/keyboard/applespi.c                                |    1 
 drivers/input/keyboard/atkbd.c                                   |   24 
 drivers/input/keyboard/matrix_keypad.c                           |   10 
 drivers/input/keyboard/mt6779-keypad.c                           |    8 
 drivers/input/keyboard/pinephone-keyboard.c                      |   30 
 drivers/input/misc/axp20x-pek.c                                  |    6 
 drivers/input/misc/xen-kbdfront.c                                |   19 
 drivers/input/mouse/cyapa_gen5.c                                 |   31 
 drivers/input/rmi4/rmi_driver.c                                  |    2 
 drivers/input/touchscreen/raydium_i2c_ts.c                       |   18 
 drivers/input/touchscreen/sx8654.c                               |   13 
 drivers/input/touchscreen/wacom_w8001.c                          |    2 
 drivers/md/md.c                                                  |   31 
 drivers/md/md.h                                                  |    1 
 drivers/md/raid5.c                                               |    7 
 drivers/media/common/videobuf2/videobuf2-core.c                  |   89 
 drivers/media/pci/intel/ipu6/ipu6-dma.c                          |   44 
 drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c                    |    2 
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c                   |    6 
 drivers/media/pci/intel/ipu6/ipu6-mmu.c                          |    2 
 drivers/media/pci/intel/ipu6/ipu6-mmu.h                          |    2 
 drivers/media/pci/intel/ivsc/mei_csi.c                           |   15 
 drivers/memory/atmel-ebi.c                                       |   27 
 drivers/memory/fsl_ifc.c                                         |  107 
 drivers/memstick/core/memstick.c                                 |    2 
 drivers/memstick/core/ms_block.c                                 |   13 
 drivers/memstick/core/mspro_block.c                              |    9 
 drivers/memstick/host/r592.c                                     |    2 
 drivers/memstick/host/rtsx_usb_ms.c                              |    2 
 drivers/misc/fastrpc.c                                           |   19 
 drivers/misc/rpmb-core.c                                         |   20 
 drivers/mmc/core/block.c                                         |    1 
 drivers/mmc/core/card.h                                          |    1 
 drivers/mmc/core/core.c                                          |   19 
 drivers/mmc/core/quirks.h                                        |    9 
 drivers/mmc/core/sd.c                                            |    4 
 drivers/mmc/core/sdio_bus.c                                      |   24 
 drivers/mmc/host/dw_mmc.c                                        |    5 
 drivers/mmc/host/mmci.c                                          |   63 
 drivers/mmc/host/mmci.h                                          |    4 
 drivers/mmc/host/mmci_stm32_sdmmc.c                              |   28 
 drivers/mmc/host/rtsx_usb_sdmmc.c                                |    8 
 drivers/mmc/host/sdhci-pci-gli.c                                 |   29 
 drivers/mmc/host/sh_mmcif.c                                      |   91 
 drivers/mmc/host/sunxi-mmc.c                                     |    6 
 drivers/mtd/chips/cfi_cmdset_0002.c                              |   13 
 drivers/mtd/nand/spi/core.c                                      |    2 
 drivers/net/amt.c                                                |   46 
 drivers/net/bonding/bond_main.c                                  |    7 
 drivers/net/can/dev/netlink.c                                    |   15 
 drivers/net/can/flexcan/flexcan-core.c                           |   12 
 drivers/net/can/spi/mcp251x.c                                    |   36 
 drivers/net/can/usb/gs_usb.c                                     |    2 
 drivers/net/ethernet/amazon/ena/ena_com.c                        |    2 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                     |    1 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                        |  183 
 drivers/net/ethernet/broadcom/bnxt/bnxt.h                        |    2 
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c                   |   47 
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c                 |    3 
 drivers/net/ethernet/freescale/fec_main.c                        |   21 
 drivers/net/ethernet/google/gve/gve_main.c                       |   22 
 drivers/net/ethernet/google/gve/gve_rx_dqo.c                     |   99 
 drivers/net/ethernet/intel/ice/ice_dpll.c                        |   37 
 drivers/net/ethernet/intel/ice/ice_lag.c                         |    5 
 drivers/net/ethernet/intel/ice/ice_ptp.c                         |    6 
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c                      |   42 
 drivers/net/ethernet/intel/ice/ice_sriov.c                       |    7 
 drivers/net/ethernet/intel/ice/ice_txrx.c                        |   12 
 drivers/net/ethernet/mediatek/mtk_eth_soc.c                      |    8 
 drivers/net/ethernet/mellanox/mlx5/core/en.h                     |   23 
 drivers/net/ethernet/mellanox/mlx5/core/en/reporter_tx.c         |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en/xsk/rx.c              |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c         |   16 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h         |    4 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c      |   38 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c       |   18 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c      |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c                |   17 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c                 |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c                  |   11 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                  |    8 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c           |    8 
 drivers/net/ethernet/mellanox/mlx5/core/health.c                 |   12 
 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c             |   14 
 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h             |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/vxlan.c              |   24 
 drivers/net/ethernet/mellanox/mlx5/core/main.c                   |    1 
 drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h              |    1 
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c                   |    3 
 drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c     |   11 
 drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c              |   12 
 drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c          |    6 
 drivers/net/ethernet/pensando/ionic/ionic_dev.h                  |    3 
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c              |    7 
 drivers/net/ethernet/pensando/ionic/ionic_lif.c                  |   10 
 drivers/net/ethernet/spacemit/k1_emac.c                          |   19 
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c              |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                     |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                |   32 
 drivers/net/ethernet/via/via-rhine.c                             |   12 
 drivers/net/gtp.c                                                |    2 
 drivers/net/phy/bcm-phy-ptp.c                                    |   19 
 drivers/net/pse-pd/tps23881.c                                    |    4 
 drivers/net/tap.c                                                |    2 
 drivers/net/team/team_core.c                                     |    8 
 drivers/net/tun.c                                                |   99 
 drivers/net/usb/usbnet.c                                         |    8 
 drivers/net/veth.c                                               |    9 
 drivers/net/virtio_net.c                                         |    3 
 drivers/net/wireless/ath/ath10k/wmi.c                            |    2 
 drivers/net/wireless/ath/ath9k/ath9k.h                           |    3 
 drivers/net/wireless/ath/ath9k/beacon.c                          |   10 
 drivers/net/wireless/ath/ath9k/htc.h                             |    2 
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c                  |   10 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c        |    3 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c          |    2 
 drivers/net/wireless/intel/iwlwifi/fw/acpi.c                     |  112 
 drivers/net/wireless/intel/iwlwifi/fw/api/nvm-reg.h              |  150 
 drivers/net/wireless/intel/iwlwifi/fw/regulatory.c               |  175 
 drivers/net/wireless/intel/iwlwifi/fw/regulatory.h               |    3 
 drivers/net/wireless/intel/iwlwifi/fw/runtime.h                  |   11 
 drivers/net/wireless/intel/iwlwifi/mld/debugfs.c                 |    6 
 drivers/net/wireless/intel/iwlwifi/mld/regulatory.c              |    8 
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c                      |  156 
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c                      |    4 
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c                      |    2 
 drivers/nvdimm/namespace_devs.c                                  |   11 
 drivers/nvme/host/core.c                                         |   54 
 drivers/nvme/host/fc.c                                           |   26 
 drivers/nvme/host/multipath.c                                    |    3 
 drivers/nvme/host/nvme.h                                         |    5 
 drivers/nvme/host/pci.c                                          |   15 
 drivers/nvme/host/pr.c                                           |    6 
 drivers/nvme/host/tcp.c                                          |    5 
 drivers/nvme/host/trace.c                                        |    2 
 drivers/nvme/target/admin-cmd.c                                  |    1 
 drivers/nvme/target/auth.c                                       |   67 
 drivers/nvme/target/configfs.c                                   |    4 
 drivers/nvme/target/fcloop.c                                     |   28 
 drivers/nvmem/core.c                                             |    4 
 drivers/nvmem/imx-ocotp-scu.c                                    |    7 
 drivers/nvmem/layouts/onie-tlv.c                                 |    9 
 drivers/nvmem/sprd-efuse.c                                       |   17 
 drivers/parisc/eisa.c                                            |    2 
 drivers/pci/probe.c                                              |   26 
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c                        |    5 
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c                   |    5 
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c                     |    4 
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c                    |    8 
 drivers/phy/samsung/phy-exynos5-usbdrd.c                         |   14 
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c                 |    4 
 drivers/pinctrl/pinctrl-ingenic.c                                |   37 
 drivers/pinctrl/pinctrl-ocelot.c                                 |    4 
 drivers/pinctrl/pinctrl-scmi.c                                   |    5 
 drivers/pinctrl/qcom/pinctrl-msm.c                               |   17 
 drivers/pinctrl/qcom/pinctrl-sc8180x.c                           |    1 
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c                         |   11 
 drivers/pinctrl/tegra/pinctrl-tegra186.c                         |  102 
 drivers/pmdomain/core.c                                          |    8 
 drivers/pmdomain/imx/gpc.c                                       |   28 
 drivers/pmdomain/imx/imx8m-blk-ctrl.c                            |    4 
 drivers/pmdomain/mediatek/mt8183-pm-domains.h                    |    9 
 drivers/pmdomain/renesas/rcar-sysc.c                             |    7 
 drivers/pmdomain/rockchip/pm-domains.c                           |   97 
 drivers/pmdomain/samsung/exynos-pm-domains.c                     |    1 
 drivers/power/supply/power_supply_core.c                         |   12 
 drivers/regulator/axp20x-regulator.c                             |   12 
 drivers/regulator/tps65132-regulator.c                           |    4 
 drivers/s390/char/sclp.h                                         |   22 
 drivers/s390/char/sclp_ocf.c                                     |    4 
 drivers/s390/char/sclp_tty.c                                     |   21 
 drivers/scsi/device_handler/scsi_dh_alua.c                       |    9 
 drivers/scsi/libfc/fc_rport.c                                    |    9 
 drivers/scsi/mpt3sas/mpt3sas_base.c                              |   16 
 drivers/scsi/mpt3sas/mpt3sas_ctl.c                               |   18 
 drivers/scsi/qla2xxx/qla_dbg.c                                   |    2 
 drivers/scsi/qla2xxx/qla_fw.h                                    |    5 
 drivers/scsi/qla2xxx/qla_os.c                                    |   74 
 drivers/scsi/scsi_lib.c                                          |    7 
 drivers/slimbus/messaging.c                                      |   10 
 drivers/slimbus/qcom-ngd-ctrl.c                                  |   12 
 drivers/soc/tegra/pmc.c                                          |   21 
 drivers/spi/spi-geni-qcom.c                                      |   81 
 drivers/spi/spi-omap2-mcspi.c                                    |    7 
 drivers/spi/spi-virtio.c                                         |   29 
 drivers/spi/spi-zynqmp-gqspi.c                                   |    3 
 drivers/target/iscsi/iscsi_target_nego.c                         |    4 
 drivers/target/target_core_alua.c                                |    8 
 drivers/target/target_core_fabric_lib.c                          |    9 
 drivers/target/target_core_pr.c                                  |   50 
 drivers/target/target_core_pr.h                                  |    1 
 drivers/target/target_core_pscsi.c                               |    5 
 drivers/target/target_core_sbc.c                                 |    8 
 drivers/target/target_core_spc.c                                 |   20 
 drivers/target/target_core_transport.c                           |    2 
 drivers/target/target_core_user.c                                |    7 
 drivers/target/target_core_xcopy.c                               |    4 
 drivers/tee/optee/notif.c                                        |    2 
 drivers/tee/qcomtee/user_obj.c                                   |    4 
 drivers/tee/tee_core.c                                           |    8 
 drivers/tee/tee_shm.c                                            |    8 
 drivers/thermal/intel/int340x_thermal/int3400_thermal.c          |    3 
 drivers/thermal/intel/intel_hfi.c                                |   27 
 drivers/thermal/thermal_hwmon.c                                  |    4 
 drivers/thermal/thermal_sysfs.c                                  |   52 
 drivers/thunderbolt/tb.h                                         |    2 
 drivers/thunderbolt/usb4_port.c                                  |   12 
 drivers/thunderbolt/xdomain.c                                    |   12 
 drivers/tty/serial/rp2.c                                         |    4 
 drivers/tty/serial/rsci.c                                        |    2 
 drivers/tty/serial/sh-sci-common.h                               |    2 
 drivers/tty/serial/sh-sci.c                                      |   35 
 drivers/tty/tty_io.c                                             |    2 
 drivers/ufs/core/ufshcd.c                                        |    1 
 drivers/ufs/host/ufs-sprd.c                                      |    8 
 drivers/ufs/host/ufshcd-pci.c                                    |    4 
 drivers/usb/class/cdc-acm.c                                      |    6 
 drivers/usb/core/hcd.c                                           |   17 
 drivers/usb/core/quirks.c                                        |   43 
 drivers/usb/dwc3/core.c                                          |    1 
 drivers/usb/dwc3/gadget.c                                        |    2 
 drivers/usb/dwc3/host.c                                          |    4 
 drivers/usb/gadget/configfs.c                                    |    3 
 drivers/usb/gadget/function/f_ecm.c                              |    8 
 drivers/usb/gadget/function/f_fs.c                               |   32 
 drivers/usb/gadget/function/f_hid.c                              |   34 
 drivers/usb/gadget/function/f_loopback.c                         |    7 
 drivers/usb/gadget/function/f_midi2.c                            |   57 
 drivers/usb/gadget/function/f_ncm.c                              |   38 
 drivers/usb/gadget/function/f_phonet.c                           |    5 
 drivers/usb/gadget/function/f_printer.c                          |   14 
 drivers/usb/gadget/function/f_tcm.c                              |    9 
 drivers/usb/gadget/function/f_uac2.c                             |    6 
 drivers/usb/gadget/function/u_audio.c                            |   17 
 drivers/usb/gadget/function/uvc_configfs.c                       |   19 
 drivers/usb/gadget/function/uvc_v4l2.c                           |    5 
 drivers/usb/gadget/function/uvc_video.c                          |    4 
 drivers/usb/gadget/udc/aspeed-vhub/core.c                        |    4 
 drivers/usb/gadget/udc/aspeed_udc.c                              |    4 
 drivers/usb/gadget/udc/atmel_usba_udc.c                          |    5 
 drivers/usb/gadget/udc/core.c                                    |   10 
 drivers/usb/gadget/udc/m66592-udc.c                              |   10 
 drivers/usb/gadget/udc/pch_udc.c                                 |    8 
 drivers/usb/gadget/udc/r8a66597-udc.c                            |   24 
 drivers/usb/gadget/udc/r8a66597-udc.h                            |    1 
 drivers/usb/gadget/udc/renesas_usbf.c                            |    8 
 drivers/usb/gadget/udc/snps_udc_plat.c                           |    4 
 drivers/usb/gadget/udc/tegra-xudc.c                              |   14 
 drivers/usb/host/pci-quirks.c                                    |   22 
 drivers/usb/host/xhci-hub.c                                      |    6 
 drivers/usb/host/xhci-mem.c                                      |    1 
 drivers/usb/host/xhci-ring.c                                     |  184 
 drivers/usb/host/xhci-sideband.c                                 |   46 
 drivers/usb/host/xhci.c                                          |   64 
 drivers/usb/host/xhci.h                                          |    5 
 drivers/usb/misc/onboard_usb_dev.c                               |    1 
 drivers/usb/misc/onboard_usb_dev.h                               |    1 
 drivers/usb/mtu3/mtu3_core.c                                     |    5 
 drivers/usb/mtu3/mtu3_dr.c                                       |    2 
 drivers/usb/musb/musb_core.c                                     |   31 
 drivers/usb/musb/musb_dsps.c                                     |   11 
 drivers/usb/phy/phy-gpio-vbus-usb.c                              |    8 
 drivers/usb/serial/f81232.c                                      |    3 
 drivers/usb/serial/mct_u232.c                                    |    2 
 drivers/usb/storage/unusual_devs.h                               |   19 
 drivers/usb/typec/ucsi/ucsi.c                                    |    3 
 drivers/usb/typec/ucsi/ucsi_acpi.c                               |   46 
 drivers/watchdog/aspeed_wdt.c                                    |    9 
 drivers/watchdog/da9063_wdt.c                                    |   13 
 drivers/watchdog/dw_wdt.c                                        |    1 
 drivers/watchdog/imx2_wdt.c                                      |   13 
 drivers/watchdog/sbsa_gwdt.c                                     |    9 
 drivers/watchdog/watchdog_dev.c                                  |    3 
 fs/btrfs/direct-io.c                                             |   13 
 fs/btrfs/disk-io.c                                               |   18 
 fs/btrfs/file.c                                                  |    9 
 fs/btrfs/ioctl.c                                                 |   20 
 fs/btrfs/reflink.c                                               |    8 
 fs/btrfs/transaction.c                                           |   15 
 fs/btrfs/volumes.c                                               |    1 
 fs/btrfs/zoned.c                                                 |   47 
 fs/btrfs/zoned.h                                                 |    3 
 fs/efivarfs/vars.c                                               |    2 
 fs/erofs/super.c                                                 |   42 
 fs/eventpoll.c                                                   |   17 
 fs/ext4/dir.c                                                    |    2 
 fs/ext4/ext4.h                                                   |   15 
 fs/ext4/extents.c                                                |  115 
 fs/ext4/extents_status.c                                         |   32 
 fs/ext4/fast_commit.c                                            |   73 
 fs/ext4/file.c                                                   |   21 
 fs/ext4/ialloc.c                                                 |    7 
 fs/ext4/indirect.c                                               |    2 
 fs/ext4/inline.c                                                 |   22 
 fs/ext4/inode.c                                                  |   94 
 fs/ext4/ioctl.c                                                  |   10 
 fs/ext4/mballoc.c                                                |    2 
 fs/ext4/migrate.c                                                |   40 
 fs/ext4/orphan.c                                                 |    8 
 fs/ext4/page-io.c                                                |    2 
 fs/ext4/super.c                                                  |   16 
 fs/ext4/xattr.c                                                  |   26 
 fs/fuse/backing.c                                                |    6 
 fs/fuse/file.c                                                   |   35 
 fs/fuse/readdir.c                                                |   72 
 fs/fuse/virtio_fs.c                                              |   36 
 fs/iomap/buffered-io.c                                           |   39 
 fs/iomap/direct-io.c                                             |   17 
 fs/iomap/trace.h                                                 |    7 
 fs/jbd2/checkpoint.c                                             |   12 
 fs/jbd2/commit.c                                                 |   13 
 fs/jbd2/journal.c                                                |   40 
 fs/jbd2/transaction.c                                            |    5 
 fs/netfs/buffered_read.c                                         |   99 
 fs/netfs/internal.h                                              |    1 
 fs/netfs/misc.c                                                  |   19 
 fs/netfs/read_collect.c                                          |    7 
 fs/netfs/read_retry.c                                            |    7 
 fs/netfs/rolling_buffer.c                                        |   81 
 fs/ntfs3/file.c                                                  |   27 
 fs/read_write.c                                                  |   13 
 fs/smb/client/cifs_unicode.c                                     |    6 
 fs/smb/client/cifsacl.c                                          |    2 
 fs/smb/client/cifsglob.h                                         |    3 
 fs/smb/client/compress/lz77.c                                    |    6 
 fs/smb/client/misc.c                                             |   13 
 fs/smb/client/reparse.c                                          |   24 
 fs/smb/client/smb2ops.c                                          |   73 
 fs/smb/client/smb2pdu.c                                          |   25 
 fs/smb/common/smb2pdu.h                                          |    4 
 fs/smb/server/mgmt/tree_connect.c                                |    9 
 fs/smb/server/misc.c                                             |    3 
 fs/smb/server/smb2pdu.c                                          |   22 
 fs/smb/server/smb2pdu.h                                          |   12 
 fs/smb/server/vfs.c                                              |    5 
 fs/xfs/xfs_file.c                                                |   20 
 fs/zonefs/super.c                                                |    6 
 include/drm/ttm/ttm_bo.h                                         |   15 
 include/linux/bpf.h                                              |    1 
 include/linux/bpf_lsm.h                                          |    4 
 include/linux/dma-fence.h                                        |   14 
 include/linux/filter.h                                           |    9 
 include/linux/fprobe.h                                           |    4 
 include/linux/gpio/driver.h                                      |    2 
 include/linux/iomap.h                                            |    8 
 include/linux/mfd/macsmc.h                                       |    1 
 include/linux/mlx5/mlx5_ifc.h                                    |    4 
 include/linux/mm_inline.h                                        |    6 
 include/linux/mm_types.h                                         |    3 
 include/linux/netdevice.h                                        |   14 
 include/linux/netfs.h                                            |    1 
 include/linux/pci.h                                              |    2 
 include/linux/perf_event.h                                       |   21 
 include/linux/power_supply.h                                     |    2 
 include/linux/rolling_buffer.h                                   |    6 
 include/linux/rpmb.h                                             |    3 
 include/linux/swap.h                                             |    2 
 include/linux/usb/xhci-sideband.h                                |    4 
 include/linux/vmalloc.h                                          |    1 
 include/media/videobuf2-core.h                                   |    8 
 include/net/bluetooth/hci_core.h                                 |    5 
 include/net/ip.h                                                 |   12 
 include/net/ip6_fib.h                                            |    1 
 include/net/netfilter/nf_conntrack_helper.h                      |   15 
 include/net/tcp.h                                                |   20 
 include/net/xfrm.h                                               |   12 
 include/trace/events/netfs.h                                     |    3 
 include/trace/stages/init.h                                      |    4 
 include/uapi/linux/pci_regs.h                                    |    5 
 io_uring/kbuf.h                                                  |   12 
 io_uring/net.c                                                   |    2 
 io_uring/rsrc.c                                                  |   10 
 io_uring/sqpoll.c                                                |    6 
 ipc/msg.c                                                        |   14 
 kernel/bpf/bpf_inode_storage.c                                   |   40 
 kernel/bpf/bpf_lsm.c                                             |    2 
 kernel/bpf/core.c                                                |   31 
 kernel/bpf/hashtab.c                                             |   17 
 kernel/bpf/memalloc.c                                            |   57 
 kernel/bpf/trampoline.c                                          |    2 
 kernel/bpf/verifier.c                                            |   18 
 kernel/cgroup/cgroup.c                                           |   56 
 kernel/cgroup/cpuset-internal.h                                  |    1 
 kernel/cgroup/cpuset.c                                           |   45 
 kernel/cgroup/freezer.c                                          |   76 
 kernel/events/core.c                                             |  523 +-
 kernel/events/uprobes.c                                          |   52 
 kernel/fork.c                                                    |    2 
 kernel/kprobes.c                                                 |  692 ++-
 kernel/liveupdate/kexec_handover.c                               |   12 
 kernel/liveupdate/kexec_handover_debugfs.c                       |   19 
 kernel/liveupdate/kexec_handover_internal.h                      |    8 
 kernel/sched/core.c                                              |   40 
 kernel/sched/ext.c                                               |  137 
 kernel/sched/ext_internal.h                                      |    1 
 kernel/sched/idle.c                                              |    7 
 kernel/sched/pelt.c                                              |    4 
 kernel/sched/sched.h                                             |   15 
 kernel/trace/fprobe.c                                            |  105 
 kernel/trace/ftrace.c                                            |   10 
 kernel/trace/ring_buffer.c                                       |   82 
 kernel/trace/trace.c                                             |   43 
 kernel/trace/trace.h                                             |    6 
 kernel/trace/trace_events_filter.c                               |  208 
 kernel/trace/trace_hwlat.c                                       |   41 
 kernel/trace/trace_probe.c                                       |   11 
 kernel/trace/trace_probe.h                                       |    1 
 kernel/trace/trace_probe_tmpl.h                                  |   50 
 kernel/trace/tracing_map.c                                       |    8 
 kernel/tracepoint.c                                              |   77 
 kernel/workqueue.c                                               |   58 
 lib/test_maple_tree.c                                            |  197 
 lib/xarray.c                                                     |    3 
 mm/damon/core.c                                                  |   21 
 mm/damon/stat.c                                                  |   19 
 mm/execmem.c                                                     |  109 
 mm/hugetlb.c                                                     |   26 
 mm/rmap.c                                                        |   70 
 mm/slab_common.c                                                 |   10 
 mm/swapfile.c                                                    |    6 
 mm/vmalloc.c                                                     |   94 
 net/6lowpan/6lowpan_i.h                                          |   13 
 net/6lowpan/core.c                                               |    2 
 net/batman-adv/send.c                                            |    1 
 net/bluetooth/6lowpan.c                                          |   18 
 net/bluetooth/hci_conn.c                                         |   78 
 net/bluetooth/hci_core.c                                         |   24 
 net/bluetooth/hci_event.c                                        |   62 
 net/bluetooth/hci_sync.c                                         |  133 
 net/bluetooth/l2cap_core.c                                       |   63 
 net/bluetooth/l2cap_sock.c                                       |    4 
 net/bluetooth/mgmt.c                                             |   19 
 net/bluetooth/smp.c                                              |   13 
 net/bridge/br_mdb.c                                              |   29 
 net/bridge/br_private.h                                          |    1 
 net/can/bcm.c                                                    |  114 
 net/can/isotp.c                                                  |   81 
 net/can/j1939/bus.c                                              |   34 
 net/can/j1939/j1939-priv.h                                       |    1 
 net/can/j1939/transport.c                                        |   14 
 net/can/raw.c                                                    |   41 
 net/core/dev.c                                                   |    2 
 net/core/filter.c                                                |   22 
 net/core/skbuff.c                                                |  188 
 net/core/skmsg.c                                                 |   13 
 net/core/sock.c                                                  |    4 
 net/core/sock_map.c                                              |    9 
 net/core/stream.c                                                |    6 
 net/dcb/dcbnl.c                                                  |    7 
 net/devlink/netlink.c                                            |    5 
 net/ieee802154/nl802154.c                                        |    2 
 net/ipv4/fib_trie.c                                              |    3 
 net/ipv4/fou_core.c                                              |    9 
 net/ipv4/icmp.c                                                  |   12 
 net/ipv4/inet_hashtables.c                                       |   10 
 net/ipv4/ip_gre.c                                                |    1 
 net/ipv4/ip_output.c                                             |    8 
 net/ipv4/tcp_bpf.c                                               |   88 
 net/ipv4/tcp_cong.c                                              |    6 
 net/ipv4/tcp_fastopen.c                                          |    2 
 net/ipv4/tcp_input.c                                             |   21 
 net/ipv4/tcp_ipv4.c                                              |   39 
 net/ipv4/tcp_output.c                                            |    2 
 net/ipv4/udp.c                                                   |   21 
 net/ipv6/addrconf.c                                              |    6 
 net/ipv6/exthdrs.c                                               |   47 
 net/ipv6/icmp.c                                                  |   23 
 net/ipv6/ioam6_iptunnel.c                                        |   16 
 net/ipv6/ip6_fib.c                                               |   63 
 net/ipv6/ip6_gre.c                                               |    6 
 net/ipv6/ip6_output.c                                            |   17 
 net/ipv6/netfilter/nf_conntrack_reasm.c                          |   28 
 net/ipv6/raw.c                                                   |    5 
 net/ipv6/route.c                                                 |    4 
 net/ipv6/seg6_local.c                                            |    7 
 net/ipv6/tcp_ipv6.c                                              |   37 
 net/ipv6/udp.c                                                   |    6 
 net/l2tp/l2tp_ip6.c                                              |    5 
 net/mac80211/cfg.c                                               |   20 
 net/mac80211/driver-ops.c                                        |    1 
 net/mac80211/driver-ops.h                                        |    2 
 net/mac80211/iface.c                                             |   42 
 net/mac80211/parse.c                                             |    9 
 net/mac80211/pm.c                                                |    6 
 net/mac80211/tdls.c                                              |   21 
 net/mac80211/tx.c                                                |    7 
 net/mac80211/util.c                                              |   26 
 net/mac802154/iface.c                                            |    5 
 net/mac802154/rx.c                                               |    4 
 net/mac802154/scan.c                                             |   41 
 net/mptcp/mptcp_diag.c                                           |   26 
 net/mptcp/pm_kernel.c                                            |    8 
 net/mptcp/protocol.c                                             |  107 
 net/mptcp/protocol.h                                             |    1 
 net/netfilter/ipvs/ip_vs_core.c                                  |    3 
 net/netfilter/ipvs/ip_vs_proto_sctp.c                            |    7 
 net/netfilter/ipvs/ip_vs_proto_tcp.c                             |    7 
 net/netfilter/ipvs/ip_vs_proto_udp.c                             |    6 
 net/netfilter/ipvs/ip_vs_sync.c                                  |    9 
 net/netfilter/nf_conntrack_expect.c                              |   15 
 net/netfilter/nf_conntrack_netlink.c                             |   36 
 net/netfilter/nfnetlink_queue.c                                  |    8 
 net/packet/af_packet.c                                           |   19 
 net/psp/psp_main.c                                               |   25 
 net/rds/af_rds.c                                                 |    4 
 net/rds/tcp.h                                                    |    1 
 net/rds/tcp_recv.c                                               |   66 
 net/sched/act_gate.c                                             |   34 
 net/sctp/outqueue.c                                              |    7 
 net/sctp/primitive.c                                             |    3 
 net/sctp/sm_make_chunk.c                                         |    8 
 net/sctp/sm_statefuns.c                                          |    3 
 net/tipc/bcast.c                                                 |    3 
 net/tipc/monitor.c                                               |   19 
 net/tipc/socket.c                                                |    5 
 net/unix/af_unix.c                                               |   59 
 net/vmw_vsock/vsock_bpf.c                                        |    1 
 net/wireless/nl80211.c                                           |    3 
 net/wireless/scan.c                                              |   14 
 net/wireless/util.c                                              |    4 
 net/x25/af_x25.c                                                 |    2 
 net/xdp/xsk.c                                                    |  176 
 net/xdp/xsk_buff_pool.c                                          |    4 
 net/xfrm/espintcp.c                                              |    2 
 net/xfrm/xfrm_policy.c                                           |    5 
 net/xfrm/xfrm_state.c                                            |   91 
 net/xfrm/xfrm_user.c                                             |   45 
 rust/bindgen_parameters                                          |    6 
 security/bpf/hooks.c                                             |    2 
 security/keys/encrypted-keys/encrypted.c                         |    1 
 security/keys/gc.c                                               |   13 
 security/keys/internal.h                                         |    2 
 security/keys/key.c                                              |  160 
 security/keys/keyctl.c                                           |    5 
 security/keys/process_keys.c                                     |   50 
 security/keys/trusted-keys/trusted_core.c                        |    1 
 security/lsm_audit.c                                             |   20 
 security/safesetid/lsm.c                                         |    8 
 security/selinux/avc.c                                           |   20 
 security/selinux/hooks.c                                         |  165 
 security/selinux/include/conditional.h                           |    2 
 security/selinux/selinuxfs.c                                     |   23 
 security/selinux/ss/services.c                                   |   29 
 sound/core/compress_offload.c                                    |    4 
 sound/core/memalloc.c                                            |    8 
 sound/core/oss/pcm_oss.c                                         |    4 
 sound/core/pcm_lib.c                                             |    2 
 sound/core/pcm_memory.c                                          |    5 
 sound/core/pcm_native.c                                          |   18 
 sound/hda/codecs/realtek/alc269.c                                |    9 
 sound/pci/ctxfi/cttimer.c                                        |    8 
 sound/soc/codecs/cs35l56-shared.c                                |   12 
 sound/soc/codecs/cs35l56.c                                       |  104 
 sound/soc/codecs/cs35l56.h                                       |    1 
 sound/soc/codecs/tas2781-fmwlib.c                                |    4 
 sound/soc/codecs/wcd934x.c                                       |    6 
 sound/soc/codecs/wsa881x.c                                       |   34 
 sound/soc/fsl/fsl_asrc.c                                         |    5 
 sound/soc/fsl/fsl_easrc.c                                        |    5 
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c                      |   30 
 sound/soc/meson/aiu-fifo-i2s.c                                   |   15 
 sound/soc/meson/aiu-fifo-spdif.c                                 |   14 
 sound/soc/meson/aiu-fifo.c                                       |    3 
 sound/soc/qcom/qdsp6/audioreach.c                                |    8 
 sound/usb/misc/ua101.c                                           |   30 
 sound/usb/mixer.c                                                |   20 
 sound/usb/mixer_quirks.c                                         |    2 
 sound/usb/mixer_scarlett.c                                       |   16 
 sound/usb/quirks.c                                               |    2 
 sound/usb/usx2y/us144mkii_midi.c                                 |    2 
 sound/usb/usx2y/usbusx2yaudio.c                                  |    4 
 tools/bootconfig/Makefile                                        |    1 
 tools/bootconfig/main.c                                          |    7 
 tools/bootconfig/test-bootconfig.sh                              |   32 
 tools/gpio/gpio-watch.c                                          |    2 
 tools/perf/arch/x86/util/intel-bts.c                             |    1 
 tools/perf/arch/x86/util/intel-pt.c                              |    1 
 tools/perf/builtin-record.c                                      |    2 
 tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json   |    5 
 tools/perf/pmu-events/jevents.py                                 |    2 
 tools/perf/tests/shell/annotate.sh                               |    1 
 tools/perf/tests/shell/base_probe/test_adding_kernel.sh          |    1 
 tools/perf/tests/shell/diff.sh                                   |    1 
 tools/perf/tests/shell/inject_aslr.sh                            |  538 ++
 tools/perf/tests/shell/jitdump-python.sh                         |  107 
 tools/perf/tests/shell/lib/probe_vfs_getname.sh                  |   40 
 tools/perf/tests/shell/list.sh                                   |    1 
 tools/perf/tests/shell/pipe_test.sh                              |    1 
 tools/perf/tests/shell/probe_vfs_getname.sh                      |    5 
 tools/perf/tests/shell/python-use.sh                             |    1 
 tools/perf/tests/shell/record+probe_libc_inet_pton.sh            |    2 
 tools/perf/tests/shell/record+script_probe_vfs_getname.sh        |   18 
 tools/perf/tests/shell/record.sh                                 |    2 
 tools/perf/tests/shell/record_weak_term.sh                       |   36 
 tools/perf/tests/shell/script_dlfilter.sh                        |  106 
 tools/perf/tests/shell/stat+csv_output.sh                        |    1 
 tools/perf/tests/shell/stat+json_output.sh                       |    1 
 tools/perf/tests/shell/stat+std_output.sh                        |    1 
 tools/perf/tests/shell/stat_metrics_values.sh                    |    1 
 tools/perf/tests/shell/test_arm_callgraph_fp.sh                  |    1 
 tools/perf/tests/shell/test_brstack.sh                           |    1 
 tools/perf/tests/shell/test_data_symbol.sh                       |    1 
 tools/perf/tests/shell/test_intel_pt.sh                          |    1 
 tools/perf/tests/shell/test_perf_data_converter_json.sh          |    1 
 tools/perf/tests/shell/test_test_junit_output.sh                 |   62 
 tools/perf/tests/shell/test_uprobe_from_different_cu.sh          |    1 
 tools/perf/tests/shell/trace+probe_vfs_getname.sh                |    6 
 tools/perf/tests/shell/trace_btf_enum.sh                         |    1 
 tools/perf/tests/shell/trace_btf_general.sh                      |    1 
 tools/perf/tests/shell/trace_exit_race.sh                        |    1 
 tools/perf/tests/shell/trace_record_replay.sh                    |    2 
 tools/perf/tests/shell/trace_summary.sh                          |    1 
 tools/perf/util/hist.c                                           |    2 
 tools/perf/util/mmap.c                                           |    4 
 tools/testing/selftests/cgroup/config                            |    4 
 tools/testing/selftests/cgroup/test_cpu.c                        |   80 
 tools/testing/selftests/cgroup/test_cpuset_prs.sh                |   25 
 tools/testing/selftests/lib.mk                                   |    6 
 tools/testing/selftests/powerpc/Makefile                         |    3 
 tools/testing/selftests/powerpc/pmu/Makefile                     |    3 
 883 files changed, 16555 insertions(+), 6854 deletions(-)

Aaradhana Sahu (1):
      wifi: mac80211: Handle AP_VLAN in station link changes

Abdurrahman Hussain (1):
      hwmon: (pmbus/core) honor vrm_version in pmbus_data2reg_vid()

Adrian Ambrozewicz (5):
      gpiolib: cdev: don't sleep in the SRCU read section in read()
      gpiolib: cdev: don't report a failed line read as an edge
      gpiolib: cdev: do not free line IRQs again after the chip is removed
      gpiolib: cdev: don't leak the IRQ name when the chip is removed
      gpiolib: let the character device free its IRQs first on chip removal

Adriana Kobylak (1):
      tools/bootconfig: Makefile: Create destination directory

Akhil P Oommen (7):
      drm/msm/a6xx: Reset preemption records across suspend
      drm/msm/adreno: Common-ize PIPE definitions
      drm/msm/adreno: Move adreno_gpu_func to catalogue
      drm/msm/adreno: Move gbif_halt() to adreno_gpu_func
      drm/msm/adreno: Add MMU fault handler to adreno_gpu_func
      drm/msm/a6xx: Sync latest register definitions
      drm/msm/a6xx: Correct OOB usage

Aldo Ariel Panzardo (3):
      usb: gadget: configfs: zero-terminate Unicode property data
      usb: gadget: ncm: validate the NDP chain before parsing
      usb: gadget: f_printer: use the active RX list in soft reset

Aleksei Berezin (1):
      usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI

Alex Deucher (2):
      drm/amdgpu: allow dispatch tunneling on GFX12
      drm/amdgpu: add helper for determining removable devices (USB4, TB)

Alex Kononov (1):
      usb: xhci: Demote isoch buffer overrun message to debug level

Alexander Bendezu (1):
      usb: gadget: f_phonet: don't call gether_get_ifname() on a non-u_ether netdev

Alexander Egorenkov (3):
      s390/sclp: Bail out on invalid GDS entry
      s390/sclp_tty: Bail out on invalid GDS entry
      s390/sclp_ocf: Fix calculation GDS values length

Alexander Gordeev (1):
      s390/mm: Complete ptep_get() conversion

Alexei Starovoitov (9):
      bpf: Fix overflow of jump offset in constant blinding
      bpf: Factor out __do_call_rcu_ttrace()
      bpf: Fix objects stuck in free_by_rcu_ttrace
      bpf, sockmap: Don't let an SK_PASS verdict cover the next message
      bpf, sockmap: Subtract all dropped bytes from the return value
      net: Leave sk_stream_wait_memory() once the socket is dead
      bpf, sockmap: Clear the redirect target before the sk_msg prog runs
      bpf, sockmap: Check that the redirected message is the cork
      bpf, sockmap: Keep the rest of the cork after a redirect

Alexey Charkov (2):
      net: via-rhine: Stop the NIC on platform device shutdown
      usb: gadget: udc: Clear a pending connection when starting the UDC

Alexis Bouzigues (1):
      iio: accel: adxl345: select IIO_BUFFER and IIO_KFIFO_BUF

Ali Tariq (2):
      net: spacemit: Fix TX timeout work deadlocking on itself
      net: spacemit: Hold RTNL lock in emac_resume() and emac_suspend()

Alice Ryhl (8):
      rust_binder: treat ESRCH as BR_DEAD_REPLY instead of BR_FAILED_REPLY
      rust_binder: report EINVAL for unknown handles
      rust_binder: validate handle in get_node_info_from_ref()
      rust_binder: read u64 pointer in BC_FREE_BUFFER
      rust_binder: reject transaction sizes exceeding usize::MAX
      rust_binder: clamp write_read buffer sizes to usize::MAX
      rust_binder: align scatter-gather buffers to u64
      rust_binder: use u64 for node and handle reference counts

Alison Schofield (1):
      cxl/region: Reject a repeat write of an endpoint decoder to targetN

Amaan Cheval (2):
      gve: do not verify the XDP configuration on program or pool removal
      xsk: initialize the struct netdev_bpf passed to ndo_bpf

Amir Abudubai (1):
      Bluetooth: L2CAP: Fix size check for receive buffer space

Amir Goldstein (1):
      fuse: refuse kernel-internal files as passthrough backing files

Amir Hosseini (1):
      tcp: avoid table_perturb overflow on single node hosts

Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

Anandu Krishnan E (1):
      misc: fastrpc: drop the DSP-response reference on channel removal

Andrea Mayer (2):
      ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
      ipv6: rpl: unclone the skb before modifying the packet

Andrea Parri (2):
      tracepoint: Defer static call switching for faultable tracepoints
      kprobes: Fix permanent hang when flushing the kprobe optimizer

Andrea Righi (1):
      sched_ext: Fix unbounded format string reads in the bstr kfuncs

Andreas Kemnade (1):
      gpio: tc358762: fix reset gpio handling

Andrew Stellman (1):
      nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs

André Draszik (1):
      power: supply: core: fix use-after-free of supplier names

Andy Shevchenko (1):
      drm/i915/gem: Use simpler versions of min*()

Andy Taylor (1):
      Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Anfernee Cao (1):
      pmdomain: core: clear states after freeing them

Anh Nguyen Hoang (2):
      devlink: fix bus name copy size in notify filter set
      smb: client: fix shift of SID authority[0] in sid_to_key_str()

Ankit Garg (3):
      gve: fix SW coalescing when hw-GRO is used
      gve: pull network headers into skb linear part
      gve: fix checksum state and gso_segs of HW-GRO packets

Ankit Gupta (1):
      nvme: limit Write Zeroes to 65536 logical blocks

Ankit Nautiyal (2):
      drm/i915/dsc: Fix QP table index calculation for bpp selection
      drm/i915/dsc: Fix the helper range_bpg_offset()

Antoine Tenart (1):
      tracing/probes: Fix race between probe execution and event file removal

Antoni Marzec (1):
      Input: xpad - add 8BitDo Ultimate 3-mode PID 201b

Anuj Bolewar (1):
      usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Ard Biesheuvel (7):
      xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
      arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
      arm64: Fix transient negative image size observed by the linker
      efi/zboot: arm64: Add missing barrier after cache maintenance
      efi: Don't destroy runtime workqueue on efisubsys_init() failure
      efi: efivars: Don't dereference NULL __efivars in efivar_lock()
      efi: pstore: Make pstore_disable parameter read-only again

Arina Kharlamova (2):
      ALSA: us144mkii: Do not submit a MIDI URB when there is no data
      hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Arka Mondal (1):
      iio: dac: ad5758: Fix the 4 mA to 20 mA current range

Arnav Kapoor (3):
      iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE
      iio: adc: mcp3564: reject devices without match data
      ALSA: hda/realtek: Don't apply the Legion Slim 7 quirk to Lenovo V14 G2 ITL

Arnd Bergmann (1):
      mmc: sh_mmcif: rework sg_miter handling

Arpith Alexander (1):
      media: ivsc: csi: Add sensor node in bound callback

Artem Utkin (1):
      ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card

Arun Iyengar (2):
      gpio: sysfs: free the chip attribute group name on unexport
      drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred

Arvind Yadav (1):
      drm/xe/irq: Always free requested IRQs on uninstall

Aveline Noir (1):
      drm/amdkfd: preserve the byte address when removing retry faults

Avi Weiss (3):
      uprobes: avoid postponing return-probe SRCU lease expiration
      nvme-tcp: wait for in-flight TLS handshake callback
      net: ena: avoid double-counting TX DMA mappings on failure

Bartosz Golaszewski (3):
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied
      pinctrl: qcom: fix incorrect pull-up reporting

BeaCox (1):
      mmc: dw_mmc: drain bh_work on host removal

Ben Grisdale (2):
      regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
      drm/mediatek: dsi: Fix handling of long packet reads

Benjamin Block (1):
      s390/pci: Fix cyclic dead-lock in zpci_zdev_put() and zpci_scan_devices()

Benjamin Marzinski (1):
      md/raid5: Fix UAF on IO across the reshape position

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Biju Das (4):
      serial: sh-sci: Update rx_trigger size for RZ/T2H RSCI
      serial: sh-sci: Drop extra lines
      serial: sh-sci: Add sci_is_rsci_type()
      serial: sh-sci: Rename port SCI_PORT_RSCI->RSCI_PORT_SCIF16

Bin Luo (1):
      tracing: Sync and disable fsnotify_work before removing trace instance

Björn Töpel (1):
      bnxt_en: Acknowledge the NQ before completing NAPI

Bo Cao (1):
      bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Boris Burkov (1):
      btrfs: fix double release of data space on failed direct IO COW write

Boyan Liu (1):
      usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Bram van den Heuvel (1):
      USB: quirks: add NO_LPM for Kingston DataTraveler Duo

Breno Leitao (1):
      iomap: don't update i_size of block devices on buffered write

Brian Norris (1):
      tracing: Properly match strings that start with numbers

Cen Zhang (4):
      Bluetooth: hci_conn: Initialize the device before hash insertion
      Bluetooth: vhci: Flush suspend work after removing debugfs
      Bluetooth: vhci: Serialize packet reception with device creation
      xfrm: hold migrated states through rollback

Chaitanya Kumar Borah (1):
      drm/i915/dip: Write the DIP header last

Chaithanya Lagisetty (1):
      usb: gadget: f_loopback: fix descriptor leak on unbind

Changyul Lee (4):
      slimbus: messaging: hold lock until transaction is completed
      net/mlx5e: Hold sync_lock while resetting VXLAN ports
      drm/amdkfd: lock event_mutex while counting events for CRIU
      memstick: core: Remove the host ID after device_del()

Chaoyi Chen (1):
      accel/rocket: Fix the extra iommu_group_get call in rocket_job_handle_irq

ChenXiaoSong (1):
      smb: move create_durable_reconn to common/smb2pdu.h

Chengyu Liu (4):
      usb: phy: gpio-vbus: free the interrupt before cancelling the work
      usb: musb: cancel the delayed works after quiescing the interrupt
      usb: musb: dsps: free the VBUS interrupt before the child teardown
      usb: gadget: r8a66597: free the IRQ before deleting the timer

Chien Kun Niu (1):
      xhci: Give back URB under lock in xhci_urb_dequeue()

Chris Down (2):
      kho: don't fail kho_init() when debugfs is disabled
      selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min

Chris Mason (16):
      mptcp: leave an orphan's DATA_FIN to the worker
      ipv6: do not wait for a running gc in ip6_dst_gc()
      bpf, sockmap: Give no progs to a TCP listener
      bpf, sockmap: Check the target of an egress redirect before each send
      bpf, sockmap: Check the TCP state in recvmsg()
      bpf, sockmap: Don't copy 0 bytes into a full cork
      iomap: don't punch delalloc under a dirty EOF block
      tcp: don't let __tcp_set_rto() return 0
      tcp: clamp RTT samples in tcp_rtt_estimator()
      tcp: reject RTT samples from TSecr above 120 s
      tcp: clamp the samples in tcp_rcv_rtt_update()
      tcp: bound the rto_min of a route in tcp_rto_min()
      fs: validate atomic writes after O_APPEND and limits
      bpf: Destroy inode storage after an RCU grace period
      mptcp: reclaim forward memory after coalescing skbs
      fprobe: Use unique IDs to tell fprobes apart

Christian Aurich Zanettini Martins (1):
      ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate

Christian Brauner (1):
      fuse: make readdir requests big enough for the largest dirent

Christian Göttsche (5):
      selinux: do not cache permissive grants after enabling enforcing mode
      selinux: keep pending boolean values across policy loads
      selinux: prevent stale AVC insertions after policy changes
      selinux: restore the context string on -ESTALE retry
      selinux: zero-initialize permission name array in masked av dump

Christian Zigotzky A-EON Open Source (1):
      powerpc/pasemi: Defer Nemo IRQ initialization

Christophe Kerello (3):
      mmc: mmci: stm32: release the delay block before enabling it
      mmc: mmci: stm32: reset and restore SDMMC state on system resume
      mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Chun-Yi Lee (1):
      Bluetooth: SMP: Fail if local and remote public key X coords match

Ciro Iriarte (1):
      scsi: target: core: Compare all six ISID bytes when identifying a nexus

Clément Le Goffic (1):
      pinctrl: scmi: map the schmitt trigger enable to its SCMI type

Cong Nguyen (1):
      gpio: omap: do not unprepare the debounce clock twice on probe failure

Cosmin Tanislav (1):
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H

Cryolitia PukNgae (1):
      hwmon: (gpd-fan) Allow forcing the Duo board quirk

Cunhao Lu (2):
      usb: core: hcd: Skip PHY rollback on failed autoresume
      pmdomain: rockchip: Roll back power-on when leaving idle fails

Curtis McBurney (1):
      net: keep txq->trans_start on repeated netif_tx_stop_queue()

Daejun Park (4):
      jbd2: don't start a fast commit while the journal is marked empty
      ext4: skip holes when shrinking the extent tree in fast commit replay
      ext4: don't cache unzeroed blocks as written after a failed zeroout
      ext4: track zeroed out blocks of unwritten extents for fast commit

Dan Carpenter (1):
      drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()

Daniel Machon (3):
      net: sparx5/lan969x: don't report host FDB entries to the bridge
      net: sparx5: fix RX ring stall on frames from inactive ports
      net: lan969x: fix RX ring stall on frames from inactive ports

Daniel Quolke (1):
      USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver

Daniel Schaefer (1):
      iio: light: hid-sensor-als: Don't read past the end of short fields

Daniel Vacek (1):
      btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT

Daniel Wade (1):
      scsi: target: iscsi: Queue login_work under sk_callback_lock

Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending IO messages
      drm/i915/pxp: access the component data under lock when sending stream messages

Danny Zimmer (1):
      USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad

Dario Binacchi (1):
      pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Dave Jiang (1):
      nvdimm/namespace: Nest mapping locks under the bus lock

David Carlier (4):
      tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
      tracing: Do not cache the event across trace_pipe splice calls
      mm/damon/stat: avoid 32-bit overflow in idle time milliseconds
      fprobe: Terminate the fgraph_data list when the reservation is not filled

David Collin (1):
      usb: dwc3: host: fix dangling xhci pointer on init failure

David Hildenbrand (Arm) (2):
      mm/hugetlb: charge the copy made at fork to the parent
      mm/rmap: avoid reusing batched TLB flush generations

David Howells (1):
      netfs: Fix readahead synchronisation issues by loading all folios upfront

David Pieters (1):
      USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall

David Westen (1):
      net: wwan: iosm: return the callback result of synchronous tasks

Davidlohr Bueso (1):
      cxl/region: Restore a target's position from its slot after sorting

Dean Sellers (1):
      gpio: pca953x: restore output registers before direction on resume

Deepanshu Kartikey (1):
      ext4: add bounds check for e_value_offs in ext4_read_inline_data

Dimitris Charisis (1):
      test_maple_tree: test maple_range_64 node in RCU mode

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Dmitry Torokhov (6):
      gpio: cros-ec: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: arizona: Fix firmware node reference count underflow

Dominik Maier (3):
      mptcp: gate diag sequence counters on CAP_NET_ADMIN
      perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
      udp: only quit inuse scan early on identical SO_REUSEPORT sockets

Dragos Tatulea (1):
      net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Drif Abdelmalek Mohamed Said (1):
      lsm: don't call d_path() when current->fs is NULL

Eason (1):
      Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026

Eduard Zateev (1):
      wifi: mac80211: use owner vif for AP VLAN station TXQs

Eduard Zingerman (1):
      bpf: Simplify sanitize_err() signature

Eduardo Mucelli Rezende Oliveira (2):
      tools/bootconfig: Preserve arrays starting with an empty value
      tools/bootconfig: Reject extra positional operands

Elkin Cruz (2):
      pinctrl: tegra186: Fix register bank for AON drive pin groups
      smb: client: unlock reconnect_mutex before putting session on terminate

Emil Tsalapatis (1):
      bpf: Use dedicated workqueue for freeing BPF programs

Emmanuel Grumbach (5):
      wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices
      wifi: iwlwifi: move lari helper functions to the op_mode
      wifi: iwlwifi: acpi: cache the DSM functions
      wifi: iwlwifi: split bios_value_u32 to separate the header
      wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW

Eric Dumazet (3):
      ipv6: annotate data-races around sysctl.ip6_rt_gc_interval
      ipv6: fix potential UAF caused by ip6_forward_proxy_check()
      net: change sk_filter_reason() to return the reason by value

Ethan Nelson-Moore (1):
      watchdog: it87_wdt: remove documentation references to removed module parameters

Fabrice Gasnier (1):
      usb: misc: onboard-hub: add support for Microchip USB2422

Fan Wu (1):
      ext4: fix discard work use-after-free on failed mount

Fang Xieyan (2):
      usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
      usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer

Fei Shao (1):
      drm/mediatek: Validate gamma_lut size

Felix Fietkau (4):
      wifi: mac80211: keep the monitor chanreq empty without a channel
      wifi: mac80211: release monitor channels on suspend
      wifi: mac80211: remove real monitors from the driver on suspend
      wifi: mac80211: reject a monitor channel without a running interface

Felix Hoffmann (1):
      can: j1939: avoid address-claim timer deadlock

Felix K. (2):
      wifi: ath9k: fix beacon slot selection once TSF exceeds 2^39 us
      wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us

Felix Kuehling (1):
      drm/amdkfd: Check ownership of device pages for DMA mapping

Fernand Sieber (2):
      sched/deadline: Don't charge core-sched forced idle to the DL servers
      sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick

Fil Dunsky (2):
      Input: sx8654 - use the SX8650 soft-reset register
      Input: sx8654 - check SX8650 status read errors

Filipe Manana (1):
      btrfs: fix zeroing tail of copied inline extent when reflinking

Florian Westphal (1):
      netfilter: conntrack: limit master chain depth

Francesco Valla (3):
      spi: virtio: fix DMA alignment
      spi: virtio: drop unused field from private data
      spi: virtio: fix mode bits propagation from device to driver

Frederick Lawler (1):
      ice: Fix page fault on XDP_PASS skb allocation failure

Frederik Schwan (1):
      drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Frédéric Mahé (1):
      drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained

Fuad Tabba (3):
      arm64: mm: Don't defer the barriers when installing a fixmap entry
      arm64: pi: Add an ISB after mapping the FDT in the initial ID map
      arm64: mm: Add an ISB after remapping the KPTI page-table slot

Gabor Juhos (1):
      mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions

Gaurav Suman (1):
      ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec

Georgiy Osokin (1):
      tee: shm: don't warn on an oversized page array in register_shm_helper()

Greg Kroah-Hartman (1):
      Linux 6.18.69

Grzegorz Nitka (1):
      ice: remove redundant cross-timestamp PTP command

Gu Bin (2):
      perf hist: Fix branch_info index for sample weight
      tools: gpio: gpio-watch: do not clobber errno on read error

Guangshuo Li (6):
      zonefs: check multiplication overflow in zonefs_fname_to_fno()
      drm/amdgpu: Fix potential stale ACP domain on initialization failure
      phy: rockchip: inno-hdmi: Fix potential stale clock provider
      slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
      memstick: ms_block: Fix potential block buffer leak
      pmdomain: imx: gpc: remove all initialized power domains

Guenter Roeck (2):
      hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices
      watchdog: dw_wdt: Stop ping worker on system suspend

Guicai Ma (1):
      KEYS: Protect key instantiation and rejection against type removal

Guidong Han (1):
      eventpoll: pin files while checking reverse paths

Guixin Liu (6):
      nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
      nvme-fcloop: initialize port structures before publishing them
      nvme-multipath: delete the ANATT timer after draining ana_work
      nvme: guard nvme_strlen() against all-space strings
      nvme: mask the status before checking for Host Identifier Inconsistent
      nvme: trace the Set Features Save bit from the right position

Guo Zihao (1):
      Input: xen-kbdfront - bound the backend-supplied keycode

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Haishuang Yan (2):
      fou: unclone skb before changing the outer header on receive
      virtio_net: Disable AF_XDP pools on queues above curr_queue_pairs

Hamza Mahfooz (1):
      ext4: validate inode block references during fast commit replay

Hang Zhengyang (1):
      sched_ext: Don't enable or disable a task being forked on class changes

Hangbin Liu (1):
      ipv6: ioam6: do not modify shared tuninfo eh.nexthdr

Hans de Goede (1):
      mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Hanxiang Xu (1):
      ALSA: ctxfi: wait for a running system-timer callback in the free path

Hao Ge (1):
      ALSA: pcm: derive the audio timestamp for the DEFAULT type

Haocheng Yu (1):
      gpio: cdev: fix memory leak in lineinfo_changed_notify

Haoming Gao (1):
      accel/rocket: publish read fences for input buffers

Haowen Bai (1):
      usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible

Haowen Tu (1):
      USB: serial: f81232: drain work on failed open

Heikki Krogerus (1):
      usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Heiko Carstens (2):
      s390: Remove cond_resched() calls
      s390/mm: Skip holes in identity mapping in set_memory()

Hengyu Liang (2):
      ext4: do not report inline conversion allocation failures as fs errors
      ext4: do not advance i_size on a buffered write that copied nothing

Henry Martin (2):
      net: fix xfrm_state refcount underflow and leak in skb_ext COW
      bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read

Henry Zhang (2):
      drm/vc4: dsi: Register the PHY clock provider with devm
      drm/vc4: dsi: Set the transfer result before completing the transfer

Hex Lindqvist (1):
      Bluetooth: btintel: Don't log unsupported debug features as an error

Himal Prasad Ghimiray (1):
      drm/xe/guc: Scale suspend wait timeout with preempt timeout

Hiroki Nakajima (1):
      gpio: cadence: Restore irqsave locking for the generic chip lock

Ho Jie Feng (3):
      memstick: mspro_block: don't hand a finished request back to the host
      memstick: mspro_block: wait for running dispatches in mspro_block_stop()
      memstick: ms_block: don't erase the old block of an unmapped LBA

Hongyan Xu (2):
      tee: avoid accessing dma-buf shared memory after put
      drm/amdkfd: fix use-after-free in create_process() error path

Hsiu-Hsien Lee (1):
      ext4: don't fail journal recovery on an incomplete fast commit

Hungyu Lin (1):
      ext4: preserve force-fsck requests across unmount

HyeongJun An (1):
      tee: qcomtee: user: check the parameter count from the supplicant

Hyunho Song (2):
      ipc/msg: keep expelled receivers from taking new messages
      ipc/msg: serialize receive permission checks with IPC_SET

Hyunjung Ko (1):
      phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free

Ian Bridges (1):
      ksmbd: ignore the allocation size create context on a read-only share

Ian Forbes (2):
      drm/vmwgfx: Never destroy STDU zero's Screen Target
      drm/vmwgfx: Check whether CRTC is active when updating planes

Ian Rogers (10):
      wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver
      perf test: Add test that command line period overrides sysfs/json values
      perf tests script dlfilter: Add a dlfilter test
      perf test: Add shell test to validate JUnit XML reporting output
      perf test: Add inject ASLR test
      perf test probe_vfs_getname: Also look for the probe line in do_getname()
      perf test probe_vfs_getname: Scope probe name to PID and make non-exclusive
      perf jevents: Don't encode MSRs with no value
      drm/amdgpu: initialize r in amdgpu_vm_bo_update()
      perf tests: Fix Python JIT dump profiling test failure

Ibrahim Elshahed (2):
      sched/core: Don't take the idle fast path while the core is forced idle
      sched/core: Clear a stale rq->core_pick after dequeue

Ido Schimmel (2):
      ipv6: Do not insert a route whose nexthop device left the netns
      bridge: mcast: Fix source list rollback on failure

Igor Paunovic (2):
      accel/rocket: release the shared device's devres on teardown
      accel/rocket: request the core clocks by name

Igor Sousa (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)

Ilpo Järvinen (1):
      PCI: Add dword #defines for Bus Number + Secondary Latency Timer

Imre Kaloz (1):
      firewire: ohci: retry page batch allocation in ar_context_init()

Ingo Rohloff (2):
      usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
      usb: gadget: f_fs: register cancellation handler only after request queueing

Ismaïl Bahloul (1):
      ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits

J Sangster (1):
      ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

Jacob Keller (1):
      ice: fix computation of ETF timestamps for E830

Jacob Moroni (2):
      RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
      RDMA/irdma: Do not allow rereg_mr to revive defunct MRs

JaeGwon Go (1):
      thunderbolt: Send header-only XDomain properties changed response

Jaewon Jung (1):
      tracing: Keep copying markers when one instance is stopped

Jaeyeong Lee (1):
      wifi: cfg80211: initialize BSS nodes after failed rehash

Jakub Kicinski (1):
      psp: validate protocol before mutating skb in psp_dev_encapsulate()

Jakub Sitnicki (2):
      net: Make skb_ext_put_sp() idempotent
      net: Make skb_ext_put_mctp() idempotent

Jamal Hadi Salim (1):
      net/sched: act_gate: bound the cycle time and start time arithmetic

James Buck (1):
      watchdog: sbsa_gwdt: restore WOR on resume

James Calligeros (1):
      mfd: macsmc: Add new __SMC_KEY macro

James Clark (5):
      net: stmmac: xgmac: fix disabling flexible PPS output
      perf test: Remove redundant shellcheck source paths
      perf test probe_vfs_getname: Fix missing debuginfo detection
      net: phy: broadcom: fix two-step P2P timestamping
      net: phy: broadcom: fix one-step P2P timestamping

James Hilliard (2):
      nvmem: core: validate DT cell bits before allocating the name
      nvmem: layouts: onie-tlv: check both field header and value bounds

James Sawyer (1):
      ipv4: do not trust ICMP-locked PMTU while forwarding

Jan Kara (1):
      ext4: Fix maximum orphan file size check

Jan Sebastian Götte (1):
      pmdomain: core: Wait for device link removals before dropping genpd->dev

Jarkko Sakkinen (2):
      KEYS: Return user session keyring on lookup
      KEYS: Reject keyring creation with overridden credentials

Jason Xing (7):
      xsk: prevent CQ desync when freeing half-built skbs in xsk_build_skb()
      xsk: fix xsk_addrs slab leak on multi-buffer error path
      xsk: fix use-after-free of xs->skb in xsk_build_skb() free_err path
      xsk: fix u64 descriptor address truncation on 32-bit architectures
      xsk: set network header on skb at generic transmit
      xsk: fill in header offsets for TX checksum offload
      net: reset the mac header in __dev_direct_xmit()

Jay Hilton (1):
      perf/core: Use the elapsed period for frequency-mode period adjustment

Jens Axboe (2):
      io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
      io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Jens Emil Schulz Østergaard (2):
      pinctrl: ocelot: use a raw spinlock for the GPIO regmap
      pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus

Jeremy Dean Clifton (2):
      Bluetooth: hci_conn: Free the unset handle when adding a connection fails
      Bluetooth: hci_sync: Disable connection works before draining

Jernej Skrabec (2):
      regulator: axp20x: AXP313A: set ramp_delay
      mmc: sunxi: Report manual stop errors correctly

Jerome Mohm (1):
      vsock/bpf: do not count psock->ingress_skb as data to read

Jesse Zhang (2):
      drm/amdgpu: reject userptr BOs at address 0
      drm/amdkfd: return the memory violation data to the debugger

Jiaming Zhang (1):
      ext4: clear in-inode xattr space before adding the first xattr

Jianbo Liu (6):
      net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH
      net/mlx5e: Stop counting packets dropped by IPsec RX SA rules
      net/mlx5e: Fix IPsec SA modify/stats update race
      net/mlx5e: Copy back only replay_esn after an IPsec ESN update
      net/mlx5e: Serialize IPsec netevent MAC snapshots
      xfrm: Serialize offload stats updates with x->lock

Jiawen Liu (1):
      gpio: omap: handle debounce clock preparation failure

Jiaxing Hu (4):
      accel/rocket: take the completion register writes under job_lock
      accel/rocket: wait for a running IRQ handler before resetting a core
      accel/rocket: let the core suspend after a reset
      pmdomain: rockchip: switch off the subdomains of a regulator domain at probe

Jiayi Zhang (1):
      selinux: read the inode SID once in selinux_inode_permission()

Jie Zhang (4):
      drm/msm/devfreq: Record idle_time at GPU idle onset
      drm/msm/a6xx: Fix GMU shutdown idle check
      drm/msm: Fix sched_prio inversion within a ring
      drm/msm/a6xx: Fix stale boot up BW vote

Jingxuan Xie (1):
      af_packet: prepare the virtio header before reserving an RX frame

Jingyi Sun (1):
      sched/pelt: Avoid 32-bit overflow in accumulate_sum()

Jinke Han (1):
      x86/kprobes: Fix boundary check in insn_jump_into_range()

Jiri Slaby (SUSE) (1):
      serial: rp2: remove ports on IRQ request failure in probe

Joanne Koong (1):
      fuse: use offset_in_page() for page offset calculations

Joas Antonio dos Santos (1):
      Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response

Joe Damato (4):
      bnxt_en: return the RING_FREE status to callers
      bnxt_en: check HWRM response if completion never arrives
      bnxt_en: stop DMA before releasing rings the firmware did not free
      bnxt_en: refuse to open a device with stopped DMA

Johan Hovold (2):
      USB: serial: mct_u232: fix NULL-deref on open() failure
      tty: reset ldisc to N_TTY on reopen after hangup

Johannes Berg (2):
      wifi: mac80211: only operate on TDLS peers in the TDLS code
      wifi: mac80211: fix TPE in channel switch wrapper parsing

Johannes Thumshirn (1):
      btrfs: zoned: fix possible race for reserved_active_zones

John David Anglin (1):
      parisc: uaccess: Avoid double evaluation of ptr in __get_user()

John Garry (1):
      scsi: core: Clear cmd->flags for terminal queuing error

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Joonhoe Kim (1):
      usb: typec: ucsi: Leave the mux to the altmode driver for alt mode partners

Josef Bacik (4):
      bpf, sockmap: Write sg.start when recvmsg() faults
      bpf, sockmap: Don't let an SK_DROP verdict stick
      bpf, sockmap: Clear the resume state of a stopped psock
      usb: gadget: uvc: fix oops on a premature STREAMON

Joseph Qi (1):
      btrfs: don't wait for ordered extents in nowait buffered writes

Jouni Högander (2):
      drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk
      drm/i915/alpm: Track the configured transcoder lifetime

Juan Agustin Niccolini (3):
      tap: clear the socket file pointer on release to fix a struct file UAF
      tun: clear the socket file pointer on release to fix a struct file UAF
      seg6: check segments_left in the pulled SRH to fix an out-of-bounds read

Julian Anastasov (2):
      ipvs: update flags and seqs in backup server under lock
      ipvs: do not create conns from packets with port 0

Julius Bairaktaris (1):
      net: make room for the tunnel header in skb_segment_list()

Jun Yang (1):
      sctp: preserve stream scheduler across outq teardown

Junyoung Jang (1):
      netfilter: nfnetlink_queue: drain cleanup work on netns exit

Jérémy Jean (1):
      smb: client: validate absolute native symlink targets before NT fixups

Kaixuan Li (1):
      ext4: don't read past the UAPI struct in GROUP_ADD

Kalesh Singh (1):
      mm: swap: make swap_header badpages a flexible array

Kalpesh Solanki (2):
      bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
      tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK

Kan Liang (3):
      perf: Skip pmu_ctx based on event_type
      perf: Clean up perf ctx time
      perf: Add a EVENT_GUEST flag

Karl Mehltretter (1):
      ext4: return an error when a journal block is not mapped

Karthik Poosa (1):
      drm/xe/hwmon: Improve mailbox power limit init and visibility

Keegan Freyhof (1):
      bnxt_en: Wait for the PF in bnxt_resume()

Keisuke Tsukuda (2):
      usb: gadget: f_hid: keep GET_REPORT request across disable
      net: fec: fix TSO DMA mapping failure handling

Kevin Wang (1):
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Konstantin Komarov (1):
      fs/ntfs3: disable readahead for compressed files

Kory Maincent (AddSecure) (1):
      net: pse-pd: tps23881: Fix FOLDBACK register access width

Krzysztof Karas (2):
      drm/i915/gem: Free sg table on failure to acquire second folio
      drm/i915/gem: Count mapped pages in a folio

Krzysztof Kozlowski (2):
      memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal
      memory: atmel-ebi: Disable SMC clock on probe failure

Kuba Piecuch (1):
      sched_ext: Don't route tasks to SCX before __scx_enabled is fully patched

Kumar Kartikeya Dwivedi (1):
      bpf: Hold map BTF for the memory allocator destructor record

Kuniyuki Iwashima (9):
      tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().
      tcp: Fix reqsk abort condition on ICMP errors.
      tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().
      tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().
      tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
      tcp: Skip active TFO blackhole detection for passive sockets.
      tcp: Correct wscale mismatch in tcp_acceptable_seq().

Kwonyong Lee (Null2Root) (1):
      perf: Fix use-after-free read of ctx->task in event_function_call()

Kyle Farrell (2):
      usb: gadget: u_audio: don't exceed maxpacket when adding a residue frame
      usb: gadget: f_uac2: prevent invalid bInterval auto-selection

Kyle Zeng (1):
      tracing: Restrict perf filters that read kernel strings

Kyuwon Cho (8):
      wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
      wifi: mac80211: clear the MBSSID options when starting an AP fails
      ip_gre: clear the optional GRE fields in ipgre_header()
      ip6_gre: clear the optional GRE fields in ip6gre_header()
      ip6_gre: return the full header length from ip6gre_header()
      gtp: don't account echo responses to the ingress device
      tipc: check the monitor record length before reading it
      sctp: use GFP_ATOMIC for ASCONF primitives

Laurence Oberman (1):
      scsi: scsi_dh_alua: Set handler_data before alua_initialize()

Lee Jones (16):
      thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
      thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
      thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
      i2c: cgbc: Propagate hardware errors when polling read status
      i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
      i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
      Input: applespi - disable touchpad registration work on removal
      Input: axp20x-pek - skip IRQ handling during sleep without input device
      Input: cyapa - validate firmware image size in cyapa_pip_check_fw()
      Input: matrix_keypad - only stop and start active device across sleep
      Input: mt6779-keypad - enable keypad clock before programming registers
      Input: pinephone-keyboard - request IRQ before registering input device
      Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
      Input: wacom_w8001 - use reinit_completion() in w8001_command()
      Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
      watchdog: da9063: Stop ping worker on system suspend

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Lennard Kittner (1):
      usb: core: Add quirk for HyperX Cloud III S Wireless dongle

Leonard Lausen (1):
      pmdomain: rockchip: Manage the RK3576 GPU domain supply

Li RongQing (3):
      ice: Fix uninitialized ndlist in ice_lag_rebuild()
      perf intel-pt: Free the old snapshot reference array after growing it
      perf intel-bts: Free the old snapshot reference array after growing it

Li Wang (1):
      virtiofs: fix potential unmount or device removal hang due to stuck FORGETs

Liam R. Howlett (Google) (1):
      maple_tree: test emptying tree while RCU reading

Lin Jiapeng (1):
      sctp: preserve the peer transport during INIT error cleanup

Lin Tzu Yang (2):
      gpio: virtuser: report the right dev_name before the device is live
      gpio: virtuser: fix one-byte overflow in lookup entry key show

Linus Walleij (1):
      ASoC: wsa881x: Move custom workaround to gpiolib-of

Liu Chao (3):
      usb: gadget: uvc: reject zero interval in uvc_v4l2_s_parm()
      watchdog: aspeed: bound the pretimeout before scaling it
      watchdog: aspeed: bound the timeout before programming the reload value

Liu Ying (1):
      drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

Liyin Zhang (1):
      spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Lorenzo Golluscio (1):
      ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Louis Sautier (1):
      scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Louis-Alexis Eyraud (1):
      ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error

Luděk Habarta (1):
      drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Luigi Santivetti (1):
      drm/imagination: use appropriate poll function for non-iomem

Luiz Augusto von Dentz (2):
      Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb
      Bluetooth: HCI: Always use the identity address when initializing a connection

Lukas Czerner (2):
      ext4: fix failed migrate freeing extent tree blocks
      ext4: free fast commit replay state on failed mounts

Lyude Paul (1):
      usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers

MD Danish Anwar (1):
      arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C

Maciek Machnikowski (1):
      ice: ptp: serialize E825 PHY timer start with PTP lock and incval

Mahdi Yari (1):
      usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Mani Tofigh (3):
      kprobes: Disarm disabled optprobe on forced unoptimization
      kprobes: Do not disarm unhashed optprobe on dispatch
      kprobes: Arm reused optprobe on cooling list

Manik Bajpai (1):
      media: intel/ipu6: serialize vma_list accesses in the DMA ops

Maoyi Xie (1):
      ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Marc Kleine-Budde (1):
      can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB

Marek Szyprowski (6):
      usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
      clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks
      clk: samsung: exynos5-subcmu: Defer probe until power domains are available
      clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
      ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs
      ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs

Marek Vasut (1):
      ALSA: doc: cs35l56: Point to kernel.org firmware repository

Mario Limonciello (5):
      PCI: Cache bridge firmware secondary bus number
      drm/amd: Apply the suspend state guard to dGPUs
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs
      Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"
      drm/amd: Move dynamic PCIe switching quirks to X86_MATCH_* macros

Mark Korenberg (1):
      btrfs: zoned: finish the zones of a relocated block group

Markus Haberlander (2):
      hwmon: (cgbc-hwmon) Add module alias
      i2c: cgbc: Fetch the status of a write transfer

Markus Klotzbuecher (1):
      spi: omap2-mcspi: lock the DMA request bit updates

Markus Schneider-Pargmann (The Capable Hub) (1):
      tracing: fprobe: Remove __packed from generic __fprobe_header

Masami Hiramatsu (Google) (9):
      uprobes: Add missing read memory barrier in prepare_uprobe()
      uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
      kprobes: Use dedicated kthread for kprobe optimizer
      kprobes: Make optprobe optimizer multi-generational and asynchronous
      kprobes: Cool optprobe when dequeuing from optimizing_list
      kprobes: Fix UAF and queue cooling probes on forced unoptimization
      kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
      kprobes: Do not overwrite jump instruction when re-arming unoptimizing probe
      kprobes: Re-optimize blocked sibling probe when cooling finishes

Masanori Suto (1):
      ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000

Massimo Toscanelli (2):
      usb: gadget: f_ecm: do not notify from ecm_set_alt()
      usb: gadget: f_ncm: do not notify from ncm_set_alt()

Mateusz Nowicki (1):
      mmc: mmci: do not count a data CRC error as a complete transfer

Mathias Nyman (7):
      xhci: check for halted host before accessing virt devices in xhci_check_args()
      xhci: fix use-after-free for errors mid TD on empty halted rings
      xhci: sideband: avoid use-after-free of stale virt device pointer
      xhci: prevent endpoint recovery after roothub disconnect
      xhci: avoid xHC endpoint changes after disconnect or link error.
      xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()
      xhci: keep port link_inactive and connected flags in sync when polled

Matt Roper (1):
      drm/xe/bo: Use scope-based runtime PM

Matt Turner (5):
      parisc: align the boot wrapper's page-aligned BSS
      parisc: Don't enable interrupts in ipi_interrupt()
      parisc: Don't sleep with pdc_lock held when taking down a CPU
      parisc: unwind: Stop at interruptions from user space
      parisc: Use inc_irq_stat() for the FP assist and unaligned counters

Matthew Auld (2):
      drm/xe/sa: allow callers to specify interruptible suballocator waits
      drm/xe/vm: restore userptr invalidations on VMA op unwind

Matthew Brost (1):
      drm/xe: Bump the LRU on a successful page fault

Matthew Schwartz (1):
      mmc: sdhci-pci-gli: GL9767: Wait for UHS-II wakeup before LPM

Matthias Goergens (1):
      ext4: drop extra ea_inode ref in cached-block reuse path

Matthieu Baerts (NGI0) (5):
      mptcp: pm: kernel: c-flag: keep local_addr_used in sync
      mptcp: keep an orphan while it can send its data
      mptcp: limit an orphan probing a zero window
      mptcp: count orphans as TCP does
      mptcp: wake up blocked senders when no sf left

Maxin B. John (1):
      gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()

Mehmet Ilhan Bayoglu (1):
      usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

Miao Li (1):
      usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0

Michael Haener (2):
      mmc: add ISSI IS22TF128G to fixed secure erase time quirk
      mmc: core: saturate erase timeout instead of overflowing

Michael McAllister (1):
      Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev

Michael Strauss (1):
      drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable

Michail Andreas Michalopoulos (1):
      smb: compress: fix LZ77 match length on big-endian

Michal Pecio (2):
      usb: hcd: Cancel BH giveback works on removal
      usb: xhci: Fix ep0 maxpacket update on enabled slots

Mika Westerberg (1):
      thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY

Mike Rapoport (Microsoft) (3):
      s390/kdump: Write protect the crash kernel memory by its virtual address
      mm/execmem: handle potential allocation errors in the maple tree
      mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE

Mikko Perttunen (2):
      arm64: tegra: Override ethernet FIFO sizes on Tegra194
      soc/tegra: pmc: Support nested PMC power domains

Miklos Szeredi (4):
      virtiofs: retry request submission from the worker on -ENOMEM
      virtiofs: zero the reply region of the argument buffer
      fuse: don't truncate under a shared inode lock in fuse_direct_IO()
      fuse: fix readdir cache size overflow on 32-bit

Miroslav Cimerman (1):
      btrfs: zoned: skip missing devices when releasing active zone reservations

Mohammad Shahid (2):
      tcp: fix division by zero in tcp_cong_avoid_ai()
      powerpc/perf/vpa-dtl: use GFP_ATOMIC for DTL buffer allocation

Myeonghun Pak (7):
      usb: mtu3: Prevent dr_work rearm during teardown
      usb: gadget: tegra-xudc: Unregister VBUS notifier
      usb: gadget: tegra-xudc: Disable reset delayed works
      usb: gadget: m66592-udc: Free the IRQ before unmapping registers
      usb: gadget: pch_udc: Disable VBUS work before removing the gadget
      memstick: r592: shut down the detect timer on removal
      memstick: rtsx_usb_ms: disable poll_card work on removal

Namhyung Kim (1):
      perf test: Add python JIT dump test

Namjae Jeon (1):
      ksmbd: fix durable reconnect context parsing

Nguyen Cong Thanh (1):
      can: mcp251x: deliver the TX echo before RX frames of the same pass

Nguyen Le Duy (1):
      rust_binder: make work items of a deleted node a no-op

Nguyen Minh Tien (1):
      usb: musb: Disable the D+ pullup during system suspend

Nguyen Ngoc Thang (1):
      rds: free zerocopy cookies when the socket is destroyed

Nhat Tran (1):
      watchdog: core: Don't report time left for a stopped watchdog

Nicholas Carlini (1):
      ksmbd: fix share_conf UAF in tree_conn disconnect

Nickolai Zeldovich (2):
      riscv: mm: Define PAGE_KERNEL_RO
      xarray: clear the new head's parent before freeing the old head

Nidhish A N (1):
      wifi: iwlwifi: fw: remove support of several iwl_lari_config_change_cmd versions

Nikhil P. Rao (2):
      ionic: reject Tx ring sizes below the minimum
      ionic: limit TSO segments to the minimum Tx ring size

Niklas Cassel (1):
      ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors

Niklas Neronin (2):
      usb: xhci: remove redundant function wrapper
      usb: xhci: remove redundant 'xhci' pointer from endpoint struct

Nikolaos Gkarlis (2):
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command

Nilesh Javali (1):
      scsi: qla2xxx: Take the port from ISP control/status

Nils Büchner (1):
      pmdomain: mediatek: mt8183: Fix silent audio from premature sync_state

Ojaswin Mujoo (1):
      ext4: return -EINVAL on hole in ext4_convert_unwritten_extents_atomic()

Oleksandr Natalenko (1):
      mm/swapfile: really fix integer overflow in swap_show() and swapon()

Oliver F. Brown (1):
      phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow

Oliver Hartkopp (7):
      can: isotp: use a private mutex instead of lock_sock()
      can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state
      can: raw: use a private mutex instead of lock_sock()
      can: bcm: copy the CAN frames outside of lock_sock()
      can: bcm: use a private mutex instead of lock_sock()
      can: isotp: reject socket options while a transfer is active
      can: bcm: do not remove the procfs entry in bcm_notify()

Omar Ramadan (2):
      amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP
      amt: make pre-query report drops visible

Orgad Shaneh (1):
      mtd: cfi_cmdset_0002: also clamp the write buffer of an x16 part strapped to x8

Pablo Neira Ayuso (2):
      netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
      netfilter: nf_conntrack_reasm: do not set transport header to fragment header

Pan Chuang (1):
      usb: gadget: Remove redundant dev_err()

Pankaj Raghav (1):
      ext4: set awu_max_opt to awu_max

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Paul Cercueil (2):
      pinctrl: ingenic: Swap ID_X1600 and ID_X1830
      ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes

Paul Moses (2):
      perf record: Skip affinity for per-thread mmap buffers
      tcp: Skip congestion control updates for the same instance

Peder Bergan (1):
      rust: bindgen: Preserve sched_statistics alignment

Pengfei Zhang (1):
      workqueue: Fix stall on pending pwq with no inactive work items

Pengpeng Hou (6):
      drm/stm: select REGMAP_MMIO
      hwmon: (xdp710) export the OF module alias
      hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
      hwmon: (lan966x) Select the MMIO regmap backend
      hwmon: (ltq-cputemp) depend on HWMON=y
      hwmon: (pmbus/ltc4286) support building the sensor as a module

Perry Yuan (2):
      drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
      drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()

Peter Zijlstra (3):
      perf: Fix perf_remove_from_context() event scheduling
      perf/core: Cancel hrtimer on perf_pmu_unregister()
      perf/core: Fix perf_pmu_register() sysfs race

Petr Kracík (1):
      usb: cdc-acm: Restore CAP_BRK functionality to CH9102

Petr Oros (2):
      ice: fix DPLL registration on boards without the SMA clock mux
      ice: skip the SW pin description on boards with generic DPLL pins

Petr Vaganov (2):
      mac802154: fix uninit-value in ieee802154_header_create()
      selinux: fix uninit-value in selinux_socket_connect_helper()

Phat Dinh (1):
      perf/core: Fix UAF from remove_on_exec with perf_event_open()

Philipp Stanner (4):
      dma-buf: dma-fence: Fix timestamp misordering
      drm/amdgpu: Fix timestamp misordering
      drm/sched: Prevent overwrite of non-existing timestamp
      dma-buf/dma-fence: Prevent misordering for error checks

Pierpaolo Iannelli (1):
      net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy

Pierre-Eric Pelloux-Prayer (1):
      drm/amdgpu: fix NULL deref in error path

Piyus Kedia (2):
      Bluetooth: L2CAP: clear the SDU before the receive callback
      can: j1939: do not pass a NULL skb to the socket layer

Platon Miller (1):
      nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table

Pooyan Azad (1):
      Input: raydium_i2c_ts - validate report parameters

Praneeth Balasubramanian (1):
      hwmon: (it87) Lock the device while reading the temperature sensor type

Priya Hosur (1):
      drm/amd/pm: restore the forced performance level after a reset

Priyanka Mani (1):
      usb: gadget: uvc: fix dwFrameInterval array leak on frame removal

Przemek Kitszel (1):
      ice: lock VF config while changing its MSI-X vector count

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Qiliang Yuan (2):
      ext4: fix shrinker scan budget accounting in ext4_es_scan()
      jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()

Qing Wang (1):
      perf/core: Preserve parent lost counts in inherited group reads

Qu Wenruo (1):
      iomap: add IOMAP_DIO_FSBLOCK_ALIGNED flag

Radek Podgorny (2):
      Bluetooth: put the peer's on-air address on air when we cannot resolve
      Bluetooth: keep dst_type with dst when reusing an LE connection

Ramesh Shanmugasundaram (2):
      i2c: riic: Fix the bus busy poll timeout units
      i2c: riic: Wait for bus free after bus recovery

Ricardo Ribalda (1):
      media: videobuf2: publish buffers in bufs_bitmap under mmap_lock

Richard Fitzgerald (1):
      ASoC: cs35l56: Only write ASP1TXn registers when widget is powered-up

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Roman Gushchin (1):
      6lowpan: fix netdev_priv() type confusion in lowpan_event()

Rongguang Wei (1):
      tun: keep the socket filter on the device

Rosen Penev (8):
      gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      gpio: mvebu: fix Armada XP per-CPU mask register save/restore
      gpio: mvebu: restore suspend-time irq masks under gc->lock
      gpio: mvebu: don't re-mask irqs unmasked during early resume
      gpio: mvebu: don't request the PWM GPIO under a spinlock
      gpio: mvebu: report the PWM line's own enable bit
      hwmon: (it87) Clamp limit values before converting them
      hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Rui Qi (1):
      arm64: module: Use text-poke for late PLT/veneer emission

Ruide Cao (3):
      ipv6: udp: revalidate flowlabel after ancillary data
      ipv6: raw: revalidate flowlabel after ancillary data
      l2tp: revalidate IPv6 flowlabel after ancillary data

Runyu Xiao (1):
      memory: fsl_ifc: guard optional NAND IRQ cleanup

Ryan Brue (2):
      drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP
      usb: mtu3: don't run gadget completion callbacks with interrupts disabled

SJ Park (2):
      mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
      mm/damon/core: make kdamond freezable

Saad Anjum (1):
      pinctrl: mediatek: common-v2: Fix of_iomap() error check

Samarth Narang (1):
      mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Sandeep Haemoon (1):
      net: ethernet: mtk_eth_soc: reset dma_addr for every RX

Sanman Pradhan (1):
      nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Saravanan Vajravel (1):
      RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command

Sasha Levin (2):
      selftests/powerpc: override EMIT_TESTS instead of the emit_tests rule
      memory: fsl_ifc: Do not dereference the unset global pointer in probe

Sean Christopherson (1):
      KVM: x86/mmu: Reload MMU on *every* page pre-fault attempt/iteration

Sean Rhodes (1):
      mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout

Selvarasu Ganesan (1):
      phy: exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access

Selvin Xavier (5):
      RDMA/bnxt_re: Clear stale RCFW resp pointer when wait ends
      RDMA/bnxt_re: Honor a completion that races with a wait timeout
      RDMA/bnxt_re: Do not treat CQ error notification as a command completion
      RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration
      RDMA/bnxt_re: Remove shared page mmap entry on alloc_ucontext failure

Sergei Nizovtsev (1):
      bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted

Serhat Kumral (1):
      RDMA/mthca: Fix off-by-one in mthca_map_user_db()

Shakeel Butt (3):
      cgroup/freezer: test the freeze trap bit under siglock
      cgroup/freezer: check own tasks and descendants for the frozen state
      cgroup: don't lose a task in css_task_iter when a migration fails

Shao Mingyin (3):
      ublk: validate all parameters for zoned devices
      nvme-fc: initialize I/O queues added during reconnect
      nvme: bound the reservation report retry loop

Shay Drory (2):
      net/mlx5: IFC, enlarge active_port field to support 8 port LAG
      net/mlx5e: rep, Fix races between devcom PAIR event and uplink close

Shenghao Ding (1):
      ASoC: tas2781: Fix wrong config count used in fw header parsing

Shirong Zhao (2):
      hwmon: (tmp513) avoid divide by zero from rounded-down current LSB
      hwmon: (emc2305) fix division by zero for a small tach reading

Shiva kumar Martalu Gachanti (1):
      usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub

Shuai Zhang (1):
      Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

Shubhrajyoti Datta (1):
      EDAC/versalnet: Use designated initializer for rpmsg_channel_info

Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

Shunsuke Nagashima (1):
      wifi: ath10k: fix status of bundled mgmt tx completions

Siddharth Chintamaneni (1):
      af_unix: Fix scm_stat.nr_fds leak in unix_dgram_disconnected().

Simon Mikuda (1):
      Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open

Simon Schippers (2):
      veth: wake a stopped peer txq beyond real_num_tx_queues
      veth: wake the peer txq when deleting NAPI

Sinan Turunc (1):
      ALSA: usx2y: Account for every period a URB completes

Somesh Dey (1):
      spi: geni-qcom: Fix sub-byte transfer packing and length calculation

Sreeraj S Kurup (4):
      ALSA: compress: Set metadata_set only after successful callback
      nvmet: clean up DH group state on initialization failure
      nvmet: reject invalid write-protect feature values
      ALSA: memalloc: Fix DMA allocation retry cleanup

Stanley Jhu (2):
      scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks
      scsi: rpmb: core: Guard frame requests and teardown with mutex

Stefan Ghetu (1):
      nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len

Stefan Metzmacher (1):
      smb: client: use a counter for the nonce of encrypted messages

Stephen Howell (1):
      i2c: rtl9300: set sda_num before registering adapters

Stephen Smalley (1):
      selinux: check FILE__MAP when rechecking remapped backing files

Steven Rostedt (2):
      tracing: Free all event filters after RCU synchronization
      tracing/probes: Zero out faulted dereferenced fields

Sumeet Pawnikar (1):
      thermal: Replace sprintf() with sysfs_emit() for sysfs show functions

Sung Byeongchan (1):
      safesetid: use real GID for GID policy lookup

Sungwoo Kim (1):
      ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Suraj Kandpal (2):
      drm/i915/backlight: Provide clear description on how backlight level is controlled
      drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance

Suyuan Wang (4):
      i2c: sh_mobile: Disable runtime PM on probe failure
      drm/imagination: Destroy the common FW object when HWRT data setup fails
      drm/imagination: Don't truncate the layer count in max_rts
      thunderbolt: Keep the USB4 port when component_add() fails

Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

TAKANO Mitsuhiro (1):
      perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT

Takashi Iwai (4):
      ALSA: pcm: Reject hw_params with buffer size changes while mmapped
      ALSA: pcm: Prohibit linking from/to OSS substream
      ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
      ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors

Tal Zussman (4):
      ext4: reject atomic writes on inodes that can't do direct I/O
      ext4: never fall back to buffered I/O for atomic direct writes
      ext4: don't advertise atomic writes for DAX inodes
      fuse: convert fuse_add_dirent_to_cache() to use folios

Tanmay Jagdale (1):
      i2c: octeon: Fix infinite loop in clock divisor calculation

Tao Cui (1):
      sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue

Tao Zou (1):
      scsi: target: tcmu: Fix inode use-after-free in global data block pool

Tariq Toukan (1):
      net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure

Tejun Heo (2):
      workqueue: Fix drain_workqueue() missing work items chained across pwqs
      sched_ext: Drop unlocked scx_rq_clock_invalidate() from scx_root_disable()

ThangNN99 (1):
      ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()

Thomas Fourier (1):
      memstick: ms_block: fix double free in msb_ftl_initialize() error path

Thomas Hellström (1):
      drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

Thomas Richter (1):
      perf test: Skip failing 'perf test aslr' test case

Thomas Touhey (1):
      usb: storage: add quirks for CASIO calculators

Thomas Weißschuh (1):
      x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild

Thomas Zimmermann (1):
      drm/ast: Add an option to disable Write-Combine

Thorsten Blum (1):
      thermal: sysfs: Fix indentation in create_s32_tzp_attr()

Tian Xuechen (1):
      gpio: mxs: Fix potential stale handler on probe failure

Tina Zhang (1):
      x86/cpu/hygon: Work around XSAVES Erratum 1386

Tobias Schumacher (4):
      s390/pci: Migrate s390 IRQ logic to IRQ domain API
      s390/pci: Fix double-free and NULL deref in zpci MSI domain cleanup
      s390/pci: Fix resource leak in zpci MSI setup
      s390/pci: Fix MSI directed-mode teardown IRQ bit count

Todd Freed (7):
      ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
      ipv6: don't send redirects for decrypted skbs
      ipv4: icmp: don't quote decrypted payload in icmp errors
      net/mlx5e: psp: tso: replace only the length in checksum seed
      net/mlx5e: ring the tx doorbell when an accel offload drops a packet
      net: don't fragment decrypted skbs
      psp: don't encapsulate ipv6 packets with extension headers

Tomasz Figa (2):
      media: videobuf2: Attach deduplicated DMA-buf using maximum plane length
      media: videobuf2: Fix dma_buf reference leak on __prepare_dmabuf() error path

Tomeu Vizoso (1):
      accel/rocket: Fix up sched array handling on open and close

Tomás Senart (1):
      io_uring/net: recheck buffer exhaustion after bundled receives

Triet Hoang (2):
      accel/rocket: Check allocations before use
      accel/rocket: Keep scheduler allocation in rocket_file_priv

Tristan Madani (1):
      wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary

Tung Nguyen (3):
      tipc: fix memory leak on error path in tipc_mcast_xmit()
      tipc: reject implicit connection using service-range sent from connection-oriented socket
      tipc: reject SYN sent from a connection-oriented socket to a datagram server

Tvrtko Ursulin (1):
      drm/etnaviv: Release context id on failure

Tyler Baker (1):
      tee: shm: sync DMA memory for the device before it is lent

Tzung-Bi Shih (2):
      Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
      Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails

Uladzislau Rezki (Sony) (1):
      mm/vmalloc: use dedicated unbound workqueues for vmap drain

Umesh Nerlige Ramappa (7):
      drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
      drm/i915/pmu: Use a delayed wakeref put in get_rc6()
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
      drm/xe: Reject vm_ops->access on BO mappings of an unplugged device

Uri Dar (1):
      net/mlx5: Enter error state on surprise removal

Usama Arif (2):
      perf/core: Don't let BPF programs read an uninitialized sample address
      perf/core: Fix perf_sample_data reuse across software events

Uwe Kleine-König (The Capable Hub) (1):
      can: flexcan: Fix probing for m68k/coldfire

Valerii Sokolov (2):
      media: intel/ipu6: move busy check to ipu6_isys_vidioc_s_fmt_vid_cap()
      media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()

Valerio Setti (1):
      ASoC: meson: aiu-fifo: prevent sleeping when spinlock is held

Vasily Gorbik (1):
      s390/vmem: Support 2G page splitting for KASAN shadow freeing

Vinayak Katoch (1):
      misc: fastrpc: fix NULL rpdev dereference when session alloc fails

Vincent Donnefort (3):
      tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
      ring-buffer: Avoid reader_lock deadlock during panic
      ring-buffer: Let the reader spin on head page update

Vincent Jardin (1):
      ipv6: check the scope of the best source address candidate in a VRF

Vincent Larkin (1):
      ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam

Vitor Soares (1):
      wifi: brcmfmac: skip bus_reset cancel when the work was never initialized

Waiman Long (3):
      cgroup/cpuset: Don't allow a child root partition under an isolated parent
      cgroup/cpuset: Fix incorrect effective_cpus bug in update_cpumasks_hier()
      cgroup/cpuset: Don't access cpuset_cgrp_subsys.root in is_in_v2_mode()

Wajeeh Atrash (1):
      net: ena: set admin device pointer before queue allocations

Walter Weber (1):
      ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering

Wang Guangke (1):
      mm/damon/stat: avoid overflow in estimated_memory_bandwidth calculation

Wang Haoran (1):
      IB/usnic: fix wild pointer dereference in usnic_ib_qp_grp_dump_rows()

Weibin Liu (1):
      scsi: mpt3sas: Validate data_out size before SMP link-reset check

Weidong Wang (2):
      scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
      net/rds: tcp: bound the memory held for an incoming message

Weihong Guan (6):
      Bluetooth: hci_sync: Set random address on the set's handle
      Bluetooth: hci_sync: Remove an advertising set by its handle
      Bluetooth: hci_core: Add hci_free_adv_instance()
      Bluetooth: hci_event: Find the owner of a terminated adv set
      Bluetooth: hci_sync: Drop the command's sk reference
      USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F

Weiming Shi (1):
      perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS

Weiqin Zhu (1):
      usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A

Wenbo Sun (2):
      net: dcb: flush rewrite table on device unregister
      team: validate the length of U32 and S32 option data

Wengang Wang (1):
      jbd2: store more accurate errno in superblock when possible

Wentao Liang (2):
      net/x25: release the route on a nonblocking connect
      Input: pinephone-keyboard - fix firmware node reference leak

Wenwu Hou (1):
      tracing/hwlat: Do the latency calculations in nanoseconds

William A. Kennington III (1):
      hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+

William Tu (2):
      net/mlx5e: Move async ICOSQ lock into ICOSQ struct
      net/mlx5e: Use regular ICOSQ for triggering NAPI

Xiang Mei (3):
      udp: unlink GSO segments before per-segment receive
      wifi: cfg80211: don't parse the SNAP header of a too-short A-MSDU subframe
      wifi: nl80211: reject ADD_LINK for an already valid link ID

Xiangwu Lai (1):
      scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove

Xiaogang Chen (2):
      drm/amdkfd: Fix a race issue at svm_migrate_copy_to_ram() error path
      drm/amdkfd: Swap order of svm_range_dma_unmap_dev and migrate_vma_finalize

Xiaolei Wang (2):
      mmc: core: use GFP_NOIO for SD cache flush buffers
      drm/v3d: Fix double free of query arrays on parse failure

Xin Long (1):
      sctp: validate SACK pull length against chunk length, not skb length

Xinsheng Zhu (1):
      usb: gadget: f_ncm: prevent double-free of OS descriptor table

Xu Rao (1):
      usb: gadget: f_printer: Fix fsync waiting for active transfers

Xu Yunxiang (1):
      bpf: Reject non-negative offsets in stack_slot_obj_get_spi()

Xuanqiang Luo (1):
      mac802154: avoid extra skb references in RX queues

Yadong Qi (1):
      arm64: fixmap: fix missing break-before-make in __set_fixmap()

YanXin Li (1):
      erofs: validate fsoffset alignment and fix metadata reads

Yang Xiuwei (1):
      btrfs: don't stash io_uring encoded data across -EAGAIN

Yao Sang (1):
      nvme: fix command effects log lifetime for multipath heads

Yaohan Li (3):
      scsi: ufs: core: Disable exception work before removing hwmon
      usb: gadget: u_audio: call period elapsed under the stream lock
      drm/amdkfd: invalidate destroyed events and track all active waiters

Ye Weihua (2):
      ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
      ASoC: fsl_easrc: fix lock leak in release_context()

Yehyeong Lee (1):
      usb: gadget: f_tcm: put the overlapped command's request back on ep_cmd

Yichong Chen (6):
      ext4: clear journal restart indication after inserting extent
      ext4: don't clobber the migration error in ext4_ext_migrate()
      ext4: cap migration extent length at EXT_INIT_MAX_LEN
      ext4: don't free the tmp_inode tree after a partial migration swap
      ext4: drop tmp inode ownership before migration cleanup
      ext4: fix the logical block counter overflow in indirect migration

Yifan Feng (4):
      mm/damon/core: fix damos_walk() hang with zero watermarks interval
      erofs: keep the current mount options on remount
      ftrace: Reject "!!" in front of a set_ftrace_filter command
      mm/damon/core: do not overwrite wmarks.activated in damos_commit()

Yifan Zhang (2):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prepared
      mac802154: validate pinned interface before beacon transmission

Yifei Sun (1):
      ipv4: keep scanning the leaf when a nexthop object is unusable

Yige Jiang (1):
      drm/mediatek: Keep the mutex node reference across deferred binds

Yingjie Wang (1):
      usb: gadget: midi2: copy configfs strings for live functions

Yiyu Zhou (1):
      xhci: give back TDs and clean up ep0 after disconnect

Youssef Samir (1):
      accel/qaic: Harden checks in BO execute and wait IOCTLs

Yu Zhang (3):
      usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock
      usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure
      thermal: sysfs: take the zone lock in the tzp attribute handlers

YuanZhe Liu (2):
      gpio: mpsse: return -ENODEV when the USB interface is gone
      wifi: mac80211: handle failure to re-add interface on address change

Yuanfu Xie (1):
      watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled

Yuho Choi (2):
      nvme-pci: shut down the controller if disabling the HMB fails on suspend
      pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yuwei Chen (1):
      pmdomain: samsung: fix device node leak in exynos_pd_probe()

Zain Aboobacker (1):
      usb: xhci: fix typos in comments

Zakaria Belkadi (1):
      scsi: target: core: Reject emulated data-in commands with a data-out buffer

Zhan Xusheng (3):
      ext4: fix readdir position truncation on 32-bit kernels
      mm/slab: don't queue the page cache work under krcp->lock
      mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters

Zhang Jiao (1):
      parisc: fix incorrect resource flags assignment in eisa_probe()

Zhang Yi (1):
      ext4: fix extent status cache clearing when truncating inline data

ZhangGuoDong (1):
      smb: client: fix file name conversion on big-endian systems

Zhao Li (4):
      Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
      wifi: mac80211: parse wrapper TPE elements without an extension offset
      Bluetooth: hci_serdev: serialize flush with transmit work
      Bluetooth: hci_serdev: stop write_work before closing the port

ZhaoJinming (1):
      Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Zhenwen Liang (5):
      tracing: Order var_set against the variable value in tracing_map
      KEYS: encrypted: Wait for RCU callbacks before module unload
      KEYS: trusted: Wait for RCU callbacks before module unload
      nvme-tcp: avoid overflow in the R2T length check
      smb: client: use clear_and_wake_up_bit() for the inode flag bits

Zhigang Luo (1):
      drm/amdgpu: align the sysvm GART start to 8GB

Zhikai Zhai (1):
      drm/amd/display: Power up eDP when detect link

Zhiqi Zhang (1):
      cgroup: Preserve sign for fractional input

Zhu Ling (3):
      can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
      mmc: core: Mark the end of a truncated scatterlist
      can: netlink: fix static FD-NON-ISO mode validation

Zhu Lingshan (4):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM
      amdkfd: enlarge the hashtable of kfd_process
      amdkfd: mark the first kfd_process as the primary one
      amdkfd: Introduce kfd_create_process_sysfs as a separate function

Zihan Xi (1):
      xfrm: espintcp: select receive path by skb protocol

Zinan Zhou (1):
      drm/meson: constrain the DW-HDMI regmap range

Ziyang Guo (1):
      selinux: recheck backing files on remap_file_pages()

Zxyan Zhu (1):
      net: stmmac: remove STMMAC_DOWN

chong li (1):
      drm/amdgpu: post the ASIC after the reset done at init time

guolingxing (9):
      ext4: report unwritten extent conversion failures as writeback errors
      jbd2: check return value of blkdev_issue_flush() when checkpointing
      ext4: fix folio reference leak in mpage_submit_partial_folio()
      ext4: record writeback error when discarding pages on failed delalloc
      ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
      ext4: check return value of blkdev_issue_flush() when initializing inode tables
      ext4: check return value of blkdev_issue_flush() when starting a fast commit
      jbd2: check return value of blkdev_issue_flush() when committing
      jbd2: check return value of blkdev_issue_flush() for async commits

hongao (1):
      kprobes: retry blocked optprobe in do_free_cleaned_kprobes

koraynilay (2):
      ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
      ksmbd: fix negative timestamps being saved to disk

lty (4):
      ext4: propagate errors from fast commit create replay
      ext4: propagate errors from fast commit bitmap rebuild
      ext4: propagate errors from fast commit i_blocks replay
      ext4: propagate errors from fast commit block cleanup

shuo chen (1):
      ext4: fix WARNING in ext4_journalled_invalidate_folio

wangqing (1):
      perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure

zhangchujun (1):
      efivarfs: fix off-by-one in efivar_validate() variable name matching

Štěpán Dalecký (1):
      phy: marvell: a3700-comphy: Guard missing polarity argument

