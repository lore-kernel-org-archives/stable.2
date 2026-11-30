Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040556;
	b=S5bSwc7GmR2IiEWT8g7MVA3sP09IJsuZBCOyPwQ6eXV6sMs1LMSgnUBHHiA9gVjpXvG+
	 YF+z4a6fq/W0UXaRXp7SW0U4MiG44WocLyRqfCjJjGfTpL1zU9MCJTvJnLu74h/gpaHE0
	 +fN+SRzmi8kIDc59LlEHF1V4G+IoUFGZl42pHNC9UqvnSY/wQLeNEVxTLAFDn/vDgBSgW
	 oHs+toM715rtTfWkI3Ov4Ors1hmClARZAdFRFHK65nNBCCHPX5aSWZXlnOT0OndQx6L7u
	 fRHgF9ef4WqfqyrhugRnz6ICni3GIreax7Xphh3ksufPIKKK24aQr7tmxuIiwFo0omw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UWSavlLs/awxTcPo6k5cj1A7veIiQvKLdVXgCnEsh5g=;
	b=1KndSGxiuKK1uQW5f8zwECidsXGE2SifNpXcSgSpN6zCcH2vGiq6a+4DHs6Sxzhw/Kwp
	 jzEHBFgg4GwcAMV03Q/M8qcrgSGWWZInkN8hkzNRs787jfWJzPeKhGJu442DnSmWtWCNm
	 g4RgUYZe25Ep90qO0aVo7cxlkrq8UtwvS1dT2Ti2lvKHVN/mdaLcPieMf/PmNwWFSYLRN
	 tQgqOnqZ1fSNj6/lSLxW3DXuH2c0IjlIvE3A4P7zridJmR8aatUxijz5sxqAtV9hALtbp
	 pE5vIGZRZDwYnjYF51t12AplZaIsAOC9W1TViAff4SBZsFsclgH/1YDyHlwCrJbqutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ucCqMZJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7C1606A320;
	Mon, 30 Nov 2026 12:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ucCqMZJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6E3A1F00899;
	Mon, 30 Nov 2026 12:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796040555;
	bh=UWSavlLs/awxTcPo6k5cj1A7veIiQvKLdVXgCnEsh5g=;
	h=From:To:Cc:Subject:Date;
	b=ucCqMZJOiOkhu3cieupoPvpQ5uPyCNcEfK7HGJ1p/9vazsiTQjPqfbwXwjJgLf2b4
	 UMAri2liqrQWykocYswOL0rc6MBNOz9iJmXQ7eyZL6q7stPiBpBc3J2a1FF38q6lXX
	 T5zIITJonmaNQUUk34aS3LeE4ij3WEsVhkgKDuC0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 7.3.7
Date: Mon, 30 Nov 2026 13:09:02 +0100
Message-ID: <2026113003-plenty-task-df67@gregkh>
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

I'm announcing the release of the 7.3.7 kernel.

All users of the 7.3 kernel series must upgrade.

The updated 7.3.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-7.3.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/ABI/testing/sysfs-driver-intel-xe-gpu                          |   10 
 Documentation/arch/arm64/gcs.rst                                             |   13 
 Documentation/arch/arm64/silicon-errata.rst                                  |   12 
 Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml            |   17 
 Documentation/filesystems/9p.rst                                             |    2 
 Documentation/filesystems/overlayfs.rst                                      |   24 
 Documentation/networking/net_cachelines/tcp_sock.rst                         |    1 
 Documentation/networking/xfrm/xfrm_migrate_state.rst                         |   25 
 Documentation/power/runtime_pm.rst                                           |   89 +-
 Documentation/trace/kprobes.rst                                              |    2 
 Makefile                                                                     |    2 
 arch/arm/kernel/perf_regs.c                                                  |    6 
 arch/arm64/Kconfig                                                           |   44 +
 arch/arm64/include/asm/suspend.h                                             |    2 
 arch/arm64/kernel/cpu_errata.c                                               |   28 
 arch/arm64/kernel/cpufeature.c                                               |    3 
 arch/arm64/kernel/kexec_image.c                                              |    7 
 arch/arm64/kernel/perf_regs.c                                                |    6 
 arch/arm64/kernel/ptrace.c                                                   |    8 
 arch/arm64/kernel/signal.c                                                   |   22 
 arch/arm64/kernel/suspend.c                                                  |   11 
 arch/arm64/kernel/topology.c                                                 |    3 
 arch/arm64/mm/hugetlbpage.c                                                  |   21 
 arch/arm64/mm/proc.S                                                         |   20 
 arch/arm64/tools/cpucaps                                                     |    1 
 arch/csky/kernel/perf_regs.c                                                 |    6 
 arch/loongarch/include/asm/inst.h                                            |   21 
 arch/loongarch/kernel/inst.c                                                 |   28 
 arch/loongarch/kernel/machine_kexec.c                                        |    2 
 arch/loongarch/kernel/machine_kexec_file.c                                   |    4 
 arch/loongarch/kernel/perf_regs.c                                            |    6 
 arch/loongarch/kvm/intc/dmsintc.c                                            |    1 
 arch/loongarch/kvm/intc/eiointc.c                                            |    1 
 arch/loongarch/kvm/intc/ipi.c                                                |    1 
 arch/loongarch/kvm/intc/pch_pic.c                                            |   18 
 arch/loongarch/net/bpf_jit.c                                                 |   16 
 arch/loongarch/power/hibernate.c                                             |    6 
 arch/mips/Kconfig                                                            |    2 
 arch/mips/alchemy/common/irq.c                                               |   11 
 arch/mips/alchemy/common/prom.c                                              |   23 
 arch/mips/cobalt/pci.c                                                       |   11 
 arch/mips/cobalt/setup.c                                                     |    4 
 arch/mips/configs/ip30_defconfig                                             |    9 
 arch/mips/include/asm/mach-cobalt/cobalt.h                                   |    1 
 arch/mips/kernel/perf_regs.c                                                 |    6 
 arch/mips/sgi-ip27/ip27-nmi.c                                                |    8 
 arch/mips/sibyte/sb1250/irq.c                                                |    3 
 arch/parisc/kernel/perf_regs.c                                               |    6 
 arch/powerpc/kernel/watchdog.c                                               |    3 
 arch/riscv/kernel/perf_regs.c                                                |    6 
 arch/s390/net/bpf_jit_comp.c                                                 |    2 
 arch/x86/events/amd/ibs.c                                                    |  197 ++++-
 arch/x86/events/amd/uncore.c                                                 |    2 
 arch/x86/kernel/cpu/amd.c                                                    |    3 
 arch/x86/kernel/ftrace_64.S                                                  |    6 
 arch/x86/kernel/ldt.c                                                        |   12 
 arch/x86/kernel/perf_regs.c                                                  |    6 
 arch/x86/net/bpf_jit_comp.c                                                  |    7 
 arch/x86/video/video-common.c                                                |    2 
 block/blk-mq-sched.c                                                         |    6 
 block/blk-mq.c                                                               |    3 
 block/genhd.c                                                                |    2 
 block/partitions/efi.c                                                       |    1 
 crypto/essiv.c                                                               |    2 
 drivers/accel/ivpu/ivpu_pm.c                                                 |    9 
 drivers/acpi/apei/ghes.c                                                     |    2 
 drivers/acpi/power.c                                                         |   38 +
 drivers/acpi/scan.c                                                          |  108 ++-
 drivers/ata/libata-core.c                                                    |    8 
 drivers/ata/libata-eh.c                                                      |   16 
 drivers/ata/libata-sata.c                                                    |    2 
 drivers/ata/libata-scsi.c                                                    |  178 +++--
 drivers/base/power/runtime.c                                                 |    8 
 drivers/base/swnode.c                                                        |    7 
 drivers/block/null_blk/zoned.c                                               |   48 +
 drivers/block/ublk_drv.c                                                     |   23 
 drivers/block/virtio_blk.c                                                   |   96 ++
 drivers/block/zloop.c                                                        |    5 
 drivers/bluetooth/btintel.c                                                  |   24 
 drivers/bluetooth/btmtk.c                                                    |   49 +
 drivers/bluetooth/btqca.c                                                    |    1 
 drivers/bluetooth/btusb_main.c                                               |   10 
 drivers/bluetooth/hci_qca.c                                                  |    5 
 drivers/char/tpm/eventlog/acpi.c                                             |    4 
 drivers/char/tpm/eventlog/tpm1.c                                             |    7 
 drivers/char/tpm/tpm-dev-common.c                                            |   12 
 drivers/char/tpm/tpm2-sessions.c                                             |    4 
 drivers/comedi/comedi_fops.c                                                 |    2 
 drivers/comedi/drivers/addi_apci_1500.c                                      |    2 
 drivers/comedi/drivers/ni_660x.c                                             |    3 
 drivers/comedi/drivers/ni_tio.c                                              |    2 
 drivers/comedi/drivers/vmk80xx.c                                             |   25 
 drivers/cpufreq/acpi-cpufreq.c                                               |    9 
 drivers/cpufreq/cpufreq.c                                                    |  162 +++-
 drivers/cpufreq/intel_pstate.c                                               |   18 
 drivers/crypto/caam/caampkc.c                                                |   75 --
 drivers/dma-buf/dma-buf-mapping.c                                            |    6 
 drivers/dma-buf/dma-buf.c                                                    |    4 
 drivers/dpll/dpll_core.c                                                     |    3 
 drivers/firmware/cirrus/cs_dsp.c                                             |    6 
 drivers/firmware/google/coreboot_table.c                                     |   42 -
 drivers/gpio/gpio-aspeed.c                                                   |   19 
 drivers/gpio/gpio-brcmstb.c                                                  |    1 
 drivers/gpio/gpio-mpc8xxx.c                                                  |   22 
 drivers/gpio/gpio-mpfs.c                                                     |    2 
 drivers/gpio/gpio-mpsse.c                                                    |    4 
 drivers/gpio/gpio-omap.c                                                     |   13 
 drivers/gpio/gpio-regmap.c                                                   |    5 
 drivers/gpio/gpio-rockchip.c                                                 |   15 
 drivers/gpio/gpio-sa1100.c                                                   |   32 
 drivers/gpio/gpio-shared-proxy.c                                             |   98 ++
 drivers/gpio/gpio-sodaville.c                                                |    9 
 drivers/gpio/gpio-virtuser.c                                                 |   85 +-
 drivers/gpio/gpiolib-of.c                                                    |    2 
 drivers/gpio/gpiolib-of.h                                                    |    2 
 drivers/gpio/gpiolib-shared.c                                                |    6 
 drivers/gpio/gpiolib-shared.h                                                |    1 
 drivers/gpio/gpiolib.c                                                       |   69 +
 drivers/gpio/gpiolib.h                                                       |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                       |   10 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                                     |    4 
 drivers/gpu/drm/amd/display/dc/dce/dce_link_encoder.c                        |    5 
 drivers/gpu/drm/amd/display/dc/dio/dcn10/dcn10_link_encoder.c                |    5 
 drivers/gpu/drm/amd/pm/swsmu/smu11/smu_v11_0.c                               |   20 
 drivers/gpu/drm/bridge/sii902x.c                                             |    8 
 drivers/gpu/drm/drm_panic.c                                                  |    2 
 drivers/gpu/drm/i915/display/intel_display.c                                 |   19 
 drivers/gpu/drm/i915/display/intel_psr.c                                     |    7 
 drivers/gpu/drm/i915/display/intel_vrr.c                                     |   12 
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h                                 |    2 
 drivers/gpu/drm/nouveau/nouveau_drm.c                                        |    7 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c                             |   13 
 drivers/gpu/drm/nouveau/nvkm/subdev/devinit/gf100.c                          |   20 
 drivers/gpu/drm/panel/panel-visionox-r66451.c                                |    4 
 drivers/gpu/drm/panfrost/panfrost_gpu.c                                      |    7 
 drivers/gpu/drm/panfrost/panfrost_perfcnt.c                                  |    3 
 drivers/gpu/drm/xe/Kconfig                                                   |    1 
 drivers/gpu/drm/xe/display/xe_display_pcode.c                                |    4 
 drivers/gpu/drm/xe/regs/xe_gt_regs.h                                         |    1 
 drivers/gpu/drm/xe/regs/xe_lrc_layout.h                                      |    3 
 drivers/gpu/drm/xe/regs/xe_regs.h                                            |    2 
 drivers/gpu/drm/xe/xe_configfs.h                                             |   28 
 drivers/gpu/drm/xe/xe_device.c                                               |   25 
 drivers/gpu/drm/xe/xe_device.h                                               |    4 
 drivers/gpu/drm/xe/xe_device_sysfs.c                                         |   36 +
 drivers/gpu/drm/xe/xe_device_types.h                                         |    7 
 drivers/gpu/drm/xe/xe_gpu_scheduler_types.h                                  |    5 
 drivers/gpu/drm/xe/xe_gt.c                                                   |   74 +-
 drivers/gpu/drm/xe/xe_gt_types.h                                             |    9 
 drivers/gpu/drm/xe/xe_guc.c                                                  |    1 
 drivers/gpu/drm/xe/xe_guc_exec_queue_types.h                                 |    5 
 drivers/gpu/drm/xe/xe_guc_submit.c                                           |  130 ++-
 drivers/gpu/drm/xe/xe_hw_engine.c                                            |   17 
 drivers/gpu/drm/xe/xe_hw_error.c                                             |    2 
 drivers/gpu/drm/xe/xe_hwmon.c                                                |  187 +++--
 drivers/gpu/drm/xe/xe_irq.c                                                  |    3 
 drivers/gpu/drm/xe/xe_late_bind_fw.c                                         |   15 
 drivers/gpu/drm/xe/xe_lmtt.c                                                 |   58 +
 drivers/gpu/drm/xe/xe_lmtt.h                                                 |    5 
 drivers/gpu/drm/xe/xe_lrc.c                                                  |    8 
 drivers/gpu/drm/xe/xe_memirq.c                                               |    3 
 drivers/gpu/drm/xe/xe_pat.c                                                  |   11 
 drivers/gpu/drm/xe/xe_pat.h                                                  |    4 
 drivers/gpu/drm/xe/xe_pci.c                                                  |    7 
 drivers/gpu/drm/xe/xe_pci_error.c                                            |    4 
 drivers/gpu/drm/xe/xe_pci_types.h                                            |    2 
 drivers/gpu/drm/xe/xe_pcode.c                                                |    4 
 drivers/gpu/drm/xe/xe_pcode.h                                                |    6 
 drivers/gpu/drm/xe/xe_pm.c                                                   |   20 
 drivers/gpu/drm/xe/xe_svm.c                                                  |    1 
 drivers/gpu/drm/xe/xe_tuning.c                                               |    2 
 drivers/gpu/drm/xe/xe_uc_fw.c                                                |    1 
 drivers/gpu/drm/xe/xe_vm.c                                                   |    9 
 drivers/gpu/drm/xe/xe_wa.c                                                   |    5 
 drivers/gpu/drm/xe/xe_wa_oob.rules                                           |    1 
 drivers/hwmon/aht10.c                                                        |    2 
 drivers/hwmon/gpio-fan.c                                                     |   24 
 drivers/hwmon/max31760.c                                                     |   12 
 drivers/hwmon/pmbus/mp2975.c                                                 |  207 +++--
 drivers/hwmon/scmi-hwmon.c                                                   |   25 
 drivers/hwmon/sy7636a-hwmon.c                                                |    2 
 drivers/iio/accel/Kconfig                                                    |    2 
 drivers/iio/accel/adxl380.c                                                  |   11 
 drivers/iio/accel/kxsd9.c                                                    |    2 
 drivers/iio/adc/ad7780.c                                                     |    4 
 drivers/iio/adc/ad7791.c                                                     |    4 
 drivers/iio/adc/ad7793.c                                                     |    4 
 drivers/iio/adc/ad7923.c                                                     |    1 
 drivers/iio/adc/aspeed_adc.c                                                 |   25 
 drivers/iio/adc/max11205.c                                                   |    4 
 drivers/iio/addac/ad74413r.c                                                 |    2 
 drivers/iio/afe/iio-rescale.c                                                |    3 
 drivers/iio/chemical/atlas-ezo-sensor.c                                      |    3 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c                       |   14 
 drivers/iio/common/inv_sensors/inv_sensors_timestamp.c                       |   24 
 drivers/iio/common/scmi_sensors/scmi_iio.c                                   |   27 
 drivers/iio/dac/mcp4725.c                                                    |    2 
 drivers/iio/gyro/bmg160_core.c                                               |    2 
 drivers/iio/humidity/am2315.c                                                |   12 
 drivers/iio/humidity/hid-sensor-humidity.c                                   |   14 
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c                           |   24 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                                   |   97 ++
 drivers/iio/imu/kmx61.c                                                      |    2 
 drivers/iio/industrialio-acpi.c                                              |    9 
 drivers/iio/industrialio-trigger.c                                           |    4 
 drivers/iio/light/tsl2591.c                                                  |   32 
 drivers/iio/light/vcnl4035.c                                                 |    4 
 drivers/iio/magnetometer/mmc35240.c                                          |    3 
 drivers/iio/magnetometer/mmc5633.c                                           |    3 
 drivers/iio/magnetometer/tlv493d.c                                           |    6 
 drivers/iio/proximity/hx9023s.c                                              |   16 
 drivers/iio/proximity/sx9310.c                                               |    2 
 drivers/iio/proximity/sx9324.c                                               |   13 
 drivers/iio/proximity/sx9360.c                                               |   29 
 drivers/iio/proximity/sx9500.c                                               |    6 
 drivers/iio/temperature/hid-sensor-temperature.c                             |   14 
 drivers/iio/temperature/mlx90614.c                                           |    2 
 drivers/input/ff-core.c                                                      |    2 
 drivers/input/ff-memless.c                                                   |   23 
 drivers/input/input.c                                                        |    5 
 drivers/iommu/amd/init.c                                                     |    1 
 drivers/md/dm-cache-metadata.c                                               |    4 
 drivers/md/dm-cache-target.c                                                 |   15 
 drivers/md/dm-crypt.c                                                        |   22 
 drivers/md/dm-integrity.c                                                    |   30 
 drivers/md/dm-ioctl.c                                                        |    2 
 drivers/md/dm-log-userspace-base.c                                           |    6 
 drivers/md/dm-mpath.c                                                        |    6 
 drivers/md/dm-pcache/backing_dev.c                                           |    4 
 drivers/md/dm-pcache/backing_dev.h                                           |    2 
 drivers/md/dm-pcache/cache_writeback.c                                       |   28 
 drivers/md/dm-raid.c                                                         |    5 
 drivers/md/dm-snap.c                                                         |   18 
 drivers/md/dm-sysfs.c                                                        |   17 
 drivers/md/dm-table.c                                                        |  142 ++--
 drivers/md/dm-thin-metadata.c                                                |    5 
 drivers/md/dm-thin.c                                                         |    7 
 drivers/md/dm-verity-target.c                                                |   27 
 drivers/md/dm-zone.c                                                         |    2 
 drivers/md/dm-zoned-reclaim.c                                                |   18 
 drivers/md/dm.c                                                              |   21 
 drivers/md/dm.h                                                              |   18 
 drivers/md/persistent-data/dm-btree-remove.c                                 |   13 
 drivers/md/persistent-data/dm-btree.c                                        |    8 
 drivers/md/persistent-data/dm-space-map-common.c                             |    9 
 drivers/memstick/core/memstick.c                                             |    1 
 drivers/misc/bcm-vk/bcm_vk_sg.c                                              |   43 +
 drivers/misc/ibmvmc.c                                                        |   16 
 drivers/misc/mei/hw-me-regs.h                                                |    1 
 drivers/misc/mei/mei_lb.c                                                    |   12 
 drivers/misc/mei/pci-me.c                                                    |    1 
 drivers/misc/vmw_vmci/vmci_event.c                                           |    7 
 drivers/mmc/host/jz4740_mmc.c                                                |    5 
 drivers/mmc/host/meson-gx-mmc.c                                              |   26 
 drivers/mmc/host/mmci.c                                                      |    4 
 drivers/mmc/host/omap.c                                                      |    4 
 drivers/mmc/host/sdhci-brcmstb.c                                             |   11 
 drivers/mmc/host/sdhci-esdhc-imx.c                                           |   17 
 drivers/mmc/host/sunxi-mmc.c                                                 |   24 
 drivers/net/amt.c                                                            |   61 -
 drivers/net/bonding/bond_main.c                                              |   87 +-
 drivers/net/can/dev/netlink.c                                                |   17 
 drivers/net/can/dev/skb.c                                                    |    6 
 drivers/net/dsa/b53/b53_common.c                                             |   69 +
 drivers/net/dsa/b53/b53_priv.h                                               |    1 
 drivers/net/dsa/b53/b53_regs.h                                               |   17 
 drivers/net/dsa/bcm_sf2.c                                                    |    5 
 drivers/net/dsa/microchip/ksz_common.c                                       |    1 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                                 |   13 
 drivers/net/ethernet/broadcom/bgmac-platform.c                               |    3 
 drivers/net/ethernet/broadcom/bgmac.c                                        |    8 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                    |   49 +
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                                   |   33 
 drivers/net/ethernet/intel/ice/ice_adapter.c                                 |    2 
 drivers/net/ethernet/intel/ice/ice_adapter.h                                 |    4 
 drivers/net/ethernet/intel/ice/ice_dpll.c                                    |   11 
 drivers/net/ethernet/intel/ice/ice_dpll.h                                    |    4 
 drivers/net/ethernet/intel/ice/ice_ptp.c                                     |    8 
 drivers/net/ethernet/intel/ice/ice_tspll.c                                   |    8 
 drivers/net/ethernet/intel/ice/ice_xsk.c                                     |   19 
 drivers/net/ethernet/intel/idpf/xsk.c                                        |    5 
 drivers/net/ethernet/marvell/octeontx2/af/rvu.h                              |    5 
 drivers/net/ethernet/mediatek/mtk_ppe.c                                      |    5 
 drivers/net/ethernet/mediatek/mtk_wed.c                                      |   27 
 drivers/net/ethernet/mellanox/mlx5/core/en/fs.h                              |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en/params.c                          |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c                     |   95 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h                     |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c                  |   90 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.c                      |    6 
 drivers/net/ethernet/mellanox/mlx5/core/en_fs.c                              |   17 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c                            |   29 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c                             |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                              |   19 
 drivers/net/ethernet/mellanox/mlx5/core/esw/bridge.c                         |   21 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c                       |   15 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.h                       |    6 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c                            |   48 +
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h                            |   15 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c                   |   88 +-
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c                   |   26 
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c                            |    3 
 drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c                          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/clock.c                          |  248 +++++--
 drivers/net/ethernet/mellanox/mlx5/core/lib/clock.h                          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/macsec_fs.c                      |   41 -
 drivers/net/ethernet/mellanox/mlx5/core/main.c                               |    1 
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c                |    8 
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.h                |    2 
 drivers/net/ethernet/meta/fbnic/fbnic_csr.h                                  |    5 
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c                                   |   16 
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c                               |    4 
 drivers/net/ethernet/meta/fbnic/fbnic_pci.c                                  |   38 -
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c                                 |   10 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c                        |    6 
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c                           |   10 
 drivers/net/ethernet/microsoft/mana/mana_bpf.c                               |    9 
 drivers/net/ethernet/microsoft/mana/mana_en.c                                |   18 
 drivers/net/ethernet/realtek/8139cp.c                                        |    8 
 drivers/net/ethernet/sfc/ptp.c                                               |  108 ++-
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c                               |    2 
 drivers/net/ethernet/stmicro/stmmac/hwif.h                                   |    7 
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c                              |    2 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                                 |    8 
 drivers/net/ethernet/stmicro/stmmac/stmmac_est.c                             |   61 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_est.h                             |    8 
 drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c                         |    3 
 drivers/net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c                        |    7 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                            |  333 ++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c                        |    6 
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c                             |   65 -
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c                       |    4 
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c                              |   97 +-
 drivers/net/ethernet/ti/am65-cpts.c                                          |   98 +-
 drivers/net/gtp.c                                                            |   22 
 drivers/net/hyperv/rndis_filter.c                                            |    6 
 drivers/net/ipa/ipa_interrupt.c                                              |   12 
 drivers/net/ipvlan/ipvlan_core.c                                             |    6 
 drivers/net/macsec.c                                                         |   15 
 drivers/net/mctp/mctp-i3c.c                                                  |    3 
 drivers/net/phy/phy-c45.c                                                    |   46 +
 drivers/net/phy/phy_device.c                                                 |  176 ++---
 drivers/net/team/team_core.c                                                 |    9 
 drivers/net/tun.c                                                            |   21 
 drivers/net/tun_vnet.h                                                       |    5 
 drivers/net/usb/cdc_ncm.c                                                    |    4 
 drivers/net/usb/lan78xx.c                                                    |   21 
 drivers/net/virtio_net.c                                                     |   65 +
 drivers/net/wireless/ath/ath10k/core.c                                       |    1 
 drivers/net/wireless/ath/ath10k/thermal.c                                    |    9 
 drivers/net/wireless/ath/ath10k/thermal.h                                    |    2 
 drivers/net/wireless/ath/ath12k/ahb.c                                        |   11 
 drivers/net/wireless/ath/ath12k/core.c                                       |    3 
 drivers/net/wireless/ath/ath12k/dp_mon.c                                     |    8 
 drivers/net/wireless/ath/ath12k/mac.c                                        |   17 
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c                          |   30 
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c                          |   32 
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c                          |   30 
 drivers/net/wireless/ath/ath9k/htc_drv_main.c                                |    8 
 drivers/net/wireless/nxp/nxpwifi/11ax.c                                      |   67 +
 drivers/net/wireless/nxp/nxpwifi/scan.c                                      |   18 
 drivers/net/wireless/realtek/rtw89/rtw8851bu.c                               |    8 
 drivers/net/wireless/realtek/rtw89/rtw8852au.c                               |    8 
 drivers/net/wireless/realtek/rtw89/rtw8852bu.c                               |    8 
 drivers/net/wireless/realtek/rtw89/rtw8852cu.c                               |    8 
 drivers/net/wireless/realtek/rtw89/rtw8922au.c                               |   14 
 drivers/net/wireless/realtek/rtw89/usb.c                                     |    5 
 drivers/net/wireless/realtek/rtw89/usb.h                                     |    3 
 drivers/net/wireless/virtual/mac80211_hwsim_main.c                           |    4 
 drivers/nvme/host/core.c                                                     |    4 
 drivers/nvme/target/admin-cmd.c                                              |    4 
 drivers/nvme/target/auth.c                                                   |   69 -
 drivers/nvme/target/loop.c                                                   |    5 
 drivers/nvme/target/rdma.c                                                   |   55 -
 drivers/nvme/target/tcp.c                                                    |   13 
 drivers/power/sequencing/pwrseq-pcie-m2.c                                    |   46 -
 drivers/power/sequencing/pwrseq-qcom-wcn.c                                   |    2 
 drivers/powercap/intel_rapl_common.c                                         |   15 
 drivers/ptp/ptp_clock.c                                                      |    5 
 drivers/ptp/ptp_kvm_x86.c                                                    |    7 
 drivers/ptp/ptp_private.h                                                    |    7 
 drivers/ptp/ptp_sysfs.c                                                      |   18 
 drivers/ptp/ptp_vclock.c                                                     |  123 ++-
 drivers/regulator/Kconfig                                                    |    1 
 drivers/regulator/mt6363-regulator.c                                         |  156 +---
 drivers/regulator/qcom_spmi-regulator.c                                      |   35 
 drivers/s390/block/dasd_eckd.c                                               |    3 
 drivers/s390/block/dasd_ioctl.c                                              |    4 
 drivers/scsi/aha1542.c                                                       |    2 
 drivers/scsi/aic7xxx/aic7xxx_core.c                                          |    2 
 drivers/scsi/mpt3sas/mpt3sas_scsih.c                                         |   71 +-
 drivers/scsi/scsi_debug.c                                                    |   41 +
 drivers/scsi/scsi_scan.c                                                     |    5 
 drivers/soundwire/dmi-quirks.c                                               |   42 +
 drivers/spi/spi-axi-spi-engine.c                                             |    2 
 drivers/spi/spi-cadence-quadspi.c                                            |    4 
 drivers/spi/spi-pic32-sqi.c                                                  |    3 
 drivers/spi/spi-tegra210-quad.c                                              |   41 -
 drivers/spi/spi-virtio.c                                                     |   26 
 drivers/spi/spi.c                                                            |   40 -
 drivers/target/target_core_pr.c                                              |    9 
 drivers/thunderbolt/stream.c                                                 |    6 
 drivers/tty/serial/8250/8250_exar.c                                          |    2 
 drivers/tty/serial/8250/8250_lpss.c                                          |    3 
 drivers/tty/serial/8250/8250_mxpcie.c                                        |   13 
 drivers/tty/serial/fsl_lpuart.c                                              |   10 
 drivers/tty/serial/imx.c                                                     |   10 
 drivers/tty/serial/rda-uart.c                                                |    2 
 drivers/tty/serial/samsung_tty.c                                             |    8 
 drivers/tty/serial/serial_core.c                                             |   25 
 drivers/tty/serial/serial_port.c                                             |    4 
 drivers/tty/tty_io.c                                                         |    3 
 drivers/tty/vt/keyboard.c                                                    |    6 
 drivers/tty/vt/vt.c                                                          |    2 
 drivers/usb/class/cdc-acm.c                                                  |   18 
 drivers/usb/dwc3/core.h                                                      |    4 
 drivers/usb/dwc3/dwc3-xilinx.c                                               |  123 ++-
 drivers/usb/dwc3/ep0.c                                                       |    2 
 drivers/usb/dwc3/gadget.c                                                    |  160 ++--
 drivers/usb/dwc3/trace.h                                                     |    1 
 drivers/usb/gadget/function/f_mass_storage.c                                 |    8 
 drivers/usb/gadget/function/f_midi.c                                         |    4 
 drivers/usb/gadget/function/f_ncm.c                                          |    7 
 drivers/usb/gadget/function/storage_common.c                                 |    7 
 drivers/usb/gadget/function/storage_common.h                                 |    3 
 drivers/usb/gadget/function/u_serial.c                                       |  170 +++-
 drivers/usb/host/pci-quirks.c                                                |   13 
 drivers/usb/host/xhci-mem.c                                                  |   16 
 drivers/usb/host/xhci.c                                                      |    3 
 drivers/usb/misc/usbtest.c                                                   |    3 
 drivers/usb/serial/garmin_gps.c                                              |   31 
 drivers/usb/serial/io_edgeport.c                                             |  141 +---
 drivers/usb/serial/oti6858.c                                                 |   16 
 drivers/usb/serial/sierra.c                                                  |   18 
 drivers/usb/serial/upd78f0730.c                                              |   13 
 drivers/usb/storage/uas-detect.h                                             |    8 
 drivers/usb/typec/mux/fsa4480.c                                              |    9 
 drivers/usb/typec/mux/nb7vpq904m.c                                           |    1 
 drivers/usb/typec/ucsi/debugfs.c                                             |    3 
 drivers/usb/typec/ucsi/ucsi.c                                                |   10 
 drivers/usb/typec/ucsi/ucsi_acpi.c                                           |   35 
 drivers/vdpa/mlx5/net/mlx5_vnet.c                                            |   10 
 drivers/vdpa/vdpa.c                                                          |    7 
 drivers/vdpa/vdpa_sim/vdpa_sim.c                                             |    7 
 drivers/vdpa/vdpa_user/vduse_dev.c                                           |   15 
 drivers/vhost/scsi.c                                                         |   61 +
 drivers/vhost/test.c                                                         |    4 
 drivers/vhost/vdpa.c                                                         |   87 ++
 drivers/vhost/vhost.c                                                        |   33 
 drivers/virtio/virtio_balloon.c                                              |    3 
 drivers/virtio/virtio_pci_common.c                                           |    2 
 drivers/virtio/virtio_ring.c                                                 |    8 
 drivers/w1/masters/ds2482.c                                                  |   36 -
 drivers/w1/slaves/w1_ds2805.c                                                |    8 
 drivers/w1/slaves/w1_ds28e04.c                                               |   18 
 drivers/w1/slaves/w1_therm.c                                                 |   37 -
 drivers/w1/w1.c                                                              |   21 
 drivers/w1/w1_int.c                                                          |    8 
 drivers/w1/w1_netlink.c                                                      |    8 
 drivers/watchdog/gunyah_wdt.c                                                |   27 
 drivers/watchdog/npcm_wdt.c                                                  |   15 
 drivers/watchdog/rzv2h_wdt.c                                                 |   10 
 drivers/xen/gntdev.c                                                         |    8 
 drivers/xen/grant-table.c                                                    |   37 -
 drivers/xen/privcmd.c                                                        |   15 
 drivers/xen/pvcalls-back.c                                                   |   26 
 fs/9p/v9fs.h                                                                 |   26 
 fs/9p/vfs_addr.c                                                             |    3 
 fs/9p/vfs_dir.c                                                              |    6 
 fs/9p/vfs_inode.c                                                            |   10 
 fs/9p/vfs_inode_dotl.c                                                       |   36 -
 fs/adfs/dir_fplus.c                                                          |    2 
 fs/aio.c                                                                     |    4 
 fs/backing-file.c                                                            |    7 
 fs/btrfs/bio.c                                                               |    4 
 fs/btrfs/fiemap.c                                                            |    3 
 fs/btrfs/ioctl.c                                                             |    8 
 fs/btrfs/scrub.c                                                             |   10 
 fs/btrfs/verity.c                                                            |    2 
 fs/btrfs/volumes.h                                                           |    5 
 fs/btrfs/zoned.c                                                             |   81 +-
 fs/btrfs/zstd.c                                                              |    3 
 fs/coda/file.c                                                               |    3 
 fs/dcache.c                                                                  |   44 +
 fs/erofs/data.c                                                              |    1 
 fs/erofs/super.c                                                             |   23 
 fs/eventpoll.c                                                               |   11 
 fs/ext2/dir.c                                                                |    3 
 fs/ext2/inode.c                                                              |   61 +
 fs/ext4/inode.c                                                              |   17 
 fs/file.c                                                                    |   10 
 fs/inode.c                                                                   |   16 
 fs/isofs/util.c                                                              |    8 
 fs/libfs.c                                                                   |  133 +--
 fs/minix/bitmap.c                                                            |   37 -
 fs/minix/inode.c                                                             |   16 
 fs/minix/minix.h                                                             |    1 
 fs/netfs/read_retry.c                                                        |   17 
 fs/netfs/write_issue.c                                                       |    4 
 fs/nfs/delegation.h                                                          |    2 
 fs/nfs/dir.c                                                                 |    4 
 fs/nfs/flexfilelayout/flexfilelayout.c                                       |  223 ++++--
 fs/nfs/flexfilelayout/flexfilelayout.h                                       |   29 
 fs/nfs/flexfilelayout/flexfilelayoutdev.c                                    |  164 ++--
 fs/nfs/inode.c                                                               |   69 +
 fs/nfs/localio.c                                                             |   13 
 fs/nfs/nfs42proc.c                                                           |   25 
 fs/nfs/nfs4proc.c                                                            |    7 
 fs/nfs/pnfs.c                                                                |    2 
 fs/notify/fanotify/fanotify.h                                                |    2 
 fs/notify/fsnotify.c                                                         |    2 
 fs/ntfs/attrib.c                                                             |    9 
 fs/ntfs/dir.c                                                                |   14 
 fs/ntfs/index.c                                                              |   32 
 fs/ntfs/inode.c                                                              |    2 
 fs/ntfs/namei.c                                                              |    6 
 fs/overlayfs/dir.c                                                           |   20 
 fs/overlayfs/namei.c                                                         |   61 +
 fs/overlayfs/overlayfs.h                                                     |   22 
 fs/overlayfs/ovl_entry.h                                                     |    2 
 fs/overlayfs/params.c                                                        |   91 ++
 fs/overlayfs/params.h                                                        |    2 
 fs/overlayfs/super.c                                                         |   52 +
 fs/overlayfs/util.c                                                          |   12 
 fs/pidfs.c                                                                   |    8 
 fs/proc/proc_sysctl.c                                                        |    5 
 fs/read_write.c                                                              |   10 
 fs/smb/client/cifs_fs_sb.h                                                   |    2 
 fs/smb/client/cifsacl.c                                                      |   11 
 fs/smb/client/cifsacl.h                                                      |   14 
 fs/smb/client/cifsfs.c                                                       |   23 
 fs/smb/client/cifsglob.h                                                     |    4 
 fs/smb/client/cifsproto.h                                                    |    2 
 fs/smb/client/connect.c                                                      |    3 
 fs/smb/client/dfs.c                                                          |   12 
 fs/smb/client/file.c                                                         |  205 +++++
 fs/smb/client/sess.c                                                         |    4 
 fs/smb/client/smb2ops.c                                                      |    9 
 fs/smb/client/smb2pdu.c                                                      |   95 +-
 fs/smb/client/smb2proto.h                                                    |    9 
 fs/smb/server/mgmt/user_config.h                                             |    5 
 fs/smb/server/smb2pdu.c                                                      |   31 
 fs/smb/server/smbacl.c                                                       |  211 ++++--
 fs/smb/server/smbacl.h                                                       |    2 
 fs/splice.c                                                                  |   11 
 fs/stat.c                                                                    |    6 
 fs/udf/inode.c                                                               |   31 
 fs/udf/super.c                                                               |   14 
 include/acpi/acpi_bus.h                                                      |    1 
 include/linux/blk-mq.h                                                       |    3 
 include/linux/bpf.h                                                          |    2 
 include/linux/bpf_verifier.h                                                 |    8 
 include/linux/compiler.h                                                     |    7 
 include/linux/cpufreq.h                                                      |    7 
 include/linux/entry-common.h                                                 |    4 
 include/linux/fs.h                                                           |    2 
 include/linux/fs/super_types.h                                               |    2 
 include/linux/fsnotify.h                                                     |    4 
 include/linux/fsnotify_backend.h                                             |    6 
 include/linux/ftrace.h                                                       |    8 
 include/linux/iio/common/inv_sensors_timestamp.h                             |    3 
 include/linux/input.h                                                        |    3 
 include/linux/key.h                                                          |    7 
 include/linux/mlx5/driver.h                                                  |    8 
 include/linux/mmzone.h                                                       |    3 
 include/linux/mroute_base.h                                                  |    2 
 include/linux/netdevice_xmit.h                                               |    4 
 include/linux/nfs_fs_sb.h                                                    |    1 
 include/linux/perf_event.h                                                   |   28 
 include/linux/perf_regs.h                                                    |   36 -
 include/linux/ptp_clock_kernel.h                                             |    2 
 include/linux/regulator/mt6363-regulator.h                                   |    1 
 include/linux/sched.h                                                        |    2 
 include/linux/stat.h                                                         |    3 
 include/linux/sunrpc/sched.h                                                 |    4 
 include/linux/sunrpc/xprt.h                                                  |    5 
 include/linux/tcp.h                                                          |   10 
 include/linux/uio.h                                                          |    8 
 include/linux/virtio_net.h                                                   |  181 +++++
 include/net/9p/client.h                                                      |    2 
 include/net/bluetooth/hci_core.h                                             |  135 ++-
 include/net/bluetooth/mgmt.h                                                 |   14 
 include/net/dst_metadata.h                                                   |    2 
 include/net/gro.h                                                            |   18 
 include/net/gso.h                                                            |    2 
 include/net/inet_common.h                                                    |    2 
 include/net/inet_connection_sock.h                                           |    1 
 include/net/ip6_route.h                                                      |    7 
 include/net/iw_handler.h                                                     |    8 
 include/net/libeth/xsk.h                                                     |   10 
 include/net/mana/mana.h                                                      |    5 
 include/net/net_namespace.h                                                  |    1 
 include/net/netfilter/nf_dup_netdev.h                                        |   35 
 include/net/netfilter/nf_queue.h                                             |    1 
 include/net/netfilter/nf_recursion.h                                         |   42 +
 include/net/request_sock.h                                                   |    3 
 include/net/route.h                                                          |    6 
 include/net/sock.h                                                           |   24 
 include/net/tcp.h                                                            |    9 
 include/net/tcp_ao.h                                                         |    3 
 include/net/tls.h                                                            |    1 
 include/net/xdp_sock_drv.h                                                   |    7 
 include/net/xfrm.h                                                           |    7 
 include/trace/events/oom.h                                                   |    8 
 include/uapi/linux/mdio.h                                                    |   13 
 include/uapi/linux/perf_event.h                                              |   49 +
 include/uapi/linux/virtio_spi.h                                              |    2 
 include/vdso/unaligned.h                                                     |   16 
 init/do_mounts_rd.c                                                          |    5 
 io_uring/futex.c                                                             |    1 
 io_uring/io-wq.c                                                             |   68 +
 io_uring/io_uring.c                                                          |    8 
 io_uring/io_uring.h                                                          |    1 
 io_uring/kbuf.c                                                              |    1 
 io_uring/napi.c                                                              |   31 
 io_uring/rsrc.c                                                              |    6 
 io_uring/rw.c                                                                |    4 
 io_uring/timeout.c                                                           |    3 
 kernel/bpf/arena.c                                                           |   29 
 kernel/bpf/backtrack.c                                                       |   31 
 kernel/bpf/cgroup.c                                                          |   26 
 kernel/bpf/const_fold.c                                                      |    3 
 kernel/bpf/core.c                                                            |    8 
 kernel/bpf/fixups.c                                                          |    9 
 kernel/bpf/hashtab.c                                                         |   64 -
 kernel/bpf/helpers.c                                                         |   16 
 kernel/bpf/liveness.c                                                        |  131 ++-
 kernel/bpf/stackmap.c                                                        |   33 
 kernel/bpf/states.c                                                          |   14 
 kernel/bpf/verifier.c                                                        |    8 
 kernel/cgroup/cgroup.c                                                       |   22 
 kernel/cgroup/cpuset.c                                                       |  174 ++--
 kernel/cgroup/legacy_freezer.c                                               |   40 +
 kernel/events/core.c                                                         |  228 +++++-
 kernel/events/hw_breakpoint.c                                                |    3 
 kernel/kprobes.c                                                             |   82 +-
 kernel/liveupdate/kexec_handover.c                                           |    2 
 kernel/liveupdate/luo_session.c                                              |   21 
 kernel/locking/lockdep.c                                                     |    2 
 kernel/locking/osq_lock.c                                                    |   62 +
 kernel/printk/printk.c                                                       |   34 
 kernel/printk/printk_ringbuffer.c                                            |    8 
 kernel/sched/core.c                                                          |   42 -
 kernel/sched/core_sched.c                                                    |    3 
 kernel/sched/deadline.c                                                      |    2 
 kernel/sched/ext/cid.c                                                       |    8 
 kernel/sched/ext/ext.c                                                       |   62 +
 kernel/sched/ext/inlines.h                                                   |   37 -
 kernel/sched/ext/internal.h                                                  |    4 
 kernel/sched/ext/sub.c                                                       |   13 
 kernel/sched/fair.c                                                          |    9 
 kernel/sched/pelt.c                                                          |    2 
 kernel/sched/sched.h                                                         |   26 
 kernel/sched/syscalls.c                                                      |   10 
 kernel/sched/topology.c                                                      |   16 
 kernel/time/timekeeping.c                                                    |   12 
 kernel/trace/trace_eprobe.c                                                  |   83 --
 kernel/trace/trace_event_perf.c                                              |    3 
 kernel/trace/trace_fprobe.c                                                  |   22 
 kernel/trace/trace_kprobe.c                                                  |   11 
 kernel/trace/trace_probe.c                                                   |   81 +-
 kernel/trace/trace_probe_tmpl.h                                              |   14 
 kernel/trace/trace_uprobe.c                                                  |   67 +
 kernel/tsacct.c                                                              |   10 
 lib/bootconfig.c                                                             |    7 
 lib/errseq.c                                                                 |   29 
 lib/iov_iter.c                                                               |    6 
 lib/vdso/Kconfig                                                             |   10 
 mm/memory_hotplug.c                                                          |   51 -
 mm/mempolicy.c                                                               |    4 
 mm/mmzone.c                                                                  |   11 
 mm/page_alloc.c                                                              |   78 +-
 mm/page_frag_cache.c                                                         |   21 
 mm/page_isolation.c                                                          |    7 
 mm/shmem.c                                                                   |    2 
 mm/slub.c                                                                    |   81 ++
 net/9p/protocol.c                                                            |   12 
 net/9p/trans_fd.c                                                            |   11 
 net/9p/trans_rdma.c                                                          |    2 
 net/9p/trans_usbg.c                                                          |   10 
 net/batman-adv/bat_iv_ogm.c                                                  |    2 
 net/bluetooth/hci_conn.c                                                     |  132 ++-
 net/bluetooth/hci_core.c                                                     |   54 +
 net/bluetooth/hci_event.c                                                    |  351 ++++++----
 net/bluetooth/hci_sync.c                                                     |  198 ++++-
 net/bluetooth/iso.c                                                          |   35 
 net/bluetooth/l2cap_core.c                                                   |   23 
 net/bluetooth/l2cap_sock.c                                                   |   25 
 net/bluetooth/mgmt.c                                                         |  121 +++
 net/bluetooth/rfcomm/core.c                                                  |    6 
 net/bluetooth/rfcomm/sock.c                                                  |    5 
 net/bluetooth/sco.c                                                          |   10 
 net/bluetooth/smp.c                                                          |   53 -
 net/bpf/test_run.c                                                           |    3 
 net/bridge/br_arp_nd_proxy.c                                                 |    6 
 net/bridge/br_if.c                                                           |    6 
 net/bridge/netfilter/nf_conntrack_bridge.c                                   |    2 
 net/core/dev.c                                                               |   62 +
 net/core/filter.c                                                            |  138 +++
 net/core/gro.c                                                               |   31 
 net/core/lwt_bpf.c                                                           |   57 +
 net/core/net_namespace.c                                                     |   17 
 net/core/skbuff.c                                                            |   65 +
 net/core/sock.c                                                              |    4 
 net/core/sock_reuseport.c                                                    |   26 
 net/ipv4/af_inet.c                                                           |   10 
 net/ipv4/esp4_offload.c                                                      |    1 
 net/ipv4/fib_trie.c                                                          |   14 
 net/ipv4/fou_core.c                                                          |   31 
 net/ipv4/igmp.c                                                              |    2 
 net/ipv4/inet_connection_sock.c                                              |   29 
 net/ipv4/inet_hashtables.c                                                   |   11 
 net/ipv4/inet_timewait_sock.c                                                |    6 
 net/ipv4/ip_output.c                                                         |    8 
 net/ipv4/ip_tunnel.c                                                         |    6 
 net/ipv4/ipmr.c                                                              |  104 +-
 net/ipv4/netfilter/arp_tables.c                                              |    5 
 net/ipv4/netfilter/ip_tables.c                                               |    5 
 net/ipv4/netfilter/nf_reject_ipv4.c                                          |   12 
 net/ipv4/raw.c                                                               |   15 
 net/ipv4/route.c                                                             |   36 -
 net/ipv4/tcp.c                                                               |   16 
 net/ipv4/tcp_fastopen.c                                                      |    2 
 net/ipv4/tcp_input.c                                                         |   80 +-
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
 net/ipv6/ip6_fib.c                                                           |   50 +
 net/ipv6/ip6_output.c                                                        |   13 
 net/ipv6/ip6mr.c                                                             |  112 +--
 net/ipv6/mip6.c                                                              |    9 
 net/ipv6/netfilter/ip6_tables.c                                              |    5 
 net/ipv6/netfilter/nf_reject_ipv6.c                                          |   13 
 net/ipv6/raw.c                                                               |   15 
 net/ipv6/route.c                                                             |   48 +
 net/ipv6/seg6_iptunnel.c                                                     |   46 +
 net/ipv6/seg6_local.c                                                        |  124 ++-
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
 net/mptcp/protocol.c                                                         |    5 
 net/netfilter/ipvs/ip_vs_app.c                                               |    2 
 net/netfilter/ipvs/ip_vs_core.c                                              |   12 
 net/netfilter/nf_conntrack_sip.c                                             |    4 
 net/netfilter/nf_dup_netdev.c                                                |    1 
 net/netfilter/nf_flow_table_core.c                                           |    1 
 net/netfilter/nf_nat_masquerade.c                                            |    4 
 net/netfilter/nf_queue.c                                                     |    1 
 net/netfilter/nf_tables_api.c                                                |   21 
 net/netfilter/nf_tables_offload.c                                            |    3 
 net/netfilter/nfnetlink_queue.c                                              |   17 
 net/netfilter/nft_fwd_netdev.c                                               |    1 
 net/netfilter/nft_set_rbtree.c                                               |    3 
 net/netfilter/xt_NETMAP.c                                                    |    4 
 net/netfilter/xt_recent.c                                                    |    7 
 net/netlink/af_netlink.c                                                     |    3 
 net/nsh/nsh.c                                                                |    7 
 net/openvswitch/flow.c                                                       |   19 
 net/rds/rdma.c                                                               |    5 
 net/sched/act_ife.c                                                          |   13 
 net/sched/sch_teql.c                                                         |    9 
 net/sctp/sm_make_chunk.c                                                     |   45 -
 net/sctp/sm_statefuns.c                                                      |   16 
 net/sctp/socket.c                                                            |    2 
 net/sctp/stream.c                                                            |    2 
 net/sctp/stream_interleave.c                                                 |   38 -
 net/smc/af_smc.c                                                             |   21 
 net/smc/smc.h                                                                |    1 
 net/smc/smc_close.c                                                          |   14 
 net/smc/smc_core.c                                                           |   86 +-
 net/smc/smc_core.h                                                           |    6 
 net/smc/smc_diag.c                                                           |   12 
 net/smc/smc_sysctl.c                                                         |    6 
 net/socket.c                                                                 |   11 
 net/sunrpc/clnt.c                                                            |  104 ++
 net/sunrpc/rpc_pipe.c                                                        |    3 
 net/sunrpc/sunrpc.h                                                          |    8 
 net/sunrpc/xprt.c                                                            |  107 ++-
 net/sunrpc/xprtrdma/frwr_ops.c                                               |   89 +-
 net/sunrpc/xprtrdma/transport.c                                              |    2 
 net/sunrpc/xprtrdma/verbs.c                                                  |   16 
 net/sunrpc/xprtrdma/xprt_rdma.h                                              |   10 
 net/sunrpc/xprtsock.c                                                        |    2 
 net/tipc/bearer.c                                                            |   33 
 net/tls/tls_sw.c                                                             |   93 +-
 net/unix/af_unix.c                                                           |    1 
 net/unix/garbage.c                                                           |   31 
 net/vmw_vsock/af_vsock.c                                                     |    3 
 net/vmw_vsock/hyperv_transport.c                                             |    3 
 net/vmw_vsock/virtio_transport.c                                             |   16 
 net/wireless/core.c                                                          |    2 
 net/wireless/scan.c                                                          |    3 
 net/wireless/util.c                                                          |    6 
 net/wireless/wext-core.c                                                     |   33 
 net/xdp/xsk.c                                                                |   23 
 net/xfrm/xfrm_iptfs.c                                                        |    3 
 net/xfrm/xfrm_replay.c                                                       |    6 
 net/xfrm/xfrm_state.c                                                        |   98 ++
 net/xfrm/xfrm_user.c                                                         |   51 -
 scripts/Makefile.autofdo                                                     |    2 
 security/keys/key.c                                                          |   10 
 security/keys/keyctl.c                                                       |    2 
 security/keys/keyctl_pkey.c                                                  |  100 ++
 security/keys/keyring.c                                                      |   25 
 security/keys/request_key.c                                                  |   14 
 sound/core/memalloc.c                                                        |    2 
 sound/firewire/tascam/tascam-stream.c                                        |    4 
 sound/hda/codecs/cirrus/cs420x.c                                             |    2 
 sound/hda/codecs/realtek/alc269.c                                            |   31 
 sound/hda/codecs/realtek/alc882.c                                            |   10 
 sound/hda/codecs/side-codecs/cs35l56_hda.c                                   |   14 
 sound/hda/codecs/side-codecs/tas2781_hda.c                                   |    4 
 sound/hda/common/sysfs.c                                                     |    5 
 sound/hda/core/controller.c                                                  |   15 
 sound/pci/Kconfig                                                            |    1 
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c                                |   16 
 sound/soc/amd/ps/pci-ps.c                                                    |   32 
 sound/soc/apple/mca.c                                                        |   10 
 sound/soc/codecs/es9356.c                                                    |    4 
 sound/soc/codecs/lpass-rx-macro.c                                            |    2 
 sound/soc/codecs/max98090.c                                                  |   22 
 sound/soc/codecs/tas2770.c                                                   |    9 
 sound/soc/codecs/tas2770.h                                                   |    4 
 sound/soc/codecs/wm_adsp.c                                                   |   10 
 sound/soc/meson/axg-fifo.c                                                   |   28 
 sound/soc/qcom/common.c                                                      |   61 +
 sound/soc/qcom/common.h                                                      |    3 
 sound/soc/qcom/qdsp6/q6asm-dai.c                                             |    3 
 sound/soc/qcom/qdsp6/q6asm.c                                                 |    2 
 sound/soc/qcom/x1e80100.c                                                    |   18 
 sound/soc/rockchip/Kconfig                                                   |    5 
 sound/soc/soc-core.c                                                         |   16 
 sound/soc/sof/amd/acp.c                                                      |   32 
 sound/soc/sof/ipc4-topology.c                                                |    2 
 sound/usb/caiaq/device.c                                                     |   11 
 sound/usb/pcm.c                                                              |    6 
 tools/bootconfig/main.c                                                      |   29 
 tools/bootconfig/samples/exp-good-mixed-kv1.bconf                            |    5 
 tools/bootconfig/samples/good-mixed-kv1.bconf                                |    5 
 tools/bootconfig/test-bootconfig.sh                                          |   18 
 tools/testing/selftests/bpf/progs/verifier_live_stack.c                      |   12 
 tools/testing/selftests/bpf/progs/verifier_may_goto_1.c                      |    1 
 tools/testing/selftests/cgroup/test_cpuset_prs.sh                            |   18 
 tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc       |    4 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc       |    2 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_syntax_errors.tc         |    2 
 tools/testing/selftests/mm/merge.c                                           |   33 
 tools/testing/selftests/net/packetdrill/tcp_bidir_fast_retransmit_nosack.pkt |   42 +
 tools/testing/selftests/net/tls.c                                            |    3 
 868 files changed, 13424 insertions(+), 5607 deletions(-)

Abbott Liu (1):
      initrd: flush deferred fput() before mounting root

Akhil Arul (1):
      Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained

Alan Previn (1):
      drm/xe/gsc: Define GSC for NVL-S

Alban Bedel (1):
      spi: Fix ACPI SPI resources using relative path

Alex Austin (3):
      sfc: ptp: drop the stale frequency reset in efx_ptp_start()
      sfc: ptp: serialize host and MC synchronization transactions
      sfc: ptp: avoid racing PPS timestamp updates

Alexander Duyck (5):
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

Alexandre Mergnat (2):
      regulator: mt6363: Use 8-bit register values
      regulator: mt6363: Fix VEMC voltage selection

Alexei Lazar (2):
      net/mlx5e: Rename state_destroy to rx_mode_active in flow steering
      net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Alexei Starovoitov (19):
      bpf, x86: Fix bpf_throw() in a prog with a private stack
      bpf: Clamp the trace length before the skip test in stackid_init()
      bpf: Refuse to map an arena at address 0
      bpf: Don't let bpf_arena_free_pages() see a half-set user range
      bpf: Refuse an arena mmap() longer than max_entries pages
      bpf: Remove the WARN from arena_get_unmapped_area()
      bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
      bpf: Set a dst for test runs of lwt_in progs
      bpf: Don't look for the SRH again in the End.BPF helpers
      bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
      bpf: Reset skb->cb after an lwt prog pushes an IP header
      bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol
      bpf: Don't let lwt_in progs call into IPv6 when it is disabled
      bpf: Don't move a MAP_FIXED address in arena_get_unmapped_area()
      bpf: Fix the join of fp+0 with a value that is not a pointer to stack
      bpf: Prepare static analysis passes for callx instruction
      bpf: Don't trust pointers spilled in slots that a callee can write
      bpf: Emit timed may_goto for JITed progs only
      ipv6: Check the Home Address option again before its address is used

Alexis Bouzigues (1):
      iio: accel: adxl313: add missing buffer selections in Kconfig

Ali Ahmet Memiş (1):
      usb: typec: ucsi: debugfs: Fix GET commands on UCSI < 2.0

Amir Goldstein (5):
      ovl: do not read the flags of a put upper dentry in lookup
      ovl: fix leak of lowerdata redirect on ovl_get_inode() failure
      ovl: report the requested redirect_dir mode in conflicting options
      ovl: do not allow nfs_export with data-only layers
      ovl: do not check the deferred lowerdata redirect on index lookup

Anandu Padinhare (1):
      net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path

Andrea Amer (1):
      iio: afe: rescale: expose offset if rescaler or source has one

Andrea Mayer (1):
      seg6: fix transport header for inner IPv4 with IP options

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

Animesh Manna (1):
      drm/i915/cmtg: Disable CMTG after encoder disable in hsw_crtc_disable()

Antheas Kapenekakis (1):
      ALSA: hda/tas2781: Prevent throwing away custom calibration addresses

Antonio Quartulli (1):
      udp_tunnel: don't treat IPv4 sockets bound to an address as wildcard

Antonio Vázquez Blanco (1):
      mei: me: add ice lake point LP iTouch DID

Antony Antony (6):
      xfrm: state: exact mark/mask match for SPI-keyed control-plane SA lookups
      xfrm: fix use-after-free of migrated state in xfrm_do_migrate_state()
      xfrm: fix hw offload state leak on xfrm_do_migrate_state() error path
      xfrm: include mark in MIGRATE_STATE SA collision check
      xfrm: pass extack through to xfrm_init_replay() from xfrm_init_state()
      docs: xfrm: include mark in XFRM_MSG_MIGRATE_STATE EEXIST tuple

Arnav Kapoor (6):
      iio: common: scmi_sensors: fix truncating 64-bit divisions
      iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes
      iio: imu: inv_mpu6050: fix swapped accel and gyro startup times
      iio: proximity: sx9324: fix out-of-bounds read of scan period table
      iio: proximity: sx9360: fix sampling frequency write and available range
      iio: proximity: sx9500: ignore event config writes that don't change state

Arnd Bergmann (2):
      net: octeontx2: fix building without DEBUGFS
      drm: xe: select configfs

Arvind Yadav (2):
      drm/xe: Rebind BOs evicted before the first LR queue
      drm/xe/svm: Preserve default PAT index when resetting VMA attributes

Avi Weiss (21):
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
      sunrpc: instantiate rpc_pipefs dentry before publishing it
      SUNRPC: preserve fatal network errors during RPC binding
      SUNRPC: preserve timeout policy when cloning clients
      SUNRPC: preserve transport security policy when cloning clients
      SUNRPC: Balance switch queue length on transport removal
      SUNRPC: Balance queue accounting when relocating a task
      net: ena: avoid RX copybreak for multi-descriptor packets
      splice, net: avoid MSG_MORE when the bvec array fills
      SUNRPC: Fix TCP-with-TLS transport class identification
      timekeeping: Reject cross timestamps for invalid AUX clocks
      timekeeping: Refresh auxiliary base before offset validation

Ayushman Rout (1):
      bpf: Fix bpf_dynptr_copy() for overlapping ranges in one packet

Badal Nilawar (2):
      drm/xe/cri: Expose device UID through sysfs
      drm/xe/xe_late_bind_fw: Fix firmware leak on missing manifest entry

Baek Kyu, Kim (1):
      iio: dac: mcp4725: Update the cached DAC value only on success

Baochen Qiang (1):
      wifi: ath12k: don't advertise EHT-MCS15 to firmware unless we support it

Baoli Zhang (1):
      ASoC: SOF: ipc4-topology: Fix pin format leak in process widget setup

Barret Rhoden (1):
      9p: treat read return values of 0 as EOF

Bart Van Assche (2):
      ntfs: Fix error handling in __ntfs_create()
      mctp i3c: Fix locking in an error path

Bartosz Golaszewski (9):
      power: sequencing: pcie-m2: fix use-after-free in pwrseq_pcie_m2_vregs_enable()
      power: sequencing: pcie-m2: fix serdev controller reference leak
      software node: only let the owner release a managed node
      gpio: of: fix potential misconfiguration of hogged lines
      gpio: shared: fix a race in shared desc release path
      gpio: sodaville: fix use-after-free bug when registering the irqchip
      gpio: virtuser: fix interrupt leak and UAF
      gpiolib: fix stack out-of-bounds access in gpiochip_add_hog()
      gpiolib: synchronize updates of descriptor labels

Beata Michalska (2):
      arm64: errata: Extend the workaround for broken AMEVCNTR01 counter
      arm64: errata: Add Cortex-A715/A720 AMU core counter workaround

Benjamin Coddington (3):
      NFSv4/flexfiles: Reference the device node across DS setup
      NFSv4/flexfiles: Hold a device node reference for layoutstats encoding
      NFSv4/flexfiles: Make the pinned device node pointer RCU-managed

Benjamin Segall (1):
      perf: Fix racy update of cpc->hrtimer_interval

Benoit Masson (1):
      wifi: ath12k: assign device id from the WSI index

Billy Tsai (4):
      gpio: aspeed: Clear only the acked line's G4 interrupt status
      gpio: aspeed: Preserve the pending G7 interrupt status on control writes
      dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs
      iio: adc: aspeed: Use syscon phandle for trimming data when available

Binbin Deng (3):
      Bluetooth: hci_core: Initialize IRK before publication
      Bluetooth: hci_core: Initialize link key before publication
      Bluetooth: hci_core: Initialize LTK before publication

Bitterblue Smith (1):
      wifi: rtw89: usb: Avoid crash with dynamically added device ID

Boris Brezillon (1):
      drm/panfrost: Enable cycle counting when perfcnt is enabled

Breno Leitao (3):
      net: ena: Keep the RX buffer mapped if skb allocation fails
      ACPI: APEI: GHES: Fix severity check in ghes_log_hwerr()
      net/mlx5e: Fix queue stats access to queues without stats

Brian Ellis (1):
      usb: gadget: u_serial: fix NULL deref in gs_close() after failed open

Brian Norris (3):
      PM: runtime: Misc improvements to runtime_pm.rst
      PM: runtime: Add "Section" hyperlinks
      PM: runtime: Clarify ->runtime_idle() callback return value handling

Bryam Vargas (1):
      net/iucv: take a private, writable frame before rewriting it in place

Bryan Cochrane (1):
      bnxt_en: Take RTNL before netif_close() when aborting FW reset

Carolina Jubran (1):
      net/mlx5: Use only loaded devices for PTP clock operations

Catherine L (1):
      Bluetooth: btintel: fix buffer over-read in fw payload

Cen Zhang (7):
      Bluetooth: hci_sync: Copy the LE accept list under hdev->lock
      Bluetooth: hci_sync: Protect resolving-list lookups
      Bluetooth: hci_core: Keep link-key filtering inside RCU
      Bluetooth: SMP: Protect link keys during LTK derivation
      Bluetooth: SMP: Protect LTK encryption with RCU
      Bluetooth: hci_sync: Copy the resolving-list IRK under RCU
      Bluetooth: hci_core: Initialize advertising RPA work only once

Cen Zhang (Microsoft) (2):
      ipv6: fix fib6 walker UAF on NLM_F_REPLACE
      netfilter: xt_recent: do not call remove_proc_entry() under recent_lock

Changyul Lee (2):
      net/mlx5: macsec: Don't remove fs_id when adding a rule fails
      iio: trigger: free the trigger ID after device_del()

Charles Keepax (1):
      soundwire: dmi-quirks: Disable ghost Realtek on Lenovo Pro 9

Chase Hiltz (1):
      ipv4: route: don't blackhole in-use routes when retiring fnhe routes

Chaz Bailey (1):
      usb: typec: nb7vpq904m: Set client data in probe to avoid crash on remove

Chen Cheng (2):
      dm snapshot: split discards on chunk boundaries
      dm snapshot: fix discard writing into the next COW chunk

Chen Linxuan (1):
      pidfd: restrict task access ioctls to the caller's pid namespace

Cheng Yongkang (7):
      io_uring/timeout: don't rearm a multishot timeout on cancel
      io_uring/rsrc: keep the old file when a file update fails
      net: bridge: disable MRP ports before the FDB flush in del_nbp()
      btrfs: handle zero num_stripes in btrfs_chunk_item_size()
      btrfs: reject refs=0 subvolume without DEAD in SUBVOL_SYNC_WAIT
      fs/proc: fix the write length returned by proc_sys_call_handler()
      fs/splice: clamp an over-reported write_iter result

Chengfeng Ye (2):
      ipvs: Defer application parent freeing until after RCU readers
      ipvs: fix protocol data lifetime during namespace teardown

Chenguang Zhao (1):
      i40e: xsk: fix multi-buffer XDP_PASS skb construction

Chris Chiu (1):
      ALSA: hda/realtek: Use inverted mute LED quirk for HP ZBook 8 G2a

Chris Down (1):
      arm64: hugetlb: Prevent write fault livelocks on stale TLB entries

Chris Lu (3):
      Bluetooth: btmtk: drop zero-length ISO packets from endpoint padding
      Bluetooth: btmtk: bound the ISO payload length by the controller's MTU
      Bluetooth: btmtk: derive the firmware ISO setting from MTK_ISO_THRESHOLD

Chris Mason (16):
      bpf: Require prog fd or capability for cgroup detach
      bpf, cgroup: Keep the skb network offset signed
      bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6
      bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()
      bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()
      bpf: Move the transport header with the moved headers
      bpf: Use the inner transport header after a decap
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
      liveupdate: check for duplicate session before growing block set

Christian Brauner (14):
      libfs: walk offset directories in offset order
      libfs: end offset readdir at positions past DIR_OFFSET_EOD
      aio: don't let exit_aio() return before complete() is done
      fs: fix the SEEK_CUR f_lock condition
      libfs: make i_rwsem the lock of the offset tree
      udf: don't allocate the inode block in udf_sync_inode_metadata()
      minix: add minix_inode_block() helper
      minix: don't read the inode block in minix_sync_inode_metadata()
      dcache: let d_invalidate() wait for a d_set_mounted() in flight
      ext2: add ext2_inode_block() helper
      ext2: don't read the inode block in ext2_sync_inode_metadata()
      ext4: use sb_find_get_block_nonatomic() in ext4_get_inode_loc_noio()
      ext4: don't read the inode block in ext4_sync_inode_metadata()
      fs: don't strand I_METADATA_WRITEBACK inodes outside the LRU

Christian Loehle (4):
      cpufreq: Hold the policy write lock when changing boost state
      sched/core: Account I/O waits independently of delayed dequeue
      cpufreq: Preserve global boost state on failed updates
      cpufreq: Serialize global boost updates

Christopher Hoover (2):
      iio: humidity: hid-sensor-humidity: Use per-instance callbacks
      iio: temperature: hid-sensor-temperature: Use per-instance callbacks

Chuck Lever (2):
      tls: Consume empty data records in tls_sw_splice_read()
      selftests: tls: Skip the zero_len tests when TLS is unavailable

ChunYuZhiQiang (1):
      can: dev: can_tdc_fill_info(): don't read automatic TDCV if interface is down

Cinq Prairie (1):
      io_uring/napi: don't end the single NAPI busy poll early on need_resched()

Colton Pawielski (1):
      net: 8139cp: keep Rx masked while NAPI is scheduled

Cosmin Ratiu (10):
      wifi: wext: Limit notifier event flushes to the device's netns
      net/mlx5e: Release IPsec root table reference on RX setup failure
      net/mlx5e: Serialize ipsec encap reservations with eswitch operations
      net/mlx5e: Take HCA devcom lock before esw->mode_lock
      net/mlx5e: Fix E-Switch races in uplink unbind
      net/mlx5e: Fix ipsec core device access during profile changes
      net/mlx5e: Block E-Switch mode changes during IPsec policy creation
      net/mlx5e: Block E-Switch mode changes during IPsec state creation
      net/mlx5e: Serialize TC and IPsec offload exclusion counters
      net/mlx5e: IPsec, don't match upper proto selectors in crypto offload TX

Cosmin Tanislav (1):
      usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty

Cunhao Lu (2):
      can: skb: make CAN skb allocation failure paths IRQ-safe
      gpio: rockchip: Fix debounce arithmetic for GPIO v2

Daejun Park (4):
      erofs: apply the stacked fs check to extra file-backed devices
      erofs: treat files shared by inode_share as stacked
      ovl: bump the impure dir version when linking a file with origin
      dm: fail a REQ_PREFLUSH bio with data when its preflush fails

Damien Le Moal (1):
      scsi: mpt3sas: Use combined sense codes

Daniel Borkmann (1):
      x86/ftrace: Mark jmp mode by clearing bit 63 of trampoline address

Daniel Charles (1):
      drm/xe/pm: Apply tile workarounds after PCODE initialization

Daniel Machon (2):
      net: lan966x: don't free XDP buffers in fdma tx clear with budget 0
      net: sparx5/lan969x: release the in-flight slot of a stale TX skb

Daniele Ceraolo Spurio (1):
      drm/xe/gsc: Fix NVL-S GSC compatibility number

Danish Khateeb (1):
      selftests/mm: merge: keep the far mremap() targets in the carveout

Daniël Trujillo (1):
      ipv4: fib_trie: prevent speculative out-of-bounds child access

Dapeng Mi (1):
      perf: Eliminate duplicate arch-specific function definitions

Dave Hansen (1):
      x86/mm: Ensure write visibility during LDT installation

David Carlier (1):
      tracing/eprobe: Install the trigger for every instance that enables the eprobe

Davidlohr Bueso (2):
      dma-buf: validate the attachment before asserting its reservation lock
      mctp: accept MSG_CMSG_COMPAT in recvmsg

Deepanshu Kartikey (1):
      batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Denis V. Lunev (1):
      ovl: release the upperdir/workdir in-use locks before the umount sync

Dennis Chen (1):
      Revert "powercap: intel_rapl: Expose all package CPUs in PMU cpumask"

Devin Wittmayer (1):
      drm/panic: Accept a trailing newline in panic_screen

Dheeraj Kumar Srivastava (1):
      iommu/amd: Clear amd_iommu_snp_en if snp_rmptable_init() fails

Dmitry Baryshkov (1):
      regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI

Dmitry Torokhov (5):
      Input: destroy force-feedback device on input unregistration
      gpiolib: fix GPIO descriptor leak in gpiod_get_array()
      gpiolib: fix fast-path cancellation in gpiod_get_array()
      gpiolib: of: return -ENOENT from of_gpio_count() stub
      gpio: sa1100: defer GPIO chip registration to postcore_initcall

Dnyaneshwar Bhadane (1):
      drm/xe/pat: Return error from xe_pat_init_early() on unknown platform

Eduardo Mucelli Rezende Oliveira (2):
      bootconfig: Trim unquoted values at end of file
      tools/bootconfig: Close only opened braces in compact output

Edward Adam Davis (1):
      dm cache: reject kcopyd client destory if it setup failed

Eric Biggers (1):
      tpm: Check return value of crypto_kpp_set_secret()

Eric Dumazet (21):
      tun: clear stale skb->protocol of NAPI frags skbs
      net: virtio: validate outer protocol of UDP tunnel GSO packets
      tcp: do not let tcp_collapse() drive sk_forward_alloc negative
      soreuseport: annotate data-races around reuse->socks[] and num_socks
      xfrm: iptfs: fix skb leak on error in __input_process_payload()
      ipmr, ip6mr: queue netlink route queries out of band
      tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()
      tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
      tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND
      calipso: do not charge request socket options to the listener
      tcp: rate limit receive queue collapsing
      bonding: fix slave_cnt leak on XDP enslave failure
      fou: gue: check IP version of held packets for direct IP encapsulation
      tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF
      udp: do not use a cross-family sk_rx_dst in early demux
      net: gro: compare skb->protocol in gro_list_prepare()
      net: virtio: fix UDP tunnel GSO header of VLAN tagged packets
      nsh: limit recursion in nsh_gso_segment()
      net: gro: do not undo remote checksum offload on merged packets
      net: gro: invalidate frag0 after a pull
      net: wait for in-flight device unregistrations before netns dismantle

Erni Sri Satya Vennela (1):
      hv_netvsc: Stop PPI parsing on invalid metadata

Fa-Iz Faadhillah Ibrahim (1):
      ALSA: hda/realtek: Update quirk for Acer Predator PHN16-72

Felix Radensky (1):
      hwmon: (pmbus/mp2975) Get vout fault limits dynamically

Fernando Fernandez Mancera (3):
      net/smc: fix limit_smc_hs sysctl on big-endian architecture
      netfilter: nft_reject: prevent unbounded recursion in output hooks
      netfilter: x_tables: check target name before accessing verdict

Filipe Manana (4):
      btrfs: fix fiemap merging compressed extents
      btrfs: scrub: fix lost error return value when scrubbing raid56 parity stripe
      btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
      btrfs: zstd: prevent leak of workspace below maximum level

Filippo Falezza (1):
      wifi: ath10k: Stop unanswered temperature reads

Florian Bezdeka (2):
      entry: Complete syscall_enter_from_user_mode_work() to bool migration
      entry: Fix return type of syscall_trace_enter()

Florian Fainelli (7):
      net: dsa: b53: Enable IGMP and MLD control packet CPU copies
      net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
      net: dsa: b53: restore the NSP IMP port 2 Gbps mode
      MIPS: Alchemy: Register interrupt chips with the IRQ core
      MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
      MIPS: Cobalt: Include legacy IDE ports in the PCI I/O window
      MIPS: SB1250: Validate and update IRQ affinity

Florian Westphal (1):
      netfilter: nat: zero newrange before filling it in

Francesco Valla (1):
      spi: virtio: move teardown to .remove()

Frederic Konrad (1):
      spi: cadence-quadspi: Fix race between DMA completion and transfer start

Fredric Cover (2):
      smb: client: fix double conversion of DFS path in setup_dfs_ref()
      smb: client: fix out-of-bounds read in dfs_parse_target_referral()

Frédéric Danis (1):
      Bluetooth: MGMT: Add management security level changed event

GIBEOM LEE (이기범) (1):
      regulator: mt6363: Fix the registers of the VSRAM CPU and APU LDOs

Gal Pressman (1):
      net/mlx5: Bridge, fix bogus MDB offload errors

Gichoon Han (1):
      ALSA: usb-audio: Drop capture packets with bogus actual_length

Giuseppe Piscitelli (3):
      scsi: scsi_debug: Drain target cleanup before module exit
      scsi: core: Balance the pseudo target reap reference
      ata: libata-core: Check device support before querying power state

Giuseppe Scrivano (3):
      ovl: do not always clear absolute_redirect
      ovl: return EIO if the lowerdata is missing
      ovl: follow lower to lowerdata redirects from any lower layer

Greg Kroah-Hartman (1):
      Linux 7.3.7

Greg Thelen (1):
      kho: check fdt_phys in is_kho_boot()

Gregory Price (Meta) (8):
      mm/mmzone: read the zoneref slot once in zonelist_zone()
      mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt
      mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()
      mm/mmzone: read each zoneref slot once when filtering by nodemask
      mm/page_alloc: don't undo another isolation in alloc_contig_range
      mm/page_alloc: reset can_retry_reserves when the slowpath restarts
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

Guixiong Wei (1):
      KEYS: do not let an unmatched key decide the search result

Gustavo Sousa (1):
      drm/xe: Sync Wa_16023105232 in xe_was to match OOB rule

Hakan Abay (1):
      ACPI: PM: Add unused power resource quirk for Casper Excalibur G900

Hamza Mahfooz (1):
      net: mana: report RX checksum offload for IPv6

Hao Li (1):
      mm/slub: refill prefilled sheaves from the barn

Haobin Wu (1):
      9p: skip intermediate directory entry name copy in p9dirent_read()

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

Hyunchul Lee (2):
      ntfs: initialize VCN when inserting index entries
      ntfs: avoid overflow when limiting attribute read length

Hyunjung Ko (2):
      tpm: flush timeout work outside buffer_mutex to avoid deadlock
      gpio: mpsse: reject bulk-in endpoints smaller than 3 bytes

Hyunwoo Kim (3):
      tcp: do not coalesce segments after FIN
      tcp: fix request_sock use-after-free during Fast Open accept()
      tcp: fix NULL pointer dereference when restarting a Fast Open listener

Ian Bridges (3):
      ksmbd: grant a caller what its groups and OWNER RIGHTS ACEs allow
      ksmbd: keep group denials when a POSIX ACL entry decides access
      ksmbd: evaluate the DACL in order for explicit access requests

Ian Ray (1):
      mmc: sdhci-esdhc-imx: map unsupported driver type to Type B

Ian Rogers (3):
      perf/core: Include perf_event_attr::defer_output in is_sb_event() check
      perf/core: Clamp deferred callchain entry count to fit u16 header.size
      vdso: Add VDSO_UNALIGNED_PACKED config option

Igor Pylypiv (1):
      ata: libata-sata: allow re-enabling NCQ with the same queue_depth

Igor Velkov (4):
      mmc: meson-gx: report busy from DAT0 alone
      mmc: meson-gx: honour the busy timeout for R1b commands
      mmc: meson-gx: report the longest busy wait the controller can do
      mmc: meson-gx: name the limit of the CMD_CFG timeout field

Ihor Urazov (1):
      usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14

Imre Kaloz (3):
      scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts
      MIPS: SGI-IP27: print the NMI dump on an nbcon console
      MIPS: SGI-IP30: fix the defconfig defaults for the Bridge PROM and RTC

Isaac Adjei (1):
      gpio: mpfs: reject unsupported interrupt types

Ismail Tarim (1):
      Bluetooth: btmtk: fix error handling in btmtk_usb_isointf_init()

Iustin Stolniceanu (1):
      net: phy: c45: select BASE-T1 type for the forced speed

Ivan Vecera (3):
      dpll: notify about a reference sync pair only if it was added
      ice: dpll: serialize changes of the SyncE CGU registers
      ice: dpll: set the SyncE divider only for the port driving the output

Iván Ezequiel Rodriguez (1):
      netfs: preserve prepare_write errno on reissue

Jaewon Jung (1):
      selftests/ftrace: Add missing spaces after ! in probe syntax tests

Jagmeet Randhawa (2):
      drm/xe/guc: Fix race around q->guc->suspend_pending access
      drm/xe/guc: Do not attribute a TDR disable to a pending suspend

Jakub Kicinski (1):
      tls: Break the connection after a burst of empty data records

Jamal Hadi Salim (3):
      net/sched: sch_teql: reject qdiscs from another network namespace
      net/sched: act_ife: encode configured zero metadata values
      net/sched: act_ife: require a full Ethernet header on egress

James Calligeros (1):
      ASoC: tas2770: Configure transmit clock edge when setting DAI format

James Clark (3):
      net: stmmac: ptp: switch to gettimex64() interface
      net: ethernet: ti: am65-cpts: adjust perout genf following ptp changes
      net: stmmac: ptp: fix support for PTP_EXTTS_REQUEST2 ioctl

James Fantin-Hardesty (1):
      nvmet: fix arbitration burst field mask

James Hilliard (6):
      ptp: drain virtual clock sysfs operations before unregistering children
      ptp: unwind partially completed virtual clock creation
      ptp: vclock: propagate physical clock sampling errors
      ptp: vclock: serialize extended samples with counter updates
      ptp: vclock: preserve missing hardware timestamps
      net: stmmac: take ownership of saved RX state at poll entry

Jan Beulich (1):
      Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()

Jan Remes (1):
      iio: light: tsl2591: don't divide by zero

Janne Grunau (1):
      ASoC: apple: mca: Fix clock selection for clock consumer FEs

Jarkko Sakkinen (3):
      KEYS: Expand key->{datalen,quotalen} to unsigned int
      KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
      KEYS: Verify the key identity in __key_unlink_begin

Jason Andryuk (1):
      x86/CPU/AMD: Don't print reset reason in VMs

Jay Vadayath (1):
      dm-raid: bound array_position before indexing failed_devices

Jean-Baptiste Maneyrol (3):
      iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change
      iio: inv_sensors: do not compute period estimation when updating odr
      iio: inv_sensors: prevent timestamps going back in time in transitions

Jean-Paul Sergent (1):
      net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Jeff Layton (4):
      statx: don't leak STATX_ATTR_CHANGE_MONOTONIC in stx_attributes_mask
      NFS: don't let delegated c/mtime stamps go backward
      NFS: stamp after the server's ctime when truncating under delegated times
      NFS: stamp after the server's ctime following a CLONE

Jens Axboe (2):
      io_uring/io-wq: show stuck workers rather than WARN on a slow exit
      net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

Jerome Brunet (1):
      ASoC: meson: axg-fifo: request the irq with the clock enabled

Jerome Mohm (1):
      vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore

Jesper L. Nielsen (1):
      net: ethernet: ti: am65-cpts: keep port and direction when matching PTPv1 TX timestamps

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

Jiale Yao (3):
      misc: ibmvmc: initialize HMC state before device registration
      iio: gyro: bmg160: reject duplicate event disable
      iio: imu: kmx61: reject duplicate event disable

Jianan Huang (1):
      blk-mq: reset queue state on scheduler teardown

Jiayuan Chen (1):
      net: raw: fix ICMP unreachable sent when receive queue is full

Jinjie Ruan (3):
      arm64: kexec_file: Do not use CMA for images with a non-zero text_offset
      LoongArch: kexec_file: Fix a modified cmdline leak
      LoongArch: kexec_file: Fix elf_headers memory leak in retry loop

Jinseob Kim (1):
      gpiolib: reset lookup flags for each hogged line

Jiri Slaby (SUSE) (2):
      serial: 8250_exar: check priv->gpio properly
      tty: fix misapplied compat_ptr() in tty_compat_ioctl()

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

Johannes Berg (2):
      wifi: mac80211: mesh: don't linearize SKBs unnecessarily
      wifi: mac80211: fix use-after-free on TTLM disconnect

Johannes Thumshirn (5):
      btrfs: zoned: only change active zone counter on successful (de)activation
      btrfs: zoned: fix possible UAF in wait_eb_writebacks()
      btrfs: zoned: requeue block group if zone reset bails out
      btrfs: zoned: don't wait for ordered extents in do_zone_finish()
      btrfs: zoned: fix lockdep splat on mount

John Ogness (1):
      printk: Avoid multiple unregistration in unregister_console_locked()

Joonhoe Kim (1):
      usb: typec: mux: fsa4480: Keep the USB 2.0 switch on in DP-only modes

Jose Fernandez (Anthropic) (1):
      bpf: Fix jited line info off by the CFI preamble

Josef Bacik (45):
      bpf: Clamp the trace length in __bpf_get_stack() again
      ext2: only flush DIRSYNC directories on every change
      nvme-loop: delete the controller if a reset fails
      nvmet-tcp: ask for the TLS record type on every receive
      nvmet-auth: keep the old keys if the new ones fail
      nvmet-tcp: limit the connections accepted per work run
      mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone
      mm: page_frag: refill the cache for large fragments
      mm/memory_hotplug: resize zones under their seqlock
      mm: page_isolation: do not take slab pages for free
      mm/page_alloc: keep the pagesets of an empty zone
      mm/page_alloc: clear ->private of deferred free pages
      dcache: wait for a racing eviction of a secondary root
      dcache: let umount find a disconnected ex-mountpoint
      comedi: addi_apci_1500: fix clearing of the gate enable
      comedi: fix endless recursion in comedi_event()
      comedi: ni_660x: don't poll without a DMA channel
      comedi: ni_tio: Fix overflow of the clock period
      comedi: vmk80xx: report failed transfers of the K8061
      iio: accel: adxl380: don't stay in standby on -EINVAL
      iio: adc: ad7923: add the AD7927 to the SPI ID table
      iio: adc: check the result of ad_sd_init()
      iio: addac: ad74413r: fix the values of set_multiple
      iio: hid-sensors: fix a division by zero
      iio: sx9310: use the data of the I2C table
      mei: lb: read the MTU once
      misc: vmw_vmci: wait for callbacks in event unsubscribe
      serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
      serial: 8250_mxpcie: handle hangup during break
      serial: core: respect runtime PM when sending x_char
      serial: fsl_lpuart: fix tty ref of wakeup event
      serial: imx: fix the tty reference of the wakeup event
      serial: rda: free the interrupt on shutdown
      serial: samsung: don't leak the tty on an RX IRQ
      serial: samsung: put the previous baud clock
      thunderbolt: stream: Undo more if the start fails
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

Joseph Kain (1):
      net: stop defer_count outliving the deferred-free list

Joseph Qi (3):
      smb: client: hold server ref while queueing reconnect work
      smb: client: hold the inode across cifs_oplock_break()
      smb: client: skip NULL channel in __cifs_put_smb_ses()

Joshua Mulloy (1):
      memstick: core: don't clear dev->driver in memstick_device_remove()

Jouni Högander (1):
      drm/i915/psr: Flush on cursor update also when not using Selective Fetch

Jude Gyimah (6):
      ASoC: rockchip_i2s: select REGMAP_MMIO
      ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
      ASoC: rockchip_pdm: select REGMAP_MMIO
      ASoC: rockchip_sai: select REGMAP_MMIO
      ASoC: rockchip_spdif: select REGMAP_MMIO
      ALSA: aw2-alsa: select SND_PCM

Jun Yang (1):
      net: bridge: use one headroom snapshot for ND replies

Junyoung Jang (1):
      igmp: use the joined device when leaving a multicast group

Jérémy Jean (4):
      tcp: fix authentication bypass via unsupported TCP auth options
      crypto: caam - reject overlong RSA CRT parameters
      crypto: essiv - fix use-after-free in AEAD path
      ovl: reject different lower idmaps on the same fs

Kailang Yang (1):
      ALSA: hda/realtek - remove headphone MIC support for Dell Pro QC1255

Kalpesh Solanki (1):
      tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK

Kan Liang (2):
      perf: Move and enhance has_extended_regs() for arch-specific use
      perf: Add sampling support for SIMD registers

Kang Yang (1):
      wifi: ath12k: set MSDU payload correctly

Karl Mehltretter (4):
      dma-buf: keep the DMA flags in the DMABUF_DEBUG copy
      virtio-spi: Fix virtio_spi_config kernel-doc
      mmc: sdhci-brcmstb: don't log an error for missing BOOT registers
      iio: trigger: Return an error when the trigger has no free irq

Karol Wachowski (1):
      accel/ivpu: Defer recovery until probe completes

Karthik Poosa (7):
      drm/xe/pcode: Increase default pcode mailbox timeout to 10ms
      drm/xe/hwmon: Use shared pcode default timeout for power limit write
      drm/xe/hwmon: Fix pcode power limit handling
      drm/xe/hwmon: Decode mailbox temperature as sign-magnitude
      drm/xe/hwmon: Fix thermal sensor data handling
      drm/xe/hwmon: Add helpers to validate thermal sensor readings
      drm/xe/hwmon: Handle unavailable memory controller sensors

Kavitha Daula (1):
      xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()

Kayra Cizmeci (1):
      sched/cache: Ignore non-fair current in alb_break_llc()

Kees Cook (1):
      spi: axi-spi-engine: Start the program length at zero

Kevin Dewald (3):
      Bluetooth: hci_event: Clear explicit connect state on LE connection
      Bluetooth: MGMT: Clear disabled connection parameters when loading none
      Bluetooth: MGMT: Fix discovery stuck after a failed Stop Discovery

Kirtikumar Anandrao Ramchandani (2):
      dm: Reject table setup after queue or disk teardown
      dm cache: validate the discard block size before narrowing

Krittikun Wongnin (1):
      ACPI: PM: Add Acer Aspire A515-53G to dmi_leave_unused_power_resources_on[]

Krystian Kaniewski (1):
      usb: gadget: u_serial: pin ports while TTYs are installed

Kuba Piecuch (1):
      sched_ext: Read exit_kind before flushing in scx_flush_disable_work()

Kuniyuki Iwashima (11):
      ipv4: Batch rt_flush_dev() in netdev_run_todo().
      ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run_todo().
      ipv6: Flush rt->from in rt6_uncached_list_flush_dev().
      ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
      af_unix: Convert unsigned long to u64 for GC.
      af_unix: Remove gc_in_progress check in unix_peek_fpl().
      net: Fix memory_allocated leak in __sk_mem_raise_allocated().
      tcp: Do not allow buggy transitions between ehash and lhash2.
      tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().
      tcp: Pass req->rsk_listener to inet_csk_reqsk_queue_drop() in tcp_check_req().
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

Lad Prabhakar (2):
      watchdog: rzv2h: Use pm_runtime_put_sync()
      watchdog: rzv2h: Drop runtime PM handling from WDTDCR init

Laveesh Bansal (1):
      netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()

Leon Romanovsky (1):
      dma-buf: Restore the scatterlist entry count before freeing

Li RongQing (3):
      virtio_ring: reset IN_ORDER state in virtqueue_init()
      team: fix promisc/allmulti leak in team_port_add error path
      cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

Li Youhong (1):
      dm-raid: fix use-after-free in raid_dtr()

Li Zhaoxin (1):
      cpufreq: intel_pstate: Use rdmsrq_safe() to read MSR_MISC_PWR_MGMT

LiangCheng Wang (1):
      ASoC: max98090: keep the MIC boost across mic input power-up

Linfeng Sun (8):
      vdpa_sim: serialize IOTLB updates with dataplane access
      vdpa: invalidate DMA mappings before releasing memory
      vhost: fix dirty logging for in-order used ring entries
      vhost: reject invalid IOTLB update permissions
      vhost-scsi: validate event queue descriptor direction
      vhost-scsi: reject delayed virtqueue setup
      vhost: reject backend enable without a kick file
      vhost-vdpa: initialize state before publishing cdev

Long Zhao (1):
      gpio: regmap: free the irqchip if adding the irq domain fails

Lorenzo Bianconi (11):
      wifi: ath12k: fix decap of MSDUs spanning multiple RX buffers
      net: stmmac: drop split frames on AF_XDP zero-copy RX
      net: stmmac: drop multi-buffer frames in XDP mode
      net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
      net: stmmac: fix VLAN tag stripping on short and non-linear RX frames
      net: stmmac: fix XDP RX buffer DMA sync length
      net: stmmac: propagate PTP init failures in __stmmac_open() and stmmac_resume()
      net: stmmac: initialize est_lock at probe time
      net: stmmac: pass the desired EST enable state to est_configure()
      net: stmmac: re-apply taprio offload in __stmmac_open() and stmmac_resume()
      net: stmmac: set XDP metadata length on the page_pool RX path

Loïc Kassel (1):
      wifi: mac80211_hwsim: use CLOCK_BOOTTIME for the beacon timer

Luiz Augusto von Dentz (5):
      Bluetooth: hci_sync: Fix invalid Supervision_Timeout in LE Set Default Rate
      Bluetooth: hci_core: Convert hci_conn flags to a bitmap
      Bluetooth: L2CAP: Hold incoming data until encryption key size is known
      Bluetooth: hci_sync: Update the CIS host feature when enabling LE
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

Mani Tofigh (6):
      eventpoll: wake the next waiter when a woken waiter is killed
      btrfs: fix bio counter and bioc leak when async checksumming fails
      cgroup/freezer: walk exiting tasks in the v1 freezer
      cgroup: arm the notify timer only while the file exists
      blk-mq: take quiesce_lock when removing a queue from the tag set
      nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Manuel Ebner (1):
      docs, kprobes: Fix bracket

Maoxia (1):
      virtio_pci: add missing newline to the pmcsr error message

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

Markus Stockhausen (1):
      net: phy: add phy_detach_internal() helper

Masami Hiramatsu (Google) (12):
      kprobes: Fix error return and slot leak in __register_kprobe()
      kprobes: Fix double free and NULL deref in unregister_kretprobes()
      kprobes: Validate re-registration earlier in register_kretprobe()
      tracing/uprobes: Fix memory leak of tail in __trace_uprobe_create()
      tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
      tracing/eprobe: Disallow attaching eprobes to fprobe events
      tracing/probes: Check enabled and busy state before unlinking sibling probes
      tracing/probes: Enable newly appended probe when target event is enabled
      tracing/probes: Fix BTF bitfield parsing and out-of-bounds buffer write
      tracing/probes: Fix missing BTF kind checks in char pointer/array helpers
      tracing/probes: Fix user-space dereference string array store type
      tracing/probes: Reject array count on non-dereference string sources

Matthew Whitehead (1):
      scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Matthias Dittrich (1):
      ACPI: PM: Add quirk for Acer Swift 3 SF314-56G (MX250)

Maximilian Czirr (1):
      iio: hid-sensor: Fix scale for magnetic north heading

Mehmet Fide (3):
      wifi: ath9k_htc: start ANI when an AP interface begins to beacon
      wifi: mac80211: abort chanswitch when leaving an IBSS
      wifi: ath9k_htc: do not start ANI before the first channel is set

Miaoqing Pan (1):
      wifi: ath12k: Fix failure to create ath12k_dp_peer on MLO reconnect

Michael McAllister (1):
      ASoC: qcom: q6asm: Reset PCM positions when preparing a stream

Michail Andreas Michalopoulos (2):
      netfilter: flowtable: extend ct timeout of offloaded GRE flows
      ksmbd: refuse reauthentication of an expired session as another user

Michal Wilczynski (1):
      drm/imagination: Align rogue_fwif_hwrtdata to 64 bytes

Michał Grzelak (1):
      drm/xe/pcode: match argument naming with PCODE_DATAx

Michał Kopeć (2):
      firmware: coreboot: Don't skip CBMEM entries outside of known memory
      ALSA: hda/core: Stop capability walk on empty capability header

Miguel Ojeda (1):
      kbuild: rust: support stabilized flag `-Cprofile-sample-use` for Rust >= 1.100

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

Ming-Hung Tsai (1):
      dm: fix use-after-free when dm_get_device() widens the open mode

Mingbing Zhai (1):
      virtio_balloon: initialize wakeup_lock before virtqueues are set up

Munique Feitoza (1):
      drm/nouveau: Fix CE channel creation on pre-Kepler GPUs

Myeonghun Pak (1):
      iio: proximity: hx9023s: Allocate trigger before requesting IRQ

Namjae Jeon (1):
      ntfs: don't allow resident values to overlap the attribute header

Nguyen Dinh Phi (1):
      vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT

Nguyen Ngoc Thang (1):
      net: phy: don't require RTNL to detach a PHY from an unregistered netdev

Nick Venenga (2):
      wifi: rtw89: 8922au: Add support for TP-Link TBE400U
      wifi: rtw89: 8922au: add ASUS BE93

Nickolai Zeldovich (1):
      sched/deadline: Fix this_bw on class change of a dying task

Nikhil Gautam (1):
      iio: atlas-ezo: Fix humidity channel read support

Niklas Cassel (11):
      ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
      null_blk: fix opening closed zones at the active zone limit
      null_blk: don't finish zones to set them read-only or offline
      ata: libata-scsi: fix MODE SELECT handling of data after the mode page
      ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
      ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
      ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages
      ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length
      ata: libata-scsi: pass the whole mode page to the MODE SELECT handlers
      scsi: scsi_debug: Report the residual of a write
      scsi: scsi_debug: Do not write a partial physical block to a zoned device

Niklas Neronin (1):
      usb: xhci: clear stale bandwidth data after hibernation

Nitin Gote (1):
      drm/xe/tuning: Restrict Anyhit NULL-query tuning to render engines

Ofri Zangi (1):
      tls: fix async encryption race on weakly ordered architectures

Olga Kornievskaia (1):
      NFSv4: remember that the server may send CB_NOTIFY_LOCK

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

Orgad Shaneh (1):
      net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

P Praneesh (1):
      wifi: ath12k: fix IRQ disable imbalance in AHB ext interrupt handler

Pablo Mazzini (1):
      hwmon: (sy7636a) fix negative temperatures

Pablo Neira Ayuso (1):
      netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload

Paolo Bertinetti (2):
      perf/hw_breakpoint: Clear stop state in hw_breakpoint_add()
      tracing/perf: Clear stop state in perf_trace_add()

Paulo Alcantara (13):
      netfs: keep the prepare_read errno when abandoning read retries
      netfs: don't hang a read whose retry is abandoned
      smb: client: don't block dying tasks waiting for writeback on close
      smb: client: don't block dying tasks waiting for writeback on fsync
      smb: client: flush deferred handles of other names before a hard link open
      smb: client: issue writes from a worker if the task is dying
      smb: client: let umount -f abort retried reads and writes
      smb: client: retry writeback on interrupts and allocation failures
      smb: client: retry writes that couldn't be issued due to a reconnect
      smb: client: don't give up writeback on the first replayable error
      smb: client: don't retry failed writes forever regardless of mount options
      smb: client: don't spend read retries on reads cut short by a reconnect
      smb: client: don't write back through O_DIRECT handles

Peng Fan (1):
      Bluetooth: use assign_bit() where applicable

Pengpeng Hou (1):
      drm/bridge: sii902x: validate I2S data lane values

Peter Zijlstra (2):
      locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
      locking/osq: Fix unlink queue corruption

Phat Dinh (1):
      perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit

Prathamesh Deshpande (1):
      net/mlx5e: IPoIB, Fix QPN lookup race

Puranjay Mohan (1):
      bpf: Drop percpu_counter from the htab element count

Qihang (1):
      xen/privcmd: fix double free when an irqfd is shut down twice

Qingfang Deng (1):
      tcp: initialize send sequence numbers before deferring TFO

Raag Jadav (4):
      drm/xe/gt: Use GT ordered workqueue for wedging
      drm/xe/hw_error: Guard csc_hw_error_work() with runtime PM
      drm/xe: Move xe_device_wedged_fini() registration to xe_device_probe_early()
      drm/xe/pci_error: Flush GT wedge worker before bus reset

Radhey Shyam Pandey (3):
      usb: dwc3: xilinx: fix system suspend and resume PHY handling
      usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths
      usb: dwc3: xilinx: unwind ZynqMP platform init on probe failure and remove

Rafael J. Wysocki (6):
      PM: runtime: Update last_busy in rpm_resume() for active devices
      cpufreq: Improve suspend-resume synchronization
      cpufreq: intel_pstate: Clear last written P-state value on suspend
      cpufreq: Force passing target frequency to driver during resume
      cpufreq: Cache post-resolution target frequency in __resolve_freq()
      cpufreq: Fix updates of cached resolved frequency and index

Ravi Bangoria (3):
      perf/amd/ibs: Reset CPU0 IBS state on syscore resume
      perf/amd/ibs: Fix kernel address leak via REGS_USER and REGS_INTR
      perf/amd/ibs: Simplify event state handling with IBS_CAPS_DIS

Richard Fitzgerald (4):
      firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
      ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()
      ALSA: hda: cs35l56: Fix mixed cleanup and goto in cs35l56_hda_fw_load()
      ALSA: hda: cs35l56: Stop cs_dsp before calling cs_dsp_power_down()

Ridge Lomont (1):
      x86/kcfi: Don't emit KCFI_REFERENCE() in modules

Ridong Chen (3):
      cgroup/cpuset: Reset partition data when an invalid partition stays invalid
      cpuset: generalize the validate_partition() interface
      cgroup/cpuset: Don't revive invalid partition without active CPU on hotplug

Rishabh Jain (1):
      usb: pci-quirks: always assert xHCI OS ownership

Rishikesh Jethwani (1):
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

Samuel Leyva (1):
      ASoC: amd: acp: es83xx: Enable speaker amplifier after the codec output

Sandipan Das (1):
      perf/x86/amd/uncore: Avoid context migration from non-owners

Sasha Levin (5):
      Revert "drm/nouveau/devinit/gf100-: try to avoid double-running vbios scripts"
      ALSA: memalloc: Free the new pages when WC DMA mapping fails
      ALSA: hda/core: Fix double free on stream page allocation failure
      ACPI: scan: Print the offline failure message in acpi_bus_offline()
      ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()

Sataporn Saijai (1):
      soundwire: dmi-quirks: add Lenovo Yoga Slim 7i 14IPH11

Satyanarayana K V P (4):
      drm/xe: Prevent VF memory IRQ from accessing a torn-down engine
      drm/xe/guc: Protect timeout handling from device unplug
      drm/xe/gt: Disable GT reset worker before engine teardown
      drm/xe/pf: Program LMTT directory pointer from each GT's init path

Seiji Nishikawa (1):
      sched/core: Do not touch SMT siblings that have not joined the core yet

Sergei Nizovtsev (1):
      ALSA: caiaq: Kill EP1 URB before unregistering the input device

Sergey Lebedev (1):
      soundwire: dmi-quirks: drop the ghost RT1320 on the Surface Pro 11 (Intel)

Sergii Ushakov (1):
      virtio-blk: clamp max_segments to virtqueue ring size

Shao Mingyin (4):
      virtio-blk: Fix zone append sector reporting in batched completion
      zloop: fix the error code in the blk_mq_alloc_disk message
      zloop: reject mismatched conventional zone files on restore
      ata: libata-scsi: set the field pointer when rejecting CDL

Shashank Mohan Jain (3):
      errseq: don't let errseq_check_and_advance() hide later errors
      iio: magnetometer: mmc35240: leave cache-only mode before the cache sync
      iio: magnetometer: mmc5633: leave cache-only mode before the cache sync

Shawn Guo (4):
      gpio: shared-proxy: Fix race between concurrent first users
      gpio: shared-proxy: Drop the vote of a released proxy on write failure
      gpio: shared-proxy: Drive the default value when no votes are cast
      gpio: shared-proxy: Drop the vote when switching to input

Shay Drory (1):
      net/mlx5: E-switch, Restore host PF enable for ECPF that isn't E-switch manager

Shivam Madlani (1):
      ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

Shuai Zhang (2):
      Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping
      power: sequencing: qcom-wcn: increase WCN7850 power-up delay

Shubham Antil (1):
      xfrm: zero-initialise km_event in the replay-notify path

Shubhang Kaushik (Ampere) (1):
      sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs

Siddharth Chintamaneni (2):
      io_uring/kbuf: initialize arg->out_len from arg->max_len in io_buffers_select()
      fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Sinan Polat (1):
      dm-integrity: don't recalculate with HMAC because of a dirty bitmap

Sonali Pradhan (1):
      usb: gadget: f_midi: fix UAF race during IN request handling

Srinivas Pandruvada (1):
      iio: hid-sensors: fix fractional part for unit exponents -7 and -8

Stanislav Aleksandrov (4):
      watchdog: gunyah_wdt: Re-enable the watchdog on resume
      hwmon: (max31760) Fix the local temperature limit registers
      hwmon: (max31760) Leave standby mode at probe
      hwmon: (max31760) Report 0 RPM before the first fan speed measurement

Stanislavs Nilovs (1):
      Bluetooth: qca: Disable SoC debug logging for WCN3950

Stanley Jhu (1):
      PM: runtime: Update runtime_pm.rst for non-fatal resume errors

Stefan Haberland (2):
      s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
      s390/dasd: Don't trust userspace-supplied result field in format check

Stefano Munari (1):
      net: usb: lan78xx: resume phylink on non-reset USB resume

Steven Rostedt (1):
      tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc

Sudeep Holla (2):
      hwmon: (scmi) Check channel config allocation
      hwmon: (scmi) Configure sensors before exposing channels

Suraj Kandpal (1):
      drm/i915/display: Limit NVL TRANS_VTOTAL.Vtotal skip to A-step

Takashi Iwai (2):
      Revert "ALSA: hda/cs420x: Add CS4208 fixup for MacBookAir 7,2"
      tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path

Takashi Sakamoto (1):
      ALSA: firewire: fix inverted streaming speed between tx and rx streams

Tang Bin (1):
      ASoC: codecs: lpass-rx-macro: fix PM ref leak in swclk_gate_enable

Tao Cui (4):
      sched_ext: Reject DSQ iterator kfuncs in tracing programs
      LoongArch: KVM: Clear device pointer in irqchip destroy callbacks
      LoongArch: KVM: Propagate real error code in kvm_pch_pic_create()
      LoongArch: KVM: Reject repeated PCH-PIC CTRL_INIT

Tapio Reijonen (1):
      net: dsa: microchip: initialize the IRQ access mutex

Tejun Heo (4):
      sched_ext: Call ops.sub_attach() only while the cgroup is online
      cgroup/freezer: Fix exiting tasks left frozen forever after rmdir
      sched_ext: Fix stale pick when the donor changes during dispatch
      sched_ext: Factor out drain_offline_rq()

Theodor Arsenij Larionov Trichkine (1):
      fou: reserve headroom before pushing the encap header

Thinh Nguyen (8):
      usb: dwc3: trace: Restore request name assignment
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

Thomas Lamprecht (1):
      drm/amd/display: Don't warn about links without an HPD GPIO

Tianyi Gao (1):
      net: fix mac_len of skbs copied by generic XDP

Tiezhu Yang (2):
      LoongArch: BPF: Make arena support depend on 128-bit cmpxchg
      LoongArch: BPF: Make use of beqz and bnez for trampoline branches

Tim Budding (3):
      sctp: abort unordered partial delivery when its message is skipped
      sctp: fix I-FORWARD-TSN handling of fragments on other streams
      sctp: report the partially delivered MID in PARTIAL_DELIVERY_ABORTED

Tim Menninger (4):
      SUNRPC: add request-scoped disconnects when cancelling tasks
      NFSv4/flexfiles: limit transport disconnects when cancelling I/O
      xprtrdma: serialize unmap_sync with xprt_disconnect
      NFSv4: Prevent indefinite waits for out-of-order OPEN stateids

Timur Stukan (2):
      bonding: 3ad: don't set BOND_LINK_FAIL on a slave that is not up
      bonding: fix missing down path on speed/duplex failure after FAIL->UP

Tobias Wilken (1):
      Bluetooth: MGMT: Return RFKILLED for Set Powered on a blocked controller

Tristan Madani (2):
      wifi: nxpwifi: validate scan response TLV sizes before indexed access
      USB: serial: sierra: validate URB length in instat callback

Tung Nguyen (1):
      tipc: reject attaching bearer of different media to the same occupied device

Tyler Baker (2):
      ASoC: soc-core: copy the DAI link names into the card
      ASoC: qcom: x1e80100: recreate the headset jack on card rebind

Uladzislau Zhauniarovich (1):
      arm64: suspend: Only track cpuidle context for idle tasks

Umang Pokhriyal (1):
      tun: delete the flow entries of the moved queue on detach

Uri Dar (1):
      net/mlx5: Lag, Return error when enabling MPESW without LAG support

Uttkarsh Aggarwal (1):
      usb: typec: ucsi: Set ucsi->connector before enabling notifications

Varun Gupta (1):
      drm/xe/guc: Demote uncorrectable local error log on CRI

Vidhu Sarwal (1):
      iio: humidity: am2315: fix negative temperature decoding

Vijendar Mukunda (2):
      ASoC: amd: ps: guard adata->sdw dereferences with NULL check in IRQ handler
      ASoC: SOF: amd: guard adata->sdw dereferences with NULL check in IRQ handler

Ville Syrjälä (1):
      drm/i915/vrr: Fix intel_vrr_dcb_vmin_vblank_start()

Vinay Belgaumkar (2):
      drm/xe: Toggle the D3Cold enable flag at runtime resume
      drm/xe: Access GT MMIO after pcode init

Vincent YUE (1):
      scsi: mpt3sas: Register devices during SANITIZE

Viral Patel (1):
      iio: magnetometer: tlv493d: fix magnetic field scale

Vishwaroop A (2):
      spi: tegra210-quad: Track DMA mapping state
      spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Vlad Poenaru (1):
      bnxt_en: Don't keep MSI-X vectors added before FW reserves them

Vladimir Petrzhikovskii (1):
      virtio_net: check RX buffer length before DMA sync

Vladimir Zapolskiy (2):
      drm/panel: visionox-r66451: Send the brightness value MSB first
      drm/panel: visionox-r66451: Wait longer after the panel reset

Vlastimil Babka (SUSE) (1):
      mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()

Wahid Khan (4):
      ntfs: check the file name against the key length of an index entry
      ntfs: do not read an index block outside $INDEX_ALLOCATION
      ntfs: open the index allocation before reading or writing an index block
      wifi: cfg80211: don't truncate the merged MBSSID profile length

Waiman Long (2):
      cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()
      cgroup/cpuset: Correctly set isolated_cpus when switching partition state

Wang Wensheng (1):
      printk_ringbuffer: Fix space_used() when blk_lpos->next overflows

Wei Wang (1):
      net: Make PSP skb extension survive packet scrubbing

Weijiang Zhou (1):
      dm-verity: don't restart or panic on errors during system shutdown

Weiming Shi (1):
      sctp: reset stored flag for each association

Wenbo Sun (2):
      af_unix: Inherit SO_INQ in unix_stream_connect()
      amt: use ipv6_hdr() in amt_mldv1_leave_handler()

Wentao Liang (1):
      gpio: keep the chip reference when deferred setup fails

Wenwen Fu (1):
      tracing: skip boot kprobe setup when no events were requested

Xia Yan (1):
      ipv6: fix cached route reuse for control messages

Xiang Mei (1):
      vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()

Xingyuan Mo (1):
      netfilter: nft_set_rbtree: check catchall_sync return before queue_done

Xu Rao (2):
      hwmon: (scmi) Enable temperature sensors using their sensor IDs
      usb: xhci: disable the correct slot on alloc_dev failure

Xu Yunxiang (1):
      bpf: Propagate scalar precision through stack arguments

Xuanqiang Luo (1):
      net/mlx5e: kTLS, Fix missing error unwind when enabling RX offload

Yang Xiuwei (3):
      io_uring: fail soft links on negative IOU_COMPLETE results
      io_uring/futex: fail soft links when cancelling a wait
      io_uring/rw: fail soft links on IOPOLL short or error IO

Yaohan Li (1):
      dm: avoid double-dropping the zone reset submission reference

Yaroslav Dudkov (1):
      ipv6: ignore link state in gateway check

Yehyeong Lee (5):
      wifi: nxpwifi: guard the 11ax response handlers against a detached command buffer
      wifi: nxpwifi: read the 11AX_CFG extension ID at the right offset
      wifi: nxpwifi: bound the TLV lengths in the 11AX_CFG response
      xen/pvcalls: unwind pvcalls_new_active_socket() step by step
      xen/pvcalls: destroy the per-socket workqueue on release

Yifan Zhang (5):
      Bluetooth: validate retained LE Create CIS command length
      Bluetooth: validate retained LE Set CIG Parameters command length
      ksmbd: require NUL-terminated EA names
      tracing/probes: bound symstr stores to reserved length
      smb: client: bound invalid NTLMSSP signature diagnostic

Yingjie Wang (4):
      tcp: free saved_syn after an RCU grace period
      ipv6: reject routes without an inet6_dev
      dm mpath: cap queue_if_no_path_timeout_secs
      dm thin: avoid wrapping no_space_timeout

Yizhou Zhao (3):
      9p: use fc->net_ns for network namespace in RDMA and socket transports
      net/9p/usbg: fix descriptor cleanup use-after-free
      net/9p/usbg: Fix use-after-free on usb9pfs_clear_tx

Yonghong Song (1):
      bpf: Rename bpf_call_summary::num_params to arg_slot_cnt

Yu Zhang (3):
      vhost-vdpa: drop the parent's vq callback before the call fd is released
      gpio: virtuser: remove the debugfs files before freeing the line data
      usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF

Yu-Hsiang Tseng (1):
      iio: acpi: Accept comma separated values in ROTM strings

YuanZhe Liu (4):
      net: usb: lan78xx: let unregister_netdev() stop phylink
      Bluetooth: btusb: fix use-after-free in force_poll_sync
      Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
      usb: usbtest: prevent divide by zero in simple_io() with zero length

Yuanfu Xie (2):
      9p: fall back to the normal open path for non-regular files
      9p: do not store the create fid on special files

Yuansheng Yang (1):
      KEYS: Protect pkey method checks against type removal

Yuho Choi (2):
      virtio_blk: Reset device on probe error paths after DRIVER_OK
      ptp: kvm: x86: Leak clock_pair page if changing its encryption fails

Yunye Zhao (1):
      virtio_blk: freeze the virtqueue layout at probe time

Yuqiang Sun (1):
      bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom

Zachary Huang (1):
      ASoC: es9356: fix the capture gain dB scale

Zhan Xusheng (1):
      erofs: reset buf->off in erofs_init_metabuf()

Zhang Qiao (1):
      sched_ext: Fix partial-SMT core counting in calc_shard_layout()

Zhao Feng (2):
      watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
      dm crypt: fix use of uninitialized percpu_counter in ctr error path

Zhao Gongyi (2):
      net: netns: fix INT_MAX nsid cleanup
      arm64: ptrace: don't warn on missing siginfo in a group-stop

Zhao Li (14):
      Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
      Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel
      wifi: mac80211_hwsim: ignore non-generic netlink releases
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

Zhuangzhuang Wang (1):
      locking/lockdep: Fix inverted "on"/"last" CPU label in lockdep_print_held_locks()

Zihan Xi (1):
      netfilter: nf_dup: preserve guard across NFQUEUE reinjection

Zijun Hu (1):
      Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path

Zixuan Chai (1):
      seg6: validate state in netfilter continuations

Zizhi Wo (1):
      block: partitions: reject GPT entries with starting_lba > ending_lba

guolingxing (2):
      btrfs: verity: propagate orphan insertion errors when enabling verity
      dm-pcache: do not advance dirty_tail after backing flush failure

liuyong (2):
      smb: client: compare owner and group SIDs using their encoded lengths
      smb: client: validate descriptor headers before query result allocation

shao.mingyin@zte.com.cn (2):
      dm log userspace: drop the device reference on error
      dm mpath: fix buffer overflow in parse_hw_handler()

sungbyeongchan (1):
      virtio_ring: use shadow flags when detaching split descriptors

wuyuehong (1):
      dm snapshot: fix discard_granularity unit in snapshot_io_hints

xietangxin (1):
      dm-crypt: reject integrity_key_size with non-authenc AEAD ciphers

