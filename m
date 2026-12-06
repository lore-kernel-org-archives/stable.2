Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560302;
	b=LQtheWKN20KrsTEWDgbBg1sxsPnNI4OokH84h4u/HKMuYUZPi21eFn4EXLrCX/2ee389
	 j0JgVPp5RXwqLBqEfhaCEsReprMF6GI3AMUJuGyw2RUFYOaGfJ7kkm6s0MoAEUsHbAuNV
	 ud5/Ajm02Bh/PBL39J3H8mhWvSQB2Uv5TMnhvtKyXCkvmUCG8DwjogIrxvsf9cHKTzvlO
	 LaLyIiQxNDoCTytdH0BQ3SDoQOyJEGhohmLTQv4ll+BF7L9y2QvBKbc1ATTvzDu0V+ALO
	 HJbXA62dmTKx6UxJdLwZVZoGB9G2J0hKcqn2HKpMa1r7TxlhKRNzI6xmrLSLYuXoovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IK8kT+GHDq0I+DIDH5X7ABR2teZzEat7JelGS+fHyIw=;
	b=aJNAEt/zjS/S6WrzOs1vC5O3sgbeGGc9TRJc4dxAyzmrzz9sPsMy1o7+dxtBnBlTPlYq
	 WbbClTsVM9jf/ORUIhXL85jnLl/91mutvG6d1KvmZXuSeD+Rr/ObVHieDs/H9yx/IxplP
	 MCVviPfGM41SrKkukReChLTG1Nq2aJetoyyuUe6xGPzlmbWLuKzIm8vhDhIWGRPYDXJYA
	 PcEHMEreUBOG7UpfAyOZmHSIsMH5vKVWp+tN+W6Ul5manaUQyXD2yjry8L7xs5iwMv1ek
	 ILZhwGn2Ear0rERFDlLlpliQJGSrs7KjD1SKUYl2atn11/FGbuW9mplWT9vNJ9DLPPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ESZ2DRyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28A0606A684;
	Sun,  6 Dec 2026 12:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ESZ2DRyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C83F1F0093B;
	Sun,  6 Dec 2026 12:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796560302;
	bh=IK8kT+GHDq0I+DIDH5X7ABR2teZzEat7JelGS+fHyIw=;
	h=From:To:Cc:Subject:Date;
	b=ESZ2DRyEQuz1zhXwbQdWCM9dHKjhlUSuSveCIdpLXgyvI6JkWUknxHFyc4vMzyyRR
	 Ob4RqYeEM4iNsCVk69kcGSUl4NJ+lCoAqmVb9Fb4172yIYyTzJ5+Rx3EGZFUc+4fEY
	 W0AMyyo8smmjk0zcQlwEHvU30CxPKdw2EWauQnrY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.6.164
Date: Sun,  6 Dec 2026 21:31:32 +0900
Message-ID: <2026120633-granite-connected-91b1@gregkh>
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

I'm announcing the release of the 6.6.164 kernel.

All users of the 6.6 kernel series must upgrade.

The updated 6.6.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.6.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/arch/arm64/silicon-errata.rst                                  |    4 
 Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml            |   17 
 Documentation/hwmon/coretemp.rst                                             |    3 
 Documentation/networking/rxrpc.rst                                           |    8 
 Documentation/networking/tls-offload.rst                                     |   16 
 Documentation/trace/boottime-trace.rst                                       |    8 
 Documentation/trace/kprobes.rst                                              |    2 
 Makefile                                                                     |    2 
 arch/arc/include/asm/io.h                                                    |   13 
 arch/arm/kernel/hw_breakpoint.c                                              |    8 
 arch/arm64/Kconfig                                                           |   32 
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts                            |    4 
 arch/arm64/include/asm/kexec.h                                               |    2 
 arch/arm64/kernel/cpu_errata.c                                               |   20 
 arch/arm64/kernel/cpufeature.c                                               |    3 
 arch/arm64/kernel/hw_breakpoint.c                                            |    4 
 arch/arm64/kernel/machine_kexec.c                                            |    7 
 arch/arm64/kernel/ptrace.c                                                   |    8 
 arch/arm64/kernel/relocate_kernel.S                                          |   11 
 arch/arm64/kernel/suspend.c                                                  |   23 
 arch/arm64/kernel/topology.c                                                 |    3 
 arch/arm64/kernel/vmlinux.lds.S                                              |    5 
 arch/arm64/tools/cpucaps                                                     |    1 
 arch/mips/Kconfig                                                            |    2 
 arch/mips/alchemy/common/prom.c                                              |   23 
 arch/mips/sibyte/sb1250/irq.c                                                |    3 
 arch/parisc/kernel/entry.S                                                   |    4 
 arch/parisc/kernel/ftrace.c                                                  |    2 
 arch/parisc/kernel/irq.c                                                     |    4 
 arch/powerpc/include/asm/hw_irq.h                                            |    2 
 arch/powerpc/include/asm/interrupt.h                                         |    5 
 arch/powerpc/kernel/eeh.c                                                    |    6 
 arch/powerpc/kernel/module_32.c                                              |    3 
 arch/powerpc/kernel/watchdog.c                                               |    3 
 arch/powerpc/kvm/book3s_64_mmu_hv.c                                          |   33 
 arch/powerpc/kvm/book3s_hv.c                                                 |    4 
 arch/powerpc/kvm/book3s_hv_nested.c                                          |   34 
 arch/powerpc/kvm/book3s_xive.c                                               |    5 
 arch/powerpc/xmon/xmon.c                                                     |    3 
 arch/riscv/kernel/efi.c                                                      |    2 
 arch/s390/appldata/appldata_base.c                                           |   12 
 arch/s390/kernel/cert_store.c                                                |   89 +
 arch/x86/events/amd/uncore.c                                                 |  500 ++++++----
 arch/x86/include/asm/cpuid.h                                                 |    1 
 arch/x86/include/asm/vmx.h                                                   |    8 
 arch/x86/kernel/apic/msi.c                                                   |    2 
 arch/x86/kernel/cpu/mce/core.c                                               |   18 
 arch/x86/kernel/cpu/resctrl/rdtgroup.c                                       |    3 
 arch/x86/kernel/fpu/xstate.c                                                 |    8 
 arch/x86/kernel/ldt.c                                                        |   12 
 arch/x86/kvm/vmx/vmx.c                                                       |    4 
 arch/x86/kvm/x86.c                                                           |    4 
 arch/x86/kvm/xen.c                                                           |    4 
 block/blk-cgroup.c                                                           |   13 
 block/blk-iocost.c                                                           |  117 +-
 block/blk-iolatency.c                                                        |    3 
 block/blk-mq.c                                                               |   12 
 block/blk-throttle.c                                                         |   18 
 block/partitions/efi.c                                                       |    1 
 crypto/essiv.c                                                               |    2 
 drivers/acpi/acpi_pcc.c                                                      |   13 
 drivers/acpi/apei/ghes.c                                                     |   41 
 drivers/acpi/device_pm.c                                                     |   15 
 drivers/acpi/glue.c                                                          |  140 +-
 drivers/acpi/scan.c                                                          |  108 +-
 drivers/ata/libata-eh.c                                                      |   16 
 drivers/ata/libata-sata.c                                                    |    2 
 drivers/ata/libata-scsi.c                                                    |  180 ++-
 drivers/base/power/runtime.c                                                 |   14 
 drivers/base/swnode.c                                                        |    7 
 drivers/block/null_blk/zoned.c                                               |   48 
 drivers/block/ublk_drv.c                                                     |   33 
 drivers/block/virtio_blk.c                                                   |   21 
 drivers/block/zram/zram_drv.c                                                |  105 +-
 drivers/bluetooth/btintel.c                                                  |   52 -
 drivers/bluetooth/btmtk.c                                                    |   74 +
 drivers/bluetooth/btusb.c                                                    |   10 
 drivers/bluetooth/hci_qca.c                                                  |    6 
 drivers/char/tpm/eventlog/acpi.c                                             |    4 
 drivers/char/tpm/eventlog/tpm1.c                                             |    7 
 drivers/char/tpm/tpm-dev-common.c                                            |   12 
 drivers/comedi/drivers/addi_apci_1500.c                                      |    2 
 drivers/comedi/drivers/comedi_bond.c                                         |   24 
 drivers/comedi/drivers/ni_660x.c                                             |    3 
 drivers/comedi/drivers/ni_tio.c                                              |    2 
 drivers/comedi/drivers/vmk80xx.c                                             |   25 
 drivers/cpufreq/acpi-cpufreq.c                                               |    9 
 drivers/cpufreq/cppc_cpufreq.c                                               |   14 
 drivers/cpufreq/cpufreq.c                                                    |  164 ++-
 drivers/cpufreq/freq_table.c                                                 |    4 
 drivers/cpufreq/intel_pstate.c                                               |   40 
 drivers/crypto/caam/caampkc.c                                                |   75 -
 drivers/crypto/inside-secure/safexcel_hash.c                                 |    3 
 drivers/crypto/intel/qat/qat_common/adf_cfg.c                                |   49 
 drivers/crypto/mxs-dcp.c                                                     |    3 
 drivers/crypto/omap-des.c                                                    |    2 
 drivers/cxl/core/hdm.c                                                       |   38 
 drivers/cxl/core/port.c                                                      |   20 
 drivers/cxl/core/region.c                                                    |    6 
 drivers/dma/idxd/cdev.c                                                      |    1 
 drivers/dma/sh/rcar-dmac.c                                                   |    4 
 drivers/dma/ste_dma40.c                                                      |  179 +++
 drivers/dma/ste_dma40_ll.c                                                   |    8 
 drivers/dma/ste_dma40_ll.h                                                   |    2 
 drivers/dma/stm32-mdma.c                                                     |    1 
 drivers/dma/xilinx/zynqmp_dma.c                                              |   19 
 drivers/edac/i5000_edac.c                                                    |    4 
 drivers/firmware/arm_scmi/notify.c                                           |    4 
 drivers/firmware/cirrus/cs_dsp.c                                             |    6 
 drivers/gpio/gpio-brcmstb.c                                                  |    1 
 drivers/gpio/gpio-davinci.c                                                  |    4 
 drivers/gpio/gpio-ljca.c                                                     |   11 
 drivers/gpio/gpio-mpc8xxx.c                                                  |   99 +
 drivers/gpio/gpio-mvebu.c                                                    |   24 
 drivers/gpio/gpio-omap.c                                                     |   13 
 drivers/gpio/gpio-pcf857x.c                                                  |   16 
 drivers/gpio/gpio-rockchip.c                                                 |   15 
 drivers/gpio/gpio-sodaville.c                                                |    9 
 drivers/gpio/gpio-virtio.c                                                   |   13 
 drivers/gpio/gpiolib-of.h                                                    |    2 
 drivers/gpio/gpiolib.c                                                       |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c                             |   13 
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c                                       |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c                                      |   33 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                       |   10 
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c                                        |    7 
 drivers/gpu/drm/amd/amdgpu/soc21.c                                           |    3 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                                         |    7 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_trace.h                      |   68 -
 drivers/gpu/drm/amd/display/dc/core/dc.c                                     |    2 
 drivers/gpu/drm/amd/display/modules/freesync/freesync.c                      |   12 
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c                          |   14 
 drivers/gpu/drm/amd/pm/swsmu/smu11/smu_v11_0.c                               |   20 
 drivers/gpu/drm/bridge/sii902x.c                                             |    8 
 drivers/gpu/drm/gud/gud_drv.c                                                |   13 
 drivers/gpu/drm/i915/i915_vma.c                                              |    2 
 drivers/gpu/drm/i915/i915_vma_types.h                                        |    3 
 drivers/gpu/drm/meson/meson_encoder_dsi.c                                    |    2 
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c                                        |   49 
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c                                        |   33 
 drivers/gpu/drm/nouveau/nouveau_drm.c                                        |    7 
 drivers/gpu/drm/nouveau/nouveau_sched.c                                      |    6 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c                             |   13 
 drivers/gpu/drm/panel/panel-visionox-r66451.c                                |    4 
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
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                                          |   21 
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c                                      |   22 
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h                                   |   13 
 drivers/hid/hid-letsketch.c                                                  |   21 
 drivers/hid/hid-sensor-custom.c                                              |  127 +-
 drivers/hid/hid-sensor-hub.c                                                 |   27 
 drivers/hid/hid-vivaldi-common.c                                             |   87 -
 drivers/hwmon/ads7871.c                                                      |    4 
 drivers/hwmon/aht10.c                                                        |    2 
 drivers/hwmon/coretemp.c                                                     |   21 
 drivers/hwmon/dell-smm-hwmon.c                                               |    3 
 drivers/hwmon/max31760.c                                                     |   12 
 drivers/hwmon/nct6775-core.c                                                 |   16 
 drivers/hwmon/pmbus/mp2975.c                                                 |  207 ++--
 drivers/hwmon/scmi-hwmon.c                                                   |   12 
 drivers/hwmon/sht3x.c                                                        |    4 
 drivers/hwmon/sy7636a-hwmon.c                                                |    2 
 drivers/hwmon/w83791d.c                                                      |    4 
 drivers/hwmon/w83792d.c                                                      |    4 
 drivers/i3c/master/mipi-i3c-hci/dma.c                                        |   40 
 drivers/iio/accel/kxsd9.c                                                    |    2 
 drivers/iio/adc/ad7923.c                                                     |    1 
 drivers/iio/addac/ad74413r.c                                                 |    2 
 drivers/iio/afe/iio-rescale.c                                                |    3 
 drivers/iio/chemical/atlas-ezo-sensor.c                                      |    3 
 drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c                         |    2 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c                       |   16 
 drivers/iio/common/inv_sensors/inv_sensors_timestamp.c                       |  136 +-
 drivers/iio/common/ms_sensors/ms_sensors_i2c.c                               |    2 
 drivers/iio/common/scmi_sensors/scmi_iio.c                                   |   27 
 drivers/iio/dac/mcp4725.c                                                    |    2 
 drivers/iio/gyro/bmg160_core.c                                               |    2 
 drivers/iio/humidity/am2315.c                                                |   12 
 drivers/iio/humidity/hid-sensor-humidity.c                                   |   14 
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c                           |   24 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                                   |   82 +
 drivers/iio/imu/kmx61.c                                                      |    2 
 drivers/iio/industrialio-trigger.c                                           |    4 
 drivers/iio/light/tsl2591.c                                                  |   32 
 drivers/iio/light/vcnl4035.c                                                 |    4 
 drivers/iio/magnetometer/mmc35240.c                                          |    3 
 drivers/iio/proximity/sx9324.c                                               |   13 
 drivers/iio/proximity/sx9360.c                                               |   30 
 drivers/iio/proximity/sx9500.c                                               |    6 
 drivers/iio/temperature/hid-sensor-temperature.c                             |   14 
 drivers/iio/temperature/mlx90614.c                                           |    2 
 drivers/infiniband/core/rdma_core.c                                          |    2 
 drivers/infiniband/hw/hns/hns_roce_device.h                                  |    1 
 drivers/infiniband/hw/hns/hns_roce_hw_v2.c                                   |   15 
 drivers/infiniband/hw/mlx5/devx.c                                            |    6 
 drivers/infiniband/hw/mlx5/fs.c                                              |    3 
 drivers/infiniband/hw/mlx5/main.c                                            |   52 -
 drivers/infiniband/hw/mlx5/qp.c                                              |   22 
 drivers/infiniband/hw/mlx5/qpc.c                                             |   10 
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_qp.c                                 |    6 
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_srq.c                                |    3 
 drivers/infiniband/sw/siw/siw.h                                              |    1 
 drivers/infiniband/sw/siw/siw_mem.c                                          |    2 
 drivers/infiniband/ulp/rtrs/rtrs-clt.c                                       |   45 
 drivers/infiniband/ulp/srpt/ib_srpt.c                                        |   21 
 drivers/infiniband/ulp/srpt/ib_srpt.h                                        |    4 
 drivers/input/ff-core.c                                                      |    2 
 drivers/input/ff-memless.c                                                   |   10 
 drivers/input/input.c                                                        |    2 
 drivers/input/joystick/xpad.c                                                |    1 
 drivers/input/misc/da7280.c                                                  |    1 
 drivers/input/mouse/cyapa.c                                                  |    4 
 drivers/input/mouse/trackpoint.c                                             |    2 
 drivers/input/mouse/trackpoint.h                                             |    1 
 drivers/input/touchscreen/goodix_fwupload.c                                  |    4 
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c                                  |   16 
 drivers/iommu/iommufd/device.c                                               |    6 
 drivers/irqchip/irq-gic-v4.c                                                 |   39 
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
 drivers/md/dm-raid.c                                                         |   10 
 drivers/md/dm-snap.c                                                         |   18 
 drivers/md/dm-sysfs.c                                                        |   17 
 drivers/md/dm-table.c                                                        |  142 +-
 drivers/md/dm-thin-metadata.c                                                |    5 
 drivers/md/dm-thin.c                                                         |    7 
 drivers/md/dm-verity-target.c                                                |   27 
 drivers/md/dm-zone.c                                                         |    2 
 drivers/md/dm-zoned-reclaim.c                                                |   18 
 drivers/md/dm.c                                                              |    4 
 drivers/md/dm.h                                                              |   18 
 drivers/md/md.c                                                              |   53 -
 drivers/md/md.h                                                              |    3 
 drivers/md/persistent-data/dm-btree-remove.c                                 |   13 
 drivers/md/persistent-data/dm-btree.c                                        |    8 
 drivers/md/persistent-data/dm-space-map-common.c                             |    9 
 drivers/md/raid5.c                                                           |    7 
 drivers/media/cec/core/cec-adap.c                                            |   10 
 drivers/media/platform/marvell/mcam-core.c                                   |   14 
 drivers/media/platform/verisilicon/imx8m_vpu_hw.c                            |    2 
 drivers/memory/tegra/tegra210-emc-core.c                                     |   16 
 drivers/misc/bcm-vk/bcm_vk_sg.c                                              |   43 
 drivers/misc/ibmvmc.c                                                        |   16 
 drivers/misc/vmw_vmci/vmci_event.c                                           |    7 
 drivers/mmc/host/jz4740_mmc.c                                                |    5 
 drivers/mmc/host/meson-gx-mmc.c                                              |   26 
 drivers/mmc/host/mmci.c                                                      |    4 
 drivers/mmc/host/omap.c                                                      |    4 
 drivers/mmc/host/sdhci-esdhc-imx.c                                           |   17 
 drivers/mmc/host/sunxi-mmc.c                                                 |   36 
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
 drivers/net/ethernet/broadcom/asp2/bcmasp.c                                  |  119 +-
 drivers/net/ethernet/broadcom/bcm4908_enet.c                                 |  143 ++
 drivers/net/ethernet/broadcom/bcmsysport.c                                   |   20 
 drivers/net/ethernet/broadcom/bgmac-platform.c                               |    3 
 drivers/net/ethernet/broadcom/bgmac.c                                        |    8 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                    |   17 
 drivers/net/ethernet/broadcom/genet/bcmgenet.c                               |   21 
 drivers/net/ethernet/broadcom/tg3.c                                          |   43 
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c                           |    4 
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c                             |   28 
 drivers/net/ethernet/freescale/gianfar.c                                     |    1 
 drivers/net/ethernet/intel/e1000/e1000_main.c                                |    3 
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                                   |   13 
 drivers/net/ethernet/intel/iavf/iavf_adminq.c                                |    1 
 drivers/net/ethernet/intel/ice/ice_devlink.c                                 |    2 
 drivers/net/ethernet/intel/ice/ice_ptp.c                                     |   35 
 drivers/net/ethernet/intel/ice/ice_ptp.h                                     |    6 
 drivers/net/ethernet/intel/ice/ice_tc_lib.c                                  |    3 
 drivers/net/ethernet/marvell/prestera/prestera_main.c                        |   17 
 drivers/net/ethernet/mediatek/mtk_ppe.c                                      |    5 
 drivers/net/ethernet/mediatek/mtk_wed.c                                      |   65 -
 drivers/net/ethernet/mediatek/mtk_wed.h                                      |   10 
 drivers/net/ethernet/mediatek/mtk_wed_debugfs.c                              |    2 
 drivers/net/ethernet/mediatek/mtk_wed_mcu.c                                  |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en/params.c                          |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c                    |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c                     |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c                  |   45 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c                             |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                              |   19 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c                            |    3 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c                   |   26 
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c                            |    3 
 drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c                          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/macsec_fs.c                      |   41 
 drivers/net/ethernet/mellanox/mlx5/core/main.c                               |    1 
 drivers/net/ethernet/mellanox/mlx5/core/steering/dr_icm_pool.c               |   32 
 drivers/net/ethernet/microchip/encx24j600.c                                  |    3 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c                        |   11 
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c                           |   10 
 drivers/net/ethernet/microsoft/mana/mana_en.c                                |    7 
 drivers/net/ethernet/netronome/nfp/flower/main.h                             |    2 
 drivers/net/ethernet/netronome/nfp/flower/tunnel_conf.c                      |   24 
 drivers/net/ethernet/qualcomm/qca_spi.c                                      |    4 
 drivers/net/ethernet/realtek/8139cp.c                                        |    8 
 drivers/net/ethernet/sfc/ptp.c                                               |  108 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c                          |    6 
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c                               |   10 
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c                              |    2 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                                 |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c                         |   11 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                            |  115 +-
 drivers/net/ethernet/ti/am65-cpts.c                                          |   67 -
 drivers/net/gtp.c                                                            |   22 
 drivers/net/hyperv/rndis_filter.c                                            |    6 
 drivers/net/ipvlan/ipvlan_core.c                                             |    6 
 drivers/net/ipvlan/ipvlan_l3s.c                                              |    6 
 drivers/net/macsec.c                                                         |   15 
 drivers/net/phy/marvell.c                                                    |   97 +
 drivers/net/phy/phy-c45.c                                                    |   46 
 drivers/net/phy/qcom/at803x.c                                                |   54 +
 drivers/net/phy/sfp.c                                                        |    8 
 drivers/net/team/team_core.c                                                 |   12 
 drivers/net/tun.c                                                            |   21 
 drivers/net/usb/cdc_ncm.c                                                    |    4 
 drivers/net/veth.c                                                           |    4 
 drivers/net/virtio_net.c                                                     |   51 -
 drivers/net/wireless/ath/ath11k/ahb.c                                        |    5 
 drivers/net/wireless/ath/ath11k/dp_tx.c                                      |   16 
 drivers/net/wireless/ath/ath11k/dp_tx.h                                      |    4 
 drivers/net/wireless/ath/ath11k/hal_tx.h                                     |    4 
 drivers/net/wireless/ath/ath11k/mac.c                                        |    7 
 drivers/net/wireless/ath/ath12k/core.c                                       |    3 
 drivers/net/wireless/ath/ath12k/dp_tx.c                                      |    2 
 drivers/net/wireless/ath/ath12k/mac.c                                        |   12 
 drivers/net/wireless/ath/ath12k/mac.h                                        |    2 
 drivers/net/wireless/ath/ath9k/htc_drv_main.c                                |    8 
 drivers/net/wireless/mediatek/mt76/mt7915/main.c                             |    2 
 drivers/net/wireless/mediatek/mt76/mt7921/main.c                             |    8 
 drivers/net/wireless/mediatek/mt76/mt7921/mcu.c                              |    2 
 drivers/net/wireless/mediatek/mt76/mt7921/mt7921.h                           |    5 
 drivers/net/wireless/mediatek/mt76/mt792x.h                                  |    1 
 drivers/net/wireless/mediatek/mt76/mt7996/init.c                             |    6 
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c                              |   12 
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h                             |    2 
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu_core.c                        |  140 +-
 drivers/net/wireless/realtek/rtw89/core.c                                    |   12 
 drivers/net/wireless/virtual/mac80211_hwsim.c                                |    2 
 drivers/nvme/common/auth.c                                                   |    6 
 drivers/nvme/host/core.c                                                     |   12 
 drivers/nvme/host/fc.c                                                       |    4 
 drivers/nvme/host/multipath.c                                                |    7 
 drivers/nvme/host/sysfs.c                                                    |    3 
 drivers/nvme/host/tcp.c                                                      |   12 
 drivers/nvme/target/fc.c                                                     |   19 
 drivers/nvme/target/io-cmd-file.c                                            |   47 
 drivers/nvme/target/loop.c                                                   |    1 
 drivers/nvme/target/rdma.c                                                   |   57 -
 drivers/nvme/target/tcp.c                                                    |   50 -
 drivers/nvme/target/zns.c                                                    |    3 
 drivers/pci/p2pdma.c                                                         |    7 
 drivers/phy/ingenic/phy-ingenic-usb.c                                        |    1 
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c                               |    9 
 drivers/phy/ti/phy-ti-pipe3.c                                                |   63 -
 drivers/pinctrl/stm32/pinctrl-stm32.c                                        |   12 
 drivers/platform/x86/amd/pmc/pmc.c                                           |    4 
 drivers/power/supply/88pm860x_battery.c                                      |    4 
 drivers/power/supply/ab8500_btemp.c                                          |    2 
 drivers/power/supply/charger-manager.c                                       |    2 
 drivers/power/supply/da9030_battery.c                                        |    4 
 drivers/power/supply/max8925_power.c                                         |    2 
 drivers/power/supply/qcom_battmgr.c                                          |    2 
 drivers/power/supply/qcom_pmi8998_charger.c                                  |   13 
 drivers/ptp/ptp_clock.c                                                      |    5 
 drivers/ptp/ptp_kvm_x86.c                                                    |    7 
 drivers/ptp/ptp_private.h                                                    |    7 
 drivers/ptp/ptp_sysfs.c                                                      |   18 
 drivers/ptp/ptp_vclock.c                                                     |  121 +-
 drivers/regulator/Kconfig                                                    |    1 
 drivers/regulator/qcom_spmi-regulator.c                                      |   35 
 drivers/reset/reset-scmi.c                                                   |    1 
 drivers/rtc/rtc-ftrtc010.c                                                   |   67 -
 drivers/s390/block/dasd.c                                                    |    1 
 drivers/s390/block/dasd_eckd.c                                               |   55 -
 drivers/s390/block/dasd_int.h                                                |   15 
 drivers/s390/block/dasd_ioctl.c                                              |    4 
 drivers/s390/block/dcssblk.c                                                 |    3 
 drivers/s390/net/ism_drv.c                                                   |    3 
 drivers/scsi/aha1542.c                                                       |    2 
 drivers/scsi/aic7xxx/aic7xxx_core.c                                          |    2 
 drivers/scsi/ch.c                                                            |   26 
 drivers/scsi/device_handler/scsi_dh_rdac.c                                   |    6 
 drivers/scsi/mpi3mr/mpi3mr.h                                                 |    1 
 drivers/scsi/mpi3mr/mpi3mr_fw.c                                              |   18 
 drivers/scsi/scsi_debug.c                                                    |   74 +
 drivers/scsi/sd_zbc.c                                                        |    9 
 drivers/soc/qcom/pmic_glink.c                                                |    3 
 drivers/soundwire/qcom.c                                                     |    2 
 drivers/spi/spi-cadence-quadspi.c                                            |    4 
 drivers/spi/spi-pic32-sqi.c                                                  |    3 
 drivers/spi/spi-tegra210-quad.c                                              |   31 
 drivers/spi/spi.c                                                            |   44 
 drivers/staging/media/atomisp/pci/sh_css_param_dvs.c                         |   11 
 drivers/staging/media/atomisp/pci/sh_css_param_shading.c                     |    4 
 drivers/staging/media/atomisp/pci/sh_css_params.c                            |   35 
 drivers/target/iscsi/iscsi_target.c                                          |   22 
 drivers/target/iscsi/iscsi_target_nego.c                                     |    6 
 drivers/target/target_core_alua.c                                            |    7 
 drivers/target/target_core_configfs.c                                        |   16 
 drivers/target/target_core_pr.c                                              |    9 
 drivers/tty/serial/8250/8250_lpss.c                                          |    3 
 drivers/tty/serial/rda-uart.c                                                |   36 
 drivers/tty/serial/samsung_tty.c                                             |    8 
 drivers/tty/serial/serial_txx9.c                                             |   56 -
 drivers/tty/serial/sh-sci.c                                                  |   10 
 drivers/tty/tty_io.c                                                         |    3 
 drivers/tty/vt/keyboard.c                                                    |    6 
 drivers/tty/vt/vt.c                                                          |    2 
 drivers/ufs/host/ufs-mediatek.c                                              |   10 
 drivers/usb/cdns3/cdns3-gadget.c                                             |    6 
 drivers/usb/class/cdc-acm.c                                                  |   18 
 drivers/usb/dwc3/core.h                                                      |    4 
 drivers/usb/dwc3/dwc3-xilinx.c                                               |  144 +-
 drivers/usb/dwc3/ep0.c                                                       |    2 
 drivers/usb/dwc3/gadget.c                                                    |  160 ++-
 drivers/usb/gadget/function/f_mass_storage.c                                 |    8 
 drivers/usb/gadget/function/f_midi.c                                         |    4 
 drivers/usb/gadget/function/f_ncm.c                                          |    7 
 drivers/usb/gadget/function/f_uac1_legacy.c                                  |    8 
 drivers/usb/gadget/function/storage_common.c                                 |    7 
 drivers/usb/gadget/function/storage_common.h                                 |    3 
 drivers/usb/gadget/function/u_serial.c                                       |  170 ++-
 drivers/usb/gadget/function/u_uac1_legacy.c                                  |   17 
 drivers/usb/host/pci-quirks.c                                                |   13 
 drivers/usb/host/xhci.c                                                      |    2 
 drivers/usb/misc/usbtest.c                                                   |    3 
 drivers/usb/serial/garmin_gps.c                                              |   31 
 drivers/usb/serial/io_edgeport.c                                             |  141 +-
 drivers/usb/serial/oti6858.c                                                 |   16 
 drivers/usb/serial/sierra.c                                                  |   18 
 drivers/usb/serial/upd78f0730.c                                              |   13 
 drivers/usb/storage/uas-detect.h                                             |    8 
 drivers/usb/typec/mux/fsa4480.c                                              |    9 
 drivers/usb/typec/mux/nb7vpq904m.c                                           |    1 
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c                                |    8 
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c                           |   20 
 drivers/usb/typec/ucsi/ucsi.c                                                |   10 
 drivers/usb/typec/ucsi/ucsi.h                                                |    1 
 drivers/usb/typec/ucsi/ucsi_acpi.c                                           |   33 
 drivers/vdpa/vdpa.c                                                          |    7 
 drivers/vdpa/vdpa_sim/vdpa_sim.c                                             |    4 
 drivers/vfio/pci/vfio_pci_intrs.c                                            |    9 
 drivers/vhost/net.c                                                          |    2 
 drivers/vhost/scsi.c                                                         |   42 
 drivers/vhost/test.c                                                         |    4 
 drivers/vhost/vdpa.c                                                         |   55 -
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
 drivers/xen/privcmd.c                                                        |   15 
 drivers/xen/pvcalls-back.c                                                   |   26 
 fs/9p/v9fs_vfs.h                                                             |    7 
 fs/9p/vfs_dir.c                                                              |   10 
 fs/9p/vfs_inode.c                                                            |   36 
 fs/9p/vfs_inode_dotl.c                                                       |   42 
 fs/9p/vfs_super.c                                                            |   29 
 fs/adfs/dir_fplus.c                                                          |    2 
 fs/afs/rxrpc.c                                                               |    8 
 fs/aio.c                                                                     |    7 
 fs/btrfs/accessors.c                                                         |    2 
 fs/btrfs/block-group.c                                                       |    6 
 fs/btrfs/delayed-inode.c                                                     |   69 -
 fs/btrfs/file.c                                                              |    7 
 fs/btrfs/free-space-cache.c                                                  |   10 
 fs/btrfs/inode.c                                                             |    4 
 fs/btrfs/scrub.c                                                             |    8 
 fs/btrfs/send.c                                                              |   29 
 fs/btrfs/verity.c                                                            |    2 
 fs/btrfs/volumes.c                                                           |   38 
 fs/btrfs/zoned.c                                                             |    5 
 fs/ceph/addr.c                                                               |   22 
 fs/coredump.c                                                                |    3 
 fs/crypto/keysetup.c                                                         |   14 
 fs/dcache.c                                                                  |   18 
 fs/direct-io.c                                                               |   15 
 fs/dlm/config.c                                                              |    9 
 fs/dlm/member.c                                                              |   17 
 fs/eventpoll.c                                                               |   11 
 fs/exfat/fatent.c                                                            |    3 
 fs/ext2/dir.c                                                                |    3 
 fs/ext4/inline.c                                                             |    6 
 fs/ext4/xattr.c                                                              |   12 
 fs/fuse/file.c                                                               |    2 
 fs/fuse/readdir.c                                                            |   22 
 fs/fuse/xattr.c                                                              |    2 
 fs/inode.c                                                                   |    3 
 fs/jbd2/journal.c                                                            |    3 
 fs/kernfs/dir.c                                                              |   38 
 fs/nfs/dir.c                                                                 |    4 
 fs/nfs/flexfilelayout/flexfilelayout.c                                       |   11 
 fs/nfs/flexfilelayout/flexfilelayout.h                                       |    1 
 fs/nfs/nfs4proc.c                                                            |    5 
 fs/nfs/pnfs.c                                                                |    2 
 fs/nfsd/nfs4state.c                                                          |    1 
 fs/ntfs3/frecord.c                                                           |    9 
 fs/ntfs3/index.c                                                             |   10 
 fs/ocfs2/dlmfs/userdlm.c                                                     |   12 
 fs/ocfs2/dlmglue.c                                                           |   19 
 fs/ocfs2/inode.c                                                             |   17 
 fs/ocfs2/journal.c                                                           |   30 
 fs/ocfs2/journal.h                                                           |   17 
 fs/ocfs2/ocfs2.h                                                             |    1 
 fs/ocfs2/super.c                                                             |    1 
 fs/overlayfs/dir.c                                                           |   17 
 fs/overlayfs/namei.c                                                         |   34 
 fs/overlayfs/overlayfs.h                                                     |   11 
 fs/overlayfs/ovl_entry.h                                                     |    2 
 fs/overlayfs/params.c                                                        |   48 
 fs/overlayfs/super.c                                                         |   35 
 fs/overlayfs/util.c                                                          |   12 
 fs/pnode.c                                                                   |  117 +-
 fs/proc/base.c                                                               |    9 
 fs/proc/proc_sysctl.c                                                        |    5 
 fs/smb/client/cifsacl.c                                                      |   17 
 fs/smb/client/cifsacl.h                                                      |   14 
 fs/smb/client/cifsproto.h                                                    |    1 
 fs/smb/client/connect.c                                                      |    6 
 fs/smb/client/dfs.c                                                          |    2 
 fs/smb/client/file.c                                                         |   68 +
 fs/smb/client/netmisc.c                                                      |    3 
 fs/smb/client/readdir.c                                                      |    3 
 fs/smb/client/sess.c                                                         |    4 
 fs/smb/client/smb2misc.c                                                     |   15 
 fs/smb/client/smb2ops.c                                                      |    6 
 fs/smb/client/smb2pdu.c                                                      |   40 
 fs/smb/server/mgmt/share_config.c                                            |   43 
 fs/smb/server/mgmt/share_config.h                                            |    2 
 fs/smb/server/smb2pdu.c                                                      |  303 ++++--
 fs/smb/server/smb_common.c                                                   |   34 
 fs/smb/server/smb_common.h                                                   |    5 
 fs/smb/server/smbacl.c                                                       |   68 +
 fs/smb/server/transport_tcp.c                                                |    7 
 fs/smb/server/vfs.c                                                          |    4 
 fs/smb/server/vfs_cache.c                                                    |   31 
 fs/smb/server/vfs_cache.h                                                    |    2 
 fs/splice.c                                                                  |    8 
 fs/stat.c                                                                    |    9 
 fs/udf/super.c                                                               |   19 
 fs/userfaultfd.c                                                             |   22 
 fs/xfs/xfs_aops.c                                                            |    2 
 fs/xfs/xfs_bmap_util.c                                                       |   11 
 fs/xfs/xfs_file.c                                                            |    2 
 fs/xfs/xfs_iomap.c                                                           |   20 
 fs/xfs/xfs_iomap.h                                                           |    3 
 fs/xfs/xfs_pnfs.c                                                            |    9 
 fs/zonefs/file.c                                                             |    9 
 include/acpi/acpi_bus.h                                                      |    1 
 include/linux/arm-smccc.h                                                    |    7 
 include/linux/blk-mq.h                                                       |    3 
 include/linux/bpf.h                                                          |   17 
 include/linux/can/dev.h                                                      |    2 
 include/linux/can/skb.h                                                      |    4 
 include/linux/cpufreq.h                                                      |   20 
 include/linux/dim.h                                                          |    7 
 include/linux/filter.h                                                       |    9 
 include/linux/iio/common/inv_sensors_timestamp.h                             |   43 
 include/linux/irqbypass.h                                                    |   35 
 include/linux/key.h                                                          |    7 
 include/linux/mlx5/driver.h                                                  |    8 
 include/linux/mmzone.h                                                       |    7 
 include/linux/net.h                                                          |    2 
 include/linux/netdevice.h                                                    |    5 
 include/linux/nsc_gpio.h                                                     |    2 
 include/linux/page_counter.h                                                 |    4 
 include/linux/perf_event.h                                                   |   23 
 include/linux/skbuff.h                                                       |    1 
 include/linux/stat.h                                                         |    3 
 include/linux/tcp.h                                                          |    6 
 include/net/9p/client.h                                                      |    2 
 include/net/af_rxrpc.h                                                       |    5 
 include/net/bluetooth/hci_core.h                                             |   24 
 include/net/bluetooth/l2cap.h                                                |    1 
 include/net/codel.h                                                          |    5 
 include/net/codel_impl.h                                                     |   16 
 include/net/dropreason-core.h                                                |    6 
 include/net/dst.h                                                            |    3 
 include/net/dst_metadata.h                                                   |    2 
 include/net/gro.h                                                            |    8 
 include/net/gso.h                                                            |    2 
 include/net/inet_connection_sock.h                                           |    1 
 include/net/inet_hashtables.h                                                |    2 
 include/net/ip_vs.h                                                          |    2 
 include/net/netfilter/nf_conntrack_helper.h                                  |    1 
 include/net/netfilter/nf_queue.h                                             |    1 
 include/net/netns/netfilter.h                                                |    1 
 include/net/request_sock.h                                                   |    7 
 include/net/route.h                                                          |    7 
 include/net/sock.h                                                           |   24 
 include/net/tcp.h                                                            |    9 
 include/net/xsk_buff_pool.h                                                  |    3 
 include/scsi/scsi_proto.h                                                    |    3 
 include/sound/hda_codec.h                                                    |    6 
 include/sound/ump.h                                                          |    5 
 include/trace/events/huge_memory.h                                           |    6 
 include/trace/events/iocost.h                                                |    7 
 include/trace/events/oom.h                                                   |    8 
 include/trace/events/rxrpc.h                                                 |    2 
 include/uapi/linux/io_uring.h                                                |    2 
 include/uapi/linux/mdio.h                                                    |   13 
 init/do_mounts.c                                                             |    3 
 init/do_mounts.h                                                             |    9 
 init/do_mounts_rd.c                                                          |    5 
 init/initramfs.c                                                             |    6 
 io_uring/io-wq.c                                                             |   44 
 io_uring/io_uring.c                                                          |  104 +-
 io_uring/io_uring.h                                                          |   25 
 io_uring/rsrc.c                                                              |   25 
 io_uring/rw.c                                                                |    1 
 io_uring/sqpoll.c                                                            |   62 +
 io_uring/timeout.c                                                           |    8 
 kernel/bpf/arraymap.c                                                        |    2 
 kernel/bpf/bpf_iter.c                                                        |   17 
 kernel/bpf/bpf_lsm.c                                                         |    4 
 kernel/bpf/btf.c                                                             |   26 
 kernel/bpf/cgroup.c                                                          |   28 
 kernel/bpf/core.c                                                            |   52 -
 kernel/bpf/cpumap.c                                                          |   30 
 kernel/bpf/devmap.c                                                          |    1 
 kernel/bpf/helpers.c                                                         |    2 
 kernel/bpf/syscall.c                                                         |   47 
 kernel/bpf/task_iter.c                                                       |    6 
 kernel/bpf/trampoline.c                                                      |   19 
 kernel/bpf/verifier.c                                                        |   50 -
 kernel/cgroup/cpuset.c                                                       |    4 
 kernel/dma/coherent.c                                                        |   11 
 kernel/dma/swiotlb.c                                                         |   20 
 kernel/events/core.c                                                         |  200 ++--
 kernel/kprobes.c                                                             |  328 +++---
 kernel/locking/osq_lock.c                                                    |   81 +
 kernel/panic.c                                                               |    3 
 kernel/rcu/tree_nocb.h                                                       |    6 
 kernel/sched/core.c                                                          |   18 
 kernel/sched/core_sched.c                                                    |    3 
 kernel/sched/pelt.c                                                          |    2 
 kernel/sched/sched.h                                                         |   19 
 kernel/time/timekeeping.c                                                    |    8 
 kernel/trace/bpf_trace.c                                                     |   19 
 kernel/trace/trace_eprobe.c                                                  |   83 -
 kernel/trace/trace_events_filter.c                                           |   81 +
 kernel/trace/trace_events_hist.c                                             |    5 
 kernel/trace/trace_events_user.c                                             |   12 
 kernel/trace/trace_fprobe.c                                                  |    8 
 kernel/trace/trace_kprobe.c                                                  |   11 
 kernel/trace/trace_osnoise.c                                                 |    8 
 kernel/trace/trace_probe.c                                                   |   82 +
 kernel/trace/trace_probe_tmpl.h                                              |   14 
 kernel/trace/trace_recursion_record.c                                        |   17 
 kernel/trace/trace_uprobe.c                                                  |   79 +
 kernel/tsacct.c                                                              |   10 
 lib/bootconfig.c                                                             |    7 
 lib/dim/net_dim.c                                                            |    6 
 lib/errseq.c                                                                 |   42 
 lib/maple_tree.c                                                             |   45 
 lib/seq_buf.c                                                                |    2 
 lib/test_sysctl.c                                                            |    2 
 lib/test_xarray.c                                                            |   70 +
 lib/xarray.c                                                                 |    8 
 mm/damon/core.c                                                              |    5 
 mm/filemap.c                                                                 |    7 
 mm/gup.c                                                                     |   17 
 mm/hugetlb.c                                                                 |   13 
 mm/internal.h                                                                |   32 
 mm/khugepaged.c                                                              |   58 -
 mm/ksm.c                                                                     |    4 
 mm/list_lru.c                                                                |   28 
 mm/memcontrol.c                                                              |  154 ---
 mm/memory_hotplug.c                                                          |   49 
 mm/mempolicy.c                                                               |    6 
 mm/migrate.c                                                                 |    4 
 mm/mmap.c                                                                    |   35 
 mm/mmzone.c                                                                  |    9 
 mm/mremap.c                                                                  |    7 
 mm/page_alloc.c                                                              |  133 +-
 mm/page_counter.c                                                            |  182 +++
 net/9p/protocol.c                                                            |   12 
 net/batman-adv/bat_iv_ogm.c                                                  |    2 
 net/bluetooth/hci_conn.c                                                     |   29 
 net/bluetooth/hci_core.c                                                     |  164 ++-
 net/bluetooth/hci_event.c                                                    |  138 +-
 net/bluetooth/hci_sync.c                                                     |   58 -
 net/bluetooth/l2cap_core.c                                                   |   88 -
 net/bluetooth/l2cap_sock.c                                                   |    3 
 net/bluetooth/mgmt.c                                                         |  323 +++++-
 net/bluetooth/mgmt_config.c                                                  |   10 
 net/bluetooth/mgmt_util.c                                                    |   23 
 net/bluetooth/msft.c                                                         |  118 +-
 net/bluetooth/smp.c                                                          |   37 
 net/bridge/br_arp_nd_proxy.c                                                 |    6 
 net/bridge/br_if.c                                                           |    6 
 net/bridge/br_input.c                                                        |   18 
 net/bridge/netfilter/nf_conntrack_bridge.c                                   |    2 
 net/core/dev.c                                                               |   44 
 net/core/filter.c                                                            |  154 ++-
 net/core/gro.c                                                               |    8 
 net/core/lwt_bpf.c                                                           |   60 +
 net/core/netdev-genl.c                                                       |    6 
 net/core/netpoll.c                                                           |   10 
 net/core/skbuff.c                                                            |   35 
 net/core/skmsg.c                                                             |    4 
 net/core/sock.c                                                              |    4 
 net/core/sock_reuseport.c                                                    |   33 
 net/ieee802154/socket.c                                                      |    4 
 net/ipv4/af_inet.c                                                           |    5 
 net/ipv4/fib_trie.c                                                          |   14 
 net/ipv4/fou_core.c                                                          |   31 
 net/ipv4/igmp.c                                                              |    2 
 net/ipv4/inet_connection_sock.c                                              |   38 
 net/ipv4/inet_hashtables.c                                                   |   11 
 net/ipv4/inet_timewait_sock.c                                                |    6 
 net/ipv4/ip_fragment.c                                                       |    6 
 net/ipv4/ip_input.c                                                          |    8 
 net/ipv4/ip_output.c                                                         |    8 
 net/ipv4/ip_tunnel.c                                                         |    6 
 net/ipv4/netfilter/arp_tables.c                                              |    5 
 net/ipv4/netfilter/ip_tables.c                                               |    5 
 net/ipv4/route.c                                                             |   31 
 net/ipv4/syncookies.c                                                        |   12 
 net/ipv4/tcp.c                                                               |    2 
 net/ipv4/tcp_fastopen.c                                                      |    2 
 net/ipv4/tcp_input.c                                                         |   25 
 net/ipv4/tcp_ipv4.c                                                          |   25 
 net/ipv4/tcp_metrics.c                                                       |    3 
 net/ipv4/tcp_minisocks.c                                                     |    2 
 net/ipv4/udp.c                                                               |    5 
 net/ipv4/udp_offload.c                                                       |    9 
 net/ipv4/xfrm4_input.c                                                       |    2 
 net/ipv4/xfrm4_protocol.c                                                    |    2 
 net/ipv6/af_inet6.c                                                          |    8 
 net/ipv6/calipso.c                                                           |   17 
 net/ipv6/exthdrs.c                                                           |    5 
 net/ipv6/exthdrs_core.c                                                      |    7 
 net/ipv6/icmp.c                                                              |    7 
 net/ipv6/ip6_fib.c                                                           |   16 
 net/ipv6/ip6_input.c                                                         |    4 
 net/ipv6/ip6_output.c                                                        |   13 
 net/ipv6/ip6mr.c                                                             |   45 
 net/ipv6/ipv6_sockglue.c                                                     |   95 -
 net/ipv6/mcast.c                                                             |   10 
 net/ipv6/mip6.c                                                              |    9 
 net/ipv6/netfilter/ip6_tables.c                                              |    5 
 net/ipv6/route.c                                                             |   66 -
 net/ipv6/seg6_iptunnel.c                                                     |   46 
 net/ipv6/seg6_local.c                                                        |  124 ++
 net/ipv6/sit.c                                                               |    2 
 net/ipv6/tcp_ipv6.c                                                          |    4 
 net/ipv6/udp.c                                                               |    5 
 net/iucv/af_iucv.c                                                           |    9 
 net/mac80211/ibss.c                                                          |   21 
 net/mac80211/ieee80211_i.h                                                   |    3 
 net/mac80211/link.c                                                          |   13 
 net/mac80211/ocb.c                                                           |   21 
 net/mac80211/rx.c                                                            |   41 
 net/mac80211/tx.c                                                            |   44 
 net/mac80211/util.c                                                          |    3 
 net/mac802154/llsec.c                                                        |    2 
 net/mctp/af_mctp.c                                                           |    2 
 net/mptcp/options.c                                                          |   12 
 net/mptcp/protocol.c                                                         |    3 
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
 net/netfilter/nf_flow_table_core.c                                           |    1 
 net/netfilter/nf_flow_table_ip.c                                             |    2 
 net/netfilter/nf_nat_masquerade.c                                            |    4 
 net/netfilter/nf_queue.c                                                     |   13 
 net/netfilter/nf_tables_api.c                                                |   21 
 net/netfilter/nf_tables_offload.c                                            |    3 
 net/netfilter/nfnetlink_hook.c                                               |   20 
 net/netfilter/nft_ct.c                                                       |  119 +-
 net/netfilter/xt_NETMAP.c                                                    |    4 
 net/netfilter/xt_recent.c                                                    |    7 
 net/nsh/nsh.c                                                                |    7 
 net/openvswitch/flow.c                                                       |   19 
 net/qrtr/ns.c                                                                |   34 
 net/rds/rdma.c                                                               |    5 
 net/rds/tcp.c                                                                |    4 
 net/rxrpc/rxperf.c                                                           |   32 
 net/rxrpc/sendmsg.c                                                          |   44 
 net/sched/act_ife.c                                                          |   13 
 net/sched/sch_teql.c                                                         |    9 
 net/sctp/ipv6.c                                                              |    6 
 net/sctp/sm_make_chunk.c                                                     |   69 -
 net/sctp/sm_statefuns.c                                                      |   18 
 net/sctp/socket.c                                                            |   14 
 net/sctp/stream.c                                                            |    2 
 net/sctp/stream_interleave.c                                                 |   38 
 net/smc/af_smc.c                                                             |   21 
 net/smc/smc.h                                                                |    1 
 net/smc/smc_close.c                                                          |   14 
 net/smc/smc_core.c                                                           |   86 +
 net/smc/smc_core.h                                                           |    6 
 net/smc/smc_diag.c                                                           |   12 
 net/socket.c                                                                 |   11 
 net/sunrpc/clnt.c                                                            |    6 
 net/sunrpc/rpc_pipe.c                                                        |    1 
 net/sunrpc/xprtrdma/frwr_ops.c                                               |   89 +
 net/sunrpc/xprtrdma/transport.c                                              |    2 
 net/sunrpc/xprtrdma/verbs.c                                                  |   16 
 net/sunrpc/xprtrdma/xprt_rdma.h                                              |   10 
 net/sunrpc/xprtsock.c                                                        |   12 
 net/tipc/bearer.c                                                            |   33 
 net/tls/tls_device.c                                                         |   34 
 net/tls/tls_sw.c                                                             |   25 
 net/unix/garbage.c                                                           |    3 
 net/vmw_vsock/af_vsock.c                                                     |    3 
 net/vmw_vsock/virtio_transport.c                                             |   16 
 net/wireless/nl80211.c                                                       |    9 
 net/wireless/scan.c                                                          |    3 
 net/wireless/util.c                                                          |    6 
 net/xdp/xsk.c                                                                |    5 
 net/xdp/xsk_buff_pool.c                                                      |   44 
 net/xfrm/xfrm_interface_core.c                                               |    8 
 net/xfrm/xfrm_output.c                                                       |   20 
 net/xfrm/xfrm_replay.c                                                       |    6 
 security/apparmor/include/match.h                                            |   11 
 security/apparmor/include/policy.h                                           |   20 
 security/apparmor/lsm.c                                                      |   19 
 security/apparmor/match.c                                                    |    6 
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
 security/selinux/hooks.c                                                     |    5 
 sound/core/control_led.c                                                     |   62 +
 sound/core/jack.c                                                            |    6 
 sound/core/oss/pcm_oss.c                                                     |    4 
 sound/core/pcm.c                                                             |   94 -
 sound/core/pcm_compat.c                                                      |   29 
 sound/core/pcm_memory.c                                                      |   30 
 sound/core/pcm_native.c                                                      |  243 ++--
 sound/core/seq/seq_clientmgr.c                                               |   16 
 sound/core/seq/seq_ump_client.c                                              |    5 
 sound/core/sound_oss.c                                                       |   35 
 sound/core/ump.c                                                             |   51 -
 sound/drivers/aloop.c                                                        |   12 
 sound/drivers/pcmtest.c                                                      |   66 -
 sound/firewire/fcp.c                                                         |    5 
 sound/firewire/fireworks/fireworks_transaction.c                             |    4 
 sound/hda/hdac_controller.c                                                  |   10 
 sound/pci/Kconfig                                                            |    1 
 sound/pci/hda/cs35l56_hda.c                                                  |    2 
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
 sound/soc/mediatek/mt8188/mt8188-audsys-clk.c                                |   12 
 sound/soc/mediatek/mt8188/mt8188-mt6359.c                                    |    3 
 sound/soc/meson/axg-fifo.c                                                   |   28 
 sound/soc/qcom/qdsp6/q6apm-dai.c                                             |    3 
 sound/soc/qcom/qdsp6/q6asm-dai.c                                             |    3 
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c                                    |   14 
 sound/soc/qcom/qdsp6/topology.c                                              |    4 
 sound/soc/rockchip/rk3288_hdmi_analog.c                                      |   36 
 sound/soc/soc-core.c                                                         |   16 
 sound/soc/sof/control.c                                                      |    5 
 sound/soc/sof/intel/hda-codec.c                                              |    4 
 sound/soc/sof/ipc4-topology.c                                                |    2 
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
 tools/bpf/bpftool/gen.c                                                      |   26 
 tools/cgroup/iocost_monitor.py                                               |    7 
 tools/gpio/gpio-event-mon.c                                                  |    4 
 tools/gpio/gpio-hammer.c                                                     |    4 
 tools/gpio/lsgpio.c                                                          |    3 
 tools/include/nolibc/types.h                                                 |    6 
 tools/lib/bpf/btf.c                                                          |   14 
 tools/lib/bpf/libbpf.c                                                       |    3 
 tools/lib/bpf/skel_internal.h                                                |   37 
 tools/perf/Makefile.perf                                                     |    2 
 tools/perf/builtin-lock.c                                                    |   59 -
 tools/perf/tests/code-reading.c                                              |   14 
 tools/perf/tests/pe-file-parsing.c                                           |    2 
 tools/perf/util/evsel.c                                                      |    2 
 tools/perf/util/jitdump.c                                                    |    4 
 tools/perf/util/symbol.c                                                     |    9 
 tools/testing/cxl/test/cxl.c                                                 |    6 
 tools/testing/selftests/cgroup/test_zswap.c                                  |   13 
 tools/testing/selftests/drivers/s390x/uvdevice/Makefile                      |   19 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc       |    2 
 tools/testing/selftests/net/packetdrill/tcp_bidir_fast_retransmit_nosack.pkt |   42 
 tools/testing/selftests/net/reuseport_bpf_numa.c                             |    1 
 tools/testing/selftests/proc/proc-pid-vm.c                                   |    2 
 virt/kvm/eventfd.c                                                           |    7 
 virt/lib/irqbypass.c                                                         |   44 
 965 files changed, 14091 insertions(+), 6387 deletions(-)

Aaditya Kansal (1):
      ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server

Aamir Ahmed (2):
      ksmbd: deny access for an empty DACL instead of granting the request
      wifi: mt76: mt7996: validate TLV length in mt7996_mcu_ie_countdown()

Abbott Liu (1):
      initrd: flush deferred fput() before mounting root

Abdifatah Suruur (1):
      smb: client: reject short SESSION_SETUP responses

Ada Couprie Diaz (1):
      arm64: suspend: rely on daif helpers to handle PMR

Adrian Ambrozewicz (1):
      gpiolib: clear the event clock flags when a line is released

Adrian Hunter (1):
      i3c: mipi-i3c-hci: Process multiple IBIs per interrupt

Adrian Schlegel (1):
      x86/mce: Do not treat cache hierarchy errors as memory errors

Adrián Larumbe (1):
      drm/panfrost: Fix PM refcnt and autosuspend issues at device probe/remove

Ahsan Atta (1):
      crypto: qat - hold cfg->lock when accessing config sections

Akhil Arul (1):
      Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained

Alban Bedel (1):
      spi: Fix ACPI SPI resources using relative path

Aldo Ariel Panzardo (3):
      drm/vmwgfx: do not hand the embedded sg_table to the PRIME core
      drm/vmwgfx: return an error when a shared GB surface has no backup buffer
      drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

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

Alexandra Winter (1):
      s390/ism: Zerorize dmb at allocation

Alexandre Becholey (1):
      gpio: ljca: Validate the pin index of interrupt events

Alexei Starovoitov (17):
      bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
      bpf: Don't look for the SRH again in the End.BPF helpers
      bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
      bpf: Reset skb->cb after an lwt prog pushes an IP header
      bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol
      ipv6: Check the Home Address option again before its address is used
      bpf: Don't converge a loop on an iterator that was created anew
      bpf: Don't let an extension reach further into the context than its target
      bpf: Do not allow bpf_d_path() by an id of another BTF
      bpf: Add the symbol of a prog before its id
      bpf: Fix reads past an enum in prints of BTF data
      bpf: Require CAP_PERFMON for dumps of xlated insns
      bpf: Zero bpf_list_head in copies of map values
      bpf: Clear the data that bpf_msg_push_data() adds
      bpf: Fail loads from a network header that was not set
      bpf: Keep the MAC header in bpf_skb_change_tail()
      bpf, sockmap: Hold the psock of the work in sk_psock_backlog()

Ali Ahmet Memiş (2):
      ALSA: control_led: Fix deadlock between sysfs writes and card disconnect
      ALSA: hda: intel: Don't free card in the probe work

Alison Schofield (3):
      cxl/hdm: Make switch decoder target parsing endian-safe
      cxl/hdm: Restore commit_end when decoder enumeration fails
      cxl/port: Bound switch decoder target array access by nr_targets

Altgelt, Max (Nextron) (1):
      bpf: don't skip other information if xlated_prog_insns is skipped

Amir Goldstein (5):
      fs: make sure to call fsnotify_inoderemove() only once when inode is dead
      fs: don't fail __d_obtain_alias() for unlinked inodes
      ovl: report the requested redirect_dir mode in conflicting options
      ovl: do not read the flags of a put upper dentry in lookup
      ovl: fix leak of lowerdata redirect on ovl_get_inode() failure

Amit Machhiwal (1):
      KVM: PPC: Book3S HV: Disable preemption around host-side HPT lock users

Anandu Padinhare (1):
      net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path

Anastasia Eskova (1):
      s390/cert_store: Only allow the kernel to create cert_store_key keys

Andrea Amer (1):
      iio: afe: rescale: expose offset if rescaler or source has one

Andrea Mayer (1):
      seg6: fix transport header for inner IPv4 with IP options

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

Anfernee Cao (2):
      mmc: mmci: fix DMA channel leak when mmc_add_host() fails
      mmc: sunxi: fix clock and runtime PM leaks on probe failure

Anthony Pighin (1):
      net: gianfar: clear the pending Rx skb when freeing the Rx ring

Anton Lundin (1):
      hwmon: (nct6775) Handle dual use registers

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
      iio: common: scmi_sensors: fix truncating 64-bit divisions
      iio: proximity: sx9500: ignore event config writes that don't change state
      iio: imu: inv_mpu6050: fix swapped accel and gyro startup times
      iio: proximity: sx9360: fix sampling frequency write and available range
      ASoC: SOF: control: reject out-of-range enum values

Artemii Mashanov (1):
      cxgb4: allocate the full ethtool filter location array

Aveline Noir (1):
      mm/damon/core: reset watermark wait state on each iteration

Avi Weiss (13):
      gpio: omap: Propagate runtime PM failures in probe and request
      net: skbuff: reject zero MPLS TTL before decrementing
      NFSv4.1: retain MDS I/O until both thresholds are met
      NFS: Fix inverted cross-directory rename check
      NFS: restore directory index when resuming readdir
      SUNRPC: wake poll waiters when an empty pipe is unlinked
      SUNRPC: preserve timeout policy when cloning clients
      SUNRPC: preserve transport security policy when cloning clients
      SUNRPC: Balance switch queue length on transport removal
      SUNRPC: Balance queue accounting when relocating a task
      net: ena: avoid RX copybreak for multi-descriptor packets
      splice, net: avoid MSG_MORE when the bvec array fills
      SUNRPC: Fix TCP-with-TLS transport class identification

Axel Mierczuk (1):
      ipvs: validate cport in received sync records

Baek Kyu, Kim (1):
      iio: dac: mcp4725: Update the cached DAC value only on success

Baochen Qiang (1):
      wifi: ath12k: fix truncated TX buffer DMA address in MSDU ext descriptor

Baoli Zhang (1):
      ASoC: SOF: ipc4-topology: Fix pin format leak in process widget setup

Bartosz Golaszewski (4):
      gpio: mpc8xxx: use a helper variable to store the address of pdev->dev
      software node: only let the owner release a managed node
      gpio: sodaville: fix use-after-free bug when registering the irqchip
      gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()

Bas Nieuwenhuizen (1):
      drm/amdgpu: Check cs flags.

Beata Michalska (1):
      arm64: errata: Add Cortex-A715/A720 AMU core counter workaround

Ben Cressey (1):
      arm64: kexec: use a typed entry to fix kCFI oops

Billy Tsai (1):
      dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs

Binbin Deng (4):
      Bluetooth: hci_core: Initialize IRK before publication
      Bluetooth: hci_core: Initialize link key before publication
      Bluetooth: hci_core: Initialize LTK before publication
      btrfs: wait for a grace period before freeing a new device

Binbin Zhou (1):
      mmc: sunxi: Use devm_mmc_alloc_host() helper

Biren Pandya (1):
      media: cec: disable delayed work before freeing an interrupted transmit

Bjorn Helgaas (1):
      nvme: fix various comment typos

Boyan Liu (1):
      scsi: sd_zbc: Cap zone report count by buffer size

Bradley Morgan (2):
      panic: flatten nmi_panic control flow
      powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller

Breno Leitao (2):
      net: ena: Keep the RX buffer mapped if skb allocation fails
      netpoll: fix a use-after-free on shutdown path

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

Cen Zhang (11):
      Bluetooth: hci_sync: Protect resolving-list lookups
      Bluetooth: hci_core: Keep link-key filtering inside RCU
      Bluetooth: hci_sync: Copy the resolving-list IRK under RCU
      Bluetooth: hci_core: Initialize advertising RPA work only once
      ALSA: pcm: Protect delay DMA sync against concurrent HW_FREE
      ALSA: jack: Pin the module while debugfs files are open
      ALSA: aloop: Keep shared timer callbacks alive through close
      ALSA: ump: Drain sequencer callbacks before freeing their client
      ocfs2/dlmfs: keep the superblock alive during lock work
      ocfs2: advance locking_state through the live cursor
      ocfs2: serialize inode journal access with shutdown

Cen Zhang (Microsoft) (2):
      netfilter: xt_recent: do not call remove_proc_entry() under recent_lock
      rds: tcp: unregister sysctl before tearing down listen socket

Changyul Lee (3):
      net/mlx5: macsec: Don't remove fs_id when adding a rule fails
      iio: trigger: free the trigger ID after device_del()
      scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Chaosheng Qu (1):
      tracing/osnoise: Don't start a kthread in timerlat user-space mode

Chase Hiltz (1):
      ipv4: route: don't blackhole in-use routes when retiring fnhe routes

Chaz Bailey (1):
      usb: typec: nb7vpq904m: Set client data in probe to avoid crash on remove

Chen Cheng (2):
      dm snapshot: split discards on chunk boundaries
      dm snapshot: fix discard writing into the next COW chunk

Chen Ni (2):
      watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare
      HID: hid-sensor-custom: Convert comma to semicolon

Chen Yuxi (1):
      ASoC: wm8962: Fix broken headset button caused by wrong guard constant

Cheng Yongkang (5):
      io_uring/timeout: don't rearm a multishot timeout on cancel
      io_uring/rsrc: keep the old file when a file update fails
      net: bridge: disable MRP ports before the FDB flush in del_nbp()
      fs/proc: fix the write length returned by proc_sys_call_handler()
      fs/splice: clamp an over-reported write_iter result

Chengchang Tang (1):
      RDMA/hns: Fix missing CQE when UD QP use different SL

Chengfeng Ye (2):
      ipvs: Defer application parent freeing until after RCU readers
      ipvs: fix protocol data lifetime during namespace teardown

Chenguang Zhao (1):
      i40e: xsk: fix multi-buffer XDP_PASS skb construction

Chi Zhiling (1):
      exfat: fix used_clusters accounting during cluster allocation

Chris J Arges (1):
      net: prevent receive header offset overflow during decapsulation

Chris Lew (1):
      net: qrtr: ns: Ignore ENODEV failures in ns

Chris Lu (1):
      Bluetooth: btmtk: Validate the firmware layout before parsing it

Chris Mason (14):
      mm/khugepaged: preserve dirty bits when collapsing PTE-mapped THPs
      bpf: Require prog fd or capability for cgroup detach
      bpf, cgroup: Keep the skb network offset signed
      bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6
      bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()
      bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()
      bpf: Move the transport header with the moved headers
      bpf: Check the offset in bpf_skb_generic_{push,pop}()
      nvmet-rdma: disconnect only established queues
      nvmet-rdma: take a device off the list last
      nvmet-rdma: queue the release work under the mutex
      nvmet-rdma: disconnect a queue on device removal
      tcp: Drop any segments if DEFER_CONNECT is set.
      vt: serialise the producers of the flip buffer

Christian Brauner (4):
      init: flush async file closing
      coredump: prevent TIF_NOTIFY_SIGNAL from interrupting coredumps
      aio: don't let exit_aio() return before complete() is done
      fs: don't silently unmount busy mounts

Christian Göttsche (1):
      jbd2: set JBD2_LOADED under j_state_lock

Christian Loehle (2):
      cpufreq: Serialize global boost updates
      cpufreq: Preserve global boost state on failed updates

Christian Schmidbauer (2):
      net: stmmac: dwmac1000: don't discard frames with only a checksum error
      net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path

Christoph Hellwig (1):
      direct-io: remove IOCB_NOWAIT support

Christopher Hoover (2):
      iio: temperature: hid-sensor-temperature: Use per-instance callbacks
      iio: humidity: hid-sensor-humidity: Use per-instance callbacks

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

Cosmin Ratiu (3):
      net/mlx5e: Serialize TC and IPsec offload exclusion counters
      net/mlx5e: IPsec, don't match upper proto selectors in crypto offload TX
      xfrm: Don't clobber inner headers when already set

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

Dan Carpenter (1):
      smb/client: Prevent error pointer dereference

Daniel Machon (3):
      net: lan966x: don't free XDP buffers in fdma tx clear with budget 0
      net: sparx5/lan969x: release the in-flight slot of a stale TX skb
      net: lan966x: don't disable hardirqs in fdma tx clear path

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

David Carlier (3):
      tracing/eprobe: Install the trigger for every instance that enables the eprobe
      tracing/user_events: Don't free an event that a dynamic event still references
      tracing: Ignore .function on the function trace event

David Howells (3):
      rxrpc: Fix lack of short-send handling in rxrpc_kernel_send_data()
      rxrpc: Fix aborting in rxperf test server
      rxrpc: Fix sendmsg length

David Laight (1):
      locking/osq_lock: Clarify osq_wait_next() calling convention

David Rosca (1):
      drm/amdgpu: Fix VCE buffer size check for DPB and input surface

David Woodhouse (1):
      KVM: x86/xen: Enforce 4-byte alignment of vcpu_info registration

Davidlohr Bueso (2):
      cxl/test: Map mock device nodes to an online node
      mctp: accept MSG_CMSG_COMPAT in recvmsg

Deep Shah (1):
      RDMA/siw: Fix use-after-free in siw_mem_id2obj()

Deepanshu Kartikey (1):
      batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Denis V. Lunev (1):
      ovl: release the upperdir/workdir in-use locks before the umount sync

Devin Wittmayer (1):
      wifi: mt76: mt7921: honour FIF_FCSFAIL instead of hardcoding drop_err

Dezhen Lu (1):
      RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G

Dhruva Gole (1):
      cpufreq: make cpufreq_boost_enabled() return bool

Dimitris Charisis (1):
      maple_tree: fix maple_range_64 crashes in RCU mode

Ding Feng (1):
      zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()

Dmitry Baryshkov (2):
      regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI
      drm/msm/a5xx: don't read the GPMU registers on GPUs without a GPMU

Dmitry Bogdanov (1):
      nvme-tcp: fix usage of page_frag_cache

Dmitry Morgun (1):
      fs/ntfs3: check return values in indx_delete_entry()

Dmitry Torokhov (2):
      Input: destroy force-feedback device on input unregistration
      gpiolib: of: return -ENOENT from of_gpio_count() stub

Donggeun Yoo (1):
      iommufd: Keep reserved IOVA ranges when a replace within one IOAS fails

Eduardo Mucelli Rezende Oliveira (3):
      bootconfig: Trim unquoted values at end of file
      tools/bootconfig: Close only opened braces in compact output
      tools/bootconfig: Use the registered global tracing parameter names

Edward Adam Davis (1):
      dm cache: reject kcopyd client destory if it setup failed

Eren Çakar (1):
      HID: letsketch: skip string descriptors the firmware does not implement

Eric Biggers (1):
      fscrypt: Initialize ->ci_master_key before publication

Eric Dumazet (18):
      tcp: do not let tcp_collapse() drive sk_forward_alloc negative
      soreuseport: annotate data-races around reuse->socks[] and num_socks
      tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
      tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND
      calipso: do not charge request socket options to the listener
      bonding: fix slave_cnt leak on XDP enslave failure
      fou: gue: check IP version of held packets for direct IP encapsulation
      udp: do not use a cross-family sk_rx_dst in early demux
      net: gro: compare skb->protocol in gro_list_prepare()
      nsh: limit recursion in nsh_gso_segment()
      sit: charge ip_tunnel_prl_entry allocations to memcg
      tcp: use the echoed source route in cookie_v4_check()
      ip6mr: clear skb->cb[] in reg_vif_xmit()
      tun: clear stale skb->protocol of NAPI frags skbs
      net: gro: do not undo remote checksum offload on merged packets
      net: wait for in-flight device unregistrations before netns dismantle
      tun: flush uc and mc addresses in TUNSETLINK
      ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()

Eric Van Hensbergen (2):
      fs/9p: switch vfsmount to use v9fs_get_new_inode
      fs/9p: rework qid2ino logic

Erni Sri Satya Vennela (1):
      hv_netvsc: Stop PPI parsing on invalid metadata

Fabricio Akio (1):
      power: supply: qcom_smbx: set the charge enable after software control

Fan Wu (3):
      media: marvell: mcam: stop DMA and cancel s_bh_work before freeing DMA buffers
      usb: typec: qcom-pmic-typec: disable cc_debounce_dwork on stop
      usb: typec: qcom-pmic-typec: drain cc_debounce_dwork if port_start() fails

Felix Fietkau (1):
      wifi: mt76: mt7915: clear wcid mask under mutex after RCU pointer clear

Felix Gu (1):
      phy: ingenic: fix unbalanced regulator disable in exit

Felix Radensky (1):
      hwmon: (pmbus/mp2975) Get vout fault limits dynamically

Feng Ning (1):
      staging: media: atomisp: use array3_size() for overflow-safe allocation

Fernando Fernandez Mancera (1):
      netfilter: x_tables: check target name before accessing verdict

Filipe Manana (6):
      btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
      btrfs: fix off-by-one end offset check in report_setget_bounds()
      btrfs: send: fix invalid access to inline extents in clone_range()
      btrfs: abort transaction on failure to update inode after hole punching
      btrfs: unfold transaction abort at __btrfs_update_delayed_inode()
      btrfs: fix delayed inode count leak after failure to delete inode ref

Filippo Falezza (1):
      wifi: ath10k: Stop unanswered temperature reads

Florian Fainelli (11):
      net: dsa: b53: Enable IGMP and MLD control packet CPU copies
      net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
      net: dsa: b53: Force flow control for BCM5301X CPU port(s)
      net: dsa: b53: restore the NSP IMP port 2 Gbps mode
      MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
      MIPS: SB1250: Validate and update IRQ affinity
      net: bcmasp: fix network filter lookup and wake filter pair allocation
      net: dsa: b53: initialize the jumbo frame size register offset
      net: dsa: b53: fix the SRAB grant timeout check
      net: dsa: b53: use the correct override register 2 Gbps bit
      net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365

Florian Westphal (2):
      netfilter: nft_ct: expectation timeouts are passed in milliseconds
      netfilter: nat: zero newrange before filling it in

Frederic Konrad (1):
      spi: cadence-quadspi: Fix race between DMA completion and transfer start

Fredric Cover (1):
      smb: client: fix out-of-bounds read in dfs_parse_target_referral()

Fuad Tabba (2):
      irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
      irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure

Furong Xu (1):
      net: stmmac: Set dma_sync_size to zero for discarded frames

Gabriel Krisman Bertazi (1):
      io_uring/sqpoll: Increase task_work submission batch size

Gal Pressman (2):
      net/mlx5e: IPsec, Fix out-of-bounds comparison of neighbour keys
      net/mlx5e: Release FIB event work flows before dropping RTNL

Gautam Menghani (5):
      KVM: PPC: Book3S HV: Avoid spurious interrupts caused by LPCR_MER bit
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

Giuseppe Scrivano (2):
      ovl: do not always clear absolute_redirect
      ovl: return EIO if the lowerdata is missing

Golla Nagendra (2):
      dmaengine: zynqmp_dma: Fix PM rollback on sw_desc_pool alloc failure
      dmaengine: zynqmp_dma: Free sw_desc_pool on desc_pool_v alloc failure

Greg Kroah-Hartman (2):
      mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()
      Linux 6.6.164

Gregory Price (Meta) (9):
      mm/mmzone: read the zoneref slot once in zonelist_zone()
      mm/page_alloc: detect zonelist rebuilds from memory hot-add
      mm/page_alloc: snapshot the preferred zone against shrink rebuilds
      mm/mmzone: read each zoneref slot once when filtering by nodemask
      mm/page_alloc: retry allocations that raced with a zonelist rebuild
      mm/hugetlb: retry the pool walk when the zonelist is rebuilt
      mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt
      mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()
      mm/page_alloc: don't undo another isolation in alloc_contig_range

Guanghui Yang (1):
      btrfs: roll back sprout setup after device add failure

Guanglei Zhu (1):
      tpm: eventlog: check the payload size before reading tag events

Guangshuo Li (5):
      gpio: mpc8xxx: Fix potential use-after-free of IRQ domain
      crypto: omap-des - fix crypto engine cleanup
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

Guixin Liu (1):
      cxl/region: Unregister the pmem region when the bridge is unbound

Guixiong Wei (1):
      KEYS: do not let an unmatched key decide the search result

Haishuang Yan (1):
      net: do not run out of frags in alloc_skb_with_frags()

Hamza Mahfooz (1):
      net: mana: report RX checksum offload for IPv6

Han Gao (1):
      riscv: efi: Map runtime MMIO with device attributes

Hao Sun (2):
      bpf: Fix uninit read for non-fetch atomics on partially spilled slots
      bpf: Fix uninit read for helper mem args on partially spilled slots

Haobin Wu (1):
      9p: skip intermediate directory entry name copy in p9dirent_read()

Haotian Zhang (1):
      ASoC: rockchip: fix device node reference leak in rk3288_hdmi_analog

Heiko Carstens (11):
      s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
      s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
      s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
      s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
      s390/cert_store: Fix error handling of get_user_session_keyring()
      s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
      s390/cert_store: Do not search the process keyrings for the cert_store keyring
      s390/cert_store: Validate hash length in check_certificate_valid()
      s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
      s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()
      s390/cert_store: Initialize ism array in query_diag320_subcodes()

Heng Qi (1):
      linux/dim: move useful macros to .h file

Henry Hu (1):
      ksmbd: fix iface_list use-after-free during server reset

Henry Martin (3):
      sctp: fix skb_over_panic when adding addresses with a pending delete of another family
      ip6mr: prevent info-leak in ip6mr_cache_report()
      KEYS: Fix crash on big_key read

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

Hui Su (2):
      sched/pelt: Fix u32 truncation of the PELT period count
      perf evsel: Restrict incremental open error unwind

Hungyu Lin (3):
      vfs: preserve subsecond timestamps at filesystem time limits
      tsacct: Keep task begin times stable across suspend
      timekeeping: Read getboottime64() offsets under the sequence counter

HyeongJun An (2):
      fs/adfs: bound directory entry name length in adfs_fplus_getnext()
      ALSA: seq: Don't leak the extension cell pointer in the bounce payload

Hyunjung Ko (1):
      tpm: flush timeout work outside buffer_mutex to avoid deadlock

Hyunwoo Kim (2):
      tcp: fix NULL pointer dereference when restarting a Fast Open listener
      tcp: do not coalesce segments after FIN

Ian Abbott (1):
      comedi: comedi_bond: Fix leak of opened device references

Ian Bridges (2):
      ksmbd: let the owner read and change the DACL when no ACE names it
      ksmbd: skip metadata-only opens in sharing checks

Ian Ray (1):
      mmc: sdhci-esdhc-imx: map unsupported driver type to Type B

Ian Rogers (3):
      perf test code-reading: Fix duplicate kernel maps and machine leak
      perf build: Clean libperf-gtk.so in 'make clean'
      perf lock contention: Filter events before creating lock_stat

Ido Schimmel (1):
      ipv4: Unmask upper DSCP bits in input route lookup

Igor Opaniuk (1):
      net: qrtr: ns: keep notifying local servers after a failed send

Igor Pylypiv (1):
      ata: libata-sata: allow re-enabling NCQ with the same queue_depth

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

Ingo Molnar (2):
      perf/bpf: Change the !CONFIG_BPF_SYSCALL stubs to static inlines
      perf/bpf: Mark perf_event_set_bpf_handler() and perf_event_free_bpf_handler() as inline too

Iustin Stolniceanu (1):
      net: phy: c45: select BASE-T1 type for the forced speed

Ivan Verbovoy (1):
      Input: da7280 - do not advertise FF_GAIN

Jackie Liu (1):
      drm/amd/display: Fix logger leak on perf trace allocation failure

Jacob Moroni (1):
      RDMA/core: Clear driver_udata before destroying objects in rdma_core

Jaewon Jung (1):
      tracing: Avoid undefined shifts for zero histogram map size

Jaeyeong Lee (1):
      net/tls: serialize context removal in tls_device_down()

Jakub Kicinski (1):
      eth: bnxt: don't leak buffers when XDP agg buffer allocation fails

Jamal Hadi Salim (4):
      net/sched: sch_teql: reject qdiscs from another network namespace
      net/sched: act_ife: encode configured zero metadata values
      net/sched: act_ife: require a full Ethernet header on egress
      net/sched: codel: bound the dropping loop per dequeue call

James Clark (1):
      net: ethernet: ti: am65-cpts: adjust perout genf following ptp changes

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

Jarkko Sakkinen (5):
      KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
      KEYS: Verify the key identity in __key_unlink_begin
      KEYS: Expand key->{datalen,quotalen} to unsigned int
      KEYS: Fix asym key overflow in keyctl_pkey_verify()
      KEYS: trusted: Update static calls before init

Jay Vadayath (1):
      dm-raid: bound array_position before indexing failed_devices

Jean-Baptiste Maneyrol (7):
      iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change
      iio: inv_sensors: convert to kernel types
      iio: inv_sensors: better timestamp alignment when using watermark
      iio: inv_sensors: improve period measurement by using a longer delay
      iio: inv_sensors: prevent timestamps going back in time in transitions
      iio: inv_sensors: fix estimated value larger than interrupt timestamp
      iio: inv_sensors: do not compute period estimation when updating odr

Jean-Paul Sergent (1):
      net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Jeff Johnson (1):
      Revert "wifi: ath10k: Stop unanswered temperature reads"

Jeff Layton (1):
      statx: don't leak STATX_ATTR_CHANGE_MONOTONIC in stx_attributes_mask

Jens Axboe (12):
      io_uring: enable toggle of iowait usage when waiting on CQEs
      io_uring: cleanup handle_tw_list() calling convention
      io_uring: pass in counter to handle_tw_list() rather than return it
      io_uring/sqpoll: manage task_work privately
      io_uring: wake SQPOLL task when task_work is added to an empty queue
      io_uring/sqpoll: use the correct check for pending task_work
      io_uring/sqpoll: early exit thread if task_context wasn't allocated
      io_uring/sqpoll: ensure that normal task_work is also run timely
      io_uring: signal SQPOLL task_work with TWA_SIGNAL_NO_IPI
      io_uring/sqpoll: ensure task state is TASK_RUNNING when running task_work
      io_uring: fix task_work add use-after-free with SQPOLL
      net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

Jerome Brunet (1):
      ASoC: meson: axg-fifo: request the irq with the clock enabled

Jerome Marchand (1):
      bpf: Specify access type of bpf_sysctl_get_name args

Jerome Mohm (1):
      vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore

Jesse Zhang (1):
      drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()

Jia Jia (3):
      scsi: target: Validate REGISTER AND MOVE TransportID length
      vhost-scsi: preserve event ordering
      vhost-scsi: do not relock event vq mutex on send_evt fallback

Jiabin Deng (1):
      net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported

Jiahao Xu (1):
      net: usb: cdc_ncm: don't underflow the NDP room check

Jiale Yao (7):
      wifi: ath12k: avoid IDR mutation during pending mgmt TX cleanup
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

Jiayuan Chen (3):
      veth: clear rx queue hint in veth_xmit
      ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check
      ipv4: fix conntrack defrag forwarding after ip_frag_reinit()

Jingbo Xu (1):
      fuse: don't bump attr_version for async direct read completion

Jiri Slaby (SUSE) (1):
      tty: fix misapplied compat_ptr() in tty_compat_ioctl()

Jiwoo Kim (1):
      ksmbd: pin parent dentries in SMB2 CREATE ACL path

Joas Antonio dos Santos (6):
      net/mlx5: macsec: free struct mlx5_fs_id after an RCU grace period
      netfilter: nf_conntrack_sip: fix OOB read in ct_sip_parse_transport()
      openvswitch: advance by the real header length in get_ipv6_ext_hdrs()
      gtp: free the skb after handling an echo response
      Bluetooth: hci_qca: clear qca_memdump when discarding dump packets
      mac802154: llsec: reject secured frames with security level 0

Johan Hovold (11):
      USB: cdc-acm: fix NULL-deref on hangup
      USB: serial: garmin_gps: fix deadlock on reset request
      USB: serial: upd78f0730: fix NULL-deref on hangup
      USB: serial: io_edgeport: fix NULL-deref on early status
      USB: serial: io_edgeport: fix potential close() use-after-free
      USB: serial: io_edgeport: fix potential NULL-deref at open
      USB: serial: io_edgeport: move initial termios update to open()
      USB: serial: io_edgeport: fix potential fifo corruption
      USB: serial: io_edgeport: fix potential use-after-free on disconnect
      USB: serial: io_edgeport: serialise MCR accesses
      usb: typec: qcom-pmic: fix use-after-free on late probe errors

Johannes Berg (4):
      wifi: mac80211: mesh: don't linearize SKBs unnecessarily
      wifi: mac80211: fix IEEE80211_TX_CTL_REQ_TX_STATUS mixup
      wifi: nl80211: reject zero RNR/MBSSID elements
      wifi: mac80211: limit injected HT/VHT MCSes

Johannes Weiner (1):
      mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES

John Crispin (1):
      wifi: mt76: mt7996: disable the RX NAPIs before the DMA cleanup

John Johansen (2):
      apparmor: fix check SCTP bind, and connect permission checks
      apparmor: advertise that sctp is being mediated

Joonhoe Kim (1):
      usb: typec: mux: fsa4480: Keep the USB 2.0 switch on in DP-only modes

Jose Fernandez (Anthropic) (1):
      mm/filemap: stop fault-around when the walk steps back

Josef Bacik (42):
      ext2: only flush DIRSYNC directories on every change
      nvmet-tcp: limit the connections accepted per work run
      mm/hugetlb: don't clear the resv_map of a VMA whose lock is held
      mm/userfaultfd: wake all waiters on unregister
      bpf: Use the frame mem type in devmap egress XDP
      bpf: Reject sleepable programs for task_vma iterator
      bpf: Look at all 64 bits of a BPF_JSET mask on 32-bit
      bpf: Assume no bounds for buffers behind a tail call
      bpf: Assume no bounds for a writable tp with tail calls
      bpf: Keep the symbols of a program until it has ended
      bpf, cpumap: Hold the device of frames in the queue
      bpf: Let bpf_dynptr_write() mark a global function
      bpf: Follow the head if an skb is written from a slice
      blk-throttle: pass the I/O counts of a dead group on
      blk-throttle: make blkio.reset_stats reset I/O counts
      block: don't enter reclaim under rq_qos_mutex
      blk-mq: don't trust the cookie in blk_mq_poll()
      mm/memory_hotplug: resize zones under their seqlock
      mm/page_alloc: keep the pagesets of an empty zone
      comedi: addi_apci_1500: fix clearing of the gate enable
      comedi: ni_660x: don't poll without a DMA channel
      comedi: ni_tio: Fix overflow of the clock period
      comedi: vmk80xx: report failed transfers of the K8061
      iio: addac: ad74413r: fix the values of set_multiple
      iio: hid-sensors: fix a division by zero
      misc: vmw_vmci: wait for callbacks in event unsubscribe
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
      iio: adc: ad7923: add the AD7927 to the SPI ID table
      serial: rda: free the interrupt on shutdown
      w1: w1_therm: lock the list of slaves for the bulk read

Josef Schlehofer (1):
      dm-crypt: defer async write submission to write thread

Joseph Qi (3):
      smb: client: hold the inode across cifs_oplock_break()
      smb: client: skip NULL channel in __cifs_put_smb_ses()
      smb: client: hold server ref while queueing reconnect work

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

Julius Bairaktaris (2):
      ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer
      ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer

Jun Yang (1):
      net: bridge: use one headroom snapshot for ND replies

Junyoung Jang (2):
      igmp: use the joined device when leaving a multicast group
      fuse: skip dcache instantiation for readdirplus names with embedded NUL

Jérémy Jean (4):
      apparmor: check connect permission for SCTP
      crypto: caam - reject overlong RSA CRT parameters
      crypto: essiv - fix use-after-free in AEAD path
      ovl: reject different lower idmaps on the same fs

Kai Vehmanen (1):
      ALSA: hda: intel: Release i915 power also when delayed probe fails

Kalpesh Solanki (1):
      tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK

Karan Sanghavi (1):
      iio: invensense: Prevent possible integer overflow while multiplication

Karl Mehltretter (4):
      iio: trigger: Return an error when the trigger has no free irq
      mtd: core: avoid double-free of OTP NVMEM device
      parisc: Fix register corruption in 32-bit dynamic ftrace
      parisc: irq: Trace hardirq state in do_cpu_irq_mask()

Karol Kolacinski (1):
      ice: E822: keep Tx timestamps disabled during offset calibration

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

Kiran K (1):
      Bluetooth: btintel: Add support for BlazarI

Kirtikumar Anandrao Ramchandani (1):
      dm cache: validate the discard block size before narrowing

Koichiro Den (1):
      dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Konrad Dybcio (1):
      soc: qcom: pmic_glink: Avoid losing early rpmsg probe

Kordian Chmielewski (7):
      net: bcm4908_enet: fix the TX ring wrap
      net: bcm4908_enet: drop a TX frame whose DMA mapping failed
      net: bcm4908_enet: release the TX ring on stop
      net: bcm4908_enet: unmap the buffer of a dropped RX frame
      net: bcm4908_enet: unmap RX buffers on stop with their mapped size
      net: bcm4908_enet: publish the buffer address before OWN
      net: bcm4908_enet: order the TX ring index accesses

Krystian Kaniewski (2):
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

Kyle Huey (7):
      perf/bpf: Reorder bpf_overflow_handler() ahead of __perf_event_overflow()
      perf/bpf: Create bpf_overflow_handler() stub for !CONFIG_BPF_SYSCALL
      perf/bpf: Remove #ifdef CONFIG_BPF_SYSCALL from struct perf_event members
      perf/bpf: Call BPF handler directly, not through overflow machinery
      perf/bpf: Remove unneeded uses_default_overflow_handler()
      perf/bpf: Allow a BPF program to suppress all sample side effects
      perf/bpf: Don't call bpf_overflow_handler() for tracing events

Kyle Pepper (1):
      Bluetooth: reject invalid LE supervision timeout relationships

Kyle Zeng (12):
      tcp: wait for TIME_WAIT teardown before freeing per-netns ehash
      ip6mr: Serialize multicast router socket ownership
      net: protect negative destination advice with RCU
      net: require a full socket in sock_confirm_neigh()
      ipvlan: make outbound skb headers writable
      udp: check frag_list IP family before using skb_segment_list()
      macsec: reject frames that decapsulate into runt Ethernet frames
      net/rds: Do not unpin a page after a failed atomic pin
      mptcp: reject DATA_ACKs against a reversed send interval
      ipv4: keep XFRM headers out of corked skb lengths
      sctp: avoid requeueing pending control chunks
      tracing/filters: Treat zero-length dynamic strings as empty

Kyrylo Biryuk (2):
      dm zoned: back off when reclaim cannot make progress
      dm zoned: do not reclaim a random zone into another random zone

Lance Yang (3):
      mm/ksm: fix userfaultfd protection during merge and unmerge
      khugepaged: fix readahead lock inversion in collapse_file()
      mm/memory_hotplug: fix missing rollback in __add_pages()

Laveesh Bansal (1):
      netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()

Leon Hwang (1):
      bpftool: Compute map size of light skeletons at runtime

Leon Romanovsky (1):
      PCI/P2PDMA: Do not tear down the allocate attribute on registration failure

Li RongQing (3):
      team: fix promisc/allmulti leak in team_port_add error path
      ublk: use global index for reported zones
      cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

LiangCheng Wang (1):
      ASoC: max98090: keep the MIC boost across mic input power-up

Lianjie Wang (2):
      gpio: virtio: bound the line names block by its configured size
      gpio: virtio: compute the line names size in a size_t

Linfeng Sun (6):
      vdpa_sim: serialize IOTLB updates with dataplane access
      vhost: reject invalid IOTLB update permissions
      vhost-scsi: validate event queue descriptor direction
      vhost-scsi: reject delayed virtqueue setup
      vhost: reject backend enable without a kick file
      vhost-vdpa: initialize state before publishing cdev

Lingbo Kong (2):
      wifi: ath11k: fix ack signal strength calculation
      wifi: ath11k: modify the calculation of the average signal strength in station mode

Linmao Li (1):
      crypto: mxs-dcp - handle zero-length skcipher requests

Linus Torvalds (1):
      net: dpaa2-eth: fix objtool warning and logic bug

Linus Walleij (3):
      dmaengine: ste_dma40: Fix cyclic transfer residue
      dmaengine: ste_dma40: Recover coalesced cyclic callbacks
      dmaengine: ste_dma40: Preserve the LCPA I/O address space

Liu Chao (1):
      Input: goodix - reject a bak_ref length that cannot hold the checksum

Liu Dalin (1):
      rtc: ftrtc010: use devm clock APIs to fix use-after-disable in remove

Lorenzo Bianconi (5):
      net: ethernet: mtk_wed: introduce versioning utility routines
      net: stmmac: drop split frames on AF_XDP zero-copy RX
      net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
      net: stmmac: fix TX coalesce race and div-by-zero in XDP/legacy path
      netfilter: flowtable: reset transport header after nf_flow_encap_pop()

Luca Weiss (1):
      arm64: dts: qcom: sm7225-fairphone-fp4: Disable PMK8350 PON

Luiz Augusto von Dentz (18):
      Bluetooth: Fix not updating of hdev->commands[] after reset
      Bluetooth: btintel: Check if controller is ISO capable on btintel_classify_pkt_type
      Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet
      Bluetooth: mgmt: Fix read_index_list() buffer overflow
      Bluetooth: hci_core: Take req_sync lock in hci_power_on()
      Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_sync()
      Bluetooth: hci_event: Fix not using key encryption size when its known
      Bluetooth: SMP: Serialize link key updates from smp_notify_keys()
      Bluetooth: SMP: Check smp_data before using SMP_DEV()
      Bluetooth: SMP: Don't create the BR/EDR channel while unregistered
      Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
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

Mahanta Jambigi (2):
      net/smc: fix lgr/lnk lifetime vs diag reader race
      net/smc: fix link group ownership in handshake abort

Mahe Tardy (1):
      libbpf: fix log level propagation for light skeleton loaders

Mani Tofigh (3):
      eventpoll: wake the next waiter when a woken waiter is killed
      blk-mq: take quiesce_lock when removing a queue from the tag set
      nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Manuel Ebner (1):
      docs, kprobes: Fix bracket

Marc Herrero (1):
      ASoC: qcom: audioreach: only disconnect the route a mixer control owns

Marek Behún (1):
      net: sfp: add quirk for Lantech 8330-265D

Marek Szyprowski (3):
      dma-coherent: serialize reserved memory pool initialization
      dma: swiotlb: Properly tear down the default pool on exit
      dma: swiotlb: Serialize restricted DMA pool initialization

Mario Limonciello (1):
      drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence

Mark Bloch (1):
      net/mlx5: Lag, free steering resources on LAG destroy failure

Mark Bundschuh (1):
      dm: fix infinite loop in dm_blk_do_report_zones()

Mark Korenberg (1):
      ublk: publish a new device by its id only once it is set up

Martyn Welch (1):
      gpio: mpc8xxx: Add wake on GPIO support

Masami Hiramatsu (Google) (15):
      tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
      tracing/eprobe: Disallow attaching eprobes to fprobe events
      tracing/probes: Check enabled and busy state before unlinking sibling probes
      tracing/probes: Fix missing BTF kind checks in char pointer/array helpers
      tracing/probes: Fix user-space dereference string array store type
      tracing/probes: Reject array count on non-dereference string sources
      tracing/probes: Fix BTF bitfield parsing and out-of-bounds buffer write
      kprobes: Adopt guard() and scoped_guard()
      kprobes: Fix error return and slot leak in __register_kprobe()
      kprobes: Validate re-registration earlier in register_kretprobe()
      kprobes: Switch ftrace ops when adding probe with post_handler
      tracing/probes: Enable newly appended probe when target event is enabled
      tracing/filters: Check for missing operand after operator in parse_pred()
      tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings
      tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison

Matt Turner (1):
      vgacon: Fall back to the dummy console if mapping VGA memory fails

Matthew Whitehead (1):
      scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Maxime Bélair (1):
      apparmor: fix table_size() integer overflow on 32 bit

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

Melissa Wen (3):
      drm/amd/display: declare amdgpu_dm_atomic_state_template as an event class
      drm/amd/display: copy function name into dcn_fpu trace event
      drm/amd/display: copy function name into dcn_optc_lock_unlock_state trace event

Miaoqing Pan (1):
      wifi: ath11k: fix NULL dereference in ahb remove when QMI init incomplete

Michail Andreas Michalopoulos (2):
      netfilter: flowtable: extend ct timeout of offloaded GRE flows
      ksmbd: sign the last response of a compound that ends early

Michal Swiatkowski (1):
      ice: use global queue index in TC to-queue offload

Michał Kopeć (2):
      ALSA: hda/core: Stop capability walk on empty capability header
      ASoC: mediatek: mt8188: Constrain UL8 FE to its back end's capabilities

Mike Christie (1):
      ublk: Limit dev_id/ub_number values

Mikhail Malyshev (1):
      io_uring/io-wq: apply the current cpuset to new workers

Miklos Szeredi (2):
      fuse: fix possible UAF in fuse_direntplus_link()
      fuse: limit name size in listxattr

Mikulas Patocka (10):
      dm-sysfs: fix misbehavior if kobject_init_and_add fails
      dm persistent data: test return value of node_copy
      dm persistent data: don't ignore writeback errors
      dm persistent data: don't leak bufio buffer if find_leaf fails
      dm-cache: fix NULL pointer dereference on open failure
      dm-cache: fix ending a cursor that never began
      dm-integrity: don't attempt to commit journal on disabled device
      dm-thin: fix data corruption if discard races with regular I/O
      dm-thin: fix leak if __set_snapshot_details fails
      dm-thin: fix parsing of feature arguments

Milan P. Gandhi (1):
      scsi: mpi3mr: Validate reply frame size bounds

Ming Qian (1):
      media: verisilicon: Fix kernel panic due to __initconst misuse

Ming-Hung Tsai (1):
      dm: fix use-after-free when dm_get_device() widens the open mode

Mohamed Ahmed (1):
      drm/nouveau: do not return early from a synchronous VM_BIND

Mohammed EL Kadiri (1):
      keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP

Mostafa Saleh (1):
      iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs

Muchun Song (1):
      mm: list_lru: fix UAF for memory cgroup

Munique Feitoza (1):
      drm/nouveau: Fix CE channel creation on pre-Kepler GPUs

Myeonghun Pak (3):
      serial: sh-sci: Unregister UART on sysfs setup failure
      ASoC: rt5645: Shut down the button timer on removal
      memory: tegra: Shut down Tegra210 EMC timers before teardown

Naman Gulati (1):
      netdev-genl: ignore NETDEV_UNREGISTER rebroadcasts

Namhyung Kim (2):
      perf symbol: Fix symbol loading from libbfd
      perf symbol: Add missing symsrc__destroy() for libbfd

Namjae Jeon (5):
      ksmbd: disconnect on invalid encryption transform flags
      ksmbd: cache the resolved share path for durable reconnects
      ksmbd: fix durable reconnects for root shares
      ksmbd: fix fd_limit accounting across durable reconnects
      ksmbd: return complete and aligned stream information

Nathan Chancellor (5):
      qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
      powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()
      net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
      mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
      rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()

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

Niklas Cassel (15):
      ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
      null_blk: fix opening closed zones at the active zone limit
      null_blk: don't finish zones to set them read-only or offline
      ata: libata-scsi: fix MODE SELECT handling of data after the mode page
      ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
      ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
      ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages
      ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length
      ata: libata-scsi: pass the whole mode page to the MODE SELECT handlers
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

Olga Kornievskaia (1):
      nfsd: fix possible badness in FREE_STATEID

Olivier Kaloudoff (1):
      usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)

Olivier Louvignes (1):
      mmc: jz4740: Remove the host before resetting the controller

Omar Ramadan (1):
      amt: tear down every amt device on an unregistering lower

Or Har-Toov (1):
      net/mlx5e: Add missing Ethernet multicast octets to vport_rx_bytes sum

Ovidiu Panait (1):
      net: stmmac: Track the TX DMA threshold per queue

Pablo Mazzini (1):
      hwmon: (sy7636a) fix negative temperatures

Pablo Neira Ayuso (2):
      netfilter: nft_ct: move custom expectation support to helper
      netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload

Pauli Virtanen (1):
      Bluetooth: hci_sync: fix mesh adv timeout units

Paulo Alcantara (4):
      smb: client: reclaim credits for decrypted reads with no matching mid
      smb: client: don't block dying tasks waiting for writeback on close
      smb: client: don't block dying tasks waiting for writeback on fsync
      smb: client: flush deferred handles of other names before a hard link open

Pavan Chebbi (2):
      tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported
      tg3: Skip management FW version when APE firmware is not ready

Pavel Begunkov (2):
      io_uring: don't touch sqd->thread off tw add
      io_uring/sqpoll: zero sqd->thread on tctx errors

Pengpeng Hou (5):
      irqchip/sifive-plic: Avoid signed shift in interrupt enable mask
      drm/bridge: sii902x: validate I2S data lane values
      ASoC: sta32x: make power restoration transactional
      ASoC: rt1015: make control calibration failures observable
      irqchip/mst-intc: Validate the DT interrupt range

Perry Yuan (1):
      drm/amdkfd: check CRIU SVM priv data bounds before allocating

Peter Zijlstra (2):
      locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
      locking/osq: Fix unlink queue corruption

Petr Oros (1):
      ice: allow reading the last byte of the NVM and Shadow RAM regions

Phat Dinh (1):
      perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit

Phil Sutter (1):
      netfilter: nfnetlink: Fix for interrupted hook dumps

Po-Hao Huang (1):
      wifi: rtw89: modify active scan rule for 6GHz band

Pooyan Azad (1):
      zram: fix short reads from block_state

Praneeth Balasubramanian (1):
      scsi: target: iscsi: Check for existing sessions only after authentication

Prathamesh Deshpande (1):
      net/mlx5e: IPoIB, Fix QPN lookup race

Pu Lehui (1):
      mm: fix uprobe pte be overwritten when expanding vma

Puranjay Mohan (1):
      bpf: Look at frame 0 when telling async callback entries apart

Qihang (1):
      xen/privcmd: fix double free when an irqfd is shut down twice

Qing Ming (1):
      dlm: validate node weights before building member array

Qingfang Deng (1):
      tcp: initialize send sequence numbers before deferring TFO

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

Randy Dunlap (1):
      chardev: GPIO common access methods: repair non-kernel-doc comment

Ricardo B. Marliere (1):
      scsi: ch: Make ch_sysfs_class constant

Ricardo Neri (1):
      hwmon: (coretemp) Return -ENODATA for invalid temperature readings

Richard Fitzgerald (3):
      firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
      ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()
      ALSA: hda: cs35l56: Stop cs_dsp before calling cs_dsp_power_down()

Ridong Chen (2):
      mm/page_counter: avoid integer overflow in effective_protection()
      mm/migrate: move NR_FILE_THPS on cross-node migration

Rishabh Jain (1):
      usb: pci-quirks: always assert xHCI OS ownership

Rishikesh Jethwani (2):
      tls: keep TX and RX hardware offload on the same device
      tls: only install push_pending_record for a TX context

Rob Herring (Arm) (1):
      regulator: qcom_spmi: Drop unnecessary of_find_property() call

Roman Demidov (1):
      drm/msm/a6xx: check pm_runtime_resume_and_get during resume

Rosen Penev (7):
      spi: acpi: only look up the IRQ of confirmed SPI devices
      drm/nouveau/fifo: map Kepler video engine contexts non-privileged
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

Sahaj Chaudhari (1):
      gpio: davinci: use controller-specific MMIO for BINTEN

Salah Triki (1):
      iio: temperature: mlx90614: Fix dual channel probe condition check

Salvatore Dipietro (1):
      mm/page_alloc: avoid direct reclaim and compaction for costly __GFP_NORETRY allocations

Sandipan Das (3):
      perf/x86/amd/uncore: Move discovery and registration
      perf/x86/amd/uncore: Avoid context migration from non-owners
      perf/x86/amd/uncore: Avoid PMU registration if counters are unavailable

Sasha Levin (6):
      bpf: Drop inet_conn_established from lsm sleepable hooks
      ACPI: scan: Print the offline failure message in acpi_bus_offline()
      ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()
      selftests/proc: proc-pid-vm: fix unused variable warning on non-x86
      selftests: net: reuseport_bpf_numa: include stdbool.h
      selftests: drivers/s390x: Select uvdevice tests using the target architecture

Sean Anderson (1):
      usb: dwc3: Always deassert xilinx resets

Sean Christopherson (3):
      irqbypass: Take ownership of producer/consumer token tracking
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

Shakeel Butt (2):
      io_uring/sqpoll: do the return-to-userspace work in the SQPOLL thread
      kernfs: don't repeat or skip an entry when readdir resumes

Shao Mingyin (14):
      virtio-blk: Fix zone append sector reporting in batched completion
      ata: libata-scsi: set the field pointer when rejecting CDL
      scsi: rdac: Keep the error status when controller lookup fails
      nvme-auth: use the parsed offset for the DH-CHAP key
      nvme-loop: release the target request when SG setup fails
      nvme-tcp: require the R2T offset to match the data sent
      nvme: reject invalid reconnect_delay sysfs values
      nvmet-fc: reject duplicate queue IDs on Create Connection
      nvmet-tcp: only wait for in-capsule data for inline SGLs
      nvmet: handle short reads and writes in the file backend
      nvmet: use overflow-safe range checks in the file backend
      nvmet: zns: return the namespace lookup error for Identify
      scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
      scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()

Shashank Mohan Jain (2):
      iio: magnetometer: mmc35240: leave cache-only mode before the cache sync
      errseq: don't let errseq_check_and_advance() hide later errors

Shashikirana H K (1):
      HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()

Shawn Lin (1):
      phy: rockchip: snps-pcie3: Raise the SRAM init timeout

Shen Lichuan (1):
      power: supply: Correct multiple typos in comments

Shi Hao (1):
      iio: common: fix spelling mistakes in comments

Shigeaki Asai (1):
      drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled

Shihuang Liu (1):
      net: sock_reuseport: Check program type on the migration path

Shravya KN (1):
      tg3: Fix heap overflow in unbuffered NVRAM write path

Shrikanth Hegde (1):
      PPC32: Fix hard_irq_disable to follow tracing and lockdep state

Shuai Liu (1):
      xfrm: interface: drop non-IP packets before pskb_inet_may_pull()

Shuai Zhang (1):
      Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping

Shubham Antil (1):
      xfrm: zero-initialise km_event in the replay-notify path

Shuran Liu (1):
      bpf: Fix verifier assumptions of bpf_d_path's output buffer

Shyam Sundar S K (1):
      platform/x86/amd/pmc: clear devm-managed pointers on remove to prevent stale reuse

Sicong Huang (1):
      nfp: flower: fix use-after-free in neighbour update work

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

Stefan Ghetu (2):
      ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
      ASoC: fsl_easrc: fix context ownership on repeated hw_params

Stefan Haberland (3):
      s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
      s390/dasd: Don't trust userspace-supplied result field in format check
      s390/dasd: Re-initialize RCD buffer with "V1.0" before every start

Steffen A. Mork (1):
      fbdev: fm2fb: Fix iomem access

Stephen Smalley (1):
      selinux: check MAP_SHARED_VALIDATE mappings as shared

Steven Rostedt (2):
      tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc
      tracing: Do not allow user events to add a system name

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

Takashi Iwai (12):
      ALSA: usb-audio: Fix UAC2 mixer unit request handling
      ALSA: pcmtest: Fix leak at probe error
      ALSA: hda: Use linked list for jack table
      ALSA: hda: Don't free card at probe error in vga_switcheroo handler
      ALSA: pcm: Protect delay DMA sync in forward and rewind, too
      tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path
      Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
      ALSA: pcm: Use automatic cleanup of kfree()
      ALSA: pcm: Use CLASS() for fdget()/fdput()
      ALSA: pcm: Use guard() for locking
      ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()
      ALSA: oss: Fix deadlock at unregistering (again)

Tal Zussman (4):
      btrfs: drop the extent maps of the written part of a failed ordered extent
      btrfs: update the inode item when removing a free space inode
      ceph: wait for pending fscache write in write_folio_nounlock()
      ceph: fix writeback_count leak when a bounce page allocation fails

Tapio Reijonen (2):
      gpio: pcf857x: implement get_direction()
      net: dsa: microchip: initialize the IRQ access mutex

Theodor Arsenij Larionov Trichkine (2):
      fou: reserve headroom before pushing the encap header
      ipvs: ftp: skip conntrack templates in ip_vs_ftp_out

Thinh Nguyen (7):
      usb: dwc3: gadget: Clear delayed stop on End Transfer completion
      usb: dwc3: gadget: Issue no-op Start Transfer only for stream endpoints
      usb: dwc3: gadget: Recover from End Transfer timeout
      usb: dwc3: gadget: Reject requests to a disabled endpoint
      usb: dwc3: gadget: Reset endpoint flags on controller start
      usb: dwc3: gadget: Track a timed out End Transfer
      usb: dwc3: gadget: Wait for End Transfer completion on ep disable

Thomas Fourier (2):
      btrfs: zoned: fix double free of bitmaps on clone failure
      net/mlx5e: TC, Fix double free of branch in failure

Thomas Gleixner (1):
      serial: rda: Use port lock wrappers

Thomas Huth (1):
      crypto: inside-secure - Zeroize temporary arrays on stack with sensitive data

Thomas de Gruijter (2):
      Bluetooth: MSFT: Record the filter state on Command Disallowed
      Bluetooth: MSFT: Only enable the advertisement filter with monitors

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

Trond Myklebust (1):
      SUNRPC: Don't retry using the same source port if connection failed

Tung Nguyen (1):
      tipc: reject attaching bearer of different media to the same occupied device

Tyler Baker (1):
      ASoC: soc-core: copy the DAI link names into the card

Uladzislau Zhauniarovich (1):
      arm64: suspend: Only track cpuidle context for idle tasks

Umang Pokhriyal (1):
      tun: delete the flow entries of the moved queue on detach

Uri Dar (2):
      net/mlx5: Lag, Return error when enabling MPESW without LAG support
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

Viresh Kumar (4):
      cpufreq: staticize cpufreq_boost_trigger_state()
      cpufreq: Force sync policy boost with global boost on sysfs update
      cpufreq: Introduce policy->boost_supported flag
      cpufreq: Avoid redundant target() calls for unchanged limits

Vishwaroop A (1):
      spi: tegra210-quad: Track DMA mapping state

Vladimir Petrzhikovskii (1):
      virtio_net: check RX buffer length before DMA sync

Vladimir Popov (1):
      drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()

Vladimir Zapolskiy (2):
      drm/panel: visionox-r66451: Send the brightness value MSB first
      drm/panel: visionox-r66451: Wait longer after the panel reset

Vlastimil Babka (SUSE) (1):
      mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()

Vítor Hugo Silva (1):
      hwmon: (ads7871) Add error handle from spi_setup()

Wahid Khan (2):
      wifi: cfg80211: don't truncate the merged MBSSID profile length
      ksmbd: refuse to read a handle that is not open for reading

Waiman Long (1):
      cgroup/cpuset: Run SCHED_DEADLINE shrink test on valid partition root only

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

Wilson Felipe Pereira (1):
      selftests/cgroup: test_zswap: fix implicit unsigned promotion bug in test_no_kmem_bypass

Woojin Ji (1):
      bpf: Zero-extend the index in inlined bpf_get_func_arg()

Xia Yan (1):
      ipv6: fix cached route reuse for control messages

Xiang Mei (1):
      vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()

Xiangwu Lai (2):
      dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
      scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails

Xingyuan Mo (1):
      sctp: reject forged cookie peer_addr with unknown address family

Xu Rao (3):
      usb: xhci: disable the correct slot on alloc_dev failure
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

Yevgeny Kliteynik (1):
      net/mlx5: DR, Fix out-of-bounds write when sync to HW fails

Yibo Tan (1):
      sysctl: unregister tables before freeing bitmap

Yifan Zhang (5):
      Bluetooth: validate retained LE Create CIS command length
      Bluetooth: validate retained LE Set CIG Parameters command length
      ksmbd: require NUL-terminated EA names
      tracing/probes: bound symstr stores to reserved length
      smb: client: bound invalid NTLMSSP signature diagnostic

Ying Hsu (1):
      Bluetooth: Add vendor-specific packet classification for ISO data

Yingjie Wang (4):
      ipv6: reject routes without an inet6_dev
      dm mpath: cap queue_if_no_path_timeout_secs
      dm thin: avoid wrapping no_space_timeout
      tcp: free saved_syn after an RCU grace period

Yishai Hadas (3):
      RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to match device DMA write access
      RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when XRC cap is absent
      RDMA/mlx5: Set QP event handler before firmware QPC insertion

Yongzhao Chen (1):
      net: phy: qca83xx: read resolved QCA8337 link status

Yu Kuai (1):
      md: initialize 'active_io' while allocating mddev

Yu Zhang (2):
      vhost-vdpa: drop the parent's vq callback before the call fd is released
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

Yuanfu Xie (2):
      9p: fall back to the normal open path for non-regular files
      9p: do not store the create fid on special files

Yuansheng Yang (1):
      KEYS: Protect pkey method checks against type removal

Yuho Choi (2):
      virtio_blk: Reset device on probe error paths after DRIVER_OK
      ptp: kvm: x86: Leak clock_pair page if changing its encryption fails

Yuqiang Sun (1):
      bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom

Yuya Kusakabe (1):
      net: ipv6: keep room for the mac header in dst_dev_overhead()

Yves Bieri (1):
      sctp: do not free a new asoc peeled off while sendmsg slept

Zack Rusin (4):
      drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
      drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
      drm/vmwgfx: log missing primary planes only once
      drm/vmwgfx: validate command body sizes before parsing

Zak Kemble (1):
      net: bcmgenet: use napi_complete_done return value

Zesen Liu (1):
      bpf: Fix memory access flags in helper prototypes

Zhang Shurong (1):
      dmaengine: rcar-dmac: Fix PM usage counter imbalance

Zhao Feng (3):
      dm crypt: fix use of uninitialized percpu_counter in ctr error path
      watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
      watchdog: npcm: fix sleeping clock call in restart handler

Zhao Gongyi (2):
      arm64: ptrace: don't warn on missing siginfo in a group-stop
      ext4: fix OOB memmove in ext4_xattr_set_entry

Zhao Li (15):
      Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
      Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel
      wifi: cfg80211: release rejected nontransmitted BSS reference
      wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
      wifi: mac80211: fix use-after-free when MLO link setup is rolled back
      wifi: mac80211: drain link readers before stopping removed links
      wifi: mac80211: recheck injected headers after removing FCS
      wifi: mac80211: recheck the IBSS station limit before insertion
      wifi: mac80211: recheck the OCB station limit before insertion
      wifi: mac80211: restore dormant links when link updates fail
      wifi: mac80211: bound pending IBSS station allocations
      wifi: mac80211: bound pending OCB station allocations
      wifi: mac80211_hwsim: ignore non-generic netlink releases
      Bluetooth: L2CAP: Only accept LE responses to outstanding requests
      wifi: mac80211: validate extension-frame layout before RX

Zhengping Jiang (1):
      HID: vivaldi: avoid redundant feature report reads per usage

Zhi-Jun You (3):
      net: ethernet: mtk_wed: fix reset condition for rx wdma
      net: ethernet: mtk_wed: free up rings during detach
      net: ethernet: mtk_wed: setup WDMA_RING_TX(0) for non-DBDC MT7986

Zhiqi Zhang (1):
      bootconfig: Allow keys with the maximum supported depth

Zhou Minqiang (1):
      PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove

Zhu Jun (3):
      tools: gpio-hammer: Accept the maximum number of line offsets
      tools: gpio: Preserve device listing errors in lsgpio
      tools: gpio: Return success after monitoring requested events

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

Zxyan Zhu (1):
      net: stmmac: re-enable on-chip parity checkers for XGMAC ASP 0x2

bui duc phuc (1):
      ASoC: mediatek: mt8188: fix clk leak on error in audsys_clk_register

guolingxing (1):
      btrfs: verity: propagate orphan insertion errors when enabling verity

koraynilay (2):
      smb: client: fix negative timestamps being read from smb
      smb: client: fix times assignments in cifs_posix_to_fattr()

liuyong (2):
      smb: client: compare owner and group SIDs using their encoded lengths
      smb: client: validate descriptor headers before query result allocation

shao.mingyin@zte.com.cn (2):
      dm log userspace: drop the device reference on error
      dm mpath: fix buffer overflow in parse_hw_handler()

wuyuehong (1):
      dm snapshot: fix discard_granularity unit in snapshot_io_hints

yzddMr6 (1):
      ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks

