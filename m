Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040547;
	b=sj2rCN8D/yXgfvXwiem1eyNSyhoLfI3gINAawTshiJ8CO3Xkuc5mX2b2gZryhxrTL9/E
	 LAY7rkwNzt8/fzDkzGP5frK5vlH59DG0UX4MvnEv6f2VogGi1s6PWrb3GSo6iAHdeDBmN
	 30aAEv4keTy3Gih9fKMOtQv+/UN+DUGatqmUBHSNeAv/Fo9AeL8QOLnA3nlnrQyGLYxEh
	 BbXCpMyiHkXyRMi8RGysm6uhjWLsPr4XAdPMlRKvpyF4qfYT7IPyydA/USd2tktWRoivv
	 BI/GekcLk/HNkLUha2u1FLG4PPhUVVUUTVwuUHq/r3kwvduKw3Kfy0wPqZc0EIddI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oAxjbjFQQFEnRlwNCmnhMaqiCAUaI5ywkKJHD67saMI=;
	b=Z1AsnXCaoL8J33Z0tJQq6rcgsFf+NXNXiR0DyqNbBTkfLsWsALjsypE0GK0Sm5wt0DdK
	 hGBiLwnrWtFpqYtKr1f/7V9Biuzp4j3d2Vb0COMg3ogryrwgP6uunfBvsASkAYGqfxcUZ
	 8R1m50Lf8S8apkjQp1YoU6hcHnmdhZKatKVlmVfT/XCfZr2IsQ5Zt4aRCmx9NKpW73Yog
	 ZITwacMzCG0k4pJJ7lrh9iZglg6CHXbKYApUCCLkHEgLy+fV+DoF9/uvesGL1uQG801Iw
	 UZMGlrtqDZxQ6vWo/QK5ZFY6hranC7SZQwl3mpPwW6SDD0pvclyPOSP82NVCnUxVlnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=whDmigKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81A2606A339;
	Mon, 30 Nov 2026 12:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=whDmigKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BAB1F0092A;
	Mon, 30 Nov 2026 12:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796040547;
	bh=oAxjbjFQQFEnRlwNCmnhMaqiCAUaI5ywkKJHD67saMI=;
	h=From:To:Cc:Subject:Date;
	b=whDmigKQzVg/uS+V/jjNSaOFFF8IdrdE6OsgzU79WbbAnl8xGLCsz5eHWRb4/o5Bo
	 znIVPCE5efy4VjhKpDT7pdzrZQqntUhLRCf56fcMvW7qitRVTt/ybmCxQfiRY6iOq3
	 DWf0c2FqcSXR9O7YGadSPmsAQoBY+RXjRyE8OrEQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.18.66
Date: Mon, 30 Nov 2026 13:08:55 +0100
Message-ID: <2026113056-tumbling-apostle-afbb@gregkh>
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

I'm announcing the release of the 6.18.66 kernel.

All users of the 6.18 kernel series must upgrade.

The updated 6.18.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.18.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/arch/arm64/gcs.rst                                             |   13 
 Documentation/arch/arm64/silicon-errata.rst                                  |    4 
 Documentation/block/ublk.rst                                                 |    7 
 Documentation/core-api/kho/concepts.rst                                      |    2 
 Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml            |   17 
 Documentation/devicetree/bindings/sound/qcom,q6dsp-lpass-ports.yaml          |    5 
 Documentation/filesystems/9p.rst                                             |    7 
 Documentation/gpu/xe/xe_firmware.rst                                         |    3 
 Documentation/networking/net_cachelines/tcp_sock.rst                         |   12 
 Documentation/networking/tls-offload.rst                                     |   16 
 Documentation/trace/kprobes.rst                                              |    2 
 MAINTAINERS                                                                  |    2 
 Makefile                                                                     |    2 
 arch/alpha/include/uapi/asm/socket.h                                         |    2 
 arch/arc/include/asm/cmpxchg.h                                               |    4 
 arch/arm/kernel/perf_regs.c                                                  |    6 
 arch/arm64/Kconfig                                                           |   32 
 arch/arm64/boot/dts/qcom/lemans-evk.dts                                      |    3 
 arch/arm64/boot/dts/qcom/x1e80100-asus-vivobook-s15.dts                      |    1 
 arch/arm64/include/asm/suspend.h                                             |    2 
 arch/arm64/kernel/cpu_errata.c                                               |   20 
 arch/arm64/kernel/cpufeature.c                                               |    3 
 arch/arm64/kernel/kexec_image.c                                              |    7 
 arch/arm64/kernel/perf_regs.c                                                |    6 
 arch/arm64/kernel/ptrace.c                                                   |    8 
 arch/arm64/kernel/signal.c                                                   |   22 
 arch/arm64/kernel/topology.c                                                 |    3 
 arch/arm64/mm/proc.S                                                         |   20 
 arch/arm64/tools/cpucaps                                                     |    1 
 arch/csky/kernel/perf_regs.c                                                 |    6 
 arch/hexagon/include/asm/cmpxchg.h                                           |    6 
 arch/loongarch/kernel/machine_kexec.c                                        |    2 
 arch/loongarch/kernel/machine_kexec_file.c                                   |    4 
 arch/loongarch/kernel/perf_regs.c                                            |    6 
 arch/loongarch/kvm/intc/pch_pic.c                                            |   17 
 arch/loongarch/power/hibernate.c                                             |    6 
 arch/mips/Kconfig                                                            |    2 
 arch/mips/alchemy/common/prom.c                                              |   23 
 arch/mips/cobalt/pci.c                                                       |   11 
 arch/mips/cobalt/setup.c                                                     |    4 
 arch/mips/configs/ip30_defconfig                                             |    9 
 arch/mips/include/asm/mach-cobalt/cobalt.h                                   |    1 
 arch/mips/include/uapi/asm/socket.h                                          |    2 
 arch/mips/kernel/perf_regs.c                                                 |    6 
 arch/mips/sibyte/sb1250/irq.c                                                |    3 
 arch/openrisc/include/asm/cmpxchg.h                                          |    2 
 arch/parisc/include/uapi/asm/socket.h                                        |    2 
 arch/parisc/kernel/perf_regs.c                                               |    6 
 arch/powerpc/include/asm/interrupt.h                                         |    5 
 arch/powerpc/kernel/watchdog.c                                               |    3 
 arch/powerpc/net/bpf_jit.h                                                   |    7 
 arch/powerpc/net/bpf_jit_comp.c                                              |   62 
 arch/powerpc/net/bpf_jit_comp32.c                                            |    7 
 arch/powerpc/net/bpf_jit_comp64.c                                            |    7 
 arch/riscv/kernel/perf_regs.c                                                |    6 
 arch/sparc/include/uapi/asm/socket.h                                         |    2 
 arch/um/drivers/vector_transports.c                                          |    1 
 arch/x86/events/amd/ibs.c                                                    |   50 
 arch/x86/events/amd/uncore.c                                                 |    2 
 arch/x86/kernel/cpu/amd.c                                                    |    3 
 arch/x86/kernel/ldt.c                                                        |   12 
 arch/x86/kernel/perf_regs.c                                                  |    6 
 arch/x86/kvm/Kconfig                                                         |    1 
 arch/x86/kvm/vmx/tdx.c                                                       |   24 
 arch/x86/net/bpf_jit_comp.c                                                  |   12 
 arch/x86/net/bpf_timed_may_goto.S                                            |   10 
 arch/x86/video/video-common.c                                                |    2 
 block/blk-cgroup.c                                                           |   13 
 block/blk-core.c                                                             |    1 
 block/blk-iocost.c                                                           |    5 
 block/blk-iolatency.c                                                        |    3 
 block/blk-mq-dma.c                                                           |    2 
 block/blk-mq-sched.c                                                         |    6 
 block/blk-mq.c                                                               |    9 
 block/blk-sysfs.c                                                            |   42 
 block/blk-throttle.c                                                         |    3 
 block/elevator.c                                                             |    1 
 block/genhd.c                                                                |    2 
 block/partitions/efi.c                                                       |    1 
 crypto/essiv.c                                                               |    2 
 drivers/accel/amdxdna/aie2_ctx.c                                             |  117 
 drivers/accel/amdxdna/aie2_pci.c                                             |    9 
 drivers/accel/amdxdna/aie2_pci.h                                             |    6 
 drivers/accel/amdxdna/amdxdna_gem.c                                          |  221 +
 drivers/accel/amdxdna/amdxdna_gem.h                                          |    2 
 drivers/accel/ivpu/ivpu_pm.c                                                 |    9 
 drivers/acpi/acpi_pcc.c                                                      |   13 
 drivers/acpi/acpi_platform.c                                                 |   16 
 drivers/acpi/apei/ghes.c                                                     |   41 
 drivers/acpi/glue.c                                                          |   58 
 drivers/acpi/power.c                                                         |   38 
 drivers/acpi/scan.c                                                          |  108 
 drivers/ata/libata-core.c                                                    |    8 
 drivers/ata/libata-eh.c                                                      |   16 
 drivers/ata/libata-sata.c                                                    |    2 
 drivers/ata/libata-scsi.c                                                    |  178 -
 drivers/base/power/runtime.c                                                 |    8 
 drivers/base/swnode.c                                                        |    7 
 drivers/block/null_blk/zoned.c                                               |   48 
 drivers/block/ublk_drv.c                                                     |  105 
 drivers/block/virtio_blk.c                                                   |   65 
 drivers/block/zloop.c                                                        |    5 
 drivers/block/zram/zram_drv.c                                                |  105 
 drivers/bluetooth/btintel.c                                                  |   24 
 drivers/bluetooth/btintel_pcie.c                                             |   47 
 drivers/bluetooth/btintel_pcie.h                                             |    2 
 drivers/bluetooth/btmtk.c                                                    |   49 
 drivers/bluetooth/btqca.c                                                    |    1 
 drivers/bluetooth/hci_qca.c                                                  |    5 
 drivers/char/tpm/eventlog/acpi.c                                             |    4 
 drivers/char/tpm/eventlog/tpm1.c                                             |    7 
 drivers/char/tpm/tpm-dev-common.c                                            |   12 
 drivers/char/tpm/tpm2-sessions.c                                             |    4 
 drivers/comedi/drivers/addi_apci_1500.c                                      |    2 
 drivers/comedi/drivers/ni_660x.c                                             |    3 
 drivers/comedi/drivers/ni_tio.c                                              |    2 
 drivers/comedi/drivers/vmk80xx.c                                             |   25 
 drivers/cpufreq/acpi-cpufreq.c                                               |    9 
 drivers/cpufreq/cpufreq.c                                                    |  110 
 drivers/cpufreq/intel_pstate.c                                               |   18 
 drivers/crypto/caam/caampkc.c                                                |   75 
 drivers/crypto/inside-secure/safexcel_hash.c                                 |    3 
 drivers/crypto/intel/qat/qat_common/adf_cfg.c                                |   49 
 drivers/cxl/core/cdat.c                                                      |    8 
 drivers/cxl/core/port.c                                                      |  121 
 drivers/cxl/core/region.c                                                    |    6 
 drivers/dma/ste_dma40.c                                                      |  179 +
 drivers/dma/ste_dma40_ll.c                                                   |    8 
 drivers/dma/ste_dma40_ll.h                                                   |    2 
 drivers/dma/xilinx/zynqmp_dma.c                                              |   19 
 drivers/dpll/dpll_core.c                                                     |    3 
 drivers/dpll/zl3073x/dpll.c                                                  |   56 
 drivers/dpll/zl3073x/out.h                                                   |   40 
 drivers/firmware/cirrus/cs_dsp.c                                             |    6 
 drivers/gpio/gpio-aspeed.c                                                   |   19 
 drivers/gpio/gpio-brcmstb.c                                                  |    1 
 drivers/gpio/gpio-mpc8xxx.c                                                  |   22 
 drivers/gpio/gpio-mpsse.c                                                    |    4 
 drivers/gpio/gpio-omap.c                                                     |   13 
 drivers/gpio/gpio-regmap.c                                                   |   42 
 drivers/gpio/gpio-rockchip.c                                                 |   15 
 drivers/gpio/gpio-sodaville.c                                                |    9 
 drivers/gpio/gpio-virtuser.c                                                 |   85 
 drivers/gpio/gpiolib-of.h                                                    |    2 
 drivers/gpio/gpiolib.c                                                       |   35 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                       |   10 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                                     |    4 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_trace.h                      |   56 
 drivers/gpu/drm/amd/pm/swsmu/smu11/smu_v11_0.c                               |   20 
 drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c                         |  193 -
 drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c                         |  193 -
 drivers/gpu/drm/bridge/sii902x.c                                             |    8 
 drivers/gpu/drm/drm_connector.c                                              |    5 
 drivers/gpu/drm/i915/display/intel_dp.c                                      |    4 
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h                                 |    2 
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c                                        |   49 
 drivers/gpu/drm/nouveau/nouveau_drm.c                                        |    7 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c                             |   13 
 drivers/gpu/drm/nouveau/nvkm/subdev/devinit/gf100.c                          |   20 
 drivers/gpu/drm/panel/panel-visionox-r66451.c                                |    4 
 drivers/gpu/drm/panfrost/panfrost_drv.c                                      |   11 
 drivers/gpu/drm/panthor/panthor_gpu.c                                        |   61 
 drivers/gpu/drm/xe/Kconfig                                                   |    1 
 drivers/gpu/drm/xe/Makefile                                                  |    1 
 drivers/gpu/drm/xe/regs/xe_lrc_layout.h                                      |    3 
 drivers/gpu/drm/xe/xe_configfs.h                                             |   15 
 drivers/gpu/drm/xe/xe_force_wake.c                                           |    7 
 drivers/gpu/drm/xe/xe_force_wake.h                                           |   40 
 drivers/gpu/drm/xe/xe_gt.c                                                   |    3 
 drivers/gpu/drm/xe/xe_guc.c                                                  |    8 
 drivers/gpu/drm/xe/xe_guc_pc.c                                               |  227 -
 drivers/gpu/drm/xe/xe_guc_pc.h                                               |    6 
 drivers/gpu/drm/xe/xe_guc_pc_types.h                                         |    2 
 drivers/gpu/drm/xe/xe_guc_rc.c                                               |  131 
 drivers/gpu/drm/xe/xe_guc_rc.h                                               |   16 
 drivers/gpu/drm/xe/xe_hw_engine.c                                            |   17 
 drivers/gpu/drm/xe/xe_hw_error.c                                             |    7 
 drivers/gpu/drm/xe/xe_irq.c                                                  |    3 
 drivers/gpu/drm/xe/xe_late_bind_fw.c                                         |   15 
 drivers/gpu/drm/xe/xe_lrc.c                                                  |    8 
 drivers/gpu/drm/xe/xe_memirq.c                                               |    3 
 drivers/gpu/drm/xe/xe_oa.c                                                   |   22 
 drivers/gpu/drm/xe/xe_oa_types.h                                             |    3 
 drivers/gpu/drm/xe/xe_pci.c                                                  |    5 
 drivers/gpu/drm/xe/xe_survivability_mode.c                                   |  241 -
 drivers/gpu/drm/xe/xe_survivability_mode.h                                   |    2 
 drivers/gpu/drm/xe/xe_survivability_mode_types.h                             |   22 
 drivers/gpu/drm/xe/xe_tuning.c                                               |    2 
 drivers/gpu/drm/xe/xe_uc.c                                                   |   10 
 drivers/gpu/drm/xe/xe_uc.h                                                   |    1 
 drivers/gpu/drm/xe/xe_vm.c                                                   |    9 
 drivers/gpu/drm/xe/xe_wa.c                                                   |   16 
 drivers/gpu/drm/xe/xe_wa_oob.rules                                           |   33 
 drivers/hwmon/aht10.c                                                        |    2 
 drivers/hwmon/gpio-fan.c                                                     |   24 
 drivers/hwmon/max31760.c                                                     |   12 
 drivers/hwmon/pmbus/mp2975.c                                                 |  207 -
 drivers/hwmon/scmi-hwmon.c                                                   |   12 
 drivers/hwmon/sy7636a-hwmon.c                                                |    2 
 drivers/i3c/master/mipi-i3c-hci/dma.c                                        |   40 
 drivers/iio/accel/Kconfig                                                    |    2 
 drivers/iio/accel/adxl380.c                                                  |   11 
 drivers/iio/accel/kxsd9.c                                                    |    2 
 drivers/iio/adc/ad7780.c                                                     |    4 
 drivers/iio/adc/ad7791.c                                                     |    4 
 drivers/iio/adc/ad7793.c                                                     |    4 
 drivers/iio/adc/max11205.c                                                   |    4 
 drivers/iio/addac/ad74413r.c                                                 |    2 
 drivers/iio/afe/iio-rescale.c                                                |    3 
 drivers/iio/chemical/atlas-ezo-sensor.c                                      |    3 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c                       |   14 
 drivers/iio/common/scmi_sensors/scmi_iio.c                                   |   27 
 drivers/iio/dac/mcp4725.c                                                    |    2 
 drivers/iio/gyro/bmg160_core.c                                               |    2 
 drivers/iio/humidity/am2315.c                                                |   12 
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c                           |   24 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                                   |   97 
 drivers/iio/imu/kmx61.c                                                      |    2 
 drivers/iio/industrialio-acpi.c                                              |    9 
 drivers/iio/industrialio-trigger.c                                           |    4 
 drivers/iio/light/tsl2591.c                                                  |   32 
 drivers/iio/light/vcnl4035.c                                                 |    4 
 drivers/iio/magnetometer/mmc35240.c                                          |    3 
 drivers/iio/magnetometer/tlv493d.c                                           |    6 
 drivers/iio/proximity/sx9310.c                                               |    2 
 drivers/iio/proximity/sx9324.c                                               |   13 
 drivers/iio/proximity/sx9500.c                                               |    6 
 drivers/iio/temperature/mlx90614.c                                           |    2 
 drivers/infiniband/core/rdma_core.c                                          |    2 
 drivers/infiniband/hw/bnxt_re/bnxt_re.h                                      |    4 
 drivers/infiniband/hw/bnxt_re/main.c                                         |   24 
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c                                   |    4 
 drivers/infiniband/hw/bnxt_re/qplib_res.c                                    |   14 
 drivers/infiniband/hw/mlx5/fs.c                                              |    3 
 drivers/infiniband/hw/mlx5/qp.c                                              |   22 
 drivers/infiniband/hw/mlx5/qpc.c                                             |   10 
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_qp.c                                 |    6 
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_srq.c                                |    3 
 drivers/infiniband/ulp/rtrs/rtrs-clt.c                                       |   45 
 drivers/input/ff-core.c                                                      |    2 
 drivers/input/ff-memless.c                                                   |   10 
 drivers/input/input.c                                                        |    2 
 drivers/iommu/amd/init.c                                                     |    1 
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c                                  |   10 
 drivers/irqchip/irq-mst-intc.c                                               |    3 
 drivers/irqchip/irq-sifive-plic.c                                            |    2 
 drivers/md/dm-cache-metadata.c                                               |    4 
 drivers/md/dm-cache-target.c                                                 |    1 
 drivers/md/dm-crypt.c                                                        |   22 
 drivers/md/dm-integrity.c                                                    |   30 
 drivers/md/dm-log-userspace-base.c                                           |    6 
 drivers/md/dm-mpath.c                                                        |    6 
 drivers/md/dm-pcache/backing_dev.c                                           |    4 
 drivers/md/dm-pcache/backing_dev.h                                           |    2 
 drivers/md/dm-pcache/cache_writeback.c                                       |   28 
 drivers/md/dm-raid.c                                                         |    5 
 drivers/md/dm-snap.c                                                         |   18 
 drivers/md/dm-sysfs.c                                                        |   17 
 drivers/md/dm-thin-metadata.c                                                |    5 
 drivers/md/dm-thin.c                                                         |    7 
 drivers/md/dm-verity-target.c                                                |   27 
 drivers/md/dm-zone.c                                                         |    2 
 drivers/md/dm-zoned-reclaim.c                                                |   18 
 drivers/md/dm.c                                                              |   19 
 drivers/md/persistent-data/dm-btree-remove.c                                 |   13 
 drivers/md/persistent-data/dm-btree.c                                        |    8 
 drivers/md/persistent-data/dm-space-map-common.c                             |    9 
 drivers/media/rc/rc-main.c                                                   |  125 
 drivers/mfd/cs42l43-i2c.c                                                    |    8 
 drivers/mfd/cs42l43-sdw.c                                                    |   10 
 drivers/mfd/cs42l43.c                                                        |   12 
 drivers/mfd/cs42l43.h                                                        |    1 
 drivers/misc/bcm-vk/bcm_vk_sg.c                                              |   43 
 drivers/misc/fastrpc.c                                                       |  188 -
 drivers/misc/ibmvmc.c                                                        |   16 
 drivers/misc/vmw_vmci/vmci_event.c                                           |    7 
 drivers/mmc/host/jz4740_mmc.c                                                |    5 
 drivers/mmc/host/meson-gx-mmc.c                                              |   26 
 drivers/mmc/host/mmci.c                                                      |    4 
 drivers/mmc/host/omap.c                                                      |    4 
 drivers/mmc/host/sdhci-esdhc-imx.c                                           |   17 
 drivers/mmc/host/sunxi-mmc.c                                                 |   24 
 drivers/mtd/mtdcore.c                                                        |    1 
 drivers/net/amt.c                                                            |   61 
 drivers/net/bonding/bond_main.c                                              |  108 
 drivers/net/can/dev/skb.c                                                    |    6 
 drivers/net/dsa/b53/b53_common.c                                             |   69 
 drivers/net/dsa/b53/b53_priv.h                                               |    1 
 drivers/net/dsa/b53/b53_regs.h                                               |   17 
 drivers/net/dsa/bcm_sf2.c                                                    |    5 
 drivers/net/dsa/microchip/ksz_common.c                                       |    1 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                                 |   13 
 drivers/net/ethernet/broadcom/bgmac-platform.c                               |    3 
 drivers/net/ethernet/broadcom/bgmac.c                                        |    8 
 drivers/net/ethernet/broadcom/bnge/bnge_netdev.c                             |   27 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                    |   55 
 drivers/net/ethernet/cadence/macb.h                                          |    2 
 drivers/net/ethernet/cadence/macb_main.c                                     |   23 
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                                   |   33 
 drivers/net/ethernet/intel/ice/ice_adapter.c                                 |   17 
 drivers/net/ethernet/intel/ice/ice_adapter.h                                 |   17 
 drivers/net/ethernet/intel/ice/ice_ptp.c                                     |  125 
 drivers/net/ethernet/intel/ice/ice_ptp.h                                     |    4 
 drivers/net/ethernet/intel/ice/ice_xsk.c                                     |   19 
 drivers/net/ethernet/intel/idpf/xsk.c                                        |    5 
 drivers/net/ethernet/mediatek/mtk_ppe.c                                      |    5 
 drivers/net/ethernet/mediatek/mtk_wed.c                                      |   27 
 drivers/net/ethernet/mellanox/mlx5/core/en/params.c                          |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c                     |   38 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c                  |   65 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c                            |    9 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c                             |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                              |   19 
 drivers/net/ethernet/mellanox/mlx5/core/esw/bridge.c                         |   21 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c                       |   15 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.h                       |    6 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c                   |   26 
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c                            |    3 
 drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c                          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/clock.c                          |  248 +
 drivers/net/ethernet/mellanox/mlx5/core/lib/clock.h                          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/macsec_fs.c                      |   41 
 drivers/net/ethernet/mellanox/mlx5/core/main.c                               |    1 
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c                |    8 
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.h                |    2 
 drivers/net/ethernet/meta/fbnic/fbnic.h                                      |   10 
 drivers/net/ethernet/meta/fbnic/fbnic_csr.h                                  |    7 
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c                                   |   16 
 drivers/net/ethernet/meta/fbnic/fbnic_irq.c                                  |   34 
 drivers/net/ethernet/meta/fbnic/fbnic_mac.c                                  |   81 
 drivers/net/ethernet/meta/fbnic/fbnic_mac.h                                  |   40 
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c                               |    8 
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.h                               |    2 
 drivers/net/ethernet/meta/fbnic/fbnic_pci.c                                  |   42 
 drivers/net/ethernet/meta/fbnic/fbnic_phylink.c                              |  102 
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c                                 |   10 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c                        |    6 
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c                           |   10 
 drivers/net/ethernet/microsoft/mana/mana_en.c                                |    7 
 drivers/net/ethernet/realtek/8139cp.c                                        |    8 
 drivers/net/ethernet/sfc/ptp.c                                               |  108 
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c                               |    2 
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c                              |    2 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                                 |    6 
 drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c                         |   11 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                            |  260 -
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c                             |    2 
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c                              |   17 
 drivers/net/ethernet/ti/am65-cpts.c                                          |   67 
 drivers/net/gtp.c                                                            |   22 
 drivers/net/hamradio/bpqether.c                                              |   62 
 drivers/net/hyperv/rndis_filter.c                                            |    6 
 drivers/net/ipa/ipa_interrupt.c                                              |   12 
 drivers/net/ipvlan/ipvlan_core.c                                             |    6 
 drivers/net/macsec.c                                                         |   15 
 drivers/net/mctp/mctp-i3c.c                                                  |    3 
 drivers/net/phy/phy-c45.c                                                    |   46 
 drivers/net/team/team_core.c                                                 |   12 
 drivers/net/tun.c                                                            |   42 
 drivers/net/tun_vnet.h                                                       |    5 
 drivers/net/usb/cdc_ncm.c                                                    |    4 
 drivers/net/usb/lan78xx.c                                                    |   21 
 drivers/net/virtio_net.c                                                     |   51 
 drivers/net/wireless/ath/ath10k/core.c                                       |    1 
 drivers/net/wireless/ath/ath10k/thermal.c                                    |    9 
 drivers/net/wireless/ath/ath10k/thermal.h                                    |    2 
 drivers/net/wireless/ath/ath12k/ahb.c                                        |   52 
 drivers/net/wireless/ath/ath12k/core.c                                       |    6 
 drivers/net/wireless/ath/ath12k/dp_mon.c                                     |   62 
 drivers/net/wireless/ath/ath12k/dp_tx.c                                      |   15 
 drivers/net/wireless/ath/ath12k/mac.c                                        |  434 ++
 drivers/net/wireless/ath/ath12k/mac.h                                        |   16 
 drivers/net/wireless/ath/ath12k/wmi.h                                        |   12 
 drivers/net/wireless/ath/ath9k/htc_drv_main.c                                |    8 
 drivers/net/wireless/mediatek/mt76/mt7921/init.c                             |   31 
 drivers/net/wireless/mediatek/mt76/mt7921/mcu.c                              |    7 
 drivers/net/wireless/mediatek/mt76/mt7996/main.c                             |    4 
 drivers/net/wireless/realtek/rtl8xxxu/core.c                                 |  140 
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h                             |    2 
 drivers/net/wireless/realtek/rtw89/rtw8851bu.c                               |    8 
 drivers/net/wireless/realtek/rtw89/rtw8852bu.c                               |    8 
 drivers/net/wireless/realtek/rtw89/usb.c                                     |    5 
 drivers/net/wireless/realtek/rtw89/usb.h                                     |    3 
 drivers/nvme/common/.kunitconfig                                             |    6 
 drivers/nvme/common/Kconfig                                                  |   10 
 drivers/nvme/common/Makefile                                                 |    2 
 drivers/nvme/common/auth.c                                                   |  291 +
 drivers/nvme/common/tests/auth_kunit.c                                       |  175 +
 drivers/nvme/host/auth.c                                                     |   22 
 drivers/nvme/host/core.c                                                     |    4 
 drivers/nvme/host/tcp.c                                                      |   54 
 drivers/nvme/target/Kconfig                                                  |    9 
 drivers/nvme/target/admin-cmd.c                                              |    4 
 drivers/nvme/target/auth.c                                                   |   98 
 drivers/nvme/target/loop.c                                                   |   34 
 drivers/nvme/target/nvmet.h                                                  |    2 
 drivers/nvme/target/rdma.c                                                   |   55 
 drivers/nvme/target/tcp.c                                                    |   13 
 drivers/phy/samsung/phy-exynos5-usbdrd.c                                     |   66 
 drivers/pinctrl/stm32/pinctrl-stm32.c                                        |   12 
 drivers/platform/x86/intel/pmt/class.c                                       |    4 
 drivers/platform/x86/intel/pmt/class.h                                       |    3 
 drivers/platform/x86/intel/pmt/discovery.c                                   |    2 
 drivers/power/sequencing/pwrseq-qcom-wcn.c                                   |    2 
 drivers/ptp/ptp_clock.c                                                      |    5 
 drivers/ptp/ptp_kvm_x86.c                                                    |    7 
 drivers/ptp/ptp_private.h                                                    |    7 
 drivers/ptp/ptp_sysfs.c                                                      |   18 
 drivers/ptp/ptp_vclock.c                                                     |  123 
 drivers/regulator/Kconfig                                                    |    1 
 drivers/regulator/qcom_spmi-regulator.c                                      |   35 
 drivers/s390/block/dasd_eckd.c                                               |    3 
 drivers/s390/block/dasd_ioctl.c                                              |    4 
 drivers/s390/crypto/zcrypt_api.c                                             |   41 
 drivers/s390/crypto/zcrypt_error.h                                           |   28 
 drivers/s390/crypto/zcrypt_msgtype50.c                                       |   95 
 drivers/s390/crypto/zcrypt_msgtype6.c                                        |  202 +
 drivers/s390/crypto/zcrypt_msgtype6.h                                        |    4 
 drivers/scsi/aha1542.c                                                       |    2 
 drivers/scsi/aic7xxx/aic7xxx_core.c                                          |    2 
 drivers/scsi/scsi_debug.c                                                    |   52 
 drivers/soundwire/dmi-quirks.c                                               |   42 
 drivers/spi/spi-cadence-quadspi.c                                            |    4 
 drivers/spi/spi-pic32-sqi.c                                                  |    3 
 drivers/spi/spi-tegra210-quad.c                                              |   31 
 drivers/spi/spi-virtio.c                                                     |   26 
 drivers/spi/spi.c                                                            |   40 
 drivers/staging/greybus/raw.c                                                |   23 
 drivers/staging/media/atomisp/pci/sh_css_param_dvs.c                         |   11 
 drivers/staging/media/atomisp/pci/sh_css_param_shading.c                     |    4 
 drivers/staging/media/atomisp/pci/sh_css_params.c                            |   35 
 drivers/target/target_core_pr.c                                              |    9 
 drivers/thermal/airoha_thermal.c                                             |   25 
 drivers/tty/serial/8250/8250.h                                               |    1 
 drivers/tty/serial/8250/8250_lpss.c                                          |    3 
 drivers/tty/serial/8250/8250_mid.c                                           |   16 
 drivers/tty/serial/8250/8250_port.c                                          |   13 
 drivers/tty/serial/rda-uart.c                                                |    2 
 drivers/tty/serial/samsung_tty.c                                             |    8 
 drivers/tty/serial/serial_core.c                                             |   25 
 drivers/tty/serial/serial_port.c                                             |    4 
 drivers/tty/tty_io.c                                                         |    3 
 drivers/tty/vt/keyboard.c                                                    |    6 
 drivers/tty/vt/vt.c                                                          |    2 
 drivers/usb/class/cdc-acm.c                                                  |   18 
 drivers/usb/dwc3/core.h                                                      |    4 
 drivers/usb/dwc3/dwc3-xilinx.c                                               |   24 
 drivers/usb/dwc3/ep0.c                                                       |    2 
 drivers/usb/dwc3/gadget.c                                                    |  160 -
 drivers/usb/gadget/function/f_mass_storage.c                                 |    8 
 drivers/usb/gadget/function/f_midi.c                                         |    4 
 drivers/usb/gadget/function/f_ncm.c                                          |    7 
 drivers/usb/gadget/function/storage_common.c                                 |    7 
 drivers/usb/gadget/function/storage_common.h                                 |    3 
 drivers/usb/gadget/function/u_serial.c                                       |  170 -
 drivers/usb/host/pci-quirks.c                                                |   13 
 drivers/usb/host/xhci.c                                                      |    2 
 drivers/usb/misc/usbtest.c                                                   |    3 
 drivers/usb/serial/garmin_gps.c                                              |   31 
 drivers/usb/serial/io_edgeport.c                                             |  141 
 drivers/usb/serial/oti6858.c                                                 |   16 
 drivers/usb/serial/sierra.c                                                  |   18 
 drivers/usb/serial/upd78f0730.c                                              |   13 
 drivers/usb/storage/uas-detect.h                                             |    8 
 drivers/usb/typec/mux/fsa4480.c                                              |    9 
 drivers/usb/typec/mux/nb7vpq904m.c                                           |    1 
 drivers/usb/typec/ucsi/ucsi.c                                                |   10 
 drivers/vdpa/mlx5/net/mlx5_vnet.c                                            |   10 
 drivers/vdpa/vdpa.c                                                          |    7 
 drivers/vdpa/vdpa_sim/vdpa_sim.c                                             |    7 
 drivers/vdpa/vdpa_user/vduse_dev.c                                           |   15 
 drivers/vhost/scsi.c                                                         |   61 
 drivers/vhost/test.c                                                         |    4 
 drivers/vhost/vdpa.c                                                         |   87 
 drivers/vhost/vhost.c                                                        |   33 
 drivers/video/fbdev/core/fbmem.c                                             |    5 
 drivers/video/fbdev/core/fbsysfs.c                                           |   59 
 drivers/virtio/virtio_balloon.c                                              |    3 
 drivers/virtio/virtio_pci_common.c                                           |    2 
 drivers/w1/masters/ds2482.c                                                  |   36 
 drivers/w1/slaves/w1_ds2805.c                                                |    8 
 drivers/w1/slaves/w1_ds28e04.c                                               |   18 
 drivers/w1/slaves/w1_therm.c                                                 |   37 
 drivers/w1/w1.c                                                              |   21 
 drivers/w1/w1_int.c                                                          |    8 
 drivers/w1/w1_netlink.c                                                      |    8 
 drivers/watchdog/npcm_wdt.c                                                  |   15 
 drivers/xen/gntdev.c                                                         |    8 
 drivers/xen/grant-table.c                                                    |   37 
 drivers/xen/privcmd.c                                                        |   15 
 drivers/xen/pvcalls-back.c                                                   |   26 
 fs/9p/fid.c                                                                  |   11 
 fs/9p/v9fs.c                                                                 |  573 ++-
 fs/9p/v9fs.h                                                                 |   56 
 fs/9p/v9fs_vfs.h                                                             |   15 
 fs/9p/vfs_addr.c                                                             |   41 
 fs/9p/vfs_dentry.c                                                           |  105 
 fs/9p/vfs_dir.c                                                              |    6 
 fs/9p/vfs_inode.c                                                            |   28 
 fs/9p/vfs_inode_dotl.c                                                       |   90 
 fs/9p/vfs_super.c                                                            |  135 
 fs/adfs/dir_fplus.c                                                          |    2 
 fs/aio.c                                                                     |    7 
 fs/backing-file.c                                                            |    7 
 fs/btrfs/bio.c                                                               |    4 
 fs/btrfs/fiemap.c                                                            |    3 
 fs/btrfs/scrub.c                                                             |    8 
 fs/btrfs/verity.c                                                            |    2 
 fs/btrfs/volumes.h                                                           |    5 
 fs/btrfs/zoned.c                                                             |   81 
 fs/btrfs/zstd.c                                                              |    3 
 fs/coda/file.c                                                               |    3 
 fs/dcache.c                                                                  |   19 
 fs/dlm/config.c                                                              |    9 
 fs/dlm/member.c                                                              |   17 
 fs/eventpoll.c                                                               |   11 
 fs/exfat/fatent.c                                                            |   20 
 fs/ext2/dir.c                                                                |    3 
 fs/file.c                                                                    |   10 
 fs/fs-writeback.c                                                            |   97 
 fs/fuse/dev.c                                                                |   32 
 fs/fuse/file.c                                                               |    2 
 fs/fuse/notify.c                                                             |    2 
 fs/inode.c                                                                   |    3 
 fs/isofs/util.c                                                              |    8 
 fs/libfs.c                                                                   |   46 
 fs/netfs/read_retry.c                                                        |   17 
 fs/netfs/write_issue.c                                                       |    4 
 fs/nfs/dir.c                                                                 |    4 
 fs/nfs/inode.c                                                               |   11 
 fs/nfs/localio.c                                                             |   13 
 fs/nfs/nfs4proc.c                                                            |    5 
 fs/nfs/pnfs.c                                                                |    2 
 fs/nfsd/nfs4state.c                                                          |  196 +
 fs/nfsd/state.h                                                              |   13 
 fs/notify/fanotify/fanotify.h                                                |    2 
 fs/notify/fsnotify.c                                                         |    2 
 fs/ntfs3/index.c                                                             |   10 
 fs/overlayfs/namei.c                                                         |   13 
 fs/overlayfs/overlayfs.h                                                     |   11 
 fs/overlayfs/ovl_entry.h                                                     |    2 
 fs/overlayfs/params.c                                                        |   58 
 fs/overlayfs/super.c                                                         |   35 
 fs/overlayfs/util.c                                                          |   12 
 fs/pidfs.c                                                                   |   12 
 fs/proc/proc_sysctl.c                                                        |    5 
 fs/read_write.c                                                              |   10 
 fs/smb/client/cifsacl.c                                                      |    5 
 fs/smb/client/cifsacl.h                                                      |   14 
 fs/smb/client/cifsfs.c                                                       |   13 
 fs/smb/client/cifsglob.h                                                     |    1 
 fs/smb/client/connect.c                                                      |    3 
 fs/smb/client/dfs.c                                                          |   12 
 fs/smb/client/file.c                                                         |  100 
 fs/smb/client/sess.c                                                         |    4 
 fs/smb/client/smb2pdu.c                                                      |   23 
 fs/smb/server/mgmt/share_config.c                                            |   43 
 fs/smb/server/mgmt/share_config.h                                            |    2 
 fs/smb/server/smb2pdu.c                                                      |  219 -
 fs/smb/server/vfs.c                                                          |    9 
 fs/smb/server/vfs_cache.c                                                    |   16 
 fs/splice.c                                                                  |   11 
 fs/stat.c                                                                    |    6 
 fs/udf/super.c                                                               |   19 
 fs/userfaultfd.c                                                             |   22 
 fs/xfs/xfs_inode.c                                                           |    3 
 include/acpi/acpi_bus.h                                                      |    1 
 include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h                           |   12 
 include/linux/blk-mq.h                                                       |    3 
 include/linux/blkdev.h                                                       |    3 
 include/linux/bpf.h                                                          |   16 
 include/linux/can/dev.h                                                      |    2 
 include/linux/can/skb.h                                                      |    4 
 include/linux/ceph/ceph_fs.h                                                 |    5 
 include/linux/compiler.h                                                     |    7 
 include/linux/cpufreq.h                                                      |    3 
 include/linux/ethtool.h                                                      |    2 
 include/linux/fs.h                                                           |   10 
 include/linux/fs_parser.h                                                    |    2 
 include/linux/fsnotify.h                                                     |    4 
 include/linux/fsnotify_backend.h                                             |    6 
 include/linux/gpio/regmap.h                                                  |    7 
 include/linux/key.h                                                          |    3 
 include/linux/mlx5/driver.h                                                  |    8 
 include/linux/mmzone.h                                                       |    3 
 include/linux/netdevice.h                                                    |    5 
 include/linux/netdevice_xmit.h                                               |    4 
 include/linux/nvme-auth.h                                                    |   44 
 include/linux/nvme.h                                                         |    5 
 include/linux/perf_event.h                                                   |   34 
 include/linux/perf_regs.h                                                    |   36 
 include/linux/ptp_clock_kernel.h                                             |    2 
 include/linux/sched.h                                                        |   16 
 include/linux/stat.h                                                         |    3 
 include/linux/tcp.h                                                          |   37 
 include/linux/uio.h                                                          |    8 
 include/linux/virtio_net.h                                                   |  241 +
 include/media/rc-map.h                                                       |    2 
 include/net/9p/client.h                                                      |  102 
 include/net/9p/transport.h                                                   |    9 
 include/net/af_unix.h                                                        |    1 
 include/net/bluetooth/hci_core.h                                             |   15 
 include/net/dst.h                                                            |    3 
 include/net/dst_metadata.h                                                   |    2 
 include/net/gro.h                                                            |   18 
 include/net/gso.h                                                            |    2 
 include/net/inet_connection_sock.h                                           |    1 
 include/net/inet_frag.h                                                      |    1 
 include/net/iw_handler.h                                                     |    8 
 include/net/libeth/xsk.h                                                     |   10 
 include/net/netfilter/nf_conntrack_helper.h                                  |    1 
 include/net/netfilter/nf_dup_netdev.h                                        |   35 
 include/net/netfilter/nf_queue.h                                             |    1 
 include/net/netfilter/nf_recursion.h                                         |   42 
 include/net/scm.h                                                            |   13 
 include/net/sock.h                                                           |   24 
 include/net/tcp.h                                                            |    9 
 include/net/tcp_ao.h                                                         |    3 
 include/net/xdp_sock_drv.h                                                   |    7 
 include/net/xfrm.h                                                           |   17 
 include/net/xsk_buff_pool.h                                                  |    3 
 include/trace/events/huge_memory.h                                           |    6 
 include/trace/events/oom.h                                                   |    8 
 include/uapi/asm-generic/socket.h                                            |    2 
 include/uapi/linux/mdio.h                                                    |   13 
 include/uapi/linux/perf_event.h                                              |   51 
 include/uapi/linux/virtio_spi.h                                              |    2 
 init/Kconfig                                                                 |    6 
 init/do_mounts_rd.c                                                          |    5 
 io_uring/futex.c                                                             |    1 
 io_uring/io-wq.c                                                             |   44 
 io_uring/io_uring.c                                                          |    8 
 io_uring/io_uring.h                                                          |    1 
 io_uring/kbuf.c                                                              |    1 
 io_uring/napi.c                                                              |   31 
 io_uring/rsrc.c                                                              |    7 
 io_uring/rw.c                                                                |    4 
 io_uring/timeout.c                                                           |    3 
 kernel/Kconfig.kexec                                                         |   34 
 kernel/Makefile                                                              |    4 
 kernel/bpf/arena.c                                                           |   10 
 kernel/bpf/arraymap.c                                                        |    2 
 kernel/bpf/bpf_local_storage.c                                               |    2 
 kernel/bpf/cgroup.c                                                          |   26 
 kernel/bpf/core.c                                                            |   10 
 kernel/bpf/hashtab.c                                                         |   86 
 kernel/bpf/helpers.c                                                         |   14 
 kernel/bpf/stackmap.c                                                        |  102 
 kernel/bpf/syscall.c                                                         |    4 
 kernel/bpf/trampoline.c                                                      |   19 
 kernel/bpf/verifier.c                                                        |  210 +
 kernel/cgroup/cpuset-internal.h                                              |    5 
 kernel/cgroup/cpuset.c                                                       |  437 +-
 kernel/dma/direct.c                                                          |   21 
 kernel/events/core.c                                                         |  296 +
 kernel/events/hw_breakpoint.c                                                |    3 
 kernel/kexec_handover.c                                                      | 1494 ----------
 kernel/kexec_handover_debug.c                                                |   25 
 kernel/kexec_handover_debugfs.c                                              |  216 -
 kernel/kexec_handover_internal.h                                             |   55 
 kernel/kprobes.c                                                             |   82 
 kernel/liveupdate/Kconfig                                                    |   40 
 kernel/liveupdate/Makefile                                                   |    5 
 kernel/liveupdate/kexec_handover.c                                           | 1494 ++++++++++
 kernel/liveupdate/kexec_handover_debug.c                                     |   25 
 kernel/liveupdate/kexec_handover_debugfs.c                                   |  216 +
 kernel/liveupdate/kexec_handover_internal.h                                  |   55 
 kernel/locking/osq_lock.c                                                    |   62 
 kernel/printk/printk.c                                                       |   34 
 kernel/sched/deadline.c                                                      |   89 
 kernel/sched/ext.c                                                           |   24 
 kernel/sched/fair.c                                                          |    9 
 kernel/sched/idle.c                                                          |   16 
 kernel/sched/pelt.c                                                          |    2 
 kernel/sched/sched.h                                                         |   25 
 kernel/sched/syscalls.c                                                      |   40 
 kernel/sched/topology.c                                                      |   16 
 kernel/time/timekeeping.c                                                    |    9 
 kernel/trace/trace_eprobe.c                                                  |   83 
 kernel/trace/trace_event_perf.c                                              |    3 
 kernel/trace/trace_fprobe.c                                                  |   22 
 kernel/trace/trace_kprobe.c                                                  |   11 
 kernel/trace/trace_probe.c                                                   |   20 
 kernel/trace/trace_probe_tmpl.h                                              |   14 
 kernel/trace/trace_uprobe.c                                                  |   67 
 kernel/tsacct.c                                                              |   10 
 lib/bootconfig.c                                                             |    7 
 lib/errseq.c                                                                 |   29 
 lib/iov_iter.c                                                               |    6 
 mm/internal.h                                                                |   11 
 mm/khugepaged.c                                                              |    9 
 mm/ksm.c                                                                     |    4 
 mm/memory_hotplug.c                                                          |   49 
 mm/mempolicy.c                                                               |    4 
 mm/page_alloc.c                                                              |   83 
 mm/page_frag_cache.c                                                         |   21 
 mm/shmem.c                                                                   |    2 
 mm/slub.c                                                                    |   86 
 net/9p/client.c                                                              |  154 -
 net/9p/mod.c                                                                 |    2 
 net/9p/protocol.c                                                            |   12 
 net/9p/trans_fd.c                                                            |  144 
 net/9p/trans_rdma.c                                                          |  133 
 net/9p/trans_usbg.c                                                          |   14 
 net/9p/trans_virtio.c                                                        |    8 
 net/9p/trans_xen.c                                                           |    4 
 net/ax25/ax25_in.c                                                           |   30 
 net/ax25/ax25_std_in.c                                                       |   23 
 net/batman-adv/bat_iv_ogm.c                                                  |    2 
 net/bluetooth/6lowpan.c                                                      |   21 
 net/bluetooth/hci_conn.c                                                     |   23 
 net/bluetooth/hci_core.c                                                     |   54 
 net/bluetooth/hci_event.c                                                    |   68 
 net/bluetooth/hci_sync.c                                                     |  116 
 net/bluetooth/l2cap_core.c                                                   |    5 
 net/bluetooth/l2cap_sock.c                                                   |    3 
 net/bluetooth/mgmt.c                                                         |   45 
 net/bridge/br_arp_nd_proxy.c                                                 |    6 
 net/bridge/br_if.c                                                           |    6 
 net/bridge/br_vlan.c                                                         |   31 
 net/bridge/netfilter/nf_conntrack_bridge.c                                   |    2 
 net/ceph/Kconfig                                                             |    1 
 net/ceph/auth_x.c                                                            |  195 -
 net/ceph/auth_x_protocol.h                                                   |   38 
 net/ceph/crypto.c                                                            |  267 +
 net/ceph/crypto.h                                                            |   21 
 net/ceph/messenger_v2.c                                                      |   14 
 net/compat.c                                                                 |    4 
 net/core/dev.c                                                               |   12 
 net/core/devmem.c                                                            |    7 
 net/core/devmem.h                                                            |    5 
 net/core/filter.c                                                            |  103 
 net/core/gro.c                                                               |   31 
 net/core/lwt_bpf.c                                                           |   55 
 net/core/net-sysfs.c                                                         |    8 
 net/core/netdev-genl.c                                                       |    6 
 net/core/scm.c                                                               |   40 
 net/core/skbuff.c                                                            |   18 
 net/core/sock_reuseport.c                                                    |   26 
 net/ethtool/ioctl.c                                                          |   17 
 net/ethtool/linkinfo.c                                                       |    4 
 net/ethtool/linkmodes.c                                                      |    4 
 net/ipv4/esp4_offload.c                                                      |    1 
 net/ipv4/fib_trie.c                                                          |   14 
 net/ipv4/fou_core.c                                                          |   31 
 net/ipv4/igmp.c                                                              |    2 
 net/ipv4/inet_connection_sock.c                                              |   23 
 net/ipv4/inet_fragment.c                                                     |    5 
 net/ipv4/inet_hashtables.c                                                   |   11 
 net/ipv4/inet_timewait_sock.c                                                |    6 
 net/ipv4/ip_fragment.c                                                       |    3 
 net/ipv4/ip_output.c                                                         |    8 
 net/ipv4/ip_tunnel.c                                                         |    6 
 net/ipv4/netfilter/arp_tables.c                                              |    5 
 net/ipv4/netfilter/ip_tables.c                                               |    5 
 net/ipv4/netfilter/nf_reject_ipv4.c                                          |   12 
 net/ipv4/raw.c                                                               |   15 
 net/ipv4/route.c                                                             |   25 
 net/ipv4/tcp.c                                                               |   23 
 net/ipv4/tcp_fastopen.c                                                      |    2 
 net/ipv4/tcp_input.c                                                         |   98 
 net/ipv4/tcp_ipv4.c                                                          |   25 
 net/ipv4/tcp_metrics.c                                                       |    3 
 net/ipv4/tcp_minisocks.c                                                     |    2 
 net/ipv4/udp.c                                                               |    5 
 net/ipv4/udp_offload.c                                                       |   10 
 net/ipv4/udp_tunnel_core.c                                                   |    6 
 net/ipv6/calipso.c                                                           |   12 
 net/ipv6/esp6_offload.c                                                      |    1 
 net/ipv6/exthdrs.c                                                           |    5 
 net/ipv6/exthdrs_core.c                                                      |    7 
 net/ipv6/icmp.c                                                              |    7 
 net/ipv6/ip6_fib.c                                                           |   54 
 net/ipv6/ip6_output.c                                                        |   13 
 net/ipv6/ip6mr.c                                                             |   43 
 net/ipv6/mip6.c                                                              |    9 
 net/ipv6/netfilter/ip6_tables.c                                              |    5 
 net/ipv6/netfilter/nf_reject_ipv6.c                                          |   13 
 net/ipv6/raw.c                                                               |   15 
 net/ipv6/reassembly.c                                                        |    5 
 net/ipv6/route.c                                                             |   26 
 net/ipv6/seg6_iptunnel.c                                                     |   46 
 net/ipv6/seg6_local.c                                                        |  264 +
 net/ipv6/sit.c                                                               |    2 
 net/ipv6/tcp_ipv6.c                                                          |    9 
 net/ipv6/udp.c                                                               |    5 
 net/iucv/af_iucv.c                                                           |    9 
 net/mac80211/airtime.c                                                       |    2 
 net/mac80211/ibss.c                                                          |   25 
 net/mac80211/ieee80211_i.h                                                   |    3 
 net/mac80211/link.c                                                          |   13 
 net/mac80211/mlme.c                                                          |   25 
 net/mac80211/ocb.c                                                           |   21 
 net/mac80211/rx.c                                                            |    7 
 net/mac80211/tx.c                                                            |    6 
 net/mctp/af_mctp.c                                                           |    2 
 net/mptcp/options.c                                                          |   12 
 net/netfilter/ipvs/ip_vs_app.c                                               |    2 
 net/netfilter/ipvs/ip_vs_core.c                                              |   12 
 net/netfilter/nf_conntrack_helper.c                                          |   20 
 net/netfilter/nf_conntrack_sip.c                                             |    4 
 net/netfilter/nf_dup_netdev.c                                                |    1 
 net/netfilter/nf_flow_table_core.c                                           |    1 
 net/netfilter/nf_flow_table_ip.c                                             |    2 
 net/netfilter/nf_nat_masquerade.c                                            |    4 
 net/netfilter/nf_queue.c                                                     |    1 
 net/netfilter/nf_tables_api.c                                                |   21 
 net/netfilter/nf_tables_offload.c                                            |    3 
 net/netfilter/nfnetlink_queue.c                                              |   17 
 net/netfilter/nft_ct.c                                                       |  119 
 net/netfilter/nft_fwd_netdev.c                                               |    1 
 net/netfilter/nft_set_rbtree.c                                               |    3 
 net/netfilter/xt_NETMAP.c                                                    |    4 
 net/netfilter/xt_recent.c                                                    |    7 
 net/netlink/af_netlink.c                                                     |    3 
 net/netrom/nr_out.c                                                          |    7 
 net/netrom/nr_subr.c                                                         |    6 
 net/netrom/nr_timer.c                                                        |    4 
 net/netrom/sysctl_net_netrom.c                                               |   17 
 net/nsh/nsh.c                                                                |    7 
 net/openvswitch/flow.c                                                       |   19 
 net/rds/rdma.c                                                               |    5 
 net/rose/rose_in.c                                                           |   21 
 net/sched/act_ife.c                                                          |   13 
 net/sched/sch_teql.c                                                         |    9 
 net/sctp/sm_make_chunk.c                                                     |   45 
 net/sctp/sm_statefuns.c                                                      |   16 
 net/sctp/socket.c                                                            |    2 
 net/sctp/stream.c                                                            |    2 
 net/sctp/stream_interleave.c                                                 |   38 
 net/smc/af_smc.c                                                             |   21 
 net/smc/smc.h                                                                |    1 
 net/smc/smc_close.c                                                          |   14 
 net/smc/smc_core.c                                                           |   86 
 net/smc/smc_core.h                                                           |    6 
 net/smc/smc_diag.c                                                           |   12 
 net/smc/smc_sysctl.c                                                         |    6 
 net/socket.c                                                                 |   11 
 net/sunrpc/clnt.c                                                            |   10 
 net/sunrpc/rpc_pipe.c                                                        |    1 
 net/sunrpc/xprtsock.c                                                        |    2 
 net/tipc/bearer.c                                                            |   33 
 net/tls/tls_device.c                                                         |   24 
 net/tls/tls_sw.c                                                             |   25 
 net/unix/af_unix.c                                                           |   13 
 net/unix/garbage.c                                                           |   31 
 net/vmw_vsock/af_vsock.c                                                     |    3 
 net/vmw_vsock/hyperv_transport.c                                             |    3 
 net/vmw_vsock/virtio_transport.c                                             |   16 
 net/wireless/core.c                                                          |    2 
 net/wireless/nl80211.c                                                       |    9 
 net/wireless/scan.c                                                          |    3 
 net/wireless/util.c                                                          |    6 
 net/wireless/wext-core.c                                                     |   33 
 net/xdp/xsk.c                                                                |   28 
 net/xdp/xsk_buff_pool.c                                                      |   46 
 net/xfrm/xfrm_iptfs.c                                                        |    3 
 net/xfrm/xfrm_policy.c                                                       |   20 
 net/xfrm/xfrm_replay.c                                                       |    6 
 security/keys/key.c                                                          |   10 
 security/keys/keyctl.c                                                       |    2 
 security/keys/keyring.c                                                      |   25 
 security/keys/request_key.c                                                  |   14 
 sound/core/memalloc.c                                                        |    2 
 sound/drivers/aloop.c                                                        |   11 
 sound/drivers/pcmtest.c                                                      |   66 
 sound/hda/codecs/realtek/alc269.c                                            |   19 
 sound/hda/codecs/realtek/alc882.c                                            |   10 
 sound/hda/codecs/side-codecs/cs35l56_hda.c                                   |    2 
 sound/hda/codecs/side-codecs/tas2781_hda.c                                   |    4 
 sound/hda/common/sysfs.c                                                     |    5 
 sound/hda/core/controller.c                                                  |   10 
 sound/pci/Kconfig                                                            |    1 
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c                                |   16 
 sound/soc/amd/ps/pci-ps.c                                                    |   32 
 sound/soc/codecs/max98090.c                                                  |   22 
 sound/soc/codecs/wm_adsp.c                                                   |   10 
 sound/soc/mediatek/mt8188/mt8188-audsys-clk.c                                |   12 
 sound/soc/meson/axg-fifo.c                                                   |   28 
 sound/soc/qcom/common.c                                                      |  222 +
 sound/soc/qcom/common.h                                                      |   20 
 sound/soc/qcom/lpass.h                                                       |    3 
 sound/soc/qcom/qdsp6/q6afe.h                                                 |    3 
 sound/soc/qcom/qdsp6/q6apm.h                                                 |    3 
 sound/soc/qcom/sc8280xp.c                                                    |   33 
 sound/soc/qcom/sdw.c                                                         |   24 
 sound/soc/qcom/sdw.h                                                         |    6 
 sound/soc/qcom/sm8250.c                                                      |   33 
 sound/soc/qcom/x1e80100.c                                                    |   41 
 sound/soc/rockchip/Kconfig                                                   |    6 
 sound/soc/rockchip/rockchip_spdif.c                                          |   97 
 sound/soc/rockchip/rockchip_spdif.h                                          |   18 
 sound/soc/soc-core.c                                                         |   16 
 sound/soc/sof/amd/acp.c                                                      |   32 
 sound/soc/sof/ipc4-topology.c                                                |    2 
 sound/usb/caiaq/device.c                                                     |   11 
 sound/usb/mixer.c                                                            |   23 
 sound/usb/mixer.h                                                            |    2 
 sound/usb/pcm.c                                                              |    6 
 tools/bootconfig/test-bootconfig.sh                                          |   18 
 tools/include/nolibc/dirent.h                                                |    7 
 tools/perf/builtin-lock.c                                                    |   61 
 tools/perf/tests/hists_cumulate.c                                            |    2 
 tools/perf/tests/hists_filter.c                                              |    2 
 tools/perf/tests/hists_link.c                                                |    2 
 tools/perf/tests/hists_output.c                                              |    2 
 tools/perf/tests/thread-maps-share.c                                         |    2 
 tools/perf/util/dso.c                                                        |    2 
 tools/perf/util/dso.h                                                        |   15 
 tools/perf/util/evlist.c                                                     |    6 
 tools/perf/util/evsel.c                                                      |   59 
 tools/perf/util/evsel.h                                                      |    1 
 tools/perf/util/libbfd.c                                                     |   10 
 tools/perf/util/machine.c                                                    |    4 
 tools/perf/util/machine.h                                                    |   10 
 tools/perf/util/session.c                                                    |    2 
 tools/perf/util/srcline.c                                                    |    2 
 tools/perf/util/thread.c                                                     |    8 
 tools/testing/cxl/test/cxl.c                                                 |    6 
 tools/testing/selftests/bpf/prog_tests/kfunc_dynptr_param.c                  |    2 
 tools/testing/selftests/cgroup/test_cpuset_prs.sh                            |   29 
 tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc       |    4 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc       |    2 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_syntax_errors.tc         |    2 
 tools/testing/selftests/mm/merge.c                                           |   33 
 tools/testing/selftests/net/packetdrill/tcp_bidir_fast_retransmit_nosack.pkt |   42 
 tools/testing/selftests/net/tls.c                                            |    3 
 928 files changed, 17775 insertions(+), 8742 deletions(-)

Aaditya Kansal (1):
      ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server

Aaradhana Sahu (1):
      wifi: ath12k: Fix NAPI resource leaks in AHB external IRQ paths

Abbott Liu (1):
      initrd: flush deferred fput() before mounting root

Abel Vesa (1):
      arm64: dts: qcom: x1-asus-vivobook-s15: Mark the EC reset gpio as reserved

Abhishek Dubey (2):
      powerpc/bpf: fix alignment of long branch trampoline address
      powerpc/bpf: Move out dummy_tramp_addr after Long branch stub

Abhishek Mohapatra (1):
      RDMA/bnxt_re: Use kvzalloc for QP table allocation

Adrian Hunter (1):
      i3c: mipi-i3c-hci: Process multiple IBIs per interrupt

Adrián Larumbe (1):
      drm/panfrost: Fix PM refcnt and autosuspend issues at device probe/remove

Ahsan Atta (1):
      crypto: qat - hold cfg->lock when accessing config sections

Ajanesh Lal (1):
      ALSA: hda/realtek: Add mute and mic-mute LEDs for HP ENVY 16 (103c:8be5)

Akhil Arul (1):
      Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained

Alban Bedel (1):
      spi: Fix ACPI SPI resources using relative path

Alex Austin (3):
      sfc: ptp: drop the stale frequency reset in efx_ptp_start()
      sfc: ptp: serialize host and MC synchronization transactions
      sfc: ptp: avoid racing PPS timestamp updates

Alexander Duyck (7):
      fbnic: Rename PCS IRQ to MAC IRQ as it is actually a MAC interrupt
      fbnic: Add logic to track PMD state via MAC/PCS signals
      fbnic: Fix service task races with ndo_stop and PM suspend
      fbnic: Disable PTP completions during the Tx force-flush
      fbnic: Suspend phylink after taking the datapath down in ndo_stop
      fbnic: Wait for the outbound flush to complete on mailbox teardown
      net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist

Alexander Goodkind (1):
      net: ethernet: mediatek: preserve sibling PPE bindings

Alexander Sarmanow (1):
      iio: light: vcnl4035: Fix reversed ALS mode bit

Alexandre Cassen (1):
      net/mlx5: HWS, fix flow meter release on FTE update

Alexei Starovoitov (14):
      bpf: Clamp the trace length before the skip test in stackid_init()
      bpf: Refuse to map an arena at address 0
      bpf: Refuse an arena mmap() longer than max_entries pages
      bpf: Remove the WARN from arena_get_unmapped_area()
      bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
      bpf: Don't look for the SRH again in the End.BPF helpers
      bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
      bpf: Reset skb->cb after an lwt prog pushes an IP header
      bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol
      ipv6: Check the Home Address option again before its address is used
      bpf, x86: Fix timed may_goto with private stack
      bpf: Adjust pc-relative insn copied into its own patch
      bpf: Fix overflow of jump offset in may_goto expansion
      bpf: Don't converge a loop on an iterator that was created anew

Alexis Bouzigues (1):
      iio: accel: adxl313: add missing buffer selections in Kconfig

Amir Goldstein (2):
      ovl: report the requested redirect_dir mode in conflicting options
      ovl: do not allow nfs_export with data-only layers

Anandu Padinhare (1):
      net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path

Andrea Amer (1):
      iio: afe: rescale: expose offset if rescaler or source has one

Andrea Mayer (2):
      seg6: fix transport header for inner IPv4 with IP options
      seg6: ensure packet data is writable before modifying SRH and IPv6 DA

Andrea Parri (5):
      iov_iter: take an unsigned long segment count in import_iovec()
      hv_sock: Report no unread data before a channel is available
      sched/deadline: Fix spurious -EPERM for migration-disabled tasks
      sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE
      sched/core: Fix cpuset_mutex double unlock in __sched_setscheduler()

Andrew Davison (1):
      ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set

Andrey Misiurov (3):
      xen/gntdev: fix deadlock between map ioctl and mmap
      sctp: fix ASCONF address change on single-homed hosts
      smb: client: fix OOB write when compounding SMB2_IOCTL with encryption

Anfernee Cao (2):
      mmc: sunxi: fix clock and runtime PM leaks on probe failure
      mmc: mmci: fix DMA channel leak when mmc_add_host() fails

Angel J (1):
      ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone

Anil Kaushik (1):
      netlink: Do not call the unbind callback with the table locked

Antheas Kapenekakis (1):
      ALSA: hda/tas2781: Prevent throwing away custom calibration addresses

Antonio Quartulli (1):
      udp_tunnel: don't treat IPv4 sockets bound to an address as wildcard

Arnav Kapoor (5):
      iio: common: scmi_sensors: fix truncating 64-bit divisions
      iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes
      iio: imu: inv_mpu6050: fix swapped accel and gyro startup times
      iio: proximity: sx9324: fix out-of-bounds read of scan period table
      iio: proximity: sx9500: ignore event config writes that don't change state

Arnd Bergmann (1):
      drm: xe: select configfs

Arvind Yadav (1):
      drm/xe: Rebind BOs evicted before the first LR queue

Avi Weiss (19):
      fsnotify: preserve 64-bit pre-content ranges
      gpio: omap: Propagate runtime PM failures in probe and request
      block: report the correct discard alignment in sysfs
      net: skbuff: reject zero MPLS TTL before decrementing
      NFSv4.1: retain MDS I/O until both thresholds are met
      NFS: honor UTIME_NOW atime with explicit mtime
      NFS: update ctime for atime-only UTIME_NOW requests
      NFS: Fix inverted cross-directory rename check
      NFS: restore directory index when resuming readdir
      SUNRPC: wake poll waiters when an empty pipe is unlinked
      SUNRPC: preserve fatal network errors during RPC binding
      SUNRPC: preserve timeout policy when cloning clients
      SUNRPC: preserve transport security policy when cloning clients
      SUNRPC: Balance switch queue length on transport removal
      SUNRPC: Balance queue accounting when relocating a task
      net: ena: avoid RX copybreak for multi-descriptor packets
      splice, net: avoid MSG_MORE when the bvec array fills
      SUNRPC: Fix TCP-with-TLS transport class identification
      timekeeping: Refresh auxiliary base before offset validation

Badal Nilawar (1):
      drm/xe/xe_late_bind_fw: Fix firmware leak on missing manifest entry

Baek Kyu, Kim (1):
      iio: dac: mcp4725: Update the cached DAC value only on success

Baochen Qiang (3):
      wifi: ath12k: don't advertise EHT-MCS15 to firmware unless we support it
      wifi: ath12k: fix truncated TX buffer DMA address in MSDU ext descriptor
      wifi: ath12k: fix EHT TX MCS limitation due to wrong 20 MHz-only parsing

Baokun Li (1):
      writeback: use a per-sb counter to drain inode wb switches at umount

Baoli Zhang (1):
      ASoC: SOF: ipc4-topology: Fix pin format leak in process widget setup

Barret Rhoden (1):
      9p: treat read return values of 0 as EOF

Bart Van Assche (1):
      mctp i3c: Fix locking in an error path

Bartosz Golaszewski (3):
      software node: only let the owner release a managed node
      gpio: sodaville: fix use-after-free bug when registering the irqchip
      gpio: virtuser: fix interrupt leak and UAF

Beata Michalska (1):
      arm64: errata: Add Cortex-A715/A720 AMU core counter workaround

Benjamin Segall (1):
      perf: Fix racy update of cpc->hrtimer_interval

Benoit Masson (1):
      wifi: ath12k: assign device id from the WSI index

Bernard Pidoux (9):
      netrom: send the unacknowledged frames again when T1 or T4 expires
      ax25: drop a message being reassembled when a new one starts
      rose: reset a call when a DATA packet arrives out of sequence
      ax25: end a REJ recovery count once frames are acknowledged
      netrom: keep T1 running after answering a NAK
      netrom: give the sysctl timer limits in milliseconds
      bpqether: reserve the Ethernet device's own header room on transmit
      bpqether: set both addresses or none in SIOCSBPQETHADDR
      bpqether: keep a bpq device in step with its Ethernet device

Billy Tsai (3):
      gpio: aspeed: Clear only the acked line's G4 interrupt status
      gpio: aspeed: Preserve the pending G7 interrupt status on control writes
      dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs

Binbin Deng (3):
      Bluetooth: hci_core: Initialize IRK before publication
      Bluetooth: hci_core: Initialize link key before publication
      Bluetooth: hci_core: Initialize LTK before publication

Bitterblue Smith (1):
      wifi: rtw89: usb: Avoid crash with dynamically added device ID

Breno Leitao (2):
      net: ena: Keep the RX buffer mapped if skb allocation fails
      net/mlx5e: Fix queue stats access to queues without stats

Brian Ellis (1):
      usb: gadget: u_serial: fix NULL deref in gs_close() after failed open

Bryam Vargas (1):
      net/iucv: take a private, writable frame before rewriting it in place

Bryan Cochrane (1):
      bnxt_en: Take RTNL before netif_close() when aborting FW reset

Carolina Jubran (1):
      net/mlx5: Use only loaded devices for PTP clock operations

Catherine L (1):
      Bluetooth: btintel: fix buffer over-read in fw payload

Cen Zhang (5):
      Bluetooth: hci_sync: Copy the LE accept list under hdev->lock
      Bluetooth: hci_sync: Protect resolving-list lookups
      Bluetooth: hci_core: Keep link-key filtering inside RCU
      Bluetooth: hci_sync: Copy the resolving-list IRK under RCU
      Bluetooth: hci_core: Initialize advertising RPA work only once

Cen Zhang (Microsoft Security FORGE Labs) (1):
      xfrm: hold net_device reference under RCU in bundle creation

Cen Zhang (Microsoft) (2):
      ipv6: fix fib6 walker UAF on NLM_F_REPLACE
      netfilter: xt_recent: do not call remove_proc_entry() under recent_lock

Chandrashekar Devegowda (1):
      Bluetooth: btintel_pcie: remove duplicate BTINTEL_PCIE_MAGIC_NUM definition

Changyul Lee (2):
      net/mlx5: macsec: Don't remove fs_id when adding a rule fails
      iio: trigger: free the trigger ID after device_del()

Charles Keepax (2):
      soundwire: dmi-quirks: Disable ghost Realtek on Lenovo Pro 9
      mfd: cs42l43: Move cancel_work_sync() into remove

Chase Hiltz (1):
      ipv4: route: don't blackhole in-use routes when retiring fnhe routes

Chaz Bailey (1):
      usb: typec: nb7vpq904m: Set client data in probe to avoid crash on remove

Chen Cheng (2):
      dm snapshot: split discards on chunk boundaries
      dm snapshot: fix discard writing into the next COW chunk

Chen Linxuan (1):
      pidfd: restrict task access ioctls to the caller's pid namespace

Cheng Yongkang (6):
      io_uring/timeout: don't rearm a multishot timeout on cancel
      io_uring/rsrc: keep the old file when a file update fails
      net: bridge: disable MRP ports before the FDB flush in del_nbp()
      btrfs: handle zero num_stripes in btrfs_chunk_item_size()
      fs/proc: fix the write length returned by proc_sys_call_handler()
      fs/splice: clamp an over-reported write_iter result

Chengfeng Ye (2):
      ipvs: Defer application parent freeing until after RCU readers
      ipvs: fix protocol data lifetime during namespace teardown

Chenguang Zhao (1):
      i40e: xsk: fix multi-buffer XDP_PASS skb construction

Chi Zhiling (2):
      exfat: fix used_clusters accounting during cluster allocation
      exfat: take bitmap_lock at the start of exfat_alloc_cluster()

Chris Leech (1):
      nvme-auth: Hash DH shared secret to create session key

Chris Lu (3):
      Bluetooth: btmtk: drop zero-length ISO packets from endpoint padding
      Bluetooth: btmtk: bound the ISO payload length by the controller's MTU
      Bluetooth: btmtk: derive the firmware ISO setting from MTK_ISO_THRESHOLD

Chris Mason (15):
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
      net: skbuff: uncharge trimmed zerocopy frags on error
      tcp: Drop any segments if DEFER_CONNECT is set.
      backing-file: pass RWF_NOAPPEND to synchronous writes
      vt: serialise the producers of the flip buffer

Christian Aurich Zanettini Martins (1):
      nvme-tcp: fix use-after-free in nvme_tcp_free_ctrl()

Christian Brauner (5):
      aio: don't let exit_aio() return before complete() is done
      fs: fix the SEEK_CUR f_lock condition
      libfs: make i_rwsem the lock of the offset tree
      dcache: let d_invalidate() wait for a d_set_mounted() in flight
      9p: free the session after a grace period

Christian Loehle (3):
      cpufreq: Hold the policy write lock when changing boost state
      cpufreq: Preserve global boost state on failed updates
      cpufreq: Serialize global boost updates

Chuck Lever (3):
      selftests: tls: Skip the zero_len tests when TLS is unavailable
      NFSD: Destroy a recalled delegation the client does not hold
      tls: Honor O_NONBLOCK in tls_sw_splice_read()

Cinq Prairie (1):
      io_uring/napi: don't end the single NAPI busy poll early on need_resched()

Colton Pawielski (1):
      net: 8139cp: keep Rx masked while NAPI is scheduled

Cosmin Ratiu (5):
      wifi: wext: Limit notifier event flushes to the device's netns
      net/mlx5e: Release IPsec root table reference on RX setup failure
      net/mlx5e: Fix ipsec core device access during profile changes
      net/mlx5e: Serialize TC and IPsec offload exclusion counters
      net/mlx5e: IPsec, don't match upper proto selectors in crypto offload TX

Cosmin Tanislav (1):
      usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty

Cristian Ciocaltea (1):
      drm/connector: hdmi: Handle reset() state allocation failure

Cunhao Lu (2):
      can: skb: make echo skb freeing safe in any IRQ context
      gpio: rockchip: Fix debounce arithmetic for GPIO v2

Daejun Park (1):
      dm: fail a REQ_PREFLUSH bio with data when its preflush fails

Damien Riégel (1):
      greybus: raw: fix use-after-free if write is called after disconnect

Daniel Borkmann (1):
      bpf: Rebase the exception callback subprog when dead subprogs are removed

Daniel Machon (2):
      net: lan966x: don't free XDP buffers in fdma tx clear with budget 0
      net: sparx5/lan969x: release the in-flight slot of a stale TX skb

Danish Khateeb (2):
      selftests/mm: merge: keep the far mremap() targets in the carveout
      tools/nolibc: fix readdir_r() with 64-bit directory offsets

Daniël Trujillo (1):
      ipv4: fib_trie: prevent speculative out-of-bounds child access

Dapeng Mi (1):
      perf: Eliminate duplicate arch-specific function definitions

Dave Hansen (1):
      x86/mm: Ensure write visibility during LDT installation

Dave Jiang (2):
      ACPI: APEI: GHES: Validate memory error section length before payload access
      cxl/port: Attach endpoints to a dport under the lock that pins it

David Carlier (1):
      tracing/eprobe: Install the trigger for every instance that enables the eprobe

David Laight (1):
      net/9p: Replace strlen() strcpy() pair with strscpy()

Davidlohr Bueso (2):
      cxl/test: Map mock device nodes to an online node
      mctp: accept MSG_CMSG_COMPAT in recvmsg

Deepanshu Kartikey (1):
      batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Denis Kulikov (1):
      ksmbd: use the resolved share path for the share root

Denis V. Lunev (1):
      ovl: release the upperdir/workdir in-use locks before the umount sync

Dheeraj Kumar Srivastava (1):
      iommu/amd: Clear amd_iommu_snp_en if snp_rmptable_init() fails

Dmitry Baryshkov (2):
      regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI
      drm/msm/a5xx: don't read the GPMU registers on GPUs without a GPMU

Dmitry Morgun (1):
      fs/ntfs3: check return values in indx_delete_entry()

Dmitry Torokhov (4):
      Input: destroy force-feedback device on input unregistration
      gpiolib: fix GPIO descriptor leak in gpiod_get_array()
      gpiolib: fix fast-path cancellation in gpiod_get_array()
      gpiolib: of: return -ENOENT from of_gpio_count() stub

Dudu Lu (1):
      net-sysfs: reject a one-entry RPS flow table

Eduardo Mucelli Rezende Oliveira (1):
      bootconfig: Trim unquoted values at end of file

Edward Adam Davis (1):
      dm cache: reject kcopyd client destory if it setup failed

Eric Biggers (6):
      nvme-auth: add NVME_AUTH_MAX_DIGEST_SIZE constant
      nvme-auth: use proper argument types
      nvme-auth: common: add KUnit tests for TLS key derivation
      nvme-auth: common: add HMAC helper functions
      nvme-auth: common: use crypto library in nvme_auth_augmented_challenge()
      tpm: Check return value of crypto_kpp_set_secret()

Eric Dumazet (26):
      net: always dissect GSO packets in __virtio_net_hdr_to_skb()
      tun: clear stale skb->protocol of NAPI frags skbs
      net: virtio: validate outer protocol of UDP tunnel GSO packets
      tcp: do not let tcp_collapse() drive sk_forward_alloc negative
      soreuseport: annotate data-races around reuse->socks[] and num_socks
      xfrm: iptfs: fix skb leak on error in __input_process_payload()
      tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()
      tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
      tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND
      calipso: do not charge request socket options to the listener
      tcp: move tp->delivered and tp->delivered_ce to tcp_sock_write_tx group
      tcp: move tp->segs_in and tp->segs_out to tcp_sock_write_txrx group
      tcp: move tp->first_tx_mstamp and tp->delivered_mstamp to tcp_sock_write_tx
      tcp: move tp->bytes_acked to tcp_sock_write_tx group
      tcp: rate limit receive queue collapsing
      bonding: fix slave_cnt leak on XDP enslave failure
      fou: gue: check IP version of held packets for direct IP encapsulation
      tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF
      udp: do not use a cross-family sk_rx_dst in early demux
      net: gro: compare skb->protocol in gro_list_prepare()
      net: virtio: fix UDP tunnel GSO header of VLAN tagged packets
      nsh: limit recursion in nsh_gso_segment()
      sit: charge ip_tunnel_prl_entry allocations to memcg
      ip6mr: clear skb->cb[] in reg_vif_xmit()
      net: gro: do not undo remote checksum offload on merged packets
      net: gro: invalidate frag0 after a pull

Eric Sandeen (4):
      fs/fs_parse: add back fsparam_u32hex
      net/9p: move structures and macros to header files
      9p: create a v9fs_context structure to hold parsed options
      9p: convert to the new mount API

Erni Sri Satya Vennela (1):
      hv_netvsc: Stop PPI parsing on invalid metadata

Felix Fietkau (2):
      wifi: mt76: mt7996: free the WTBL index if a link allocation fails
      wifi: mt76: mt7921: fix of_node reference leaks in regd update

Felix Radensky (1):
      hwmon: (pmbus/mp2975) Get vout fault limits dynamically

Feng Ning (1):
      staging: media: atomisp: use array3_size() for overflow-safe allocation

Fernando Fernandez Mancera (3):
      net/smc: fix limit_smc_hs sysctl on big-endian architecture
      netfilter: nft_reject: prevent unbounded recursion in output hooks
      netfilter: x_tables: check target name before accessing verdict

Filipe Manana (3):
      btrfs: fix fiemap merging compressed extents
      btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
      btrfs: zstd: prevent leak of workspace below maximum level

Filippo Falezza (1):
      wifi: ath10k: Stop unanswered temperature reads

Florian Fainelli (6):
      net: dsa: b53: Enable IGMP and MLD control packet CPU copies
      net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
      net: dsa: b53: restore the NSP IMP port 2 Gbps mode
      MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
      MIPS: Cobalt: Include legacy IDE ports in the PCI I/O window
      MIPS: SB1250: Validate and update IRQ affinity

Florian Westphal (2):
      netfilter: nft_ct: expectation timeouts are passed in milliseconds
      netfilter: nat: zero newrange before filling it in

Francesco Valla (1):
      spi: virtio: move teardown to .remove()

Frederic Konrad (1):
      spi: cadence-quadspi: Fix race between DMA completion and transfer start

Fredric Cover (2):
      smb: client: fix double conversion of DFS path in setup_dfs_ref()
      smb: client: fix out-of-bounds read in dfs_parse_target_referral()

Gabriele Monaco (1):
      sched/deadline: Fix server stopping with runnable tasks

Gal Pressman (1):
      net/mlx5: Bridge, fix bogus MDB offload errors

Gichoon Han (1):
      ALSA: usb-audio: Drop capture packets with bogus actual_length

Giuseppe Piscitelli (2):
      scsi: scsi_debug: Drain target cleanup before module exit
      ata: libata-core: Check device support before querying power state

Giuseppe Scrivano (2):
      ovl: do not always clear absolute_redirect
      ovl: return EIO if the lowerdata is missing

Golla Nagendra (2):
      dmaengine: zynqmp_dma: Fix PM rollback on sw_desc_pool alloc failure
      dmaengine: zynqmp_dma: Free sw_desc_pool on desc_pool_v alloc failure

Greg Kroah-Hartman (1):
      Linux 6.18.66

Greg Thelen (1):
      kho: check fdt_phys in is_kho_boot()

Gregory Price (Meta) (5):
      mm/mmzone: read the zoneref slot once in zonelist_zone()
      mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()
      mm/page_alloc: don't undo another isolation in alloc_contig_range
      mm/page_alloc: detect zonelist rebuilds from memory hot-add
      mm/page_alloc: snapshot the preferred zone against shrink rebuilds

Guanglei Zhu (1):
      tpm: eventlog: check the payload size before reading tag events

Guangshuo Li (4):
      gpio: mpc8xxx: Fix potential use-after-free of IRQ domain
      gpio: brcmstb: fix UAF after IRQ domain setup failure
      misc: bcm-vk: fix DMA allocation memory leak
      iio: accel: kxsd9: Fix potential use-after-free on removal

Guenter Roeck (1):
      hwmon: (gpio-fan) Fix runtime PM imbalance in probe and teardown

Guillaume Nault (1):
      tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.

Guixin Liu (3):
      nvme-tcp: Validate the queue state under the queue lock in the address attribute
      cxl/cdat: Fix uninitialized stack use in bandwidth gathering
      cxl/region: Unregister the pmem region when the bridge is unbound

Guixiong Wei (1):
      KEYS: do not let an unmatched key decide the search result

Gustavo Sousa (1):
      drm/xe: Sync Wa_16023105232 in xe_was to match OOB rule

Hakan Abay (1):
      ACPI: PM: Add unused power resource quirk for Casper Excalibur G900

Hamza Mahfooz (1):
      net: mana: report RX checksum offload for IPv6

Hannes Reinecke (1):
      nvmet-auth: Do not print DH-HMAC-CHAP secrets

Hao Li (1):
      mm/slub: refill prefilled sheaves from the barn

Hao Sun (2):
      bpf: Fix uninit read for non-fetch atomics on partially spilled slots
      bpf: Fix uninit read for helper mem args on partially spilled slots

Haobin Wu (1):
      9p: skip intermediate directory entry name copy in p9dirent_read()

Harald Freudenberger (4):
      s390/zcrypt: Make apfs a real unsigned int field
      s390/zcrypt: Fix and improve zcrypt reply message verification checks
      s390/zcrypt: Explicitly use a card variable in _zcrypt_send_cprb
      s390/zcrypt: Guard domain index uses against speculative bypass

Helen Koike (1):
      drm/xe/lrc: Restore CTX_CS_INDIRECT_CTX_OFFSET programming for pre-Xe2

Hengyu Liang (1):
      x86/video: Preserve the default VGA fallback for legacy modes

Henry Martin (1):
      sctp: fix skb_over_panic when adding addresses with a pending delete of another family

Hongjian Dai (1):
      spi: pic32-sqi: fail transfer when the BD ring is exhausted

Hongyang Zhao (1):
      ASoC: qcom: common: Add generic headset jack helpers

Hui Peng (2):
      udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
      USB: serial: garmin_gps: validate packet data length in nat_receive()

Hui Su (2):
      sched/pelt: Fix u32 truncation of the PELT period count
      sched/topology: Balance cluster static-key updates

Hungyu Lin (5):
      isofs: handle Rock Ridge long-form dates before 1900
      vfs: preserve subsecond timestamps at filesystem time limits
      coda: honor the append state of each write
      tsacct: Keep task begin times stable across suspend
      timekeeping: Read getboottime64() offsets under the sequence counter

HyeongJun An (1):
      fs/adfs: bound directory entry name length in adfs_fplus_getnext()

Hyunjung Ko (2):
      tpm: flush timeout work outside buffer_mutex to avoid deadlock
      gpio: mpsse: reject bulk-in endpoints smaller than 3 bytes

Hyunwoo Kim (3):
      tcp: do not coalesce segments after FIN
      tcp: fix request_sock use-after-free during Fast Open accept()
      tcp: fix NULL pointer dereference when restarting a Fast Open listener

Ian Ray (1):
      mmc: sdhci-esdhc-imx: map unsupported driver type to Type B

Ian Rogers (4):
      perf dso: Separate libbfd and cmd addr2line caches to fix confusion
      perf machine: Add session back pointer to fix out of bounds read
      perf evsel: Clamp sample_id size for ksymbol, bpf, and text_poke events
      perf lock contention: Filter events before creating lock_stat

Igor Pylypiv (1):
      ata: libata-sata: allow re-enabling NCQ with the same queue_depth

Igor Velkov (4):
      mmc: meson-gx: report busy from DAT0 alone
      mmc: meson-gx: honour the busy timeout for R1b commands
      mmc: meson-gx: report the longest busy wait the controller can do
      mmc: meson-gx: name the limit of the CMD_CFG timeout field

Ilpo Järvinen (1):
      tcp: try to avoid safer when ACKs are thinned

Ilya Dryomov (4):
      libceph: generalize ceph_x_encrypt_offset() and ceph_x_encrypt_buflen()
      libceph: introduce ceph_crypto_key_prepare()
      libceph: add support for CEPH_CRYPTO_AES256KRB5
      libceph: adapt ceph_x_challenge_blob hashing and msgr1 message signing

Imre Kaloz (2):
      scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts
      MIPS: SGI-IP30: fix the defconfig defaults for the Bridge PROM and RTC

Ismail Tarim (1):
      Bluetooth: btmtk: fix error handling in btmtk_usb_isointf_init()

Iustin Stolniceanu (1):
      net: phy: c45: select BASE-T1 type for the forced speed

Ivan Vecera (2):
      dpll: notify about a reference sync pair only if it was added
      dpll: zl3073x: make embedded sync follow the output carrier frequency

Iván Ezequiel Rodriguez (1):
      netfs: preserve prepare_write errno on reissue

Jacob Keller (1):
      ice: use reference counting and SRCU for PTP port access

Jacob Moroni (1):
      RDMA/core: Clear driver_udata before destroying objects in rdma_core

Jaewon Jung (1):
      selftests/ftrace: Add missing spaces after ! in probe syntax tests

Jakub Kicinski (2):
      net: ethtool: add netif_get_link_ksettings() for correct ops-locked use
      net: bonding: don't recurse on the slave's netdev ops lock

Jamal Hadi Salim (3):
      net/sched: sch_teql: reject qdiscs from another network namespace
      net/sched: act_ife: encode configured zero metadata values
      net/sched: act_ife: require a full Ethernet header on egress

James Clark (3):
      net: ethernet: ti: am65-cpts: adjust perout genf following ptp changes
      perf: Add perf_event_attr::config4
      net: stmmac: ptp: fix support for PTP_EXTTS_REQUEST2 ioctl

James Fantin-Hardesty (1):
      nvmet: fix arbitration burst field mask

James Hilliard (7):
      ptp: drain virtual clock sysfs operations before unregistering children
      ptp: unwind partially completed virtual clock creation
      ptp: vclock: propagate physical clock sampling errors
      ptp: vclock: serialize extended samples with counter updates
      ptp: vclock: preserve missing hardware timestamps
      net: stmmac: take ownership of saved RX state at poll entry
      xsk: freeze deferred pool teardown without blocking unregister

Jan Beulich (1):
      Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()

Jan Kara (1):
      udf: validate VAT inode size for old VAT format

Jan Remes (1):
      iio: light: tsl2591: don't divide by zero

Jarkko Sakkinen (2):
      KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
      KEYS: Verify the key identity in __key_unlink_begin

Jason Andryuk (1):
      x86/CPU/AMD: Don't print reset reason in VMs

Jay Vadayath (1):
      dm-raid: bound array_position before indexing failed_devices

Jean-Baptiste Maneyrol (1):
      iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change

Jean-Paul Sergent (1):
      net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Jeff Layton (2):
      statx: don't leak STATX_ATTR_CHANGE_MONOTONIC in stx_attributes_mask
      nfs: fix utimensat() for atime with delegated timestamps

Jens Axboe (1):
      net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

Jerome Brunet (1):
      ASoC: meson: axg-fifo: request the irq with the clock enabled

Jerome Mohm (1):
      vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore

Jesse Zhang (2):
      drm/amdkfd: skip GPUs without a VM when checkpointing the BO mappings
      drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()

Jia Jia (6):
      scsi: target: Validate REGISTER AND MOVE TransportID length
      vhost-scsi: preserve event ordering
      vhost-scsi: do not relock event vq mutex on send_evt fallback
      vduse: avoid infinite loop when no affinity CPU is online
      vhost-scsi: do not count PI bytes in the data length
      vhost-scsi: fix page reference leak in misaligned I/O fallback

Jiabin Deng (1):
      net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported

Jiahao Xu (1):
      net: usb: cdc_ncm: don't underflow the NDP room check

Jiale Yao (4):
      wifi: ath12k: avoid IDR mutation during pending mgmt TX cleanup
      misc: ibmvmc: initialize HMC state before device registration
      iio: gyro: bmg160: reject duplicate event disable
      iio: imu: kmx61: reject duplicate event disable

Jianan Huang (1):
      blk-mq: reset queue state on scheduler teardown

Jianping Li (1):
      misc: fastrpc: Allocate entire reserved memory for Audio PD in probe

Jiayuan Chen (1):
      net: raw: fix ICMP unreachable sent when receive queue is full

Jingbo Xu (1):
      fuse: don't bump attr_version for async direct read completion

Jinjie Ruan (3):
      arm64: kexec_file: Do not use CMA for images with a non-zero text_offset
      LoongArch: kexec_file: Fix a modified cmdline leak
      LoongArch: kexec_file: Fix elf_headers memory leak in retry loop

Jiri Olsa (2):
      bpf: Avoid changing callchain in bpf_get_stack_pe
      bpf: Avoid changing callchain in bpf_get_stackid_pe

Jiri Slaby (SUSE) (1):
      tty: fix misapplied compat_ptr() in tty_compat_ioctl()

Joanne Koong (1):
      fuse: zero the correct range on a short read reply

Joas Antonio dos Santos (4):
      net/mlx5: macsec: free struct mlx5_fs_id after an RCU grace period
      netfilter: nf_conntrack_sip: fix OOB read in ct_sip_parse_transport()
      gtp: free the skb after handling an echo response
      openvswitch: advance by the real header length in get_ipv6_ext_hdrs()

Johan Hovold (10):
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

Johannes Berg (3):
      wifi: mac80211: mesh: don't linearize SKBs unnecessarily
      wifi: nl80211: reject zero RNR/MBSSID elements
      wifi: mac80211: fix use-after-free on TTLM disconnect

Johannes Thumshirn (5):
      btrfs: zoned: only change active zone counter on successful (de)activation
      btrfs: zoned: fix possible UAF in wait_eb_writebacks()
      btrfs: zoned: requeue block group if zone reset bails out
      btrfs: zoned: don't wait for ordered extents in do_zone_finish()
      btrfs: zoned: fix lockdep splat on mount

Johannes Weiner (1):
      mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES

John Ogness (1):
      printk: Avoid multiple unregistration in unregister_console_locked()

Joonhoe Kim (1):
      usb: typec: mux: fsa4480: Keep the USB 2.0 switch on in DP-only modes

Jori Koolstra (2):
      net: scm: move scm_detach_fds() from common path to scm_recv_unix()
      net: af_unix: useful handling of LSM denials on SCM_RIGHTS

Jose Fernandez (Anthropic) (1):
      bpf: Fix jited line info off by the CFI preamble

Josef Bacik (46):
      bpf: Clamp the trace length in __bpf_get_stack() again
      ext2: only flush DIRSYNC directories on every change
      nvme-loop: delete the controller if a reset fails
      nvmet-tcp: ask for the TLS record type on every receive
      nvmet-auth: keep the old keys if the new ones fail
      nvmet-tcp: limit the connections accepted per work run
      mm/userfaultfd: wake all waiters on unregister
      bpf: Don't hand out a linked element as extra element
      bpf: Keep a program until its bpf_wq callback has ended
      bpf: Count sleepable callbacks as sleepable map users
      bpf: Assume no bounds for buffers behind a tail call
      bpf: Assume no bounds for a writable tp with tail calls
      bpf: Free what map_free() unlinks for sleepable readers
      bpf: Let bpf_dynptr_write() mark a global function
      bpf: Don't take a dynptr argument for a local dynptr
      block: don't enter reclaim under rq_qos_mutex
      blk-mq-dma: initialize the dma state for P2P, too
      mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone
      mm: page_frag: refill the cache for large fragments
      mm/memory_hotplug: resize zones under their seqlock
      mm/page_alloc: keep the pagesets of an empty zone
      mm/page_alloc: clear ->private of deferred free pages
      comedi: addi_apci_1500: fix clearing of the gate enable
      comedi: ni_660x: don't poll without a DMA channel
      comedi: ni_tio: Fix overflow of the clock period
      comedi: vmk80xx: report failed transfers of the K8061
      iio: accel: adxl380: don't stay in standby on -EINVAL
      iio: adc: check the result of ad_sd_init()
      iio: addac: ad74413r: fix the values of set_multiple
      iio: hid-sensors: fix a division by zero
      iio: sx9310: use the data of the I2C table
      misc: vmw_vmci: wait for callbacks in event unsubscribe
      serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
      serial: core: respect runtime PM when sending x_char
      serial: rda: free the interrupt on shutdown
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

Josef Schlehofer (1):
      dm-crypt: defer async write submission to write thread

Joseph Qi (2):
      smb: client: hold the inode across cifs_oplock_break()
      smb: client: skip NULL channel in __cifs_put_smb_ses()

Ju Nan (1):
      pinctrl: stm32: Fix the unit of the hwspinlock timeout

Jude Gyimah (6):
      ASoC: rockchip_i2s: select REGMAP_MMIO
      ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
      ASoC: rockchip_pdm: select REGMAP_MMIO
      ASoC: rockchip_sai: select REGMAP_MMIO
      ASoC: rockchip_spdif: select REGMAP_MMIO
      ALSA: aw2-alsa: select SND_PCM

Jun Yang (1):
      net: bridge: use one headroom snapshot for ND replies

Junbin Zhang (1):
      sched_ext: Reject rq-lock-taking kfuncs in tracing programs

Junyoung Jang (1):
      igmp: use the joined device when leaving a multicast group

Jérémy Jean (5):
      inet: frags: prevent acceptance of partially authenticated reassembly
      tcp: fix authentication bypass via unsupported TCP auth options
      crypto: caam - reject overlong RSA CRT parameters
      crypto: essiv - fix use-after-free in AEAD path
      ovl: reject different lower idmaps on the same fs

KP Singh (1):
      bpf: Reject NULL data/sig in bpf_verify_pkcs7_signature

Kaifeng Wang (1):
      net: devmem: check uid and netns in net_devmem_get_binding()

Kalpesh Solanki (1):
      tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK

Kan Liang (3):
      perf: Add APIs to create/release mediated guest vPMUs
      perf: Move and enhance has_extended_regs() for arch-specific use
      perf: Add sampling support for SIMD registers

Kang Yang (6):
      wifi: ath12k: preserve PPDU state across monitor status buffers
      wifi: ath12k: fix skb leak on paddr mismatch in wifi7 mon RX pop
      wifi: ath12k: free pending MSDUs on duplicate mon link descriptor
      wifi: ath12k: fix stale tail_msdu pointer returned from mpdu_pop
      wifi: ath12k: place dp_mon_mpdu on stack in mon dst reap loop
      wifi: ath12k: fix skb leak on monitor PPDU ID wraparound

Karl Mehltretter (3):
      virtio-spi: Fix virtio_spi_config kernel-doc
      iio: trigger: Return an error when the trigger has no free irq
      mtd: core: avoid double-free of OTP NVMEM device

Karol Wachowski (1):
      accel/ivpu: Defer recovery until probe completes

Kavitha Daula (1):
      xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()

Kevin Dewald (4):
      Bluetooth: hci_event: Clear explicit connect state on LE connection
      Bluetooth: MGMT: Clear disabled connection parameters when loading none
      Bluetooth: MGMT: Fix discovery stuck after a failed Stop Discovery
      Bluetooth: hci_event: Fix LE link drop on remote features command status

Kevin Wang (1):
      drm/amd/pm: preserve committed OD features for SMU 13.0.0/13.0.7

Kim Wooseok (2):
      wifi: rtl8xxxu: unwind incomplete receive startup
      wifi: rtl8xxxu: preserve RX requests across recoverable transfer errors

Kirtikumar Anandrao Ramchandani (1):
      dm: Reject table setup after queue or disk teardown

Krittikun Wongnin (1):
      ACPI: PM: Add Acer Aspire A515-53G to dmi_leave_unused_power_resources_on[]

Krystian Kaniewski (1):
      usb: gadget: u_serial: pin ports while TTYs are installed

Kumar Kartikeya Dwivedi (1):
      bpf: Check fastcall stack contract once for all stack accesses

Kuniyuki Iwashima (7):
      ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
      af_unix: Convert unsigned long to u64 for GC.
      af_unix: Remove gc_in_progress check in unix_peek_fpl().
      tcp: Do not allow buggy transitions between ehash and lhash2.
      tcp: Pass req->rsk_listener to inet_csk_reqsk_queue_drop() in tcp_check_req().
      ipv6: Protect multiple routes insertion by table lock.
      tcp: Set unhashed_state in inet_twsk_hashdance_schedule().

Kyle Pepper (1):
      Bluetooth: reject invalid LE supervision timeout relationships

Kyle Zeng (13):
      tcp: wait for TIME_WAIT teardown before freeing per-netns ehash
      ip6mr: Serialize multicast router socket ownership
      net: skbuff: preserve fclone lifetime when freeing stolen heads
      net: protect negative destination advice with RCU
      net: require a full socket in sock_confirm_neigh()
      ipvlan: make outbound skb headers writable
      udp: check frag_list IP family before using skb_segment_list()
      macsec: reject frames that decapsulate into runt Ethernet frames
      net/rds: Do not unpin a page after a failed atomic pin
      mptcp: reject DATA_ACKs against a reversed send interval
      ipv4: keep XFRM headers out of corked skb lengths
      net: gro: avoid parsing headers from shared fragments
      sctp: avoid requeueing pending control chunks

Kyrylo Biryuk (2):
      dm zoned: back off when reclaim cannot make progress
      dm zoned: do not reclaim a random zone into another random zone

Lance Yang (2):
      mm/ksm: fix userfaultfd protection during merge and unmerge
      mm/memory_hotplug: fix missing rollback in __add_pages()

Laveesh Bansal (1):
      netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()

Li RongQing (2):
      team: fix promisc/allmulti leak in team_port_add error path
      cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

Li Youhong (1):
      dm-raid: fix use-after-free in raid_dtr()

Li Zhaoxin (1):
      cpufreq: intel_pstate: Use rdmsrq_safe() to read MSR_MISC_PWR_MGMT

LiangCheng Wang (1):
      ASoC: max98090: keep the MIC boost across mic input power-up

Lifeng Zheng (1):
      cpufreq: Return -EOPNOTSUPP if no policy supports boost

Linfeng Sun (8):
      vdpa_sim: serialize IOTLB updates with dataplane access
      vdpa: invalidate DMA mappings before releasing memory
      vhost: fix dirty logging for in-order used ring entries
      vhost: reject invalid IOTLB update permissions
      vhost-scsi: validate event queue descriptor direction
      vhost-scsi: reject delayed virtqueue setup
      vhost: reject backend enable without a kick file
      vhost-vdpa: initialize state before publishing cdev

Linus Walleij (4):
      gpio: regmap: Support sparsed fixed direction
      dmaengine: ste_dma40: Fix cyclic transfer residue
      dmaengine: ste_dma40: Recover coalesced cyclic callbacks
      dmaengine: ste_dma40: Preserve the LCPA I/O address space

Lizhi Hou (4):
      accel/amdxdna: Fix unexpected wait when flushing notifier_wq
      accel/amdxdna: Fix unsafe use of handle_mm_fault()
      accel/amdxdna: Fix race between unmap and free BO
      accel/amdxdna: Preallocate hardware context schedulers

Long Li (1):
      xfs: only assert new size for datafork during truncate extents

Long Zhao (1):
      gpio: regmap: free the irqchip if adding the irq domain fails

Lorenzo Bianconi (10):
      net: stmmac: drop split frames on AF_XDP zero-copy RX
      net: stmmac: drop multi-buffer frames in XDP mode
      net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
      net: stmmac: fix VLAN tag stripping on short and non-linear RX frames
      net: stmmac: fix XDP RX buffer DMA sync length
      net: stmmac: set XDP metadata length on the page_pool RX path
      net: stmmac: fix TX coalesce race and div-by-zero in XDP/legacy path
      net: stmmac: set real_num_tx_queues to max(offset + count)
      net: stmmac: align real_num_tx_queues to mqprio configuration
      netfilter: flowtable: reset transport header after nf_flow_encap_pop()

Luiz Augusto von Dentz (1):
      Bluetooth: Fix not updating of hdev->commands[] after reset

Luiz Capitulino (Red Hat) (1):
      powerpc/watchdog: disable watchdog when watchdog_thresh=0

Maciej Fijalkowski (7):
      xsk: fix list corruption in xsk_buff_add_frag()
      i40e: xsk: fix xsk_buff_add_frag() error handling in Rx
      ice: xsk: fix leaking Rx buffers in multi-buffer path
      ice: xsk: do not free in-flight frags on XDP_TX completion
      libeth: xsk: do not free in-flight frags on XDP_TX completion
      ice: xsk: free stashed Rx frame when cleaning the ring
      idpf: free stashed XSk Rx frame when releasing the queue

Mahanta Jambigi (2):
      net/smc: fix lgr/lnk lifetime vs diag reader race
      net/smc: fix link group ownership in handshake abort

Maksim Krasutski (1):
      ALSA: hda/realtek: Fix mute LEDs on HP ENVY 17-cr1xxx

Mallesh Koujalagi (1):
      drm/xe/xe_survivability: Simplify runtime survivability error handling

Mani Tofigh (4):
      eventpoll: wake the next waiter when a woken waiter is killed
      btrfs: fix bio counter and bioc leak when async checksumming fails
      blk-mq: take quiesce_lock when removing a queue from the tag set
      nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Manuel Ebner (1):
      docs, kprobes: Fix bracket

Maoxia (1):
      virtio_pci: add missing newline to the pmcsr error message

Marek Szyprowski (1):
      dma-direct: Restore arch_dma_alloc() for the DMA_ATTR_NO_KERNEL_MAPPING case

Mario Limonciello (1):
      drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence

Mark Bloch (1):
      net/mlx5: Lag, free steering resources on LAG destroy failure

Mark Brown (3):
      arm64/gcs: Ignore attempts to change GCS mode during signal return
      arm64: suspend: Save POR_EL0 over suspend
      arm64: suspend: Save GCS state over suspend

Mark Bundschuh (1):
      dm: fix infinite loop in dm_blk_do_report_zones()

Mark Korenberg (1):
      ublk: publish a new device by its id only once it is set up

Masami Hiramatsu (Google) (11):
      kprobes: Fix error return and slot leak in __register_kprobe()
      kprobes: Fix double free and NULL deref in unregister_kretprobes()
      kprobes: Validate re-registration earlier in register_kretprobe()
      tracing/uprobes: Fix memory leak of tail in __trace_uprobe_create()
      tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
      tracing/eprobe: Disallow attaching eprobes to fprobe events
      tracing/probes: Check enabled and busy state before unlinking sibling probes
      tracing/probes: Enable newly appended probe when target event is enabled
      tracing/probes: Fix missing BTF kind checks in char pointer/array helpers
      tracing/probes: Fix user-space dereference string array store type
      tracing/probes: Reject array count on non-dereference string sources

Matt Roper (4):
      drm/xe/forcewake: Add scope-based cleanup for forcewake
      drm/xe/guc_pc: Use scope-based cleanup
      drm/xe/pvc: Drop pre-prod workarounds
      drm/xe/wa_oob: Consolidate some OOB rules

Matt Turner (1):
      perf thread: Fix live-session detection in thread__e_machine()

Matthew Whitehead (1):
      scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Matthias Dittrich (1):
      ACPI: PM: Add quirk for Acer Swift 3 SF314-56G (MX250)

Maurizio Lombardi (1):
      nvmet-loop: do not alloc admin tag set during reset

Maximilian Czirr (1):
      iio: hid-sensor: Fix scale for magnetic north heading

Mehmet Fide (3):
      wifi: ath9k_htc: start ANI when an AP interface begins to beacon
      wifi: mac80211: abort chanswitch when leaving an IBSS
      wifi: ath9k_htc: do not start ANI before the first channel is set

Melbin K Mathew (3):
      fbdev: bound mode sysfs output to the sysfs buffer
      fbdev: clear fb_info->mode before deleting a videomode
      fbdev: serialize mode sysfs access with lock_fb_info()

Melissa Wen (1):
      drm/amd/display: declare amdgpu_dm_atomic_state_template as an event class

Michael J. Ruhl (1):
      platform/x86/intel/pmt: complete pcidev to device update

Michail Andreas Michalopoulos (1):
      netfilter: flowtable: extend ct timeout of offloaded GRE flows

Michal Wilczynski (1):
      drm/imagination: Align rogue_fwif_hwrtdata to 64 bytes

Michał Kopeć (1):
      ALSA: hda/core: Stop capability walk on empty capability header

Mike Rapoport (Microsoft) (1):
      LoongArch: Restore KFENCE pages through DMW on resume

Mike Snitzer (1):
      NFS/localio: hold the client across an asynchronous LOCALIO probe

Mikhail Malyshev (1):
      io_uring/io-wq: apply the current cpuset to new workers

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

Ming Lei (1):
      ublk: let STOP_DEV cancel the server's commands before its release

Mingbing Zhai (1):
      virtio_balloon: initialize wakeup_lock before virtqueues are set up

Mohd Ayaan Anwar (1):
      arm64: dts: qcom: lemans-evk: fix SerDes PHY regulator supplies

Muna Sinada (3):
      wifi: ath12k: generalize GI and LTF fixed rate functions
      wifi: ath12k: add EHT rate handling to existing set rate functions
      wifi: ath12k: Add EHT MCS/NSS rates to Peer Assoc

Munique Feitoza (1):
      drm/nouveau: Fix CE channel creation on pre-Kepler GPUs

Namjae Jeon (4):
      ksmbd: disconnect on invalid encryption transform flags
      ksmbd: cache the resolved share path for durable reconnects
      ksmbd: fix durable reconnects for root shares
      ksmbd: return complete and aligned stream information

Nathan Chancellor (1):
      serial: 8250_mid: Add missing module namespace import for SERIAL_8250

Nguyen Dinh Phi (1):
      vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT

Nickolai Zeldovich (1):
      pidfs: do not report fields that do not fit into the caller's struct

Nicolas Frattaroli (1):
      drm/panthor: Revisit reqs_lock handling in flush/reset paths

Nicolin Chen (1):
      iommu/arm-smmu-v3: Don't rb_erase() a never-inserted stream node

Nikhil Gautam (1):
      iio: atlas-ezo: Fix humidity channel read support

Niklas Cassel (12):
      ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
      null_blk: fix opening closed zones at the active zone limit
      null_blk: don't finish zones to set them read-only or offline
      ata: libata-scsi: fix MODE SELECT handling of data after the mode page
      ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
      ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
      ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages
      ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length
      ata: libata-scsi: pass the whole mode page to the MODE SELECT handlers
      scsi: scsi_debug: Enforce physical block alignment of zoned writes
      scsi: scsi_debug: Report the residual of a write
      scsi: scsi_debug: Do not write a partial physical block to a zoned device

Nikola Z. Ivanov (1):
      team: Add matching error label for failed action

Nikolay Aleksandrov (1):
      net: bridge: vlan: fix bugs caused by switchdev deletion errors

Nitin Gote (1):
      drm/xe/tuning: Restrict Anyhit NULL-query tuning to render engines

Ofri Zangi (1):
      tls: fix async encryption race on weakly ordered architectures

Olivier Kaloudoff (1):
      usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)

Olivier Louvignes (1):
      mmc: jz4740: Remove the host before resetting the controller

Omar Ramadan (1):
      amt: tear down every amt device on an unregistering lower

Omokefe Emmanuel Onanaroghene (1):
      9p: fix kernel-doc warning for enum p9_session_flags

Or Har-Toov (1):
      net/mlx5e: Add missing Ethernet multicast octets to vport_rx_bytes sum

P Praneesh (1):
      wifi: ath12k: fix IRQ disable imbalance in AHB ext interrupt handler

Pablo Mazzini (1):
      hwmon: (sy7636a) fix negative temperatures

Pablo Neira Ayuso (2):
      netfilter: nft_ct: move custom expectation support to helper
      netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload

Paolo Bertinetti (2):
      perf/hw_breakpoint: Clear stop state in hw_breakpoint_add()
      tracing/perf: Clear stop state in perf_trace_add()

Pardeep Kaur (1):
      wifi: ath12k: fix out-of-bounds access on TX stats arrays

Pasha Tatashin (1):
      liveupdate: kho: move to kernel/liveupdate

Pauli Virtanen (1):
      Bluetooth: 6lowpan: avoid concurrent peer_del() in bt_6lowpan_disconnect

Paulo Alcantara (7):
      netfs: keep the prepare_read errno when abandoning read retries
      netfs: don't hang a read whose retry is abandoned
      smb: client: don't block dying tasks waiting for writeback on close
      smb: client: don't block dying tasks waiting for writeback on fsync
      smb: client: flush deferred handles of other names before a hard link open
      smb: client: issue writes from a worker if the task is dying
      smb: client: retry writes that couldn't be issued due to a reconnect

Pengpeng Hou (4):
      irqchip/sifive-plic: Avoid signed shift in interrupt enable mask
      drm/bridge: sii902x: validate I2S data lane values
      phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures
      irqchip/mst-intc: Validate the DT interrupt range

Peter Zijlstra (5):
      sched/deadline: Fix dl_server time accounting
      sched/deadline: Fix dl_server stop condition
      sched: Provide idle_rq() helper
      locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
      locking/osq: Fix unlink queue corruption

Phat Dinh (1):
      perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit

Pierre Barre (1):
      9p: fix access mode flags being ORed instead of replaced

Pooyan Azad (1):
      zram: fix short reads from block_state

Prasad Kumpatla (1):
      ASoC: qcom: common: add DAI-node TDM slot helpers

Prathamesh Deshpande (1):
      net/mlx5e: IPoIB, Fix QPN lookup race

Puranjay Mohan (2):
      bpf: Drop percpu_counter from the htab element count
      bpf: Look at frame 0 when telling async callback entries apart

Qihang (1):
      xen/privcmd: fix double free when an irqfd is shut down twice

Qing Ming (1):
      dlm: validate node weights before building member array

Qingfang Deng (1):
      tcp: initialize send sequence numbers before deferring TFO

Quanye Yang (1):
      RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq

Raag Jadav (1):
      drm/xe/hw_error: Guard csc_hw_error_work() with runtime PM

Radhey Shyam Pandey (1):
      usb: dwc3: xilinx: fix system suspend and resume PHY handling

Rafael J. Wysocki (6):
      ACPI: platform: Use acpi_bus_get_primary_device()
      ACPI: glue: Rearrange acpi_bind_one() to avoid breakage
      PM: runtime: Update last_busy in rpm_resume() for active devices
      cpufreq: Improve suspend-resume synchronization
      cpufreq: intel_pstate: Clear last written P-state value on suspend
      cpufreq: Cache post-resolution target frequency in __resolve_freq()

Ravi Bangoria (1):
      perf/amd/ibs: Fix kernel address leak via REGS_USER and REGS_INTR

Ravindra (1):
      Bluetooth: btintel_pcie: fix PM flow for S0ix, S3 and S4

Remi Pommarel (3):
      9p: Enable symlink caching in page cache
      9p: Cache negative dentries for lookup performance
      9p: Add mount option for negative dentry cache retention

Riana Tauro (2):
      drm/xe/xe_survivability: Redesign survivability mode
      drm/xe/xe_survivability: Remove unused index

Richard Fitzgerald (3):
      firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
      ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()
      ALSA: hda: cs35l56: Stop cs_dsp before calling cs_dsp_power_down()

Ridge Lomont (1):
      x86/kcfi: Don't emit KCFI_REFERENCE() in modules

Ridong Chen (1):
      cgroup/cpuset: Don't revive invalid partition without active CPU on hotplug

Rishabh Jain (1):
      usb: pci-quirks: always assert xHCI OS ownership

Rishikesh Jethwani (2):
      tls: keep TX and RX hardware offload on the same device
      tls: only install push_pending_record for a TX context

Rodrigo Vivi (1):
      drm/xe: Fix build with DRM_XE=y and CONFIGFS_FS=m

Rongzheng Wang (1):
      xsk: defer software checksum until the skb is complete

Rosen Penev (3):
      spi: acpi: only look up the IRQ of confirmed SPI devices
      drm/nouveau/fifo: map Kepler video engine contexts non-privileged
      MIPS: Avoid dead code/data elimination when using recordmcount

Runyu Xiao (1):
      mmc: omap: synchronize clock timer before disabling fclk

Rupesh Majhi (1):
      hwmon: (aht10) Fix update_interval overflow on 64-bit

Salah Triki (1):
      iio: temperature: mlx90614: Fix dual channel probe condition check

Salvatore Dipietro (1):
      mm/page_alloc: avoid direct reclaim and compaction for costly __GFP_NORETRY allocations

Samuel Leyva (1):
      ASoC: amd: acp: es83xx: Enable speaker amplifier after the codec output

Sandipan Das (1):
      perf/x86/amd/uncore: Avoid context migration from non-owners

Sasha Levin (6):
      Revert "drm/nouveau/devinit/gf100-: try to avoid double-running vbios scripts"
      ALSA: memalloc: Free the new pages when WC DMA mapping fails
      ACPI: scan: Print the offline failure message in acpi_bus_offline()
      ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()
      locking/atomic: arc, hexagon, openrisc: Define arch_cmpxchg_local()
      9p: fix memory leak in v9fs_init_fs_context error path

Sataporn Saijai (1):
      soundwire: dmi-quirks: add Lenovo Yoga Slim 7i 14IPH11

Satyanarayana K V P (1):
      drm/xe: Prevent VF memory IRQ from accessing a torn-down engine

Sean Young (2):
      media: rc: Replace open coded krealloc() for keymap
      media: rc: Add missing locking for keymap

Selvin Xavier (2):
      RDMA/bnxt_re: Serialize dcb_wq access against async notifier
      RDMA/bnxt_re: Unpublish QP table before freeing it

Sergei Nizovtsev (1):
      ALSA: caiaq: Kill EP1 URB before unregistering the input device

Sergey Lebedev (1):
      soundwire: dmi-quirks: drop the ghost RT1320 on the Surface Pro 11 (Intel)

Sergii Ushakov (1):
      virtio-blk: clamp max_segments to virtqueue ring size

Serhat Kumral (1):
      RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler

Shao Mingyin (4):
      virtio-blk: Fix zone append sector reporting in batched completion
      zloop: fix the error code in the blk_mq_alloc_disk message
      zloop: reject mismatched conventional zone files on restore
      ata: libata-scsi: set the field pointer when rejecting CDL

Shashank Mohan Jain (2):
      errseq: don't let errseq_check_and_advance() hide later errors
      iio: magnetometer: mmc35240: leave cache-only mode before the cache sync

Shekhar Chauhan (1):
      drm/xe/xe3: Add support for graphics IP versions 30.04 & 30.05

Shuai Zhang (2):
      Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping
      power: sequencing: qcom-wcn: increase WCN7850 power-up delay

Shubham Antil (1):
      xfrm: zero-initialise km_event in the replay-notify path

Siddharth Chintamaneni (2):
      io_uring/kbuf: initialize arg->out_len from arg->max_len in io_buffers_select()
      fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Sinan Polat (1):
      dm-integrity: don't recalculate with HMAC because of a dirty bitmap

Sk Anirban (1):
      drm/xe/guc: Eliminate RPe caching for SLPC parameter handling

Sonali Pradhan (1):
      usb: gadget: f_midi: fix UAF race during IN request handling

Srinivas Kandagatla (3):
      ASoC: qcom: sdw: remove redundant code
      ASoC: dt-bindings: qcom: add LPASS LPI MI2S dai ids
      ASoC: qcom: common: validate cpu dai id during parsing

Srinivas Pandruvada (1):
      iio: hid-sensors: fix fractional part for unit exponents -7 and -8

Stanislav Aleksandrov (3):
      hwmon: (max31760) Fix the local temperature limit registers
      hwmon: (max31760) Leave standby mode at probe
      hwmon: (max31760) Report 0 RPM before the first fan speed measurement

Stanislavs Nilovs (1):
      Bluetooth: qca: Disable SoC debug logging for WCN3950

Stefan Haberland (2):
      s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
      s390/dasd: Don't trust userspace-supplied result field in format check

Stefano Garzarella (1):
      9p: fix privport option setting wrong RDMA field

Stefano Munari (1):
      net: usb: lan78xx: resume phylink on non-reset USB resume

Steven Rostedt (1):
      tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc

Sudeep Holla (2):
      ACPI: PCC: Free channel on OpRegion deactivation
      hwmon: (scmi) Check channel config allocation

Sugar Zhang (3):
      ASoC: rockchip: spdif: Add support for set mclk rate
      ASoC: rockchip: spdif: Add support for format S32_LE
      ASoC: rockchip: spdif: Fill IEC958 CS info per params

Takashi Iwai (4):
      ALSA: usb-audio: Fix UAC2 mixer unit request handling
      ALSA: pcmtest: Fix leak at probe error
      ALSA: aloop: Avoid a bad mixure of guard() and goto
      tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path

Tao Cui (2):
      LoongArch: KVM: Propagate real error code in kvm_pch_pic_create()
      LoongArch: KVM: Reject repeated PCH-PIC CTRL_INIT

Tapio Reijonen (1):
      net: dsa: microchip: initialize the IRQ access mutex

Tate Whiteberg (2):
      serial: 8250: export and rename wait_for_xmitr()
      serial: 8250_mid: wait for LSR tx empty before setting termios

Theodor Arsenij Larionov Trichkine (1):
      fou: reserve headroom before pushing the encap header

Thinh Nguyen (7):
      usb: dwc3: gadget: Clear delayed stop on End Transfer completion
      usb: dwc3: gadget: Issue no-op Start Transfer only for stream endpoints
      usb: dwc3: gadget: Recover from End Transfer timeout
      usb: dwc3: gadget: Reject requests to a disabled endpoint
      usb: dwc3: gadget: Reset endpoint flags on controller start
      usb: dwc3: gadget: Track a timed out End Transfer
      usb: dwc3: gadget: Wait for End Transfer completion on ep disable

Thomas Fourier (3):
      btrfs: zoned: fix double free of bitmaps on clone failure
      net: ipa: Fix double free of the interrupt structure on config error
      net/mlx5e: TC, Fix double free of branch in failure

Thomas Huth (1):
      crypto: inside-secure - Zeroize temporary arrays on stack with sensitive data

Tianyi Gao (1):
      net: fix mac_len of skbs copied by generic XDP

Tim Budding (3):
      sctp: abort unordered partial delivery when its message is skipped
      sctp: fix I-FORWARD-TSN handling of fragments on other streams
      sctp: report the partially delivered MID in PARTIAL_DELIVERY_ABORTED

Tim Menninger (1):
      NFSv4: Prevent indefinite waits for out-of-order OPEN stateids

Timur Stukan (2):
      bonding: 3ad: don't set BOND_LINK_FAIL on a slave that is not up
      bonding: fix missing down path on speed/duplex failure after FAIL->UP

Tobias Wilken (1):
      Bluetooth: MGMT: Return RFKILLED for Set Powered on a blocked controller

Tristan Madani (1):
      USB: serial: sierra: validate URB length in instat callback

Tung Nguyen (1):
      tipc: reject attaching bearer of different media to the same occupied device

Tyler Baker (2):
      ASoC: soc-core: copy the DAI link names into the card
      ASoC: qcom: x1e80100: recreate the headset jack on card rebind

Umang Pokhriyal (1):
      tun: delete the flow entries of the moved queue on detach

Uri Dar (1):
      net/mlx5: Lag, Return error when enabling MPESW without LAG support

Uttkarsh Aggarwal (1):
      usb: typec: ucsi: Set ucsi->connector before enabling notifications

Venkat Rao Bagalkote (1):
      powerpc/interrupt: Use early_radix_enabled() in NMI real-mode guard

Vernon Yang (1):
      mm: khugepaged: fix folio is used after pte_unmap_unlock()

Vidhu Sarwal (1):
      iio: humidity: am2315: fix negative temperature decoding

Vidya Srinivas (1):
      drm/i915/display: Disable pipe joiner on WCL

Vijendar Mukunda (2):
      ASoC: amd: ps: guard adata->sdw dereferences with NULL check in IRQ handler
      ASoC: SOF: amd: guard adata->sdw dereferences with NULL check in IRQ handler

Vikas Gupta (1):
      bnge: skip dev_addr when building the VNIC unicast list

Vinay Belgaumkar (5):
      drm/xe: Toggle the D3Cold enable flag at runtime resume
      drm/xe: Decouple GuC RC code from xe_guc_pc
      drm/xe: Add a wrapper for SLPC set/unset params
      perf: Fix null pointer access in is_include_guest_event()
      drm/xe: Don't disable GuCRC in suspend path

Vineeth Karumanchi (1):
      net: macb: configure ENST registers for all queues

Viral Patel (1):
      iio: magnetometer: tlv493d: fix magnetic field scale

Vishwaroop A (1):
      spi: tegra210-quad: Track DMA mapping state

Vitaliy Sochnev (1):
      thermal/drivers/airoha: Request the EN7581 IRQ after zone registration

Vlad Poenaru (1):
      bnxt_en: Don't keep MSI-X vectors added before FW reserves them

Vladimir Petrzhikovskii (1):
      virtio_net: check RX buffer length before DMA sync

Vladimir Zapolskiy (2):
      drm/panel: visionox-r66451: Send the brightness value MSB first
      drm/panel: visionox-r66451: Wait longer after the panel reset

Wahid Khan (1):
      wifi: cfg80211: don't truncate the merged MBSSID profile length

Waiman Long (11):
      cgroup/cpuset: Fix a missing isolated_cpus update in update_cpumasks_hier()
      cgroup/cpuset: Consolidate isolated_cpus_can_update() into prstate_housekeeping_conflict()
      cgroup/cpuset: Consider all the exclusive CPUs when doing housekeeping check
      cgroup/cpuset: Do housekeeping check before converting invalid partition to valid
      cgroup/cpuset: Properly disabling partition when partition state switching fails
      cgroup/cpuset: Find furthest isolated ancestor for invalidated isolated partition
      cgroup/cpuset: Properly compute effective xcpus in update_parent_effective_cpumask()
      cgroup/cpuset: Minor fixes to prstate_housekeeping_conflict()
      cgroup/cpuset: Prevent recursive call of remote_cpus_update() via update_cpumasks_hier()
      cgroup/cpuset: Release invalid isolated CPUs in compute_partition_effective_cpumask()
      cgroup/cpuset: Release invalid isolated CPUs with a shrunk root partition parent

Weijiang Zhou (1):
      dm-verity: don't restart or panic on errors during system shutdown

Weiming Shi (1):
      sctp: reset stored flag for each association

Wenbo Sun (2):
      af_unix: Inherit SO_INQ in unix_stream_connect()
      amt: use ipv6_hdr() in amt_mldv1_leave_handler()

Wenwen Fu (1):
      tracing: skip boot kprobe setup when no events were requested

Woojin Ji (1):
      bpf: Zero-extend the index in inlined bpf_get_func_arg()

Xia Yan (1):
      ipv6: fix cached route reuse for control messages

Xiang Mei (1):
      vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()

Xiaoyao Li (1):
      KVM: TDX: Enable Bus Lock VM exit

Xingyuan Mo (1):
      netfilter: nft_set_rbtree: check catchall_sync return before queue_done

Xu Rao (1):
      usb: xhci: disable the correct slot on alloc_dev failure

Yang Xiuwei (3):
      io_uring: fail soft links on negative IOU_COMPLETE results
      io_uring/futex: fail soft links when cancelling a wait
      io_uring/rw: fail soft links on IOPOLL short or error IO

Yaohan Li (1):
      dm: avoid double-dropping the zone reset submission reference

Yaroslav Dudkov (1):
      ipv6: ignore link state in gateway check

Yehyeong Lee (2):
      xen/pvcalls: unwind pvcalls_new_active_socket() step by step
      xen/pvcalls: destroy the per-socket workqueue on release

Yifan Zhang (5):
      Bluetooth: validate retained LE Create CIS command length
      Bluetooth: validate retained LE Set CIG Parameters command length
      ksmbd: require NUL-terminated EA names
      tracing/probes: bound symstr stores to reserved length
      smb: client: bound invalid NTLMSSP signature diagnostic

Yingjie Wang (3):
      ipv6: reject routes without an inet6_dev
      dm mpath: cap queue_if_no_path_timeout_secs
      dm thin: avoid wrapping no_space_timeout

Yishai Hadas (2):
      RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to match device DMA write access
      RDMA/mlx5: Set QP event handler before firmware QPC insertion

Yizhou Zhao (3):
      9p: use fc->net_ns for network namespace in RDMA and socket transports
      net/9p/usbg: fix descriptor cleanup use-after-free
      net/9p/usbg: Fix use-after-free on usb9pfs_clear_tx

Yu Kuai (2):
      block: convert nr_requests to unsigned int
      blk-mq: add a new queue sysfs attribute async_depth

Yu Zhang (3):
      vhost-vdpa: drop the parent's vq callback before the call fd is released
      gpio: virtuser: remove the debugfs files before freeing the line data
      usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF

Yu-Hsiang Tseng (1):
      iio: acpi: Accept comma separated values in ROTM strings

Yuan Chen (2):
      bpf: Keep target extended until its last freplace link detaches
      bpf: Roll back freplace link state when bpf_arch_text_poke() fails

YuanZhe Liu (3):
      net: usb: lan78xx: let unregister_netdev() stop phylink
      Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
      usb: usbtest: prevent divide by zero in simple_io() with zero length

Yuanfu Xie (2):
      9p: fall back to the normal open path for non-regular files
      9p: do not store the create fid on special files

Yuho Choi (2):
      virtio_blk: Reset device on probe error paths after DRIVER_OK
      ptp: kvm: x86: Leak clock_pair page if changing its encryption fails

Yuqiang Sun (1):
      bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom

Yuya Kusakabe (1):
      net: ipv6: keep room for the mac header in dst_dev_overhead()

Zhao Feng (2):
      watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
      dm crypt: fix use of uninitialized percpu_counter in ctr error path

Zhao Gongyi (1):
      arm64: ptrace: don't warn on missing siginfo in a group-stop

Zhao Li (13):
      Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
      Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel
      wifi: cfg80211: release rejected nontransmitted BSS reference
      wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
      wifi: mac80211: fix use-after-free when MLO link setup is rolled back
      wifi: mac80211: drain link readers before stopping removed links
      wifi: mac80211: recheck injected headers after removing FCS
      wifi: mac80211: recheck the IBSS station limit before insertion
      wifi: mac80211: recheck the OCB station limit before insertion
      wifi: mac80211: reject invalid EHT guard intervals in airtime estimates
      wifi: mac80211: restore dormant links when link updates fail
      wifi: mac80211: bound pending IBSS station allocations
      wifi: mac80211: bound pending OCB station allocations

Zhi-Jun You (4):
      net: ethernet: mtk_wed: skip ring reset in wdma_tx_ring_setup for WED v3
      net: ethernet: mtk_wed: fix reset condition for rx wdma
      net: ethernet: mtk_wed: free up rings during detach
      net: ethernet: mtk_wed: setup WDMA_RING_TX(0) for non-DBDC MT7986

Zhiqi Zhang (1):
      bootconfig: Allow keys with the maximum supported depth

Zhou Minqiang (1):
      PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove

Zihan Xi (1):
      netfilter: nf_dup: preserve guard across NFQUEUE reinjection

Zijun Hu (1):
      Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path

Zixuan Chai (1):
      seg6: validate state in netfilter continuations

Zizhi Wo (2):
      fs: aio: reject partial mremap to avoid Null-pointer-dereference error
      block: partitions: reject GPT entries with starting_lba > ending_lba

bui duc phuc (1):
      ASoC: mediatek: mt8188: fix clk leak on error in audsys_clk_register

guolingxing (2):
      btrfs: verity: propagate orphan insertion errors when enabling verity
      dm-pcache: do not advance dirty_tail after backing flush failure

liuyong (2):
      smb: client: compare owner and group SIDs using their encoded lengths
      smb: client: validate descriptor headers before query result allocation

shao.mingyin@zte.com.cn (2):
      dm log userspace: drop the device reference on error
      dm mpath: fix buffer overflow in parse_hw_handler()

wuyuehong (1):
      dm snapshot: fix discard_granularity unit in snapshot_io_hints

xietangxin (1):
      dm-crypt: reject integrity_key_size with non-authenc AEAD ciphers

