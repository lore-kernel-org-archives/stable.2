Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560293;
	b=C6ujJ7RLV9QbDWu1b0TQivzUHlDJ2ZqyLvpjZQ+B8fI6K0StBtKRKpXyzADMbJYAaXox
	 kqoXklSJN07tIejQJZU4rDAcb0qKZD7sEhIUJCNVZTaSugqaYDvTuXkCKVZEJjojIZBuf
	 Uspzp35qBg9Ae46W1k4c12E3l3Y/AkLJkIp5YLcee0Mtak2RBtlj1TQz8l4KHnG0Wo6HS
	 o7ZcYJq6hlskrc2+mFC8/P9cfdk7Uyr+pg1xs6o4/2CuYjsFJAu59xPhvkcD/qsXpFMXH
	 wkTuyyz7OZRuc+5UVHcK54iFPsk2rk0qLMwOogUTNOzqz0cxsSJiSjUrGC7xkGcq9VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V1fDEsiomRERIjFN2hOh4+yMAxTNPcGDLeCZKBZ0Yh0=;
	b=jf3PY7SJc3hsvD6+aMXcYFIbLnm/qjtLT/fDYwnP7LBF4mL3Jg3Pss3Dg3o5ctBIsIeK
	 svgCLS3d7pSxtLQGjOjshSH4Q5CCbZCm1HHQPP1gCPCU7sXBrZCt+W0c+RYIPL8kNcc8m
	 IBhhflDOKo9VuSHAaTR2CvqQququ9unOCjT9tFUtPhb7rW7GQmoGx07HAYLSH+0AMN4i7
	 aDok7KXGDqEKfqDEI4Ar6e8Q1TIzFD1ir5DgjclWgs5MiLkyf0fYX0pqtVR1u4Um8j2MC
	 DSw/+9iQAQxkal8C3RachfFgDMfzqQeING8oolHhtU8gTsiKPJx196aQ92XdUbA7mQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fvpqMm04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9101B606A31F;
	Sun,  6 Dec 2026 12:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fvpqMm04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C53A1F0093B;
	Sun,  6 Dec 2026 12:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796560293;
	bh=V1fDEsiomRERIjFN2hOh4+yMAxTNPcGDLeCZKBZ0Yh0=;
	h=From:To:Cc:Subject:Date;
	b=fvpqMm04IWQdHhVxOsQ/vvtR2PCSqJCVXdDBvP6C6szHdGCQru9BqBEKQbyW05Q3k
	 YFdaVvWbqkfqREDyEpYokdEvBUZJ30TQmcD2Fxlz8WVyUZIGZbkFGtQyJ77cA14YcX
	 W52vAyF7RTQmHKLaZVVM4GX0CZ3Ukcjqmctlk80Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.1.194
Date: Sun,  6 Dec 2026 21:31:26 +0900
Message-ID: <2026120626-disdain-gone-c89a@gregkh>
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

I'm announcing the release of the 6.1.194 kernel.

All users of the 6.1 kernel series must upgrade.

The updated 6.1.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.1.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml            |   17 
 Documentation/hwmon/coretemp.rst                                             |    3 
 Documentation/networking/rxrpc.rst                                           |    8 
 Documentation/networking/tls-offload.rst                                     |   16 
 Documentation/trace/boottime-trace.rst                                       |    8 
 Documentation/trace/kprobes.rst                                              |    2 
 Makefile                                                                     |    2 
 arch/arc/include/asm/io.h                                                    |   13 
 arch/arm/boot/dts/qcom-msm8974.dtsi                                          |    3 
 arch/arm/include/asm/domain.h                                                |   17 
 arch/arm/include/asm/memory.h                                                |    4 
 arch/arm/include/asm/pgtable-2level-hwdef.h                                  |    1 
 arch/arm/include/asm/pgtable-2level.h                                        |    7 
 arch/arm/include/asm/sparsemem.h                                             |    4 
 arch/arm/kernel/efi.c                                                        |   14 
 arch/arm/mm/Kconfig                                                          |    7 
 arch/arm/mm/ioremap.c                                                        |   53 -
 arch/arm/mm/mmu.c                                                            |   76 -
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi                               |   13 
 arch/arm64/kernel/ptrace.c                                                   |    8 
 arch/arm64/kvm/vgic/vgic-mmio-v3.c                                           |   10 
 arch/mips/Kconfig                                                            |    2 
 arch/mips/alchemy/common/prom.c                                              |   23 
 arch/mips/sibyte/sb1250/irq.c                                                |    3 
 arch/parisc/kernel/entry.S                                                   |    4 
 arch/parisc/kernel/ftrace.c                                                  |    2 
 arch/parisc/kernel/irq.c                                                     |    4 
 arch/powerpc/boot/Makefile                                                   |    3 
 arch/powerpc/include/asm/hw_irq.h                                            |    2 
 arch/powerpc/include/asm/interrupt.h                                         |    5 
 arch/powerpc/kernel/eeh.c                                                    |    6 
 arch/powerpc/kernel/module_32.c                                              |    3 
 arch/powerpc/kernel/trace/ftrace_mprofile.S                                  |    6 
 arch/powerpc/kernel/watchdog.c                                               |    3 
 arch/powerpc/kvm/book3s_64_mmu_hv.c                                          |   33 
 arch/powerpc/kvm/book3s_hv.c                                                 |    2 
 arch/powerpc/kvm/book3s_hv_nested.c                                          |   34 
 arch/powerpc/kvm/book3s_xive.c                                               |    5 
 arch/powerpc/xmon/xmon.c                                                     |    3 
 arch/riscv/kernel/efi.c                                                      |    2 
 arch/s390/appldata/appldata_base.c                                           |   12 
 arch/sparc/net/bpf_jit_comp_32.c                                             |   10 
 arch/x86/events/amd/uncore.c                                                 |  500 ++++++----
 arch/x86/include/asm/cpuid.h                                                 |    1 
 arch/x86/include/asm/vmx.h                                                   |    8 
 arch/x86/kernel/apic/msi.c                                                   |    2 
 arch/x86/kernel/cpu/mce/core.c                                               |   18 
 arch/x86/kernel/cpu/resctrl/rdtgroup.c                                       |    3 
 arch/x86/kernel/fpu/xstate.c                                                 |    8 
 arch/x86/kernel/ldt.c                                                        |   12 
 arch/x86/kvm/vmx/vmx.c                                                       |    4 
 block/blk-cgroup.c                                                           |   14 
 block/blk-cgroup.h                                                           |    6 
 block/blk-iocost.c                                                           |  112 +-
 block/blk-iolatency.c                                                        |    3 
 block/blk-mq.c                                                               |   10 
 block/blk-throttle.c                                                         |   18 
 block/partitions/efi.c                                                       |    1 
 crypto/essiv.c                                                               |    2 
 drivers/acpi/acpi_pcc.c                                                      |   13 
 drivers/acpi/apei/ghes.c                                                     |   41 
 drivers/acpi/device_pm.c                                                     |   15 
 drivers/acpi/glue.c                                                          |  140 +-
 drivers/acpi/scan.c                                                          |  108 +-
 drivers/ata/libata-scsi.c                                                    |   31 
 drivers/base/base.h                                                          |    1 
 drivers/base/bus.c                                                           |   28 
 drivers/base/dd.c                                                            |   86 -
 drivers/base/power/runtime.c                                                 |   14 
 drivers/base/swnode.c                                                        |    7 
 drivers/block/drbd/drbd_main.c                                               |    1 
 drivers/block/null_blk/zoned.c                                               |   48 
 drivers/block/virtio_blk.c                                                   |    1 
 drivers/block/zram/zram_drv.c                                                |  134 +-
 drivers/bluetooth/btintel.c                                                  |   24 
 drivers/bluetooth/btmtk.c                                                    |   74 +
 drivers/bluetooth/btusb.c                                                    |   10 
 drivers/bluetooth/hci_h5.c                                                   |    5 
 drivers/bluetooth/hci_qca.c                                                  |    6 
 drivers/bluetooth/hci_serdev.c                                               |    9 
 drivers/bluetooth/hci_uart.h                                                 |   12 
 drivers/char/tpm/eventlog/acpi.c                                             |    4 
 drivers/char/tpm/eventlog/tpm1.c                                             |    7 
 drivers/char/tpm/tpm-dev-common.c                                            |   12 
 drivers/clk/clk-s2mps11.c                                                    |   15 
 drivers/clk/mediatek/reset.h                                                 |    6 
 drivers/clk/qcom/mmcc-msm8960.c                                              |    3 
 drivers/comedi/drivers/addi_apci_1500.c                                      |    2 
 drivers/comedi/drivers/comedi_bond.c                                         |   24 
 drivers/comedi/drivers/ni_660x.c                                             |    3 
 drivers/comedi/drivers/ni_tio.c                                              |    2 
 drivers/comedi/drivers/vmk80xx.c                                             |   25 
 drivers/cpufreq/acpi-cpufreq.c                                               |    9 
 drivers/cpufreq/cppc_cpufreq.c                                               |   14 
 drivers/cpufreq/cpufreq.c                                                    |  147 ++
 drivers/cpufreq/intel_pstate.c                                               |   40 
 drivers/cpufreq/qcom-cpufreq-hw.c                                            |    3 
 drivers/crypto/caam/caampkc.c                                                |   75 -
 drivers/crypto/inside-secure/safexcel_hash.c                                 |    3 
 drivers/crypto/mxs-dcp.c                                                     |    3 
 drivers/crypto/omap-des.c                                                    |    2 
 drivers/crypto/qat/qat_common/adf_cfg.c                                      |   49 
 drivers/crypto/qat/qat_common/adf_init.c                                     |   25 
 drivers/crypto/qat/qat_common/qat_algs.c                                     |   15 
 drivers/crypto/qat/qat_common/qat_asym_algs.c                                |   26 
 drivers/cxl/core/hdm.c                                                       |   57 -
 drivers/cxl/core/port.c                                                      |   22 
 drivers/cxl/cxl.h                                                            |    2 
 drivers/dma/idxd/cdev.c                                                      |    1 
 drivers/dma/sh/rcar-dmac.c                                                   |    4 
 drivers/dma/ste_dma40.c                                                      |  367 ++++++-
 drivers/dma/ste_dma40_ll.c                                                   |    8 
 drivers/dma/ste_dma40_ll.h                                                   |    4 
 drivers/dma/stm32-mdma.c                                                     |    1 
 drivers/dma/xilinx/zynqmp_dma.c                                              |   19 
 drivers/edac/i5000_edac.c                                                    |    4 
 drivers/firmware/arm_scmi/common.h                                           |   22 
 drivers/firmware/arm_scmi/driver.c                                           |   34 
 drivers/firmware/arm_scmi/notify.c                                           |    4 
 drivers/firmware/arm_scmi/protocols.h                                        |    9 
 drivers/firmware/cirrus/cs_dsp.c                                             |    6 
 drivers/gpio/gpio-brcmstb.c                                                  |    1 
 drivers/gpio/gpio-davinci.c                                                  |    4 
 drivers/gpio/gpio-mpc8xxx.c                                                  |   99 +
 drivers/gpio/gpio-mvebu.c                                                    |   24 
 drivers/gpio/gpio-omap.c                                                     |   13 
 drivers/gpio/gpio-pcf857x.c                                                  |   15 
 drivers/gpio/gpio-rockchip.c                                                 |   15 
 drivers/gpio/gpio-sodaville.c                                                |    9 
 drivers/gpio/gpio-virtio.c                                                   |   13 
 drivers/gpio/gpiolib-of.h                                                    |    2 
 drivers/gpio/gpiolib.c                                                       |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c                             |   13 
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c                                       |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c                                      |   33 
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c                                        |    7 
 drivers/gpu/drm/amd/amdgpu/soc21.c                                           |    3 
 drivers/gpu/drm/amd/amdgpu/vcn_v4_0.c                                        |   15 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                                         |    7 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_trace.h                      |   62 -
 drivers/gpu/drm/amd/display/modules/freesync/freesync.c                      |   12 
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c                          |   14 
 drivers/gpu/drm/amd/pm/swsmu/smu11/smu_v11_0.c                               |   20 
 drivers/gpu/drm/bridge/sii902x.c                                             |    8 
 drivers/gpu/drm/gud/gud_drv.c                                                |   13 
 drivers/gpu/drm/i915/i915_vma.c                                              |    2 
 drivers/gpu/drm/i915/i915_vma_types.h                                        |    3 
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c                                        |   49 
 drivers/gpu/drm/panfrost/panfrost_drv.c                                      |   11 
 drivers/gpu/drm/radeon/radeon_atombios.c                                     |   22 
 drivers/gpu/drm/radeon/radeon_atpx_handler.c                                 |   13 
 drivers/gpu/drm/vc4/vc4_bo.c                                                 |   43 
 drivers/gpu/drm/vc4/vc4_drv.h                                                |   15 
 drivers/gpu/drm/vc4/vc4_gem.c                                                |   20 
 drivers/gpu/drm/vc4/vc4_validate.c                                           |   15 
 drivers/gpu/drm/vc4/vc4_validate_shaders.c                                   |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c                                      |  200 ++++
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                                          |   11 
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                                          |    5 
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                                          |    2 
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c                                      |    4 
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h                                   |   13 
 drivers/hid/hid-letsketch.c                                                  |   21 
 drivers/hid/hid-sensor-custom.c                                              |  127 +-
 drivers/hid/hid-sensor-hub.c                                                 |   27 
 drivers/hid/hid-vivaldi-common.c                                             |   87 -
 drivers/hwmon/ads7871.c                                                      |    4 
 drivers/hwmon/aht10.c                                                        |    2 
 drivers/hwmon/coretemp.c                                                     |   20 
 drivers/hwmon/dell-smm-hwmon.c                                               |    3 
 drivers/hwmon/max31760.c                                                     |   12 
 drivers/hwmon/nct6775-core.c                                                 |   16 
 drivers/hwmon/scmi-hwmon.c                                                   |   12 
 drivers/hwmon/sht3x.c                                                        |    4 
 drivers/hwmon/sy7636a-hwmon.c                                                |    2 
 drivers/hwmon/w83791d.c                                                      |    4 
 drivers/hwmon/w83792d.c                                                      |    4 
 drivers/i3c/master/mipi-i3c-hci/dma.c                                        |   40 
 drivers/iio/accel/kxsd9.c                                                    |    2 
 drivers/iio/addac/ad74413r.c                                                 |    2 
 drivers/iio/afe/iio-rescale.c                                                |    3 
 drivers/iio/chemical/atlas-ezo-sensor.c                                      |    3 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c                       |   14 
 drivers/iio/common/scmi_sensors/scmi_iio.c                                   |   27 
 drivers/iio/dac/mcp4725.c                                                    |    2 
 drivers/iio/frequency/admv1013.c                                             |   10 
 drivers/iio/gyro/bmg160_core.c                                               |    2 
 drivers/iio/humidity/am2315.c                                                |   12 
 drivers/iio/humidity/hid-sensor-humidity.c                                   |   14 
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c                           |   24 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                                   |   77 +
 drivers/iio/imu/kmx61.c                                                      |    2 
 drivers/iio/industrialio-trigger.c                                           |    4 
 drivers/iio/light/tsl2591.c                                                  |   32 
 drivers/iio/light/vcnl4035.c                                                 |    4 
 drivers/iio/magnetometer/mmc35240.c                                          |    3 
 drivers/iio/proximity/sx9324.c                                               |   13 
 drivers/iio/proximity/sx9360.c                                               |   30 
 drivers/iio/proximity/sx9500.c                                               |    6 
 drivers/iio/temperature/hid-sensor-temperature.c                             |   14 
 drivers/infiniband/core/rdma_core.c                                          |    2 
 drivers/infiniband/hw/efa/efa_com.c                                          |   28 
 drivers/infiniband/hw/erdma/erdma_main.c                                     |    4 
 drivers/infiniband/hw/erdma/erdma_verbs.c                                    |   16 
 drivers/infiniband/hw/hns/hns_roce_device.h                                  |    1 
 drivers/infiniband/hw/hns/hns_roce_hw_v2.c                                   |   15 
 drivers/infiniband/hw/irdma/ctrl.c                                           |    6 
 drivers/infiniband/hw/irdma/type.h                                           |    4 
 drivers/infiniband/hw/irdma/verbs.c                                          |    3 
 drivers/infiniband/hw/mlx4/main.c                                            |    4 
 drivers/infiniband/hw/mlx5/devx.c                                            |    6 
 drivers/infiniband/hw/mlx5/fs.c                                              |    3 
 drivers/infiniband/hw/mlx5/mr.c                                              |    6 
 drivers/infiniband/hw/mlx5/qp.c                                              |   22 
 drivers/infiniband/hw/mlx5/qpc.c                                             |   10 
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_qp.c                                 |    6 
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_srq.c                                |    3 
 drivers/infiniband/sw/rxe/rxe_loc.h                                          |    4 
 drivers/infiniband/sw/rxe/rxe_mr.c                                           |    8 
 drivers/infiniband/sw/rxe/rxe_net.c                                          |    2 
 drivers/infiniband/sw/rxe/rxe_resp.c                                         |   17 
 drivers/infiniband/sw/siw/siw.h                                              |    1 
 drivers/infiniband/sw/siw/siw_mem.c                                          |    2 
 drivers/infiniband/ulp/rtrs/rtrs-clt.c                                       |   45 
 drivers/infiniband/ulp/srpt/ib_srpt.c                                        |   21 
 drivers/infiniband/ulp/srpt/ib_srpt.h                                        |    4 
 drivers/input/ff-core.c                                                      |    2 
 drivers/input/input.c                                                        |    2 
 drivers/input/joystick/xpad.c                                                |    1 
 drivers/input/misc/da7280.c                                                  |    1 
 drivers/input/mouse/cyapa.c                                                  |    4 
 drivers/input/mouse/trackpoint.c                                             |    2 
 drivers/input/mouse/trackpoint.h                                             |    1 
 drivers/input/touchscreen/goodix_fwupload.c                                  |    4 
 drivers/interconnect/qcom/icc-rpm.c                                          |    7 
 drivers/interconnect/qcom/smd-rpm.c                                          |    8 
 drivers/interconnect/qcom/smd-rpm.h                                          |    2 
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c                                  |   16 
 drivers/irqchip/irq-gic-common.c                                             |    2 
 drivers/irqchip/irq-gic-v3.c                                                 |    4 
 drivers/irqchip/irq-gic-v4.c                                                 |   39 
 drivers/irqchip/irq-gic.c                                                    |    4 
 drivers/irqchip/irq-mst-intc.c                                               |    3 
 drivers/irqchip/irq-sifive-plic.c                                            |    2 
 drivers/mailbox/arm_mhu_db.c                                                 |    1 
 drivers/mailbox/qcom-ipcc.c                                                  |    5 
 drivers/md/dm-cache-metadata.c                                               |    4 
 drivers/md/dm-cache-target.c                                                 |   15 
 drivers/md/dm-crypt.c                                                        |   17 
 drivers/md/dm-integrity.c                                                    |   30 
 drivers/md/dm-ioctl.c                                                        |    2 
 drivers/md/dm-log-userspace-base.c                                           |    6 
 drivers/md/dm-mpath.c                                                        |    6 
 drivers/md/dm-raid.c                                                         |    3 
 drivers/md/dm-snap.c                                                         |   14 
 drivers/md/dm-sysfs.c                                                        |   17 
 drivers/md/dm-table.c                                                        |  141 +-
 drivers/md/dm-thin-metadata.c                                                |    5 
 drivers/md/dm-thin.c                                                         |    6 
 drivers/md/dm-verity-target.c                                                |   27 
 drivers/md/dm-zone.c                                                         |    2 
 drivers/md/dm-zoned-reclaim.c                                                |   18 
 drivers/md/dm.c                                                              |    4 
 drivers/md/dm.h                                                              |   18 
 drivers/md/persistent-data/dm-btree-remove.c                                 |   13 
 drivers/md/persistent-data/dm-btree.c                                        |    8 
 drivers/md/persistent-data/dm-space-map-common.c                             |    9 
 drivers/md/raid5.c                                                           |    7 
 drivers/media/platform/atmel/atmel-isc-base.c                                |   15 
 drivers/media/platform/marvell/mcam-core.c                                   |   14 
 drivers/memory/tegra/tegra210-emc-core.c                                     |   16 
 drivers/misc/bcm-vk/bcm_vk_sg.c                                              |   43 
 drivers/misc/ibmvmc.c                                                        |   16 
 drivers/misc/vmw_vmci/vmci_context.c                                         |    2 
 drivers/misc/vmw_vmci/vmci_event.c                                           |    7 
 drivers/mmc/host/jz4740_mmc.c                                                |    5 
 drivers/mmc/host/meson-gx-mmc.c                                              |   26 
 drivers/mmc/host/mmci.c                                                      |    4 
 drivers/mmc/host/omap.c                                                      |    4 
 drivers/mmc/host/sdhci-esdhc-imx.c                                           |   17 
 drivers/mmc/host/sunxi-mmc.c                                                 |   18 
 drivers/mtd/mtdcore.c                                                        |    1 
 drivers/mtd/spi-nor/spansion.c                                               |    4 
 drivers/net/amt.c                                                            |   61 -
 drivers/net/bonding/bond_main.c                                              |   24 
 drivers/net/can/dev/skb.c                                                    |    6 
 drivers/net/dsa/b53/b53_common.c                                             |  112 ++
 drivers/net/dsa/b53/b53_priv.h                                               |    1 
 drivers/net/dsa/b53/b53_regs.h                                               |   18 
 drivers/net/dsa/b53/b53_srab.c                                               |    2 
 drivers/net/dsa/bcm_sf2.c                                                    |    5 
 drivers/net/dsa/microchip/ksz_common.c                                       |    1 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                                 |   13 
 drivers/net/ethernet/broadcom/bcm4908_enet.c                                 |  195 ++-
 drivers/net/ethernet/broadcom/bcmsysport.c                                   |   20 
 drivers/net/ethernet/broadcom/bgmac-platform.c                               |    3 
 drivers/net/ethernet/broadcom/bgmac.c                                        |    8 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                    |   59 -
 drivers/net/ethernet/broadcom/genet/bcmgenet.c                               |   21 
 drivers/net/ethernet/broadcom/tg3.c                                          |   43 
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c                           |    4 
 drivers/net/ethernet/freescale/gianfar.c                                     |    1 
 drivers/net/ethernet/intel/e1000/e1000_main.c                                |    3 
 drivers/net/ethernet/intel/iavf/iavf_adminq.c                                |    1 
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c                                |   42 
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c                         |    2 
 drivers/net/ethernet/marvell/prestera/prestera_main.c                        |   28 
 drivers/net/ethernet/mediatek/mtk_ppe.c                                      |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en/params.c                          |    8 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c                    |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_common.c                          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c                            |    3 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c                   |   26 
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c                            |    3 
 drivers/net/ethernet/microchip/encx24j600.c                                  |    3 
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c                           |   10 
 drivers/net/ethernet/microsoft/mana/mana_en.c                                |    7 
 drivers/net/ethernet/qualcomm/qca_spi.c                                      |    4 
 drivers/net/ethernet/realtek/8139cp.c                                        |    8 
 drivers/net/ethernet/sfc/ptp.c                                               |  108 +-
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c                               |   10 
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c                              |    2 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                                 |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c                         |   11 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                            |  110 +-
 drivers/net/gtp.c                                                            |   66 -
 drivers/net/hyperv/rndis_filter.c                                            |    6 
 drivers/net/ipvlan/ipvlan_core.c                                             |    6 
 drivers/net/ipvlan/ipvlan_l3s.c                                              |    6 
 drivers/net/macsec.c                                                         |   15 
 drivers/net/phy/at803x.c                                                     |   54 +
 drivers/net/phy/marvell.c                                                    |   97 +
 drivers/net/phy/phylink.c                                                    |  100 +-
 drivers/net/phy/sfp-bus.c                                                    |   20 
 drivers/net/phy/sfp.c                                                        |    5 
 drivers/net/phy/sfp.h                                                        |    1 
 drivers/net/team/team.c                                                      |   12 
 drivers/net/tun.c                                                            |   21 
 drivers/net/usb/cdc_ncm.c                                                    |    4 
 drivers/net/veth.c                                                           |    4 
 drivers/net/virtio_net.c                                                     |   12 
 drivers/net/wireless/ath/ath11k/ahb.c                                        |    5 
 drivers/net/wireless/ath/ath11k/dp_tx.c                                      |   16 
 drivers/net/wireless/ath/ath11k/dp_tx.h                                      |    2 
 drivers/net/wireless/ath/ath11k/hal_tx.h                                     |    4 
 drivers/net/wireless/ath/ath11k/mac.c                                        |    7 
 drivers/net/wireless/ath/ath9k/htc_drv_main.c                                |    8 
 drivers/net/wireless/mac80211_hwsim.c                                        |    2 
 drivers/net/wireless/mediatek/mt76/mt76.h                                    |    3 
 drivers/net/wireless/mediatek/mt76/mt7915/coredump.c                         |    7 
 drivers/net/wireless/mediatek/mt76/mt7915/init.c                             |    4 
 drivers/net/wireless/mediatek/mt76/mt7915/main.c                             |    2 
 drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c                          |    4 
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h                             |    2 
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu_core.c                        |  140 +-
 drivers/nvme/common/auth.c                                                   |    6 
 drivers/nvme/host/core.c                                                     |   12 
 drivers/nvme/host/fc.c                                                       |    4 
 drivers/nvme/host/multipath.c                                                |    7 
 drivers/nvme/host/tcp.c                                                      |   19 
 drivers/nvme/target/fc.c                                                     |   19 
 drivers/nvme/target/io-cmd-file.c                                            |   47 
 drivers/nvme/target/loop.c                                                   |    1 
 drivers/nvme/target/rdma.c                                                   |   57 -
 drivers/nvme/target/tcp.c                                                    |   50 -
 drivers/nvme/target/zns.c                                                    |    3 
 drivers/phy/ingenic/phy-ingenic-usb.c                                        |    1 
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c                               |    9 
 drivers/phy/ti/phy-ti-pipe3.c                                                |   63 -
 drivers/pinctrl/stm32/pinctrl-stm32.c                                        |   12 
 drivers/platform/x86/amd/pmc.c                                               |    4 
 drivers/ptp/ptp_clock.c                                                      |    5 
 drivers/ptp/ptp_kvm_x86.c                                                    |    7 
 drivers/ptp/ptp_private.h                                                    |   12 
 drivers/ptp/ptp_sysfs.c                                                      |   18 
 drivers/ptp/ptp_vclock.c                                                     |  128 +-
 drivers/regulator/Kconfig                                                    |    1 
 drivers/regulator/qcom_spmi-regulator.c                                      |   35 
 drivers/remoteproc/imx_rproc.c                                               |   18 
 drivers/reset/reset-scmi.c                                                   |    1 
 drivers/rtc/rtc-ftrtc010.c                                                   |   69 -
 drivers/s390/block/dasd.c                                                    |    1 
 drivers/s390/block/dasd_eckd.c                                               |   55 -
 drivers/s390/block/dasd_int.h                                                |   15 
 drivers/s390/block/dasd_ioctl.c                                              |    4 
 drivers/s390/block/dcssblk.c                                                 |    3 
 drivers/scsi/aha1542.c                                                       |    2 
 drivers/scsi/aic7xxx/aic7xxx_core.c                                          |    2 
 drivers/scsi/device_handler/scsi_dh_rdac.c                                   |    6 
 drivers/scsi/mpi3mr/mpi3mr.h                                                 |    1 
 drivers/scsi/mpi3mr/mpi3mr_fw.c                                              |   18 
 drivers/scsi/scsi_debug.c                                                    |   74 +
 drivers/scsi/sd_zbc.c                                                        |    9 
 drivers/soundwire/qcom.c                                                     |    2 
 drivers/spi/spi-bcm63xx-hsspi.c                                              |    1 
 drivers/spi/spi-cadence-quadspi.c                                            |    4 
 drivers/spi/spi-fsl-spi.c                                                    |    8 
 drivers/spi/spi-omap2-mcspi.c                                                |  236 +++-
 drivers/spi/spi-pic32-sqi.c                                                  |    3 
 drivers/spi/spi-tegra210-quad.c                                              |   31 
 drivers/spi/spi.c                                                            |   44 
 drivers/staging/media/atomisp/pci/sh_css_param_dvs.c                         |   11 
 drivers/staging/media/atomisp/pci/sh_css_param_shading.c                     |    4 
 drivers/staging/media/atomisp/pci/sh_css_params.c                            |   35 
 drivers/staging/rtl8723bs/core/rtw_mlme.c                                    |   14 
 drivers/target/iscsi/iscsi_target.c                                          |   22 
 drivers/target/iscsi/iscsi_target_nego.c                                     |    6 
 drivers/target/target_core_alua.c                                            |    7 
 drivers/target/target_core_configfs.c                                        |   16 
 drivers/target/target_core_pr.c                                              |    9 
 drivers/tty/serial/8250/8250_lpss.c                                          |    3 
 drivers/tty/serial/rda-uart.c                                                |   36 
 drivers/tty/serial/samsung_tty.c                                             |    8 
 drivers/tty/serial/sc16is7xx.c                                               |    2 
 drivers/tty/serial/serial_txx9.c                                             |   56 -
 drivers/tty/serial/sh-sci.c                                                  |   10 
 drivers/tty/tty_io.c                                                         |    3 
 drivers/tty/vt/keyboard.c                                                    |    6 
 drivers/tty/vt/vt.c                                                          |    2 
 drivers/ufs/core/ufs_bsg.c                                                   |    7 
 drivers/ufs/host/ufs-mediatek.c                                              |   12 
 drivers/usb/cdns3/cdns3-gadget.c                                             |    6 
 drivers/usb/dwc3/core.h                                                      |    7 
 drivers/usb/dwc3/dwc3-xilinx.c                                               |  144 +-
 drivers/usb/dwc3/ep0.c                                                       |    4 
 drivers/usb/dwc3/gadget.c                                                    |  283 +++--
 drivers/usb/gadget/function/f_mass_storage.c                                 |    8 
 drivers/usb/gadget/function/f_midi.c                                         |    4 
 drivers/usb/gadget/function/f_ncm.c                                          |    7 
 drivers/usb/gadget/function/f_uac1_legacy.c                                  |    8 
 drivers/usb/gadget/function/storage_common.c                                 |    7 
 drivers/usb/gadget/function/storage_common.h                                 |    3 
 drivers/usb/gadget/function/u_serial.c                                       |  170 ++-
 drivers/usb/gadget/function/u_uac1_legacy.c                                  |   17 
 drivers/usb/host/pci-quirks.c                                                |   13 
 drivers/usb/misc/usbtest.c                                                   |    3 
 drivers/usb/serial/garmin_gps.c                                              |   31 
 drivers/usb/serial/io_edgeport.c                                             |  141 +-
 drivers/usb/serial/oti6858.c                                                 |   16 
 drivers/usb/serial/sierra.c                                                  |   18 
 drivers/usb/serial/upd78f0730.c                                              |   13 
 drivers/usb/storage/uas-detect.h                                             |    8 
 drivers/usb/typec/ucsi/ucsi.c                                                |   10 
 drivers/usb/typec/ucsi/ucsi.h                                                |    1 
 drivers/usb/typec/ucsi/ucsi_acpi.c                                           |   33 
 drivers/vdpa/vdpa.c                                                          |    7 
 drivers/vfio/fsl-mc/vfio_fsl_mc.c                                            |   10 
 drivers/vfio/platform/vfio_platform_common.c                                 |   10 
 drivers/vhost/net.c                                                          |    2 
 drivers/vhost/scsi.c                                                         |   27 
 drivers/vhost/test.c                                                         |    4 
 drivers/vhost/vhost.c                                                        |    3 
 drivers/video/console/vgacon.c                                               |    2 
 drivers/video/fbdev/aty/radeon_base.c                                        |    3 
 drivers/video/fbdev/fm2fb.c                                                  |    2 
 drivers/video/fbdev/macmodes.c                                               |    2 
 drivers/video/fbdev/smscufx.c                                                |   26 
 drivers/video/fbdev/sstfb.c                                                  |    3 
 drivers/video/fbdev/valkyriefb.c                                             |    3 
 drivers/video/fbdev/vfb.c                                                    |   18 
 drivers/w1/masters/ds2482.c                                                  |   36 
 drivers/w1/slaves/w1_ds2805.c                                                |    8 
 drivers/w1/slaves/w1_ds28e04.c                                               |   18 
 drivers/w1/slaves/w1_therm.c                                                 |   45 
 drivers/w1/w1.c                                                              |   21 
 drivers/w1/w1_int.c                                                          |    8 
 drivers/w1/w1_netlink.c                                                      |    8 
 drivers/watchdog/npcm_wdt.c                                                  |   35 
 drivers/xen/gntdev.c                                                         |    8 
 drivers/xen/grant-table.c                                                    |   37 
 drivers/xen/pvcalls-back.c                                                   |   26 
 fs/9p/v9fs_vfs.h                                                             |    7 
 fs/9p/vfs_dir.c                                                              |   10 
 fs/9p/vfs_inode.c                                                            |   26 
 fs/9p/vfs_inode_dotl.c                                                       |    6 
 fs/9p/vfs_super.c                                                            |   29 
 fs/adfs/dir_fplus.c                                                          |    2 
 fs/afs/rxrpc.c                                                               |    8 
 fs/aio.c                                                                     |    7 
 fs/btrfs/block-group.c                                                       |    6 
 fs/btrfs/delayed-inode.c                                                     |   71 -
 fs/btrfs/free-space-cache.c                                                  |   10 
 fs/btrfs/inode.c                                                             |   12 
 fs/btrfs/ioctl.c                                                             |    2 
 fs/btrfs/scrub.c                                                             |    8 
 fs/btrfs/send.c                                                              |   29 
 fs/btrfs/struct-funcs.c                                                      |    2 
 fs/btrfs/super.c                                                             |    5 
 fs/btrfs/verity.c                                                            |    2 
 fs/btrfs/volumes.c                                                           |   38 
 fs/btrfs/xattr.c                                                             |    9 
 fs/btrfs/zoned.c                                                             |    5 
 fs/ceph/addr.c                                                               |   12 
 fs/coredump.c                                                                |    4 
 fs/crypto/keysetup.c                                                         |   14 
 fs/dcache.c                                                                  |   16 
 fs/direct-io.c                                                               |   15 
 fs/dlm/config.c                                                              |    9 
 fs/dlm/member.c                                                              |   17 
 fs/eventpoll.c                                                               |   11 
 fs/ext4/extents.c                                                            |    8 
 fs/ext4/inline.c                                                             |    6 
 fs/ext4/xattr.c                                                              |   12 
 fs/f2fs/file.c                                                               |   14 
 fs/fuse/file.c                                                               |    2 
 fs/fuse/readdir.c                                                            |    2 
 fs/fuse/xattr.c                                                              |    2 
 fs/inode.c                                                                   |    3 
 fs/jbd2/journal.c                                                            |    3 
 fs/kernfs/dir.c                                                              |   50 -
 fs/kernfs/symlink.c                                                          |   17 
 fs/nfs/dir.c                                                                 |  159 +--
 fs/nfs/flexfilelayout/flexfilelayout.c                                       |   92 +
 fs/nfs/flexfilelayout/flexfilelayout.h                                       |    1 
 fs/nfs/internal.h                                                            |   30 
 fs/nfs/nfs4client.c                                                          |    7 
 fs/nfs/nfs4proc.c                                                            |    5 
 fs/nfs/pnfs.c                                                                |   14 
 fs/ntfs3/frecord.c                                                           |    9 
 fs/ntfs3/index.c                                                             |   10 
 fs/ntfs3/xattr.c                                                             |    6 
 fs/ocfs2/cluster/heartbeat.c                                                 |   16 
 fs/ocfs2/dlmfs/userdlm.c                                                     |   12 
 fs/ocfs2/dlmglue.c                                                           |   19 
 fs/ocfs2/inode.c                                                             |   17 
 fs/ocfs2/journal.c                                                           |   30 
 fs/ocfs2/journal.h                                                           |   17 
 fs/ocfs2/ocfs2.h                                                             |    1 
 fs/ocfs2/super.c                                                             |    1 
 fs/overlayfs/dir.c                                                           |   17 
 fs/overlayfs/namei.c                                                         |   11 
 fs/overlayfs/ovl_entry.h                                                     |    2 
 fs/overlayfs/super.c                                                         |   22 
 fs/proc/base.c                                                               |   10 
 fs/proc/proc_sysctl.c                                                        |    5 
 fs/smb/client/cifsacl.h                                                      |   14 
 fs/smb/client/cifsproto.h                                                    |    1 
 fs/smb/client/cifssmb.c                                                      |   29 
 fs/smb/client/connect.c                                                      |    6 
 fs/smb/client/file.c                                                         |   44 
 fs/smb/client/netmisc.c                                                      |    3 
 fs/smb/client/readdir.c                                                      |    3 
 fs/smb/client/sess.c                                                         |    4 
 fs/smb/client/smb2misc.c                                                     |   16 
 fs/smb/client/smb2ops.c                                                      |    6 
 fs/smb/client/smb2pdu.c                                                      |   29 
 fs/smb/server/smb2pdu.c                                                      |  432 +++++---
 fs/smb/server/smb_common.c                                                   |   34 
 fs/smb/server/smb_common.h                                                   |    5 
 fs/smb/server/smbacl.c                                                       |   35 
 fs/smb/server/transport_tcp.c                                                |    7 
 fs/smb/server/vfs.c                                                          |    4 
 fs/smb/server/vfs_cache.h                                                    |    2 
 fs/splice.c                                                                  |    6 
 fs/stat.c                                                                    |    3 
 fs/udf/super.c                                                               |   99 +
 fs/userfaultfd.c                                                             |   22 
 fs/xattr.c                                                                   |    2 
 fs/xfs/xfs_aops.c                                                            |    2 
 fs/xfs/xfs_bmap_util.c                                                       |   11 
 fs/xfs/xfs_file.c                                                            |    2 
 fs/xfs/xfs_iomap.c                                                           |   20 
 fs/xfs/xfs_iomap.h                                                           |    3 
 fs/xfs/xfs_pnfs.c                                                            |    9 
 fs/zonefs/file.c                                                             |    9 
 include/acpi/acpi_bus.h                                                      |    1 
 include/linux/arm-smccc.h                                                    |    7 
 include/linux/bpf.h                                                          |    8 
 include/linux/can/dev.h                                                      |    2 
 include/linux/can/skb.h                                                      |    4 
 include/linux/cpufreq.h                                                      |    3 
 include/linux/dim.h                                                          |    7 
 include/linux/filter.h                                                       |    9 
 include/linux/if_vlan.h                                                      |    9 
 include/linux/key.h                                                          |    3 
 include/linux/llist.h                                                        |   42 
 include/linux/mmu_notifier.h                                                 |   20 
 include/linux/mmzone.h                                                       |    7 
 include/linux/netdevice.h                                                    |    7 
 include/linux/nsc_gpio.h                                                     |    2 
 include/linux/page_counter.h                                                 |    4 
 include/linux/phylink.h                                                      |  104 +-
 include/linux/sched.h                                                        |    2 
 include/linux/sched/task.h                                                   |    5 
 include/linux/sfp.h                                                          |    6 
 include/linux/skbuff.h                                                       |   19 
 include/linux/sunrpc/xdr.h                                                   |    1 
 include/linux/tcp.h                                                          |    6 
 include/net/9p/client.h                                                      |    2 
 include/net/af_rxrpc.h                                                       |    3 
 include/net/bluetooth/hci_core.h                                             |   14 
 include/net/bluetooth/l2cap.h                                                |    6 
 include/net/codel.h                                                          |    5 
 include/net/codel_impl.h                                                     |   16 
 include/net/dropreason.h                                                     |    6 
 include/net/dst.h                                                            |    3 
 include/net/dst_metadata.h                                                   |    2 
 include/net/gro.h                                                            |    8 
 include/net/inet_connection_sock.h                                           |    1 
 include/net/inet_hashtables.h                                                |    2 
 include/net/ip_vs.h                                                          |    2 
 include/net/netdev_queues.h                                                  |   39 
 include/net/netfilter/nf_conntrack_helper.h                                  |    1 
 include/net/netfilter/nf_queue.h                                             |    1 
 include/net/netns/netfilter.h                                                |    1 
 include/net/request_sock.h                                                   |    7 
 include/net/route.h                                                          |    7 
 include/net/seg6.h                                                           |    7 
 include/net/seg6_hmac.h                                                      |   10 
 include/net/sock.h                                                           |   24 
 include/net/tcp.h                                                            |    9 
 include/net/xsk_buff_pool.h                                                  |    3 
 include/scsi/scsi_proto.h                                                    |    3 
 include/sound/hda_codec.h                                                    |    6 
 include/trace/events/huge_memory.h                                           |    6 
 include/trace/events/iocost.h                                                |    7 
 include/trace/events/oom.h                                                   |    8 
 include/uapi/linux/io_uring.h                                                |    2 
 io_uring/io_uring.c                                                          |   23 
 io_uring/rsrc.c                                                              |   26 
 io_uring/rw.c                                                                |    1 
 kernel/bpf/arraymap.c                                                        |    2 
 kernel/bpf/bpf_iter.c                                                        |   17 
 kernel/bpf/bpf_lsm.c                                                         |    4 
 kernel/bpf/btf.c                                                             |   26 
 kernel/bpf/core.c                                                            |   52 -
 kernel/bpf/cpumap.c                                                          |   22 
 kernel/bpf/devmap.c                                                          |    1 
 kernel/bpf/preload/iterators/iterators.lskel.h                               |    6 
 kernel/bpf/syscall.c                                                         |   49 
 kernel/bpf/task_iter.c                                                       |    6 
 kernel/bpf/trampoline.c                                                      |   19 
 kernel/bpf/verifier.c                                                        |   38 
 kernel/dma/coherent.c                                                        |   11 
 kernel/dma/swiotlb.c                                                         |    9 
 kernel/events/core.c                                                         |    7 
 kernel/fork.c                                                                |    3 
 kernel/kprobes.c                                                             |  328 +++---
 kernel/locking/osq_lock.c                                                    |   81 +
 kernel/ptrace.c                                                              |    6 
 kernel/rcu/tree_nocb.h                                                       |    6 
 kernel/sched/core.c                                                          |   18 
 kernel/sched/core_sched.c                                                    |    3 
 kernel/sched/pelt.c                                                          |    2 
 kernel/sched/sched.h                                                         |   19 
 kernel/time/timekeeping.c                                                    |    8 
 kernel/trace/bpf_trace.c                                                     |   24 
 kernel/trace/trace_eprobe.c                                                  |   96 -
 kernel/trace/trace_events_filter.c                                           |    5 
 kernel/trace/trace_events_hist.c                                             |    5 
 kernel/trace/trace_kprobe.c                                                  |   11 
 kernel/trace/trace_probe.c                                                   |   16 
 kernel/trace/trace_probe_tmpl.h                                              |   14 
 kernel/trace/trace_recursion_record.c                                        |   17 
 kernel/trace/trace_uprobe.c                                                  |   79 +
 kernel/tsacct.c                                                              |   10 
 lib/bitmap.c                                                                 |   24 
 lib/bootconfig.c                                                             |    7 
 lib/dim/net_dim.c                                                            |    6 
 lib/errseq.c                                                                 |   42 
 lib/maple_tree.c                                                             |   45 
 lib/seq_buf.c                                                                |    2 
 lib/test_bpf.c                                                               |    1 
 lib/test_sysctl.c                                                            |    2 
 lib/test_xarray.c                                                            |   70 +
 lib/xarray.c                                                                 |    8 
 mm/damon/core.c                                                              |    5 
 mm/filemap.c                                                                 |    7 
 mm/gup.c                                                                     |   12 
 mm/hugetlb.c                                                                 |   21 
 mm/internal.h                                                                |   30 
 mm/khugepaged.c                                                              |   58 -
 mm/ksm.c                                                                     |   39 
 mm/memcontrol.c                                                              |  160 ---
 mm/memory_hotplug.c                                                          |   44 
 mm/mempolicy.c                                                               |    6 
 mm/mmzone.c                                                                  |    2 
 mm/mremap.c                                                                  |    7 
 mm/page_alloc.c                                                              |  118 +-
 mm/page_counter.c                                                            |  182 +++
 mm/vmscan.c                                                                  |    4 
 net/9p/protocol.c                                                            |   12 
 net/batman-adv/bat_iv_ogm.c                                                  |    2 
 net/bluetooth/hci_conn.c                                                     |    5 
 net/bluetooth/hci_core.c                                                     |   46 
 net/bluetooth/hci_event.c                                                    |   42 
 net/bluetooth/hci_sync.c                                                     |   69 +
 net/bluetooth/hci_sysfs.c                                                    |   17 
 net/bluetooth/l2cap_core.c                                                   |  259 ++---
 net/bluetooth/l2cap_sock.c                                                   |   18 
 net/bluetooth/mgmt.c                                                         |  323 +++++-
 net/bluetooth/mgmt_config.c                                                  |   10 
 net/bluetooth/mgmt_util.c                                                    |   23 
 net/bluetooth/msft.c                                                         |  107 +-
 net/bluetooth/smp.c                                                          |   26 
 net/bridge/br_arp_nd_proxy.c                                                 |    6 
 net/bridge/br_if.c                                                           |    6 
 net/bridge/br_input.c                                                        |   18 
 net/bridge/br_netlink.c                                                      |    2 
 net/bridge/netfilter/nf_conntrack_bridge.c                                   |    2 
 net/core/dev.c                                                               |   44 
 net/core/filter.c                                                            |  136 ++
 net/core/gro.c                                                               |   12 
 net/core/lwt_bpf.c                                                           |   60 +
 net/core/skbuff.c                                                            |    2 
 net/core/skmsg.c                                                             |    4 
 net/core/sock.c                                                              |    5 
 net/core/sock_reuseport.c                                                    |   33 
 net/devlink/leftover.c                                                       |    5 
 net/ieee802154/socket.c                                                      |    4 
 net/ipv4/af_inet.c                                                           |    5 
 net/ipv4/fib_trie.c                                                          |   14 
 net/ipv4/fou_core.c                                                          |   31 
 net/ipv4/igmp.c                                                              |    2 
 net/ipv4/inet_connection_sock.c                                              |   38 
 net/ipv4/inet_fragment.c                                                     |   61 +
 net/ipv4/inet_hashtables.c                                                   |   11 
 net/ipv4/inet_timewait_sock.c                                                |    6 
 net/ipv4/ip_fragment.c                                                       |   17 
 net/ipv4/ip_input.c                                                          |    8 
 net/ipv4/ip_output.c                                                         |   23 
 net/ipv4/ip_tunnel.c                                                         |    6 
 net/ipv4/netfilter/arp_tables.c                                              |    5 
 net/ipv4/netfilter/ip_tables.c                                               |    5 
 net/ipv4/route.c                                                             |   31 
 net/ipv4/syncookies.c                                                        |   12 
 net/ipv4/tcp.c                                                               |   16 
 net/ipv4/tcp_input.c                                                         |   16 
 net/ipv4/tcp_ipv4.c                                                          |   23 
 net/ipv4/tcp_metrics.c                                                       |    3 
 net/ipv4/tcp_minisocks.c                                                     |    2 
 net/ipv4/udp.c                                                               |    5 
 net/ipv4/udp_offload.c                                                       |    9 
 net/ipv4/xfrm4_input.c                                                       |    2 
 net/ipv4/xfrm4_protocol.c                                                    |    2 
 net/ipv6/af_inet6.c                                                          |    8 
 net/ipv6/calipso.c                                                           |   17 
 net/ipv6/exthdrs.c                                                           |    7 
 net/ipv6/exthdrs_core.c                                                      |    7 
 net/ipv6/icmp.c                                                              |   10 
 net/ipv6/ip6_fib.c                                                           |   16 
 net/ipv6/ip6_input.c                                                         |    4 
 net/ipv6/ip6_output.c                                                        |   13 
 net/ipv6/ip6mr.c                                                             |   45 
 net/ipv6/ipv6_sockglue.c                                                     |  108 --
 net/ipv6/mip6.c                                                              |    9 
 net/ipv6/netfilter/ip6_tables.c                                              |    5 
 net/ipv6/netfilter/nf_conntrack_reasm.c                                      |   14 
 net/ipv6/reassembly.c                                                        |   14 
 net/ipv6/route.c                                                             |   66 -
 net/ipv6/seg6.c                                                              |   33 
 net/ipv6/seg6_hmac.c                                                         |    5 
 net/ipv6/seg6_iptunnel.c                                                     |   46 
 net/ipv6/seg6_local.c                                                        |  144 ++
 net/ipv6/sit.c                                                               |    2 
 net/ipv6/tcp_ipv6.c                                                          |    2 
 net/ipv6/udp.c                                                               |    5 
 net/iucv/af_iucv.c                                                           |    9 
 net/mac80211/cfg.c                                                           |   53 -
 net/mac80211/ibss.c                                                          |   21 
 net/mac80211/ieee80211_i.h                                                   |    3 
 net/mac80211/link.c                                                          |    8 
 net/mac80211/ocb.c                                                           |   21 
 net/mac80211/tx.c                                                            |   44 
 net/mac802154/llsec.c                                                        |    2 
 net/mctp/af_mctp.c                                                           |    2 
 net/mptcp/options.c                                                          |   12 
 net/mptcp/protocol.c                                                         |    3 
 net/mptcp/subflow.c                                                          |    7 
 net/netfilter/core.c                                                         |   17 
 net/netfilter/ipvs/ip_vs_app.c                                               |    2 
 net/netfilter/ipvs/ip_vs_conn.c                                              |    4 
 net/netfilter/ipvs/ip_vs_core.c                                              |   12 
 net/netfilter/ipvs/ip_vs_ctl.c                                               |   30 
 net/netfilter/ipvs/ip_vs_ftp.c                                               |   20 
 net/netfilter/ipvs/ip_vs_lblc.c                                              |    8 
 net/netfilter/ipvs/ip_vs_lblcr.c                                             |   13 
 net/netfilter/ipvs/ip_vs_sync.c                                              |   42 
 net/netfilter/nf_conntrack_helper.c                                          |   20 
 net/netfilter/nf_conntrack_sip.c                                             |    4 
 net/netfilter/nf_flow_table_ip.c                                             |    2 
 net/netfilter/nf_nat_masquerade.c                                            |    4 
 net/netfilter/nf_queue.c                                                     |   13 
 net/netfilter/nf_tables_api.c                                                |   21 
 net/netfilter/nf_tables_offload.c                                            |    3 
 net/netfilter/nfnetlink_hook.c                                               |   19 
 net/netfilter/nft_ct.c                                                       |  119 +-
 net/netfilter/xt_NETMAP.c                                                    |    4 
 net/netfilter/xt_recent.c                                                    |    7 
 net/openvswitch/flow.c                                                       |   19 
 net/qrtr/ns.c                                                                |   34 
 net/rds/ib_sysctl.c                                                          |    2 
 net/rds/rdma.c                                                               |    5 
 net/rds/sysctl.c                                                             |    2 
 net/rds/tcp.c                                                                |    2 
 net/rxrpc/input.c                                                            |   20 
 net/rxrpc/sendmsg.c                                                          |   81 -
 net/sched/act_ife.c                                                          |   13 
 net/sched/sch_teql.c                                                         |    9 
 net/sctp/sm_make_chunk.c                                                     |   45 
 net/sctp/sm_statefuns.c                                                      |   16 
 net/sctp/socket.c                                                            |   14 
 net/sctp/stream.c                                                            |    2 
 net/sctp/stream_interleave.c                                                 |   38 
 net/socket.c                                                                 |   11 
 net/sunrpc/auth_gss/svcauth_gss.c                                            |   64 -
 net/sunrpc/clnt.c                                                            |    5 
 net/sunrpc/rpc_pipe.c                                                        |    1 
 net/sunrpc/xdr.c                                                             |    7 
 net/sunrpc/xprtrdma/frwr_ops.c                                               |   89 +
 net/sunrpc/xprtrdma/transport.c                                              |    2 
 net/sunrpc/xprtrdma/verbs.c                                                  |   16 
 net/sunrpc/xprtrdma/xprt_rdma.h                                              |   10 
 net/tipc/bearer.c                                                            |   33 
 net/tls/tls_device.c                                                         |   34 
 net/tls/tls_sw.c                                                             |   25 
 net/unix/garbage.c                                                           |    3 
 net/vmw_vsock/af_vsock.c                                                     |    3 
 net/vmw_vsock/virtio_transport.c                                             |   16 
 net/wireless/nl80211.c                                                       |    9 
 net/wireless/scan.c                                                          |    3 
 net/xdp/xsk.c                                                                |    5 
 net/xdp/xsk_buff_pool.c                                                      |   39 
 net/xfrm/xfrm_interface_core.c                                               |    8 
 net/xfrm/xfrm_replay.c                                                       |    6 
 security/apparmor/include/match.h                                            |   11 
 security/apparmor/include/policy.h                                           |   20 
 security/apparmor/lsm.c                                                      |   19 
 security/apparmor/match.c                                                    |   54 -
 security/apparmor/net.c                                                      |    1 
 security/apparmor/policy.c                                                   |    3 
 security/apparmor/policy_unpack.c                                            |    4 
 security/keys/big_key.c                                                      |   16 
 security/keys/key.c                                                          |   14 
 security/keys/keyctl.c                                                       |    2 
 security/keys/keyctl_pkey.c                                                  |  124 +-
 security/keys/keyring.c                                                      |   25 
 security/keys/request_key.c                                                  |   14 
 security/keys/trusted-keys/trusted_core.c                                    |   15 
 sound/core/control_led.c                                                     |   62 +
 sound/core/jack.c                                                            |    6 
 sound/core/oss/pcm_oss.c                                                     |    4 
 sound/core/pcm.c                                                             |   94 -
 sound/core/pcm_compat.c                                                      |   29 
 sound/core/pcm_memory.c                                                      |   30 
 sound/core/pcm_native.c                                                      |  228 ++--
 sound/core/rawmidi.c                                                         |    3 
 sound/core/sound_oss.c                                                       |   35 
 sound/drivers/aloop.c                                                        |   12 
 sound/firewire/fcp.c                                                         |    5 
 sound/firewire/fireworks/fireworks_transaction.c                             |    4 
 sound/hda/hdac_controller.c                                                  |   10 
 sound/pci/Kconfig                                                            |    1 
 sound/pci/hda/hda_codec.c                                                    |    1 
 sound/pci/hda/hda_intel.c                                                    |   30 
 sound/pci/hda/hda_jack.c                                                     |   79 -
 sound/pci/hda/hda_jack.h                                                     |    1 
 sound/pci/hda/hda_sysfs.c                                                    |    5 
 sound/pci/hda/patch_realtek.c                                                |   32 
 sound/soc/codecs/max98090.c                                                  |   22 
 sound/soc/codecs/rt1015.c                                                    |   81 +
 sound/soc/codecs/rt5645.c                                                    |    7 
 sound/soc/codecs/sta32x.c                                                    |  101 +-
 sound/soc/codecs/wm8962.c                                                    |    2 
 sound/soc/codecs/wm_adsp.c                                                   |   10 
 sound/soc/fsl/fsl_asrc.c                                                     |   22 
 sound/soc/fsl/fsl_easrc.c                                                    |   10 
 sound/soc/intel/avs/pcm.c                                                    |    2 
 sound/soc/mediatek/mt8192/mt8192-dai-i2s.c                                   |   20 
 sound/soc/meson/axg-fifo.c                                                   |   28 
 sound/soc/qcom/qdsp6/q6asm-dai.c                                             |    3 
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c                                    |   14 
 sound/soc/rockchip/rk3288_hdmi_analog.c                                      |   38 
 sound/soc/sof/control.c                                                      |   49 
 sound/soc/sof/intel/hda-codec.c                                              |    4 
 sound/soc/sof/sof-priv.h                                                     |    4 
 sound/usb/caiaq/device.c                                                     |   11 
 sound/usb/misc/ua101.c                                                       |   29 
 sound/usb/mixer.c                                                            |   23 
 sound/usb/mixer.h                                                            |    2 
 sound/usb/pcm.c                                                              |    6 
 tools/bootconfig/main.c                                                      |   29 
 tools/bootconfig/samples/exp-good-mixed-kv1.bconf                            |    7 
 tools/bootconfig/samples/good-mixed-kv1.bconf                                |    5 
 tools/bootconfig/scripts/bconf2ftrace.sh                                     |   21 
 tools/bootconfig/scripts/ftrace2bconf.sh                                     |    5 
 tools/bootconfig/test-bootconfig.sh                                          |   24 
 tools/bpf/bpftool/common.c                                                   |   40 
 tools/bpf/bpftool/gen.c                                                      |   26 
 tools/bpf/bpftool/main.h                                                     |    1 
 tools/bpf/bpftool/map.c                                                      |   93 +
 tools/cgroup/iocost_monitor.py                                               |    7 
 tools/gpio/gpio-event-mon.c                                                  |    4 
 tools/gpio/gpio-hammer.c                                                     |    4 
 tools/gpio/lsgpio.c                                                          |    3 
 tools/include/nolibc/types.h                                                 |    6 
 tools/lib/bpf/btf.c                                                          |   14 
 tools/lib/bpf/libbpf.c                                                       |    3 
 tools/lib/bpf/skel_internal.h                                                |   37 
 tools/perf/Makefile.perf                                                     |    2 
 tools/perf/tests/code-reading.c                                              |   16 
 tools/perf/tests/pe-file-parsing.c                                           |    2 
 tools/perf/util/evsel.c                                                      |    2 
 tools/perf/util/jitdump.c                                                    |    5 
 tools/perf/util/symbol.c                                                     |    9 
 tools/testing/cxl/test/cxl.c                                                 |    4 
 tools/testing/selftests/drivers/s390x/uvdevice/Makefile                      |   19 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc       |    2 
 tools/testing/selftests/net/packetdrill/tcp_bidir_fast_retransmit_nosack.pkt |   42 
 tools/testing/selftests/net/reuseport_bpf_numa.c                             |    1 
 tools/testing/selftests/proc/proc-pid-vm.c                                   |    2 
 912 files changed, 13319 insertions(+), 6276 deletions(-)

Aaditya Kansal (1):
      ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server

Aamir Ahmed (1):
      ksmbd: deny access for an empty DACL instead of granting the request

Abdifatah Suruur (3):
      smb: client: reject short SESSION_SETUP responses
      vfio/platform: prevent read-only region mappings from becoming writable
      vfio/fsl-mc: prevent read-only region mappings from becoming writable

Abel Vesa (1):
      clk: qcom: mmcc-msm8960: Configure PLL15 only on APQ8064

Adrian Ambrozewicz (1):
      gpiolib: clear the event clock flags when a line is released

Adrian Hunter (1):
      i3c: mipi-i3c-hci: Process multiple IBIs per interrupt

Adrian Schlegel (1):
      x86/mce: Do not treat cache hierarchy errors as memory errors

Adrián Larumbe (1):
      drm/panfrost: Fix PM refcnt and autosuspend issues at device probe/remove

Ahsan Atta (2):
      crypto: qat - fix active_devs leak on crypto alg registration failure
      crypto: qat - hold cfg->lock when accessing config sections

Alban Bedel (1):
      spi: Fix ACPI SPI resources using relative path

Aldo Ariel Panzardo (2):
      drm/vmwgfx: do not hand the embedded sg_table to the PRIME core
      drm/vmwgfx: return an error when a shared GB surface has no backup buffer

Alex Austin (3):
      sfc: ptp: drop the stale frequency reset in efx_ptp_start()
      sfc: ptp: serialize host and MC synchronization transactions
      sfc: ptp: avoid racing PPS timestamp updates

Alex Kazinsky (1):
      blk-iocost: Fix overflow in donation weight calculation

Alexander Goodkind (1):
      net: ethernet: mediatek: preserve sibling PPE bindings

Alexander Sarmanow (1):
      iio: light: vcnl4035: Fix reversed ALS mode bit

Alexander Sverdlin (1):
      mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline

Alexei Starovoitov (16):
      bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
      bpf: Don't look for the SRH again in the End.BPF helpers
      bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
      bpf: Reset skb->cb after an lwt prog pushes an IP header
      bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol
      ipv6: Check the Home Address option again before its address is used
      bpf: Don't take an extension for a writable raw tracepoint program
      bpf: Don't let an extension reach further into the context than its target
      bpf: Do not allow bpf_d_path() by an id of another BTF
      bpf: Add the symbol of a prog before its id
      bpf: Fix reads past an enum in prints of BTF data
      bpf: Require CAP_PERFMON for dumps of xlated insns
      bpf: Clear the data that bpf_msg_push_data() adds
      bpf: Fail loads from a network header that was not set
      bpf: Keep the MAC header in bpf_skb_change_tail()
      bpf, sockmap: Hold the psock of the work in sk_psock_backlog()

Ali Ahmet Memiş (2):
      ALSA: control_led: Fix deadlock between sysfs writes and card disconnect
      ALSA: hda: intel: Don't free card in the probe work

Alison Schofield (4):
      cxl/hdm: Reject switch decoder interleave ways that overflow targets
      cxl/hdm: Make switch decoder target parsing endian-safe
      cxl/hdm: Restore commit_end when decoder enumeration fails
      cxl/port: Bound switch decoder target array access by nr_targets

Allison Henderson (1):
      net/rds: do not fail init when CONFIG_SYSCTL=n

Altgelt, Max (Nextron) (1):
      bpf: don't skip other information if xlated_prog_insns is skipped

Amir Goldstein (3):
      fs: make sure to call fsnotify_inoderemove() only once when inode is dead
      fs: don't fail __d_obtain_alias() for unlinked inodes
      ovl: do not read the flags of a put upper dentry in lookup

Amit Machhiwal (1):
      KVM: PPC: Book3S HV: Disable preemption around host-side HPT lock users

Anandu Padinhare (1):
      net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path

Andrea Amer (1):
      iio: afe: rescale: expose offset if rescaler or source has one

Andrea Mayer (2):
      seg6: fix transport header for inner IPv4 with IP options
      seg6: factor out End lookup nexthop processing to a dedicated function

Andrea Parri (4):
      sched/core: Fix cpuset_mutex double unlock in __sched_setscheduler()
      sched/deadline: Fix spurious -EPERM for migration-disabled tasks
      sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE
      ftrace: Fix lost recursion records in ftrace_record_recursion()

Andrei Krautsou (1):
      drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Andrei Vagin (2):
      x86/fpu: Fix potential underflow in xstate_calculate_size()
      proc: report SIGEV_NONE in /proc/pid/timers if target task has died

Andrew Davison (1):
      ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set

Andrey Misiurov (3):
      xen/gntdev: fix deadlock between map ioctl and mmap
      sctp: fix ASCONF address change on single-homed hosts
      drm/radeon: Bound GPIO I2C table entry count from VBIOS

Andrey Skvortsov (2):
      Bluetooth: hci_h5: Add ability to allocate memory for private data
      Bluetooth: btrtl: fix out of bounds memory access

André Draszik (1):
      clk: s2mps11: initialise clk_hw_onecell_data::num before accessing ::hws[] in probe()

Anfernee Cao (2):
      mmc: mmci: fix DMA channel leak when mmc_add_host() fails
      mmc: sunxi: fix clock and runtime PM leaks on probe failure

Anna Schumaker (1):
      NFS: Convert the readdir array-of-pages into an array-of-folios

Anthony Pighin (1):
      net: gianfar: clear the pending Rx skb when freeing the Rx ring

Anton Lundin (1):
      hwmon: (nct6775) Handle dual use registers

Antoniu Miclaus (1):
      iio: frequency: admv1013: fix NULL pointer dereference on str

Anup Vishwakarma (2):
      mailbox: qcom-ipcc: Remove redundant mbox_controller_unregister() on probe failure
      mailbox: arm_mhu_db: Remove redundant mbox_controller_unregister() on probe failure

Aristeu Rozanski (1):
      EDAC/i5000: Fix slot number passed to determine_mtr()

Arnaldo Carvalho de Melo (1):
      perf jitdump: Free event in jit_repipe_code_move()

Arnav Kapoor (7):
      iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes
      iio: proximity: sx9324: fix out-of-bounds read of scan period table
      iio: proximity: sx9360: fix sampling frequency write and available range
      iio: common: scmi_sensors: fix truncating 64-bit divisions
      iio: proximity: sx9500: ignore event config writes that don't change state
      iio: imu: inv_mpu6050: fix swapped accel and gyro startup times
      ASoC: SOF: control: reject out-of-range enum values

Artemii Mashanov (1):
      cxgb4: allocate the full ethtool filter location array

Aveline Noir (1):
      mm/damon/core: reset watermark wait state on each iteration

Avi Weiss (10):
      gpio: omap: Propagate runtime PM failures in probe and request
      net: skbuff: reject zero MPLS TTL before decrementing
      NFSv4.1: retain MDS I/O until both thresholds are met
      NFS: Fix inverted cross-directory rename check
      NFS: restore directory index when resuming readdir
      SUNRPC: wake poll waiters when an empty pipe is unlinked
      SUNRPC: preserve timeout policy when cloning clients
      SUNRPC: Balance switch queue length on transport removal
      SUNRPC: Balance queue accounting when relocating a task
      net: ena: avoid RX copybreak for multi-descriptor packets

Avihai Horon (1):
      RDMA/mlx5: Remove pcie_relaxed_ordering_enabled() check for RO write

Axel Mierczuk (1):
      ipvs: validate cport in received sync records

Baek Kyu, Kim (1):
      iio: dac: mcp4725: Update the cached DAC value only on success

Balakrishnan Sambath (1):
      media: microchip-isc: disable histogram and flush AWB work on teardown

Baolin Liu (1):
      fs/ntfs3: update ctime only on successful setxattr

Bartosz Golaszewski (4):
      gpio: mpc8xxx: use a helper variable to store the address of pdev->dev
      software node: only let the owner release a managed node
      gpio: sodaville: fix use-after-free bug when registering the irqchip
      gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()

Bas Nieuwenhuizen (1):
      drm/amdgpu: Check cs flags.

Billy Tsai (1):
      dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs

Binbin Deng (4):
      Bluetooth: hci_core: Initialize IRK before publication
      Bluetooth: hci_core: Initialize link key before publication
      Bluetooth: hci_core: Initialize LTK before publication
      btrfs: wait for a grace period before freeing a new device

Bjorn Helgaas (1):
      nvme: fix various comment typos

Boyan Liu (1):
      scsi: sd_zbc: Cap zone report count by buffer size

Boyuan Zhang (1):
      drm/amdgpu/vcn4: avoid rereading IB param length

Bradley Morgan (1):
      powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller

Breno Leitao (1):
      net: ena: Keep the RX buffer mapped if skb allocation fails

Brian Ellis (1):
      usb: gadget: u_serial: fix NULL deref in gs_close() after failed open

Brian Norris (2):
      PM: runtime: Only queue an idle check for RPM-linked suppliers
      PM: runtime: Only queue an idle check for RPM-linked suppliers (part 2)

Bryam Vargas (1):
      net/iucv: take a private, writable frame before rewriting it in place

Carlos Bilbao (1):
      scsi: target: iscsi: reject invalid size Extended CDB AHS

Catherine L (1):
      Bluetooth: btintel: fix buffer over-read in fw payload

Cen Zhang (10):
      Bluetooth: hci_sync: Protect resolving-list lookups
      Bluetooth: hci_core: Keep link-key filtering inside RCU
      Bluetooth: hci_sync: Copy the resolving-list IRK under RCU
      Bluetooth: hci_core: Initialize advertising RPA work only once
      ALSA: rawmidi: Drain input work before freeing the runtime
      ALSA: jack: Pin the module while debugfs files are open
      ALSA: aloop: Keep shared timer callbacks alive through close
      ocfs2/dlmfs: keep the superblock alive during lock work
      ocfs2: advance locking_state through the live cursor
      ocfs2: serialize inode journal access with shutdown

Cen Zhang (Microsoft) (1):
      netfilter: xt_recent: do not call remove_proc_entry() under recent_lock

Cezary Rojewski (1):
      ASoC: Intel: avs: Unprepare a stream when recovery occurs

ChanWoo Lee (1):
      scsi: ufs: ufs-mediatek: Remove unneeded code

Changyul Lee (1):
      iio: trigger: free the trigger ID after device_del()

Chase Hiltz (1):
      ipv4: route: don't blackhole in-use routes when retiring fnhe routes

Chen Cheng (1):
      dm snapshot: fix discard writing into the next COW chunk

Chen Ni (2):
      watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare
      HID: hid-sensor-custom: Convert comma to semicolon

Chen Yuxi (1):
      ASoC: wm8962: Fix broken headset button caused by wrong guard constant

Cheng Xu (1):
      RDMA/erdma: Use IRQ-safe XArray helpers for QP and CQ tables

Cheng Yongkang (4):
      io_uring/rsrc: keep the old file when a file update fails
      net: bridge: disable MRP ports before the FDB flush in del_nbp()
      fs/proc: fix the write length returned by proc_sys_call_handler()
      fs/splice: clamp an over-reported write_iter result

Chengchang Tang (1):
      RDMA/hns: Fix missing CQE when UD QP use different SL

Chengfeng Ye (2):
      ipvs: Defer application parent freeing until after RCU readers
      ipvs: fix protocol data lifetime during namespace teardown

Chris J Arges (1):
      net: prevent receive header offset overflow during decapsulation

Chris Lew (1):
      net: qrtr: ns: Ignore ENODEV failures in ns

Chris Lu (1):
      Bluetooth: btmtk: Validate the firmware layout before parsing it

Chris Mason (12):
      mm/khugepaged: preserve dirty bits when collapsing PTE-mapped THPs
      SUNRPC: svcauth_gss: enforce krb5 token minimum length
      bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6
      bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()
      bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()
      bpf: Move the transport header with the moved headers
      bpf: Check the offset in bpf_skb_generic_{push,pop}()
      nvmet-rdma: disconnect only established queues
      nvmet-rdma: take a device off the list last
      nvmet-rdma: queue the release work under the mutex
      nvmet-rdma: disconnect a queue on device removal
      vt: serialise the producers of the flip buffer

Christian Brauner (3):
      ptrace: refuse to change the signal mask of a user worker
      coredump: prevent TIF_NOTIFY_SIGNAL from interrupting coredumps
      aio: don't let exit_aio() return before complete() is done

Christian Göttsche (1):
      jbd2: set JBD2_LOADED under j_state_lock

Christian Loehle (2):
      cpufreq: Preserve global boost state on failed updates
      cpufreq: Serialize global boost updates

Christian Schmidbauer (2):
      net: stmmac: dwmac1000: don't discard frames with only a checksum error
      net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path

Christoph Hellwig (3):
      zram: fix synchronous reads
      zram: return errors from read_from_bdev_sync
      direct-io: remove IOCB_NOWAIT support

Christopher Hoover (2):
      iio: temperature: hid-sensor-temperature: Use per-instance callbacks
      iio: humidity: hid-sensor-humidity: Use per-instance callbacks

Chuang Wang (1):
      tracing/eprobe: Iterate trace_eprobe directly

Chuck Lever (1):
      tls: Honor O_NONBLOCK in tls_sw_splice_read()

Ciro Iriarte (1):
      scsi: target: core: Parse APTPL res_type and res_scope as hex

Claudiu Beznea (1):
      serial: sh-sci: Check that the DMA cookie is valid

Colton Lewis (1):
      irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs

Colton Pawielski (1):
      net: 8139cp: keep Rx masked while NAPI is scheduled

Cooper Morgan (1):
      drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets

Cosmin Tanislav (1):
      usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty

Cunhao Lu (2):
      can: skb: make echo skb freeing safe in any IRQ context
      gpio: rockchip: Fix debounce arithmetic for GPIO v2

Daejun Park (5):
      xfs: refuse a pNFS LAYOUTCOMMIT of a range without blocks
      dm: fail a REQ_PREFLUSH bio with data when its preflush fails
      ovl: bump the impure dir version when linking a file with origin
      xfs: break layouts before swapping extents
      xfs: wait for direct I/O before swapping extents

Daniel Machon (1):
      net: sparx5/lan969x: release the in-flight slot of a stale TX skb

Daniel Wade (1):
      net: bridge: fix skb leak of reinjected link-local frames

Danish Khateeb (1):
      tools/nolibc: fix FD_SET(), FD_CLR() and FD_ISSET() on 64-bit

Daniël Trujillo (1):
      ipv4: fib_trie: prevent speculative out-of-bounds child access

Darren Carreras (1):
      libbpf: Avoid overflow in BTF.ext bounds check

Dave Airlie (1):
      i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period

Dave Hansen (1):
      x86/mm: Ensure write visibility during LDT installation

Dave Jiang (1):
      ACPI: APEI: GHES: Validate memory error section length before payload access

David Carlier (1):
      tracing/eprobe: Install the trigger for every instance that enables the eprobe

David Hildenbrand (2):
      mm/ksm: simplify break_ksm() to not rely on VM_FAULT_WRITE
      mm/ksm: fix KSM COW breaking with userfaultfd-wp via FAULT_FLAG_UNSHARE

David Howells (2):
      rxrpc: Fix lack of short-send handling in rxrpc_kernel_send_data()
      rxrpc: Fix sendmsg length

David Laight (1):
      locking/osq_lock: Clarify osq_wait_next() calling convention

David Rosca (1):
      drm/amdgpu: Fix VCE buffer size check for DPB and input surface

Davidlohr Bueso (2):
      cxl/test: Map mock device nodes to an online node
      mctp: accept MSG_CMSG_COMPAT in recvmsg

Deep Shah (1):
      RDMA/siw: Fix use-after-free in siw_mem_id2obj()

Deepanshu Kartikey (1):
      batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Devin Wittmayer (1):
      wifi: mt76: mt7921: check drv_pmctrl return in the PCIe reset path

Dezhen Lu (1):
      RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G

Diego Oliva (1):
      smb: client: reject FIND data areas that run past the received response

Dimitris Charisis (1):
      maple_tree: fix maple_range_64 crashes in RCU mode

Ding Feng (1):
      zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()

Dmitry Baryshkov (3):
      regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI
      ARM: dts: qcom: msm8974: add MDSS reset
      drm/msm/a5xx: don't read the GPMU registers on GPUs without a GPMU

Dmitry Morgun (1):
      fs/ntfs3: check return values in indx_delete_entry()

Dmitry Torokhov (2):
      Input: destroy force-feedback device on input unregistration
      gpiolib: of: return -ENOENT from of_gpio_count() stub

Dominik Maier (1):
      xattr: always invoke cap_convert_nscap() for security.capability writes

Eduardo Mucelli Rezende Oliveira (3):
      bootconfig: Trim unquoted values at end of file
      tools/bootconfig: Close only opened braces in compact output
      tools/bootconfig: Use the registered global tracing parameter names

Edward Adam Davis (2):
      ext4: avoid infinite loops caused by residual data
      dm cache: reject kcopyd client destory if it setup failed

Elson Serrao (1):
      usb: dwc3: clear forceRM when issuing EndTransfer

Eren Çakar (1):
      HID: letsketch: skip string descriptors the firmware does not implement

Eric Biggers (1):
      fscrypt: Initialize ->ci_master_key before publication

Eric Dumazet (20):
      tcp: do not let tcp_collapse() drive sk_forward_alloc negative
      soreuseport: annotate data-races around reuse->socks[] and num_socks
      tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
      tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND
      calipso: do not charge request socket options to the listener
      bonding: fix slave_cnt leak on XDP enslave failure
      fou: gue: check IP version of held packets for direct IP encapsulation
      udp: do not use a cross-family sk_rx_dst in early demux
      net: remove skb->vlan_present
      net: gro: no longer use skb_vlan_tag_present()
      net: gro: compare skb->protocol in gro_list_prepare()
      inet: frags: bound the wmem charge of the socket completing a reassembly
      sit: charge ip_tunnel_prl_entry allocations to memcg
      ipv4: reserve one IP ID per segment for UDP GSO packets
      tcp: use the echoed source route in cookie_v4_check()
      ip6mr: clear skb->cb[] in reg_vif_xmit()
      tun: clear stale skb->protocol of NAPI frags skbs
      net: gro: do not undo remote checksum offload on merged packets
      net: wait for in-flight device unregistrations before netns dismantle
      tun: flush uc and mc addresses in TUNSETLINK

Eric Van Hensbergen (2):
      fs/9p: switch vfsmount to use v9fs_get_new_inode
      fs/9p: rework qid2ino logic

Erni Sri Satya Vennela (1):
      hv_netvsc: Stop PPI parsing on invalid metadata

Fabio M. De Francesco (1):
      fs/nfs: Replace kmap_atomic() with kmap_local_page() in dir.c

Fan Wu (1):
      media: marvell: mcam: stop DMA and cancel s_bh_work before freeing DMA buffers

Felix Fietkau (3):
      wifi: mt76: mt7915: unregister thermal cooling device on hwmon failure
      wifi: mt76: mt7915: guard firmware memory dump write on disabled memdump
      wifi: mt76: mt7915: clear wcid mask under mutex after RCU pointer clear

Felix Gu (1):
      phy: ingenic: fix unbalanced regulator disable in exit

Feng Ning (1):
      staging: media: atomisp: use array3_size() for overflow-safe allocation

Fernando Fernandez Mancera (2):
      netfilter: x_tables: check target name before accessing verdict
      devlink: region: fix snapshot id leak on kernel-allocated ids

Filipe Manana (8):
      btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
      btrfs: fix incomplete iteration over fs state when logging messages
      btrfs: fix off-by-one end offset check in report_setget_bounds()
      btrfs: defrag: fix check to see if next extent can be defragged too
      btrfs: fix xattr replace when multiple xattrs are packed in the same item
      btrfs: send: fix invalid access to inline extents in clone_range()
      btrfs: unfold transaction abort at __btrfs_update_delayed_inode()
      btrfs: fix delayed inode count leak after failure to delete inode ref

Filippo Falezza (1):
      wifi: ath10k: Stop unanswered temperature reads

Florian Fainelli (10):
      net: dsa: b53: Enable IGMP and MLD control packet CPU copies
      net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
      net: dsa: b53: Force flow control for BCM5301X CPU port(s)
      net: dsa: b53: restore the NSP IMP port 2 Gbps mode
      MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
      MIPS: SB1250: Validate and update IRQ affinity
      net: dsa: b53: initialize the jumbo frame size register offset
      net: dsa: b53: fix the SRAB grant timeout check
      net: dsa: b53: use the correct override register 2 Gbps bit
      net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365

Florian Westphal (2):
      netfilter: nft_ct: expectation timeouts are passed in milliseconds
      netfilter: nat: zero newrange before filling it in

Frederic Konrad (1):
      spi: cadence-quadspi: Fix race between DMA completion and transfer start

Fuad Tabba (2):
      irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
      irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure

Furong Xu (1):
      net: stmmac: Set dma_sync_size to zero for discarded frames

Gal Pressman (1):
      net/mlx5e: Release FIB event work flows before dropping RTNL

Gautam Menghani (4):
      KVM: PPC: Book3S HV: Ensure that calls to idr_alloc are synchronized
      KVM: PPC: Book3S HV: Take SRCU read lock around kvmppc_h_page_init() call
      KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
      KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work

Georgia Garcia (1):
      apparmor: fix profile leak when a policy load fails

Gerald Schaefer (1):
      s390/appldata: Fix error handling in appldata_generic_handler()

Gichoon Han (1):
      ALSA: usb-audio: Drop capture packets with bogus actual_length

Golla Nagendra (2):
      dmaengine: zynqmp_dma: Fix PM rollback on sw_desc_pool alloc failure
      dmaengine: zynqmp_dma: Free sw_desc_pool on desc_pool_v alloc failure

Greg Kroah-Hartman (2):
      mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()
      Linux 6.1.194

Gregory Price (Meta) (8):
      mm/mmzone: read the zoneref slot once in zonelist_zone()
      mm/page_alloc: detect zonelist rebuilds from memory hot-add
      mm/page_alloc: snapshot the preferred zone against shrink rebuilds
      mm/page_alloc: retry allocations that raced with a zonelist rebuild
      mm/hugetlb: retry the pool walk when the zonelist is rebuilt
      mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt
      mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()
      mm/page_alloc: don't undo another isolation in alloc_contig_range

Guanghui Yang (1):
      btrfs: roll back sprout setup after device add failure

Guanglei Zhu (1):
      tpm: eventlog: check the payload size before reading tag events

Guangshuo Li (7):
      gpio: mpc8xxx: Fix potential use-after-free of IRQ domain
      crypto: omap-des - fix crypto engine cleanup
      spi: fsl: unmap immr_spi_cs on remove
      spi: bcm63xx-hsspi: Disable runtime PM on remove
      gpio: brcmstb: fix UAF after IRQ domain setup failure
      misc: bcm-vk: fix DMA allocation memory leak
      iio: accel: kxsd9: Fix potential use-after-free on removal

Guenter Roeck (2):
      hwmon: (nct6775) Fix swapped temperature tolerance register writes
      hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE

Guicai Ma (2):
      KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()
      KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()

Guillaume Nault (2):
      ipv4: Convert ip_route_input_noref() to dscp_t.
      tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.

Guixiong Wei (1):
      KEYS: do not let an unmatched key decide the search result

Haifeng Xu (1):
      mm/memcontrol: fix typo in comment

Hamza Mahfooz (1):
      net: mana: report RX checksum offload for IPv6

Han Gao (1):
      riscv: efi: Map runtime MMIO with device attributes

Hangbin Liu (1):
      ipv6: sr: restruct ifdefines

Hannes Reinecke (1):
      nvme-tcp: sanitize request list handling

Hao Sun (2):
      bpf: Fix uninit read for non-fetch atomics on partially spilled slots
      bpf: Fix uninit read for helper mem args on partially spilled slots

Haobin Wu (1):
      9p: skip intermediate directory entry name copy in p9dirent_read()

Haotian Zhang (2):
      cpufreq: qcom-cpufreq-hw: fix device node refcount leak in phandle parsing
      ASoC: rockchip: fix device node reference leak in rk3288_hdmi_analog

Heng Qi (1):
      linux/dim: move useful macros to .h file

Henry Hu (2):
      ksmbd: fix iface_list use-after-free during server reset
      ksmbd: report IPv4 and IPv6 addresses independently in iface query

Henry Martin (3):
      sctp: fix skb_over_panic when adding addresses with a pending delete of another family
      ip6mr: prevent info-leak in ip6mr_cache_report()
      KEYS: Fix crash on big_key read

Honggang LI (1):
      RDMA/rxe: Fix out-of-range unsigned-to-signed conversion for RDMA message in 2GiB size

Hongjian Dai (1):
      spi: pic32-sqi: fail transfer when the BD ring is exhausted

Hongling Zeng (4):
      phy: ti-pipe3: Fix ignored clock enable return value in init
      phy: ti: pipe3: Fix clock resource leak on probe errors
      phy: ti-pipe3: Fix EPROBE_DEFER handling for clock resources
      phy: ti-pipe3: Fix clock leaks in init/exit error paths

Hui Peng (2):
      udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
      USB: serial: garmin_gps: validate packet data length in nat_receive()

Hui Su (3):
      sched/pelt: Fix u32 truncation of the PELT period count
      perf evsel: Restrict incremental open error unwind
      bpftool: Fix CPU IDs in per-CPU map output

Hungyu Lin (3):
      vfs: preserve subsecond timestamps at filesystem time limits
      tsacct: Keep task begin times stable across suspend
      timekeeping: Read getboottime64() offsets under the sequence counter

HyeongJun An (1):
      fs/adfs: bound directory entry name length in adfs_fplus_getnext()

Hyunjung Ko (1):
      tpm: flush timeout work outside buffer_mutex to avoid deadlock

Hyunwoo Kim (3):
      tcp: fix NULL pointer dereference when restarting a Fast Open listener
      tcp: do not coalesce segments after FIN
      rxrpc: Also unshare DATA/RESPONSE packets when paged frags are present

Ian Abbott (1):
      comedi: comedi_bond: Fix leak of opened device references

Ian Bridges (1):
      ksmbd: skip metadata-only opens in sharing checks

Ian Ray (1):
      mmc: sdhci-esdhc-imx: map unsupported driver type to Type B

Ian Rogers (2):
      perf test code-reading: Fix duplicate kernel maps and machine leak
      perf build: Clean libperf-gtk.so in 'make clean'

Ido Schimmel (1):
      ipv4: Unmask upper DSCP bits in input route lookup

Igor Opaniuk (1):
      net: qrtr: ns: keep notifying local servers after a failed send

Igor Velkov (4):
      mmc: meson-gx: report busy from DAT0 alone
      mmc: meson-gx: honour the busy timeout for R1b commands
      mmc: meson-gx: report the longest busy wait the controller can do
      mmc: meson-gx: name the limit of the CMD_CFG timeout field

Ihor Urazov (1):
      usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14

Imre Kaloz (2):
      scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts
      net: marvell: prestera: disable port before changing its MAC mode

Ivan Verbovoy (1):
      Input: da7280 - do not advertise FF_GAIN

Jacob Moroni (1):
      RDMA/core: Clear driver_udata before destroying objects in rdma_core

Jaewon Jung (1):
      tracing: Avoid undefined shifts for zero histogram map size

Jaeyeong Lee (1):
      net/tls: serialize context removal in tls_device_down()

Jakub Kicinski (7):
      eth: bnxt: don't leak buffers when XDP agg buffer allocation fails
      ixgbe: use new queue try_stop/try_wake macros
      bnxt: use new queue try_stop/try_wake macros
      net: piggy back on the memory barrier in bql when waking queues
      eth: bnxt: fix the wake condition
      eth: ixgbe: fix the wake condition
      net: phylink: fix sphinx complaint about invalid literal

Jamal Hadi Salim (4):
      net/sched: sch_teql: reject qdiscs from another network namespace
      net/sched: act_ife: encode configured zero metadata values
      net/sched: act_ife: require a full Ethernet header on egress
      net/sched: codel: bound the dropping loop per dequeue call

James Hilliard (5):
      ptp: drain virtual clock sysfs operations before unregistering children
      ptp: unwind partially completed virtual clock creation
      ptp: vclock: propagate physical clock sampling errors
      ptp: vclock: serialize extended samples with counter updates
      xsk: freeze deferred pool teardown without blocking unregister

Jan Beulich (1):
      Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()

Jan Kara (1):
      udf: validate VAT inode size for old VAT format

Jan Remes (1):
      iio: light: tsl2591: don't divide by zero

Jarkko Sakkinen (4):
      KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
      KEYS: Verify the key identity in __key_unlink_begin
      KEYS: Fix asym key overflow in keyctl_pkey_verify()
      KEYS: trusted: Update static calls before init

Jay Vadayath (1):
      dm-raid: bound array_position before indexing failed_devices

Jean-Baptiste Maneyrol (1):
      iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change

Jean-Paul Sergent (1):
      net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Jeff Johnson (1):
      Revert "wifi: ath10k: Stop unanswered temperature reads"

Jens Axboe (2):
      io_uring: enable toggle of iowait usage when waiting on CQEs
      net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

Jeongjun Park (1):
      ptp: prevent possible ABBA deadlock in ptp_clock_freerun()

Jerome Brunet (1):
      ASoC: meson: axg-fifo: request the irq with the clock enabled

Jerome Mohm (1):
      vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore

Jia Jia (2):
      scsi: target: Validate REGISTER AND MOVE TransportID length
      vhost-scsi: preserve event ordering

Jiabin Deng (1):
      net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported

Jiahao Xu (1):
      net: usb: cdc_ncm: don't underflow the NDP room check

Jiale Yao (7):
      RDMA/mlx4: Do not allow the user to write to the clock page
      misc: ibmvmc: initialize HMC state before device registration
      iio: gyro: bmg160: reject duplicate event disable
      iio: imu: kmx61: reject duplicate event disable
      usb: cdns3: report endpoint reset timeout
      powerpc/eeh: NUL-terminate force recovery input
      s390/dcssblk: Initialize device semaphore before sysfs registration

Jiaming Fan (2):
      drm/radeon: only unregister the ATPX handler if we registered it
      drm/amdgpu: only unregister the ATPX handler if we registered it

Jianqiang Zou (1):
      fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()

Jiapeng Chong (1):
      ipv6: ICMPV6: Use swap() instead of open coding it

Jiayuan Chen (3):
      mm/memcontrol: fix data-race on reading jiffies_64
      veth: clear rx queue hint in veth_xmit
      ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check

Jingbo Xu (1):
      fuse: don't bump attr_version for async direct read completion

Jiri Slaby (SUSE) (1):
      tty: fix misapplied compat_ptr() in tty_compat_ioctl()

Jiwoo Kim (1):
      ksmbd: pin parent dentries in SMB2 CREATE ACL path

Joas Antonio dos Santos (5):
      netfilter: nf_conntrack_sip: fix OOB read in ct_sip_parse_transport()
      openvswitch: advance by the real header length in get_ipv6_ext_hdrs()
      gtp: free the skb after handling an echo response
      Bluetooth: hci_qca: clear qca_memdump when discarding dump packets
      mac802154: llsec: reject secured frames with security level 0

Johan Hovold (10):
      driver core: take parent lock on deferred probe
      USB: serial: garmin_gps: fix deadlock on reset request
      USB: serial: upd78f0730: fix NULL-deref on hangup
      USB: serial: io_edgeport: fix NULL-deref on early status
      USB: serial: io_edgeport: fix potential close() use-after-free
      USB: serial: io_edgeport: fix potential NULL-deref at open
      USB: serial: io_edgeport: move initial termios update to open()
      USB: serial: io_edgeport: fix potential fifo corruption
      USB: serial: io_edgeport: fix potential use-after-free on disconnect
      USB: serial: io_edgeport: serialise MCR accesses

Johannes Berg (4):
      wifi: mac80211: fix IEEE80211_TX_CTL_REQ_TX_STATUS mixup
      wifi: nl80211: reject zero RNR/MBSSID elements
      wifi: mac80211: limit injected HT/VHT MCSes
      wifi: mac80211: fix mbssid/rnr allocation in beacon data

Johannes Weiner (1):
      mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES

John Johansen (2):
      apparmor: fix check SCTP bind, and connect permission checks
      apparmor: advertise that sctp is being mediated

Jose Fernandez (Anthropic) (1):
      mm/filemap: stop fault-around when the walk steps back

Josef Bacik (42):
      nvmet-tcp: limit the connections accepted per work run
      mm/hugetlb: fix use-after-free of a new anon folio
      mm/hugetlb: don't clear the resv_map of a VMA whose lock is held
      mm/userfaultfd: wake all waiters on unregister
      bpf: Use the frame mem type in devmap egress XDP
      bpf: Reject sleepable programs for task_vma iterator
      bpf: Look at all 64 bits of a BPF_JSET mask on 32-bit
      bpf: Read the probe of a perf event under event_mutex
      bpf: Assume no bounds for buffers behind a tail call
      bpf: Assume no bounds for a writable tp with tail calls
      bpf: Keep the symbols of a program until it has ended
      bpf, cpumap: Hold the device of frames in the queue
      blk-cgroup: don't free a blkg with its punt work queued
      blk-iolatency: flush enable_work after going offline
      blk-throttle: pass the I/O counts of a dead group on
      blk-throttle: make blkio.reset_stats reset I/O counts
      blk-mq: exit the hctxs of a queue under tag_list_lock
      drbd: stop the start_resync timer of a dying device
      mm/memory_hotplug: resize zones under their seqlock
      mm/page_alloc: keep the pagesets of an empty zone
      comedi: addi_apci_1500: fix clearing of the gate enable
      comedi: ni_660x: don't poll without a DMA channel
      comedi: ni_tio: Fix overflow of the clock period
      comedi: vmk80xx: report failed transfers of the K8061
      iio: addac: ad74413r: fix the values of set_multiple
      iio: hid-sensors: fix a division by zero
      serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
      serial: samsung: don't leak the tty on an RX IRQ
      serial: samsung: put the previous baud clock
      USB: serial: oti6858: fix the teardown order in close
      w1: don't hold list_mutex while a slave is torn down
      w1: ds2482: set the strong pull-up with its byte
      w1: ds2805: use the bus mutex to talk on the bus
      w1: ds28e04: use the bus mutex to talk on the bus
      w1: netlink: drop the slave after the bus is unlocked
      w1: remove the master's files before taking its locks
      w1: use the bus mutex for the "rw" file
      w1: w1_therm: leave the slaves of other families alone
      mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone
      misc: vmw_vmci: wait for callbacks in event unsubscribe
      serial: rda: free the interrupt on shutdown
      w1: w1_therm: lock the list of slaves for the bulk read

Josef Schlehofer (1):
      dm-crypt: defer async write submission to write thread

Joseph Qi (2):
      smb: client: hold the inode across cifs_oplock_break()
      smb: client: skip NULL channel in __cifs_put_smb_ses()

Joshua Horne (1):
      drm/amd/pm: send smu8 sclk level indices, not the level mask

Ju Nan (1):
      pinctrl: stm32: Fix the unit of the hwspinlock timeout

Juan Agustin Niccolini (1):
      tcp: Fix the SO_REUSEPORT bind cache admitting a conflicting socket

Juan Parrado (1):
      Input: xpad - add support to Hori Real Arcade Pro 4

Jude Gyimah (1):
      ALSA: aw2-alsa: select SND_PCM

Julian Anastasov (2):
      ipvs: read flags and seqs in master atomically
      ipvs: honor the overload state and do not enter it forever

Julian Braha (1):
      firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n

Julius Bairaktaris (1):
      ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer

Jun Yang (1):
      net: bridge: use one headroom snapshot for ND replies

Junyoung Jang (2):
      igmp: use the joined device when leaving a multicast group
      fuse: skip dcache instantiation for readdirplus names with embedded NUL

Jérémy Jean (4):
      apparmor: check connect permission for SCTP
      crypto: essiv - fix use-after-free in AEAD path
      crypto: caam - reject overlong RSA CRT parameters
      ovl: reject different lower idmaps on the same fs

Kai Vehmanen (1):
      ALSA: hda: intel: Release i915 power also when delayed probe fails

Kalpesh Solanki (1):
      tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK

Karl Mehltretter (7):
      ocfs2/cluster: hold a reference on the heartbeat thread
      clk: mediatek: reset: Fix device registration kernel-doc
      ARM: 9486/1: set !LPAE MAX_PHYSMEM_BITS to 32 and remove supersection mappings
      iio: trigger: Return an error when the trigger has no free irq
      mtd: core: avoid double-free of OTP NVMEM device
      parisc: Fix register corruption in 32-bit dynamic ftrace
      parisc: irq: Trace hardirq state in do_cpu_irq_mask()

Kavitha Daula (1):
      xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()

Kees Cook (1):
      seq_buf: Do not print an empty line from an overflowed seq_buf_do_printk()

Kevin Dewald (2):
      Bluetooth: hci_event: Clear explicit connect state on LE connection
      Bluetooth: hci_event: Fix LE link drop on remote features command status

Kim Wooseok (2):
      wifi: rtl8xxxu: unwind incomplete receive startup
      wifi: rtl8xxxu: preserve RX requests across recoverable transfer errors

Kirtikumar Anandrao Ramchandani (1):
      dm cache: validate the discard block size before narrowing

Koichiro Den (1):
      dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Konrad Dybcio (2):
      interconnect: qcom: icc-rpm: Handle icc_link_create() failures
      interconnect: qcom: use 64-bit SMD RPM bus votes

Kordian Chmielewski (7):
      net: bcm4908_enet: fix the TX ring wrap
      net: bcm4908_enet: drop a TX frame whose DMA mapping failed
      net: bcm4908_enet: release the TX ring on stop
      net: bcm4908_enet: unmap the buffer of a dropped RX frame
      net: bcm4908_enet: unmap RX buffers on stop with their mapped size
      net: bcm4908_enet: publish the buffer address before OWN
      net: bcm4908_enet: order the TX ring index accesses

Krystian Kaniewski (3):
      Bluetooth: hci_sysfs: Fix NULL pointer dereference in device_del()
      usb: gadget: u_serial: pin ports while TTYs are installed
      xarray: fix index jumping backwards in xas_find()

Kunhai Dai (1):
      blk-iocost: publish hweights as one atomic value

Kunihiko Hayashi (1):
      reset: scmi: Set the device for the reset controller

Kuniyuki Iwashima (10):
      ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
      af_unix: Remove gc_in_progress check in unix_peek_fpl().
      tcp: Pass req->rsk_listener to inet_csk_reqsk_queue_drop() in tcp_check_req().
      tcp: Do not allow buggy transitions between ehash and lhash2.
      tcp: Set unhashed_state in inet_twsk_hashdance_schedule().
      ipv6: Remove IPV6_ADDRFORM.
      tcp: Don't clear saddr before ->put_port().
      ipv6: Prevent rt6_insert_exception() for dying fib6_info.
      ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.
      ipv6: Flush exception route while replacing nexthop.

Kyle Pepper (1):
      Bluetooth: reject invalid LE supervision timeout relationships

Kyle Zeng (12):
      tcp: wait for TIME_WAIT teardown before freeing per-netns ehash
      ip6mr: Serialize multicast router socket ownership
      net: protect negative destination advice with RCU
      net: require a full socket in sock_confirm_neigh()
      ipvlan: make outbound skb headers writable
      udp: check frag_list IP family before using skb_segment_list()
      tcp: avoid double destroy in tcp_abort() of an unaccepted child
      macsec: reject frames that decapsulate into runt Ethernet frames
      net/rds: Do not unpin a page after a failed atomic pin
      mptcp: reject DATA_ACKs against a reversed send interval
      ipv4: keep XFRM headers out of corked skb lengths
      sctp: avoid requeueing pending control chunks

Kyrylo Biryuk (2):
      dm zoned: back off when reclaim cannot make progress
      dm zoned: do not reclaim a random zone into another random zone

Lance Yang (2):
      mm/ksm: fix userfaultfd protection during merge and unmerge
      khugepaged: fix readahead lock inversion in collapse_file()

Laveesh Bansal (1):
      netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()

Leon Hwang (1):
      bpftool: Compute map size of light skeletons at runtime

Leon Romanovsky (1):
      RDMA/irdma: Preserve fast-registration IOVA on 32-bit

Li RongQing (2):
      team: fix promisc/allmulti leak in team_port_add error path
      cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

LiangCheng Wang (1):
      ASoC: max98090: keep the MIC boost across mic input power-up

Lianjie Wang (2):
      gpio: virtio: bound the line names block by its configured size
      gpio: virtio: compute the line names size in a size_t

Lifeng Zheng (1):
      cpufreq: Return -EOPNOTSUPP if no policy supports boost

Linfeng Sun (4):
      vhost: reject invalid IOTLB update permissions
      vhost-scsi: validate event queue descriptor direction
      vhost-scsi: reject delayed virtqueue setup
      vhost: reject backend enable without a kick file

Lingbo Kong (2):
      wifi: ath11k: fix ack signal strength calculation
      wifi: ath11k: modify the calculation of the average signal strength in station mode

Linkui Xiao (1):
      net: bridge: netlink: do not clear the vlan info dump error

Linmao Li (1):
      crypto: mxs-dcp - handle zero-length skcipher requests

Linus Walleij (13):
      dmaengine: ste_dma40: Fix physical cyclic capability
      dmaengine: ste_dma40: Fix cyclic transfer residue
      dmaengine: ste_dma40: Recover coalesced cyclic callbacks
      dmaengine: ste_dma40: Fix failed start cleanup
      dmaengine: ste_dma40: Fix LCLA allocation order
      dmaengine: ste_dma40: Validate DMA specifier length
      dmaengine: ste_dma40: Reject direction changes after allocation
      dmaengine: ste_dma40: Fix logical channel bounds check
      dmaengine: ste_dma40: Fix event group bounds
      dmaengine: ste_dma40: Fix V4B event group mapping
      dmaengine: ste_dma40: Validate fixed physical channel indexes
      dmaengine: ste_dma40: Validate memcpy configuration
      dmaengine: ste_dma40: Preserve the LCPA I/O address space

Liu Chao (1):
      Input: goodix - reject a bak_ref length that cannot hold the checksum

Liu Dalin (1):
      rtc: ftrtc010: use devm clock APIs to fix use-after-disable in remove

Lorenzo Bianconi (4):
      net: stmmac: drop split frames on AF_XDP zero-copy RX
      net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
      net: stmmac: fix TX coalesce race and div-by-zero in XDP/legacy path
      netfilter: flowtable: reset transport header after nf_flow_encap_pop()

Luiz Augusto von Dentz (15):
      Bluetooth: Fix not updating of hdev->commands[] after reset
      Bluetooth: L2CAP: Fix corrupted list in hci_chan_del
      Bluetooth: mgmt: Fix read_index_list() buffer overflow
      Bluetooth: hci_core: Take req_sync lock in hci_power_on()
      Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()
      Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_sync()
      Bluetooth: SMP: Check smp_data before using SMP_DEV()
      Bluetooth: SMP: Don't create the BR/EDR channel while unregistered
      Bluetooth: mgmt: Reject zero multi advertising rotation duration
      Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp()
      Bluetooth: mgmt: Fix mesh transmission locking and lifetime
      Bluetooth: MSFT: Protect the event prefix with hdev->lock
      Bluetooth: hci_core: Hold hdev->lock when removing advertisement monitors
      Bluetooth: MSFT: Free the response of the monitor commands
      Bluetooth: hci_core: Don't fail removing a monitor unknown to the controller

Luiz Capitulino (Red Hat) (1):
      powerpc/watchdog: disable watchdog when watchdog_thresh=0

Maarten Lankhorst (1):
      mm/page_counter: move calculating protection values to page_counter

Mahe Tardy (1):
      libbpf: fix log level propagation for light skeleton loaders

Mani Tofigh (2):
      eventpoll: wake the next waiter when a woken waiter is killed
      nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Manuel Ebner (1):
      docs, kprobes: Fix bracket

Marc Zyngier (1):
      KVM: arm64: vgic: Stop the target vcpu when disabling LPIs

Marcel Hofmann (1):
      remoteproc: imx_rproc: Allow mappings ending at region boundary

Marek Szyprowski (2):
      dma-coherent: serialize reserved memory pool initialization
      dma: swiotlb: Serialize restricted DMA pool initialization

Mario Limonciello (1):
      drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence

Mario Peter (1):
      driver core: take parent lock in async device attach

Mark Bloch (1):
      net/mlx5: Lag, free steering resources on LAG destroy failure

Mark Bundschuh (1):
      dm: fix infinite loop in dm_blk_do_report_zones()

Martin Fuzzey (1):
      serial: sc16is7xx: fix data corruption due to unexpected xon/xoff

Martyn Welch (1):
      gpio: mpc8xxx: Add wake on GPIO support

Masami Hiramatsu (Google) (10):
      tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
      kprobes: Adopt guard() and scoped_guard()
      kprobes: Fix error return and slot leak in __register_kprobe()
      kprobes: Validate re-registration earlier in register_kretprobe()
      kprobes: Switch ftrace ops when adding probe with post_handler
      tracing/probes: Check enabled and busy state before unlinking sibling probes
      tracing/probes: Enable newly appended probe when target event is enabled
      tracing/probes: Fix user-space dereference string array store type
      tracing/probes: Reject array count on non-dereference string sources
      tracing/filters: Check for missing operand after operator in parse_pred()

Matt Turner (1):
      vgacon: Fall back to the dummy console if mapping VGA memory fails

Matthew Whitehead (1):
      scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Matthias Goergens (1):
      udf: check the unallocated space table when it is loaded

Maxime Bélair (2):
      apparmor: fix table_size() integer overflow on 32 bit
      apparmor: convert duplicated dfa transitions to match_char()

Maximilian Czirr (1):
      iio: hid-sensor: Fix scale for magnetic north heading

Maíra Canal (4):
      drm/vc4: Check for a validated shader before reading its thread mode
      drm/vc4: Clear the slice caches before resetting a stalled GPU
      drm/vc4: Fix off-by-one in the shader record BO handle check
      drm/vc4: Start shader code at varying offsets in its BO

Mehmet Fide (2):
      wifi: ath9k_htc: start ANI when an AP interface begins to beacon
      wifi: ath9k_htc: do not start ANI before the first channel is set

Melissa Wen (2):
      drm/amd/display: declare amdgpu_dm_atomic_state_template as an event class
      drm/amd/display: copy function name into dcn_fpu trace event

Miaoqing Pan (1):
      wifi: ath11k: fix NULL dereference in ahb remove when QMI init incomplete

Michail Andreas Michalopoulos (1):
      ksmbd: sign the last response of a compound that ends early

Michal Suchanek (1):
      powerpc/boot: Fix build with gcc 15

Michał Kopeć (1):
      ALSA: hda/core: Stop capability walk on empty capability header

Mike Christie (2):
      kernel: Make io_thread and kthread bit fields
      fork/vm: Move common PF_IO_WORKER behavior to new flag

Mike Snitzer (3):
      pNFS/flexfiles: honor FF_FLAGS_NO_IO_THRU_MDS over the mdsthreshold hint
      pNFS/flexfiles: don't read through MDS when previous layout forbid it
      pNFS/flexfiles: don't reset to MDS for v4 error when previous layout forbid it

Miklos Szeredi (1):
      fuse: limit name size in listxattr

Mikulas Patocka (9):
      dm-sysfs: fix misbehavior if kobject_init_and_add fails
      dm persistent data: test return value of node_copy
      dm persistent data: don't ignore writeback errors
      dm persistent data: don't leak bufio buffer if find_leaf fails
      dm-cache: fix NULL pointer dereference on open failure
      dm-cache: fix ending a cursor that never began
      dm-integrity: don't attempt to commit journal on disabled device
      dm-thin: fix leak if __set_snapshot_details fails
      dm-thin: fix parsing of feature arguments

Milan P. Gandhi (1):
      scsi: mpi3mr: Validate reply frame size bounds

Ming-Hung Tsai (1):
      dm: fix use-after-free when dm_get_device() widens the open mode

Mohammed EL Kadiri (1):
      keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP

Mostafa Saleh (1):
      iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs

Myeonghun Pak (3):
      serial: sh-sci: Unregister UART on sysfs setup failure
      ASoC: rt5645: Shut down the button timer on removal
      memory: tegra: Shut down Tegra210 EMC timers before teardown

Namhyung Kim (2):
      perf symbol: Fix symbol loading from libbfd
      perf symbol: Add missing symsrc__destroy() for libbfd

Namjae Jeon (2):
      ksmbd: disconnect on invalid encryption transform flags
      ksmbd: return complete and aligned stream information

Nanzhe Zhao (1):
      f2fs: read i_size once in f2fs_vm_page_mkwrite

Nathan Chancellor (5):
      qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
      powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()
      net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
      mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
      rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()

NeilBrown (1):
      llist: add interface to check if a node is on a list.

Nguyen Dinh Phi (1):
      vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT

Nicolai Buchwitz (5):
      net: bcmgenet: keep DIM from getting stuck after close or suspend
      net: bcmgenet: accumulate the DIM packet and byte counters
      net: bcmgenet: reset the Rx discard count with the ring
      net: systemport: restart DIM from the default profile on start
      net: systemport: accumulate the DIM packet and byte counters

Nicolin Chen (1):
      iommu/arm-smmu-v3: Don't rb_erase() a never-inserted stream node

Nikhil Gautam (1):
      iio: atlas-ezo: Fix humidity channel read support

Niklas Cassel (11):
      null_blk: fix opening closed zones at the active zone limit
      null_blk: don't finish zones to set them read-only or offline
      ata: libata-scsi: fix MODE SELECT handling of data after the mode page
      ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
      ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length
      scsi: scsi_debug: Avoid 32-bit overflow in WRITE SCATTERED offsets
      scsi: scsi_debug: Enforce physical block alignment of zoned writes
      scsi: scsi_debug: Report the residual of a write
      scsi: scsi_debug: Do not write a partial physical block to a zoned device
      scsi: scsi_debug: Advance the write pointer over the data written
      ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT

Nikola Z. Ivanov (1):
      team: Add matching error label for failed action

Ofri Zangi (1):
      tls: fix async encryption race on weakly ordered architectures

Oleg Keri (1):
      soundwire: qcom: disable the interrupt before gating the clock

Olivier Kaloudoff (1):
      usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)

Olivier Louvignes (1):
      mmc: jz4740: Remove the host before resetting the controller

Omar Ramadan (1):
      amt: tear down every amt device on an unregistering lower

Ovidiu Panait (1):
      net: stmmac: Track the TX DMA threshold per queue

Pablo Mazzini (1):
      hwmon: (sy7636a) fix negative temperatures

Pablo Neira Ayuso (2):
      netfilter: nft_ct: move custom expectation support to helper
      netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload

Paolo Abeni (1):
      gtp: hold RCU in gtp_genl_send_echo_req()

Paul Sajna (1):
      arm64: dts: qcom: sdm845-lg: fix sdcard pinctrl nodes

Pauli Virtanen (3):
      Bluetooth: hci_sync: fix mesh adv timeout units
      Bluetooth: L2CAP: take chan->lock for l2cap_chan_add/ready/del
      Bluetooth: L2CAP: hold l2cap_conn::lock in l2cap_connect_cfm()

Paulo Alcantara (3):
      smb: client: reclaim credits for decrypted reads with no matching mid
      smb: client: don't block dying tasks waiting for writeback on close
      smb: client: flush deferred handles of other names before a hard link open

Pavan Chebbi (2):
      tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported
      tg3: Skip management FW version when APE firmware is not ready

Pei Xiao (1):
      usb: dwc3: gadget: Fix use-after-free in dwc3_gadget_free_endpoints due to race condition

Pengpeng Hou (6):
      irqchip/sifive-plic: Avoid signed shift in interrupt enable mask
      drm/bridge: sii902x: validate I2S data lane values
      ASoC: sta32x: make power restoration transactional
      clk: s2mps11: Propagate OF provider registration failures
      ASoC: rt1015: make control calibration failures observable
      irqchip/mst-intc: Validate the DT interrupt range

Perry Yuan (1):
      drm/amdkfd: check CRIU SVM priv data bounds before allocating

Peter Ujfalusi (2):
      ASoC: SOF: Add helper macro to be used to get an IPC ops
      ASoC: SOF: control: Extend the optionality of IPC ops to IPC as well

Peter Zijlstra (2):
      locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
      locking/osq: Fix unlink queue corruption

Phat Dinh (1):
      perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit

Phil Sutter (1):
      netfilter: nfnetlink: Fix for interrupted hook dumps

Pooyan Azad (1):
      zram: fix short reads from block_state

Praneeth Balasubramanian (1):
      scsi: target: iscsi: Check for existing sessions only after authentication

Prathamesh Deshpande (1):
      net/mlx5e: IPoIB, Fix QPN lookup race

Puranjay Mohan (1):
      bpf: Look at frame 0 when telling async callback entries apart

Qing Ming (1):
      dlm: validate node weights before building member array

Qu Wenruo (1):
      btrfs: do not utilize goto to implement delayed inode ref deletion

Quanye Yang (1):
      RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq

Radhey Shyam Pandey (2):
      usb: dwc3: xilinx: fix system suspend and resume PHY handling
      usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths

Rafael J. Wysocki (11):
      ACPI: glue: Reduce debug noise from acpi_device_notify()
      ACPI: glue: Rework the success message in acpi_device_notify()
      ACPI: glue: Carry out companion lookup under bus_type_sem
      ACPI: glue: Rearrange acpi_bind_one() to avoid breakage
      PM: runtime: Update last_busy in rpm_resume() for active devices
      cpufreq: intel_pstate: Clear last written P-state value on suspend
      cpufreq: Cache post-resolution target frequency in __resolve_freq()
      cpufreq: Improve suspend-resume synchronization
      cpufreq: Fix updates of cached resolved frequency and index
      ACPI: PM: Avoid initializing power management for absent devices
      cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()

Rafał Miłecki (1):
      net: broadcom: bcm4908_enet: use build_skb()

Randy Dunlap (1):
      chardev: GPIO common access methods: repair non-kernel-doc comment

Ricardo Neri (1):
      hwmon: (coretemp) Return -ENODATA for invalid temperature readings

Richard Fitzgerald (2):
      firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
      ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()

Ridong Chen (1):
      mm/page_counter: avoid integer overflow in effective_protection()

Rishabh Jain (1):
      usb: pci-quirks: always assert xHCI OS ownership

Rishikesh Jethwani (2):
      tls: keep TX and RX hardware offload on the same device
      tls: only install push_pending_record for a TX context

Rob Herring (Arm) (1):
      regulator: qcom_spmi: Drop unnecessary of_find_property() call

Roland Dreier (1):
      firmware: arm_scmi: Protect xfer->async_done with xfer->lock

Rosen Penev (6):
      spi: acpi: only look up the IRQ of confirmed SPI devices
      MIPS: Avoid dead code/data elimination when using recordmcount
      net: phy: marvell: keep WOL_EIE across interrupt reconfiguration
      gpio: mvebu: name regmaps to fix debugfs collisions
      gpio: mvebu: validate ngpios before use
      hwmon: (dell-smm) Reject out-of-range pwm values

Ruben Wauters (1):
      drm/gud: fix potential divide error due to optimisation

Runyu Xiao (1):
      mmc: omap: synchronize clock timer before disabling fclk

Rupesh Majhi (1):
      hwmon: (aht10) Fix update_interval overflow on 64-bit

Russell King (Oracle) (4):
      net: sfp: add support for setting signalling rate
      net: phylink: provide phylink_pcs_config() and phylink_pcs_link_up()
      net: phylink: add PCS negotiation mode
      net: prestera: update PCS driver to use neg_mode

Ryan Leung (1):
      wifi: mt76: fix wcid->pktid corruption in mt76_wcid_cleanup()

Sahaj Chaudhari (2):
      spi: omap2-mcspi: handle DMA setup failures
      gpio: davinci: use controller-specific MMIO for BINTEN

Salman Alghamdi (1):
      staging: rtl8723bs: rtw_mlme: add bounds checks before ie_length subtraction

Sandipan Das (3):
      perf/x86/amd/uncore: Move discovery and registration
      perf/x86/amd/uncore: Avoid context migration from non-owners
      perf/x86/amd/uncore: Avoid PMU registration if counters are unavailable

Sasha Levin (8):
      bpf: Drop inet_conn_established from lsm sleepable hooks
      Revert "SUNRPC: svcauth_gss: enforce krb5 token minimum length"
      Revert "SUNRPC: Convert unwrap_priv_data() to use xdr_stream"
      ACPI: scan: Print the offline failure message in acpi_bus_offline()
      ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()
      selftests/proc: proc-pid-vm: fix unused variable warning on non-x86
      selftests: net: reuseport_bpf_numa: include stdbool.h
      selftests: drivers/s390x: Select uvdevice tests using the target architecture

Sean Anderson (1):
      usb: dwc3: Always deassert xilinx resets

Sean Christopherson (2):
      x86/cpuid: Mark CPUID function 0x23 as being indexed
      KVM: VMX: Formally define KVM's "0xdead" exit reason used for failed VM-Enter

Sebastian Reichel (1):
      spi: Fix runtime PM imbalance on pump transfer message error

Sechang Lim (1):
      bpf, sockmap: Clear the redirect target after the stream parser runs

Seiji Nishikawa (1):
      sched/core: Do not touch SMT siblings that have not joined the core yet

Sergei Nizovtsev (1):
      ALSA: caiaq: Kill EP1 URB before unregistering the input device

Serhat Kumral (1):
      RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler

SeungUk Nam (1):
      dmaengine: idxd: Free the minor number when cdev setup fails

Shakeel Butt (3):
      kernfs: fix up the unlocked attribute reads on the creation paths
      kernfs: don't repeat or skip an entry when readdir resumes
      kernfs: avoid READ_ONCE() on a kgid_t in kernfs_new_node()

Shao Mingyin (11):
      scsi: rdac: Keep the error status when controller lookup fails
      nvme-auth: use the parsed offset for the DH-CHAP key
      nvme-loop: release the target request when SG setup fails
      nvme-tcp: require the R2T offset to match the data sent
      nvmet-fc: reject duplicate queue IDs on Create Connection
      nvmet-tcp: only wait for in-capsule data for inline SGLs
      nvmet: handle short reads and writes in the file backend
      nvmet: use overflow-safe range checks in the file backend
      nvmet: zns: return the namespace lookup error for Identify
      scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
      scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()

Shashank Mohan Jain (5):
      bitmap: bitmap_parse(): reject non-hex character before 8 digits
      bitmap: bitmap_parselist(): reject trailing characters after group size
      bitmap: bitmap_parselist(): don't wrap around on a huge group size
      iio: magnetometer: mmc35240: leave cache-only mode before the cache sync
      errseq: don't let errseq_check_and_advance() hide later errors

Shashikirana H K (1):
      HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()

Shaurya Rane (1):
      Bluetooth: L2CAP: Fix use-after-free in l2cap_unregister_user

Shawn Lin (1):
      phy: rockchip: snps-pcie3: Raise the SRAM init timeout

Shihuang Liu (1):
      net: sock_reuseport: Check program type on the migration path

Shravya KN (1):
      tg3: Fix heap overflow in unbuffered NVRAM write path

Shrikanth Hegde (2):
      powerpc/ftrace: Don't restore r13 during ftrace_regs_caller
      PPC32: Fix hard_irq_disable to follow tracing and lockdep state

Shuai Liu (1):
      xfrm: interface: drop non-IP packets before pskb_inet_may_pull()

Shuai Zhang (1):
      Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping

Shubham Antil (1):
      xfrm: zero-initialise km_event in the replay-notify path

Shyam Sundar S K (1):
      platform/x86/amd/pmc: clear devm-managed pointers on remove to prevent stale reuse

Sinan Polat (1):
      dm-integrity: don't recalculate with HMAC because of a dirty bitmap

Sinan Turunc (2):
      ALSA: ua101: Bound packet copies by the PCM buffer size
      KEYS: serialise key instantiation against keyctl_chown_key()

Sonali Pradhan (1):
      usb: gadget: f_midi: fix UAF race during IN request handling

Srinivas Pandruvada (8):
      iio: hid-sensors: fix fractional part for unit exponents -7 and -8
      HID: sensor-hub: Synchronize callback removal with raw events
      HID: sensor: custom: Set owner for misc device
      HID: sensor: custom: Disable sensor before hub close on removal
      HID: sensor: custom: Fix state lifetime during removal
      HID: sensor: custom: Serialize misc device reads
      HID: sensor: custom: Register enable attribute after misc device
      HID: sensor-hub: Remove clients before stopping hardware

Stanislav Aleksandrov (3):
      hwmon: (max31760) Fix the local temperature limit registers
      hwmon: (max31760) Leave standby mode at probe
      hwmon: (max31760) Report 0 RPM before the first fan speed measurement

Stanley Jhu (1):
      scsi: ufs: bsg: Complete the job on error

Stefan Ghetu (2):
      ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
      ASoC: fsl_easrc: fix context ownership on repeated hw_params

Stefan Haberland (3):
      s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
      s390/dasd: Don't trust userspace-supplied result field in format check
      s390/dasd: Re-initialize RCD buffer with "V1.0" before every start

Steffen A. Mork (1):
      fbdev: fm2fb: Fix iomem access

Steven Rostedt (1):
      tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc

Su Hui (1):
      fs/stat.c: avoid harmless garbage value problem in vfs_statx_path()

Sudeep Holla (3):
      ACPI: PCC: Free channel on OpRegion deactivation
      hwmon: (scmi) Check channel config allocation
      firmware: arm_scmi: Unregister notifier on enable failure

Sumit Gupta (1):
      cpufreq: CPPC: Set CPPC Enable register in cpu_init()

Sung Byeongchan (1):
      ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR

Suyuan Wang (2):
      ALSA: firewire-lib: Abort the FCP transaction on a bus reset
      ALSA: fireworks: Abort the transaction on a bus reset

Svyatoslav Nikolenko (1):
      net: e1000: fix warning in iounmap on probe failure

Takahiro Kuwano (1):
      mtd: spi-nor: spansion: Remove s25fs256s0

Takashi Iwai (10):
      ALSA: usb-audio: Fix UAC2 mixer unit request handling
      ALSA: hda: Use linked list for jack table
      ALSA: hda: Don't free card at probe error in vga_switcheroo handler
      tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path
      Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
      ALSA: pcm: Use automatic cleanup of kfree()
      ALSA: pcm: Use CLASS() for fdget()/fdput()
      ALSA: pcm: Use guard() for locking
      ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()
      ALSA: oss: Fix deadlock at unregistering (again)

Tal Zussman (3):
      btrfs: drop the extent maps of the written part of a failed ordered extent
      btrfs: update the inode item when removing a free space inode
      ceph: wait for pending fscache write in write_folio_nounlock()

Tapio Reijonen (2):
      gpio: pcf857x: implement get_direction()
      net: dsa: microchip: initialize the IRQ access mutex

Theodor Arsenij Larionov Trichkine (3):
      net: use the full socket in sk_mc_loop()
      fou: reserve headroom before pushing the encap header
      ipvs: ftp: skip conntrack templates in ip_vs_ftp_out

Thinh Nguyen (8):
      usb: dwc3: gadget: Clear delayed stop on End Transfer completion
      usb: dwc3: gadget: Recover from End Transfer timeout
      usb: dwc3: gadget: Reject requests to a disabled endpoint
      usb: dwc3: gadget: Reset endpoint flags on controller start
      usb: dwc3: gadget: Track a timed out End Transfer
      usb: dwc3: gadget: Reinitiate stream for all host NoStream behavior
      usb: dwc3: gadget: Issue no-op Start Transfer only for stream endpoints
      usb: dwc3: gadget: Wait for End Transfer completion on ep disable

Thomas Fourier (1):
      btrfs: zoned: fix double free of bitmaps on clone failure

Thomas Gleixner (1):
      serial: rda: Use port lock wrappers

Thomas Huth (1):
      crypto: inside-secure - Zeroize temporary arrays on stack with sensitive data

Thomas de Gruijter (1):
      Bluetooth: MSFT: Only enable the advertisement filter with monitors

Tigran Mkrtchyan (2):
      nfsv4/pnfs: use the MDS authflavor for data server connections
      pNFS/flexfiles: make pg_init retry loops killable

Tim Budding (3):
      sctp: abort unordered partial delivery when its message is skipped
      sctp: fix I-FORWARD-TSN handling of fragments on other streams
      sctp: report the partially delivered MID in PARTIAL_DELIVERY_ABORTED

Tim Douglas (2):
      fbdev: macmodes: compare the pixel clock of each candidate mode
      fbdev: valkyriefb: keep the framebuffer mapping size fixed

Tim Menninger (3):
      NFSv4: Prevent indefinite waits for out-of-order OPEN stateids
      xprtrdma: serialize unmap_sync with xprt_disconnect
      pNFS: avoid repeatedly cancelling I/O for the same lseg

Timur Stukan (1):
      bonding: 3ad: don't set BOND_LINK_FAIL on a slave that is not up

Tobias Wilken (1):
      Bluetooth: MGMT: Return RFKILLED for Set Powered on a blocked controller

Tony Luck (1):
      fs/resctrl: Ensure default group reports tasks on monitor-only systems

Tristan Madani (1):
      USB: serial: sierra: validate URB length in instat callback

Tung Nguyen (1):
      tipc: reject attaching bearer of different media to the same occupied device

Uladzislau Rezki (Sony) (1):
      misc: vmw_vmci: Rename kvfree_rcu() to kvfree_rcu_mightsleep()

Umang Pokhriyal (1):
      tun: delete the flow entries of the moved queue on detach

Uri Dar (1):
      net/mlx5: E-Switch, skip vport change work for disabled vports

Uttkarsh Aggarwal (1):
      usb: typec: ucsi: Set ucsi->connector before enabling notifications

Uwe Kleine-König (2):
      gpio: mpc8xxx: Convert to platform remove callback returning void
      HID: hid-sensor-custom: Convert to platform remove callback returning void

Uwe Kleine-König (The Capable Hub) (1):
      serial: txx9: Drop noop probe function and dangerous remove callback

Vasileios Almpanis (1):
      usb: gadget: f_uac1_legacy: fix double close of the ALSA devices

Venkat Rao Bagalkote (1):
      powerpc/interrupt: Use early_radix_enabled() in NMI real-mode guard

Vernon Yang (1):
      mm: khugepaged: fix folio is used after pte_unmap_unlock()

Vidhu Sarwal (1):
      iio: humidity: am2315: fix negative temperature decoding

Viktor Menshin (1):
      ALSA: hda/realtek: Fix hiss/crackle on Lenovo Xiaoxin 14 GT (17aa:3912)

Vineet Gupta (1):
      ARC: io: work around GCC PR127718 in __raw_write{w,l}()

Viresh Kumar (1):
      cpufreq: Force sync policy boost with global boost on sysfs update

Vishwaroop A (1):
      spi: tegra210-quad: Track DMA mapping state

Vladimir Popov (1):
      drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()

Vlastimil Babka (SUSE) (1):
      mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()

Vítor Hugo Silva (1):
      hwmon: (ads7871) Add error handle from spi_setup()

Wahid Khan (2):
      wifi: cfg80211: don't truncate the merged MBSSID profile length
      ksmbd: refuse to read a handle that is not open for reading

Wang Jiang (1):
      drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Wayne Ho (1):
      hwmon: (sht3x) Fix overflow when writing alert limits

Wei Yang (1):
      mm: improve code consistency with zonelist_* helper functions

Weijiang Zhou (1):
      dm-verity: don't restart or panic on errors during system shutdown

Weiming Shi (3):
      fs/ntfs3: do not mark frame pages uptodate on read error
      sctp: reset stored flag for each association
      fbdev: vfb: Validate framebuffer geometry and memory size

WeitaoWang-oc (1):
      x86/apic/msi: Fix MSI interrupt affinity configuration

Wenbo Sun (1):
      amt: use ipv6_hdr() in amt_mldv1_leave_handler()

Wentao Liang (1):
      Input: cyapa - fix runtime PM leak in cyapa_update_rt_suspend_scanrate()

Wenwen Fu (1):
      tracing: skip boot kprobe setup when no events were requested

Willem de Bruijn (1):
      virtio-net: fix frag overflow in big packets receive

Woojin Ji (1):
      bpf: Zero-extend the index in inlined bpf_get_func_arg()

Xia Yan (1):
      ipv6: fix cached route reuse for control messages

Xiang Mei (1):
      vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()

Xiangwu Lai (2):
      dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
      scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails

Xu Rao (2):
      Bluetooth: MGMT: Fix runtime config status opcode
      vhost/net: Fix receive queue test in busy poll

Xuanqiang Luo (1):
      iavf: fix ASQ command buffer leak on init failure

Xue Haolin (1):
      fbdev: sstfb: Error out if pixclock equals zero

Yang Xiuwei (2):
      io_uring: fail soft links on negative IOU_COMPLETE results
      io_uring/rw: fail soft links on IOPOLL short or error IO

Yaohan Li (1):
      nvme: stop asynchronous event work before ANA teardown

Yaroslav Dudkov (1):
      ipv6: ignore link state in gateway check

Ye Weihua (1):
      ALSA: pcm: oss: Restore params flag after failed reconfiguration

Yehyeong Lee (5):
      xen/pvcalls: unwind pvcalls_new_active_socket() step by step
      xen/pvcalls: destroy the per-socket workqueue on release
      RDMA/srpt: bound the indirect descriptor table to the IU
      RDMA/srpt: reject zero-length buffer descriptors
      RDMA/srpt: widen the indirect RDMA context counters

Yibo Tan (1):
      sysctl: unregister tables before freeing bitmap

Yifan Zhang (3):
      ksmbd: require NUL-terminated EA names
      tracing/probes: bound symstr stores to reserved length
      smb: client: bound invalid NTLMSSP signature diagnostic

Yilin Zhang (1):
      mptcp: do not use Fast Open on MP_JOIN subflows

Yingjie Wang (4):
      ipv6: reject routes without an inet6_dev
      dm mpath: cap queue_if_no_path_timeout_secs
      dm thin: avoid wrapping no_space_timeout
      tcp: free saved_syn after an RCU grace period

Yishai Hadas (2):
      RDMA/mlx5: Set QP event handler before firmware QPC insertion
      RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to match device DMA write access

Yonatan Nachum (1):
      RDMA/efa: Fix race between admin command timeout and completion

Yongzhao Chen (1):
      net: phy: qca83xx: read resolved QCA8337 link status

Yu Zhang (1):
      usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF

Yuan Chen (3):
      bpf: Keep target extended until its last freplace link detaches
      bpf: Roll back freplace link state when bpf_arch_text_poke() fails
      bpf: Claim the per-CPU send_signal irq_work before filling it

Yuan Yao (1):
      Input: trackpoint - add new TP JYT_NDT device variant id 7

YuanZhe Liu (7):
      Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
      usb: usbtest: prevent divide by zero in simple_io() with zero length
      Bluetooth: btusb: fix use-after-free in force_poll_sync
      drm/gud: avoid divide error in gud_stats_debugfs
      fbdev: smscufx: allocate the size advertised in smem_len
      fbdev: smscufx: don't free registered framebuffer on probe error
      fbdev: smscufx: keep the usb_device alive while ufx_data is in use

Yuansheng Yang (1):
      KEYS: Protect pkey method checks against type removal

Yuho Choi (2):
      virtio_blk: Reset device on probe error paths after DRIVER_OK
      ptp: kvm: x86: Leak clock_pair page if changing its encryption fails

Yuqiang Sun (1):
      bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom

Yuya Kusakabe (2):
      seg6: fix HMAC validation when an extension header precedes the SRH
      net: ipv6: keep room for the mac header in dst_dev_overhead()

Yves Bieri (1):
      sctp: do not free a new asoc peeled off while sendmsg slept

Zack Rusin (3):
      drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
      drm/vmwgfx: log missing primary planes only once
      drm/vmwgfx: validate command body sizes before parsing

Zak Kemble (1):
      net: bcmgenet: use napi_complete_done return value

Zhang Shurong (1):
      dmaengine: rcar-dmac: Fix PM usage counter imbalance

Zhao Feng (3):
      dm crypt: fix use of uninitialized percpu_counter in ctr error path
      watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
      watchdog: npcm: fix sleeping clock call in restart handler

Zhao Gongyi (2):
      arm64: ptrace: don't warn on missing siginfo in a group-stop
      ext4: fix OOB memmove in ext4_xattr_set_entry

Zhao Li (11):
      Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
      Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel
      wifi: cfg80211: release rejected nontransmitted BSS reference
      wifi: mac80211: recheck injected headers after removing FCS
      wifi: mac80211: recheck the IBSS station limit before insertion
      wifi: mac80211: recheck the OCB station limit before insertion
      wifi: mac80211: bound pending IBSS station allocations
      wifi: mac80211: bound pending OCB station allocations
      Bluetooth: L2CAP: Only accept LE responses to outstanding requests
      wifi: mac80211_hwsim: ignore non-generic netlink releases
      wifi: mac80211: drain link readers before stopping removed links

Zhengping Jiang (1):
      HID: vivaldi: avoid redundant feature report reads per usage

Zhiqi Zhang (1):
      bootconfig: Allow keys with the maximum supported depth

Zhou Minqiang (1):
      PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove

Zhu Jun (3):
      tools: gpio-hammer: Accept the maximum number of line offsets
      tools: gpio: Preserve device listing errors in lsgpio
      tools: gpio: Return success after monitoring requested events

Zhu Ling (1):
      irqchip/gic: Fix UBSAN shift-out-of-bounds in GIC helpers

Zihan Xi (2):
      netfilter: nf_dup: preserve guard across NFQUEUE reinjection
      ipvs: reject FTP control ports as data ports

Ziheng Wei (3):
      hwmon: (nct6775) Fix incorrect struct cast in beep callbacks
      hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
      hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()

Zijun Hu (1):
      errseq: eliminate special limitation for macro MAX_ERRNO

Zixuan Chai (1):
      seg6: validate state in netfilter continuations

Zizhi Wo (3):
      fs: aio: reject partial mremap to avoid Null-pointer-dereference error
      block: partitions: reject GPT entries with starting_lba > ending_lba
      md/raid5: reject a per-device size smaller than one chunk

bui duc phuc (1):
      ASoC: mediatek: mt8192: Propagate errors in I2S DAI DAPM event handlers

guolingxing (1):
      btrfs: verity: propagate orphan insertion errors when enabling verity

koraynilay (2):
      smb: client: fix negative timestamps being read from smb
      smb: client: fix times assignments in cifs_posix_to_fattr()

liuyong (1):
      smb: client: validate descriptor headers before query result allocation

shao.mingyin@zte.com.cn (2):
      dm log userspace: drop the device reference on error
      dm mpath: fix buffer overflow in parse_hw_handler()

void0red (1):
      btrfs: handle btrfs_del_item errors in __btrfs_update_delayed_inode

wuyuehong (1):
      dm snapshot: fix discard_granularity unit in snapshot_io_hints

yzddMr6 (1):
      ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks

