Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040532;
	b=r8C6h8Z3Pdb/Najbw/2F/JY/y6OrC/xM2Dr+vCCFxgkDyvfPXzlavITOofXRdmDg+F1G
	 XgGP00GGrkrYQ8Xb+crD73BMnDJsAdy7/F27+ZSEQ9KK4Zj5p8gAHSK0F/FTQ9Ddlu5aU
	 NBCMV48AySJEQ/n/qs/snyQ/PMwYZaO0jMmUbtlTkwR04YLjPQKOpywDIv/Lj7jHztdeo
	 HBfnluUM1RODtmdb+Z/0ztOM4zL1+xXT4dPTb4zrKbpEj62Bx1k28xN1eBUrK4XZJZSKh
	 vUdt9QIRVLQsMyMjGhl/xTLQq1xULK/xiGZNNfPD5Ckd8pEXh2SAOmq1FTuILXPHrcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6385gYr+dbXXneGvt47o5ScDd6wxX9O2/Gw8S2c3D/s=;
	b=PHOrsmt1JqJgQ+LLakP+6TsRh2FaGWIL6xNUvDgXoPcvgpU/BW3UslJSkUb3rg8I/1U6
	 Gk/zf0+IOr0Qq9yeliDZ0LXQzalD7uC/W9V3dgF9RGEvYMQn+ByPFUp5DAo5KUiohJviI
	 Gq0nBAVyaUamgGVqCFVHSyKlsHV9vzF8UBLs3iCGMBJrMJgmekAl9Uq599jGwebtJxREL
	 gTxzs+CRkUxmPZ3QX+rFfd0OlwGDA3rpvWSBpc0sHlXdYa2G1xTis4zBvfdlNF+FuqCuq
	 OAdSn/Ow7d38BevF+Ms+viPy5IWl/Rofl2g3ktFUTxZkgBEjPpjhYF5qac0eiuIkHzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1BqxlyiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F879606A31C;
	Mon, 30 Nov 2026 12:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1BqxlyiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA7D1F00896;
	Mon, 30 Nov 2026 12:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796040531;
	bh=6385gYr+dbXXneGvt47o5ScDd6wxX9O2/Gw8S2c3D/s=;
	h=From:To:Cc:Subject:Date;
	b=1BqxlyiDFLlKPJYKww2IVWH8/gEOqnkQcC9rJar+ehBVaXE/q8GS2S9c4UoIroOKo
	 7khW1diLCbHJgDlMv2wQWOsqZzZHFnyPAAX+0uULMyi97k6sbjIWR2JF/P0zhE+uWv
	 bHQqXOi/N7IZpn0x7+68LcnAqhoOpTw1vikCCSps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.12.120
Date: Mon, 30 Nov 2026 13:08:41 +0100
Message-ID: <2026113042-detector-uphill-9b57@gregkh>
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

I'm announcing the release of the 6.12.120 kernel.

All users of the 6.12 kernel series must upgrade.

The updated 6.12.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.12.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/admin-guide/kernel-parameters.txt                              |    5 
 Documentation/arch/arm64/silicon-errata.rst                                  |    4 
 Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml            |   17 
 Documentation/filesystems/mount_api.rst                                      |    1 
 Documentation/networking/rxrpc.rst                                           |    8 
 Documentation/networking/tls-offload.rst                                     |   16 
 Documentation/trace/kprobes.rst                                              |    2 
 Makefile                                                                     |    2 
 arch/arc/include/asm/cmpxchg.h                                               |    4 
 arch/arm64/Kconfig                                                           |   32 
 arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dts                   |    1 
 arch/arm64/boot/dts/qcom/x1e80100-asus-vivobook-s15.dts                      |    1 
 arch/arm64/boot/dts/qcom/x1e80100-crd.dts                                    |    1 
 arch/arm64/include/asm/suspend.h                                             |    2 
 arch/arm64/kernel/cpu_errata.c                                               |   20 
 arch/arm64/kernel/cpufeature.c                                               |    3 
 arch/arm64/kernel/ptrace.c                                                   |    8 
 arch/arm64/kernel/topology.c                                                 |    3 
 arch/arm64/mm/proc.S                                                         |    8 
 arch/arm64/net/bpf_jit_comp.c                                                |   32 
 arch/arm64/tools/cpucaps                                                     |    1 
 arch/hexagon/include/asm/cmpxchg.h                                           |    6 
 arch/loongarch/power/hibernate.c                                             |    6 
 arch/mips/Kconfig                                                            |    2 
 arch/mips/alchemy/common/prom.c                                              |   23 
 arch/mips/configs/ip30_defconfig                                             |    9 
 arch/mips/sibyte/sb1250/irq.c                                                |    3 
 arch/openrisc/include/asm/cmpxchg.h                                          |    2 
 arch/powerpc/include/asm/interrupt.h                                         |    5 
 arch/powerpc/kernel/watchdog.c                                               |    3 
 arch/riscv/boot/dts/starfive/jh7100-common.dtsi                              |   28 
 arch/riscv/boot/dts/starfive/jh7100.dtsi                                     |   67 +
 arch/riscv/boot/dts/starfive/jh7110-common.dtsi                              |   32 
 arch/riscv/boot/dts/starfive/jh7110-milkv-mars.dts                           |   21 
 arch/riscv/boot/dts/starfive/jh7110-pine64-star64.dts                        |   21 
 arch/riscv/boot/dts/starfive/jh7110-starfive-visionfive-2.dtsi               |   24 
 arch/riscv/boot/dts/starfive/jh7110.dtsi                                     |   67 +
 arch/x86/events/amd/uncore.c                                                 |    2 
 arch/x86/include/asm/cpuid.h                                                 |    1 
 arch/x86/kernel/cpu/resctrl/rdtgroup.c                                       |    2 
 arch/x86/kernel/fpu/xstate.c                                                 |    8 
 arch/x86/kernel/ldt.c                                                        |   12 
 arch/x86/kvm/x86.c                                                           |    4 
 block/blk-cgroup.c                                                           |   13 
 block/blk-iocost.c                                                           |    5 
 block/blk-iolatency.c                                                        |    3 
 block/blk-mq.c                                                               |   18 
 block/blk-sysfs.c                                                            |   24 
 block/blk-throttle.c                                                         |    3 
 block/genhd.c                                                                |   30 
 block/partitions/efi.c                                                       |    1 
 crypto/essiv.c                                                               |    2 
 drivers/accel/ivpu/ivpu_pm.c                                                 |    9 
 drivers/acpi/acpi_pcc.c                                                      |   13 
 drivers/acpi/apei/ghes.c                                                     |   41 
 drivers/acpi/glue.c                                                          |  132 +-
 drivers/acpi/power.c                                                         |   38 
 drivers/acpi/scan.c                                                          |  108 +
 drivers/ata/libata-core.c                                                    |    8 
 drivers/ata/libata-eh.c                                                      |   16 
 drivers/ata/libata-sata.c                                                    |    2 
 drivers/ata/libata-scsi.c                                                    |  178 +--
 drivers/base/power/runtime.c                                                 |    8 
 drivers/base/swnode.c                                                        |    7 
 drivers/block/null_blk/zoned.c                                               |   48 
 drivers/block/ublk_drv.c                                                     |   25 
 drivers/block/virtio_blk.c                                                   |   65 +
 drivers/block/zram/zram_drv.c                                                |  105 -
 drivers/bluetooth/btintel.c                                                  |   24 
 drivers/bluetooth/btmtk.c                                                    |   49 
 drivers/bluetooth/hci_qca.c                                                  |    5 
 drivers/char/tpm/eventlog/acpi.c                                             |    4 
 drivers/char/tpm/eventlog/tpm1.c                                             |    7 
 drivers/char/tpm/tpm2-sessions.c                                             |    4 
 drivers/comedi/drivers/addi_apci_1500.c                                      |    2 
 drivers/comedi/drivers/ni_660x.c                                             |    3 
 drivers/comedi/drivers/ni_tio.c                                              |    2 
 drivers/comedi/drivers/vmk80xx.c                                             |   25 
 drivers/cpufreq/acpi-cpufreq.c                                               |    9 
 drivers/cpufreq/cpufreq.c                                                    |   21 
 drivers/cpufreq/intel_pstate.c                                               |   14 
 drivers/crypto/caam/caampkc.c                                                |   75 -
 drivers/crypto/inside-secure/safexcel_hash.c                                 |    3 
 drivers/crypto/intel/qat/qat_common/adf_cfg.c                                |   49 
 drivers/cxl/core/cdat.c                                                      |    8 
 drivers/cxl/core/hdm.c                                                       |   23 
 drivers/cxl/core/port.c                                                      |   20 
 drivers/cxl/core/region.c                                                    |    6 
 drivers/dma/ste_dma40.c                                                      |  179 +++
 drivers/dma/ste_dma40_ll.c                                                   |    8 
 drivers/dma/ste_dma40_ll.h                                                   |    2 
 drivers/dma/xilinx/zynqmp_dma.c                                              |   19 
 drivers/dpll/dpll_core.c                                                     |    3 
 drivers/firmware/cirrus/cs_dsp.c                                             |    6 
 drivers/gpio/gpio-brcmstb.c                                                  |    1 
 drivers/gpio/gpio-mpc8xxx.c                                                  |   70 -
 drivers/gpio/gpio-omap.c                                                     |   13 
 drivers/gpio/gpio-rockchip.c                                                 |   15 
 drivers/gpio/gpio-sodaville.c                                                |    9 
 drivers/gpio/gpio-virtuser.c                                                 |   85 +
 drivers/gpio/gpiolib-of.h                                                    |    2 
 drivers/gpio/gpiolib.c                                                       |   11 
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c                                       |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                       |   10 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                                     |    4 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_trace.h                      |   56 -
 drivers/gpu/drm/amd/pm/swsmu/smu11/smu_v11_0.c                               |   20 
 drivers/gpu/drm/bridge/sii902x.c                                             |    8 
 drivers/gpu/drm/drm_connector.c                                              |    5 
 drivers/gpu/drm/i915/display/intel_psr.c                                     |   27 
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h                                 |    2 
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c                                        |   49 
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c                                        |   33 
 drivers/gpu/drm/nouveau/nouveau_drm.c                                        |    7 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c                             |   13 
 drivers/gpu/drm/nouveau/nvkm/subdev/devinit/gf100.c                          |   20 
 drivers/gpu/drm/panel/panel-visionox-r66451.c                                |    4 
 drivers/gpu/drm/panfrost/panfrost_drv.c                                      |   12 
 drivers/gpu/drm/panthor/panthor_gpu.c                                        |   61 -
 drivers/gpu/drm/xe/xe_pci.c                                                  |    3 
 drivers/gpu/drm/xe/xe_vm.c                                                   |    9 
 drivers/hwmon/aht10.c                                                        |    2 
 drivers/hwmon/max31760.c                                                     |   12 
 drivers/hwmon/pmbus/mp2975.c                                                 |  207 ++-
 drivers/hwmon/scmi-hwmon.c                                                   |   12 
 drivers/hwmon/sy7636a-hwmon.c                                                |    2 
 drivers/i3c/master/mipi-i3c-hci/dma.c                                        |   40 
 drivers/iio/accel/adxl380.c                                                  |   11 
 drivers/iio/accel/kxsd9.c                                                    |    2 
 drivers/iio/addac/ad74413r.c                                                 |    2 
 drivers/iio/afe/iio-rescale.c                                                |    3 
 drivers/iio/chemical/atlas-ezo-sensor.c                                      |    3 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c                       |   14 
 drivers/iio/dac/mcp4725.c                                                    |    2 
 drivers/iio/gyro/bmg160_core.c                                               |    2 
 drivers/iio/humidity/am2315.c                                                |   12 
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c                           |   24 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                                   |    2 
 drivers/iio/imu/kmx61.c                                                      |    2 
 drivers/iio/industrialio-acpi.c                                              |    9 
 drivers/iio/industrialio-trigger.c                                           |    4 
 drivers/iio/light/tsl2591.c                                                  |   32 
 drivers/iio/light/vcnl4035.c                                                 |    4 
 drivers/iio/magnetometer/mmc35240.c                                          |    3 
 drivers/iio/proximity/sx9310.c                                               |    2 
 drivers/iio/proximity/sx9324.c                                               |   13 
 drivers/iio/temperature/mlx90614.c                                           |    2 
 drivers/infiniband/core/rdma_core.c                                          |    2 
 drivers/infiniband/hw/mlx5/fs.c                                              |    3 
 drivers/infiniband/hw/mlx5/main.c                                            |   52 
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
 drivers/iommu/iommufd/device.c                                               |    8 
 drivers/irqchip/irq-mst-intc.c                                               |    3 
 drivers/irqchip/irq-sifive-plic.c                                            |    2 
 drivers/mailbox/arm_mhu_db.c                                                 |    1 
 drivers/mailbox/qcom-ipcc.c                                                  |    5 
 drivers/md/dm-cache-metadata.c                                               |    4 
 drivers/md/dm-cache-target.c                                                 |    1 
 drivers/md/dm-crypt.c                                                        |   22 
 drivers/md/dm-integrity.c                                                    |   30 
 drivers/md/dm-log-userspace-base.c                                           |    6 
 drivers/md/dm-mpath.c                                                        |    6 
 drivers/md/dm-raid.c                                                         |    5 
 drivers/md/dm-snap.c                                                         |   18 
 drivers/md/dm-sysfs.c                                                        |   17 
 drivers/md/dm-thin-metadata.c                                                |    5 
 drivers/md/dm-thin.c                                                         |    7 
 drivers/md/dm-verity-target.c                                                |   27 
 drivers/md/dm-zoned-reclaim.c                                                |   18 
 drivers/md/dm.c                                                              |   15 
 drivers/md/persistent-data/dm-btree-remove.c                                 |   13 
 drivers/md/persistent-data/dm-btree.c                                        |    8 
 drivers/md/persistent-data/dm-space-map-common.c                             |    9 
 drivers/media/rc/rc-main.c                                                   |  125 +-
 drivers/misc/bcm-vk/bcm_vk_sg.c                                              |   43 
 drivers/misc/fastrpc.c                                                       |  198 +--
 drivers/misc/ibmvmc.c                                                        |   16 
 drivers/misc/mei/vsc-tp.c                                                    |   15 
 drivers/misc/vmw_vmci/vmci_event.c                                           |    7 
 drivers/mmc/host/meson-gx-mmc.c                                              |   26 
 drivers/mmc/host/mmci.c                                                      |    4 
 drivers/mmc/host/sdhci-esdhc-imx.c                                           |   17 
 drivers/net/amt.c                                                            |   61 -
 drivers/net/bonding/bond_main.c                                              |   24 
 drivers/net/can/dev/skb.c                                                    |    6 
 drivers/net/dsa/b53/b53_common.c                                             |   69 +
 drivers/net/dsa/b53/b53_priv.h                                               |    1 
 drivers/net/dsa/b53/b53_regs.h                                               |   17 
 drivers/net/dsa/bcm_sf2.c                                                    |    5 
 drivers/net/dsa/microchip/ksz_common.c                                       |    1 
 drivers/net/dsa/mt7530.c                                                     |    6 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                                 |   13 
 drivers/net/ethernet/broadcom/bgmac-platform.c                               |    3 
 drivers/net/ethernet/broadcom/bgmac.c                                        |    8 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                    |   51 
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                                   |   13 
 drivers/net/ethernet/mediatek/mtk_ppe.c                                      |    5 
 drivers/net/ethernet/mediatek/mtk_wed.c                                      |   27 
 drivers/net/ethernet/mellanox/mlx5/core/en/params.c                          |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c                  |   45 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c                             |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                              |   19 
 drivers/net/ethernet/mellanox/mlx5/core/esw/bridge.c                         |   21 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c                   |   26 
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c                            |    3 
 drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c                          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/macsec_fs.c                      |   41 
 drivers/net/ethernet/mellanox/mlx5/core/main.c                               |    1 
 drivers/net/ethernet/meta/fbnic/fbnic_csr.h                                  |    4 
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c                                   |   16 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c                        |    6 
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c                           |   10 
 drivers/net/ethernet/microsoft/mana/mana_en.c                                |    7 
 drivers/net/ethernet/realtek/8139cp.c                                        |    8 
 drivers/net/ethernet/sfc/ptp.c                                               |  108 +
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c                               |    2 
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c                              |    2 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                                 |    6 
 drivers/net/ethernet/stmicro/stmmac/stmmac_ethtool.c                         |   11 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                            |   81 -
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c                              |   18 
 drivers/net/ethernet/ti/am65-cpts.c                                          |   67 -
 drivers/net/gtp.c                                                            |   22 
 drivers/net/hamradio/bpqether.c                                              |   62 -
 drivers/net/hyperv/rndis_filter.c                                            |    6 
 drivers/net/ipa/ipa_interrupt.c                                              |   12 
 drivers/net/ipvlan/ipvlan_core.c                                             |    6 
 drivers/net/ipvlan/ipvlan_l3s.c                                              |    6 
 drivers/net/macsec.c                                                         |   15 
 drivers/net/mctp/mctp-i3c.c                                                  |    3 
 drivers/net/phy/phy-c45.c                                                    |   46 
 drivers/net/ppp/ppp_generic.c                                                |   95 +
 drivers/net/ppp/pppoe.c                                                      |    1 
 drivers/net/team/team_core.c                                                 |   12 
 drivers/net/tun.c                                                            |   12 
 drivers/net/usb/cdc_ncm.c                                                    |    4 
 drivers/net/wireless/ath/ath10k/core.c                                       |    1 
 drivers/net/wireless/ath/ath10k/thermal.c                                    |    9 
 drivers/net/wireless/ath/ath10k/thermal.h                                    |    2 
 drivers/net/wireless/ath/ath11k/ahb.c                                        |    5 
 drivers/net/wireless/ath/ath12k/core.c                                       |    3 
 drivers/net/wireless/ath/ath12k/dp_tx.c                                      |    2 
 drivers/net/wireless/ath/ath12k/mac.c                                        |   12 
 drivers/net/wireless/ath/ath12k/mac.h                                        |    2 
 drivers/net/wireless/ath/ath9k/htc_drv_main.c                                |    8 
 drivers/net/wireless/mediatek/mt76/mt7921/init.c                             |   26 
 drivers/net/wireless/mediatek/mt76/mt7921/mac.c                              |    3 
 drivers/net/wireless/mediatek/mt76/mt7921/mcu.c                              |    7 
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c                              |    3 
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c                          |  298 +++--
 drivers/net/wireless/mediatek/mt76/mt7996/main.c                             |    5 
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c                              |   46 
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.h                              |   23 
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h                           |    1 
 drivers/net/wireless/mediatek/mt76/mt7996/regs.h                             |   28 
 drivers/net/wireless/realtek/rtl8xxxu/core.c                                 |  140 +-
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h                             |    2 
 drivers/nvme/host/core.c                                                     |    4 
 drivers/nvme/host/fc.c                                                       |    4 
 drivers/nvme/host/tcp.c                                                      |   57 -
 drivers/nvme/target/fc.c                                                     |    6 
 drivers/nvme/target/rdma.c                                                   |   57 -
 drivers/nvme/target/tcp.c                                                    |   39 
 drivers/pci/p2pdma.c                                                         |    8 
 drivers/phy/rockchip/phy-rockchip-naneng-combphy.c                           |  318 +++--
 drivers/phy/samsung/phy-exynos5-usbdrd.c                                     |   51 
 drivers/pinctrl/stm32/pinctrl-stm32.c                                        |   12 
 drivers/power/sequencing/pwrseq-qcom-wcn.c                                   |  103 +
 drivers/power/supply/88pm860x_battery.c                                      |    4 
 drivers/power/supply/ab8500_btemp.c                                          |    2 
 drivers/power/supply/charger-manager.c                                       |    2 
 drivers/power/supply/da9030_battery.c                                        |    4 
 drivers/power/supply/max8925_power.c                                         |    2 
 drivers/power/supply/qcom_battmgr.c                                          |    2 
 drivers/power/supply/qcom_smbx.c                                             |   13 
 drivers/ptp/ptp_clock.c                                                      |    5 
 drivers/ptp/ptp_kvm_x86.c                                                    |    7 
 drivers/ptp/ptp_private.h                                                    |    7 
 drivers/ptp/ptp_sysfs.c                                                      |   18 
 drivers/ptp/ptp_vclock.c                                                     |  121 +-
 drivers/regulator/Kconfig                                                    |    1 
 drivers/regulator/qcom_spmi-regulator.c                                      |   35 
 drivers/s390/block/dasd_eckd.c                                               |    3 
 drivers/s390/block/dasd_ioctl.c                                              |    4 
 drivers/s390/crypto/zcrypt_error.h                                           |   28 
 drivers/s390/crypto/zcrypt_msgtype50.c                                       |   95 +
 drivers/s390/crypto/zcrypt_msgtype6.c                                        |  202 ++-
 drivers/s390/crypto/zcrypt_msgtype6.h                                        |    4 
 drivers/s390/net/ism_drv.c                                                   |    3 
 drivers/scsi/aha1542.c                                                       |    2 
 drivers/scsi/aic7xxx/aic7xxx_core.c                                          |    2 
 drivers/scsi/scsi_debug.c                                                    |   78 +
 drivers/spi/spi-cadence-quadspi.c                                            |    4 
 drivers/spi/spi-pic32-sqi.c                                                  |    3 
 drivers/spi/spi.c                                                            |   40 
 drivers/staging/media/atomisp/pci/sh_css_param_dvs.c                         |   11 
 drivers/staging/media/atomisp/pci/sh_css_param_shading.c                     |    4 
 drivers/staging/media/atomisp/pci/sh_css_params.c                            |   35 
 drivers/target/target_core_pr.c                                              |    9 
 drivers/tty/serial/8250/8250_lpss.c                                          |    3 
 drivers/tty/serial/rda-uart.c                                                |    2 
 drivers/tty/serial/samsung_tty.c                                             |    8 
 drivers/tty/serial/sh-sci.c                                                  |    8 
 drivers/tty/tty_io.c                                                         |    3 
 drivers/tty/vt/keyboard.c                                                    |    6 
 drivers/tty/vt/vt.c                                                          |    2 
 drivers/usb/class/cdc-acm.c                                                  |   18 
 drivers/usb/dwc3/core.h                                                      |    4 
 drivers/usb/dwc3/dwc3-xilinx.c                                               |   24 
 drivers/usb/dwc3/ep0.c                                                       |    2 
 drivers/usb/dwc3/gadget.c                                                    |  160 +-
 drivers/usb/gadget/function/f_mass_storage.c                                 |    8 
 drivers/usb/gadget/function/f_midi.c                                         |    4 
 drivers/usb/gadget/function/f_ncm.c                                          |    7 
 drivers/usb/gadget/function/storage_common.c                                 |    7 
 drivers/usb/gadget/function/storage_common.h                                 |    3 
 drivers/usb/gadget/function/u_serial.c                                       |  170 ++-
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
 drivers/usb/typec/ucsi/ucsi.c                                                |   10 
 drivers/vdpa/mlx5/net/mlx5_vnet.c                                            |   10 
 drivers/vdpa/vdpa.c                                                          |    7 
 drivers/vdpa/vdpa_sim/vdpa_sim.c                                             |    7 
 drivers/vfio/pci/vfio_pci_intrs.c                                            |    9 
 drivers/vhost/scsi.c                                                         |   42 
 drivers/vhost/test.c                                                         |    4 
 drivers/vhost/vdpa.c                                                         |   95 +
 drivers/vhost/vhost.c                                                        |    3 
 drivers/virtio/virtio_balloon.c                                              |    3 
 drivers/virtio/virtio_pci_common.c                                           |    2 
 drivers/w1/masters/ds2482.c                                                  |   36 
 drivers/w1/slaves/w1_ds2805.c                                                |    8 
 drivers/w1/slaves/w1_ds28e04.c                                               |   18 
 drivers/w1/slaves/w1_therm.c                                                 |   37 
 drivers/w1/w1.c                                                              |   21 
 drivers/w1/w1_int.c                                                          |    8 
 drivers/w1/w1_netlink.c                                                      |    8 
 drivers/xen/gntdev.c                                                         |    8 
 drivers/xen/grant-table.c                                                    |   37 
 drivers/xen/privcmd.c                                                        |   15 
 drivers/xen/pvcalls-back.c                                                   |   26 
 fs/9p/v9fs.c                                                                 |  556 +++++-----
 fs/9p/v9fs.h                                                                 |    7 
 fs/9p/vfs_dir.c                                                              |    6 
 fs/9p/vfs_inode.c                                                            |   10 
 fs/9p/vfs_inode_dotl.c                                                       |   36 
 fs/9p/vfs_super.c                                                            |  130 +-
 fs/adfs/dir_fplus.c                                                          |    2 
 fs/afs/rxrpc.c                                                               |    8 
 fs/aio.c                                                                     |    7 
 fs/backing-file.c                                                            |    7 
 fs/btrfs/fiemap.c                                                            |    3 
 fs/btrfs/scrub.c                                                             |    8 
 fs/btrfs/verity.c                                                            |    2 
 fs/btrfs/volumes.c                                                           |   37 
 fs/btrfs/zoned.c                                                             |   38 
 fs/ceph/addr.c                                                               |   12 
 fs/coda/file.c                                                               |    3 
 fs/coredump.c                                                                |    5 
 fs/dlm/config.c                                                              |    9 
 fs/dlm/member.c                                                              |   17 
 fs/eventpoll.c                                                               |   11 
 fs/exfat/fatent.c                                                            |   20 
 fs/ext2/dir.c                                                                |    3 
 fs/fs-writeback.c                                                            |   97 -
 fs/fuse/file.c                                                               |    2 
 fs/inode.c                                                                   |    3 
 fs/isofs/util.c                                                              |    8 
 fs/kernfs/dir.c                                                              |   38 
 fs/nfs/dir.c                                                                 |    4 
 fs/nfs/inode.c                                                               |   11 
 fs/nfs/nfs4proc.c                                                            |    5 
 fs/nfs/pnfs.c                                                                |    2 
 fs/ntfs3/index.c                                                             |   10 
 fs/overlayfs/namei.c                                                         |   13 
 fs/overlayfs/overlayfs.h                                                     |   11 
 fs/overlayfs/ovl_entry.h                                                     |    2 
 fs/overlayfs/params.c                                                        |   48 
 fs/overlayfs/super.c                                                         |   35 
 fs/overlayfs/util.c                                                          |   12 
 fs/proc/base.c                                                               |   10 
 fs/proc/proc_sysctl.c                                                        |    5 
 fs/read_write.c                                                              |   14 
 fs/smb/client/cifsacl.c                                                      |    5 
 fs/smb/client/cifsfs.c                                                       |   13 
 fs/smb/client/cifsglob.h                                                     |    1 
 fs/smb/client/cifsproto.h                                                    |    1 
 fs/smb/client/connect.c                                                      |    6 
 fs/smb/client/dfs.c                                                          |    2 
 fs/smb/client/file.c                                                         |   94 +
 fs/smb/client/sess.c                                                         |    4 
 fs/smb/client/smb2ops.c                                                      |    6 
 fs/smb/client/smb2pdu.c                                                      |   12 
 fs/smb/server/mgmt/share_config.c                                            |   43 
 fs/smb/server/mgmt/share_config.h                                            |    2 
 fs/smb/server/smb2pdu.c                                                      |  219 ++-
 fs/smb/server/transport_tcp.c                                                |    7 
 fs/smb/server/vfs_cache.c                                                    |   16 
 fs/splice.c                                                                  |   11 
 fs/stat.c                                                                    |    6 
 fs/udf/super.c                                                               |   19 
 fs/userfaultfd.c                                                             |   22 
 fs/xfs/xfs_aops.c                                                            |    2 
 fs/xfs/xfs_file.c                                                            |    2 
 fs/xfs/xfs_inode.c                                                           |    3 
 fs/xfs/xfs_iomap.c                                                           |   20 
 fs/xfs/xfs_iomap.h                                                           |    3 
 fs/xfs/xfs_pnfs.c                                                            |    9 
 include/acpi/acpi_bus.h                                                      |    1 
 include/linux/blk-mq.h                                                       |    3 
 include/linux/bpf.h                                                          |   14 
 include/linux/can/dev.h                                                      |    2 
 include/linux/can/skb.h                                                      |    4 
 include/linux/cpufreq.h                                                      |    5 
 include/linux/fs.h                                                           |    8 
 include/linux/fs_parser.h                                                    |    2 
 include/linux/idr.h                                                          |   17 
 include/linux/irqbypass.h                                                    |   35 
 include/linux/key.h                                                          |    3 
 include/linux/mlx5/driver.h                                                  |    8 
 include/linux/mmzone.h                                                       |    3 
 include/linux/netdevice.h                                                    |    5 
 include/linux/netdevice_xmit.h                                               |    3 
 include/linux/perf_event.h                                                   |    6 
 include/linux/ppp_channel.h                                                  |    1 
 include/linux/sched.h                                                        |   16 
 include/linux/stat.h                                                         |    3 
 include/linux/tcp.h                                                          |    3 
 include/linux/uio.h                                                          |    8 
 include/media/rc-map.h                                                       |    2 
 include/net/9p/client.h                                                      |  100 +
 include/net/9p/transport.h                                                   |    9 
 include/net/af_rxrpc.h                                                       |    5 
 include/net/bluetooth/hci_core.h                                             |   15 
 include/net/dst_metadata.h                                                   |    2 
 include/net/gro.h                                                            |    8 
 include/net/gso.h                                                            |    2 
 include/net/inet_connection_sock.h                                           |    2 
 include/net/netfilter/nf_conntrack_helper.h                                  |    1 
 include/net/netfilter/nf_dup_netdev.h                                        |    2 
 include/net/netfilter/nf_recursion.h                                         |   42 
 include/net/netns/netfilter.h                                                |    1 
 include/net/route.h                                                          |    7 
 include/net/rps.h                                                            |   24 
 include/net/sock.h                                                           |   24 
 include/net/tcp.h                                                            |    9 
 include/net/tcp_ao.h                                                         |    3 
 include/net/xsk_buff_pool.h                                                  |    3 
 include/sound/hda_codec.h                                                    |    6 
 include/trace/events/huge_memory.h                                           |    6 
 include/trace/events/oom.h                                                   |    8 
 include/trace/events/rxrpc.h                                                 |    2 
 include/uapi/linux/io_uring.h                                                |    2 
 include/uapi/linux/mdio.h                                                    |   13 
 init/do_mounts_rd.c                                                          |    5 
 io_uring/futex.c                                                             |    1 
 io_uring/io-wq.c                                                             |   44 
 io_uring/io_uring.c                                                          |   39 
 io_uring/io_uring.h                                                          |    1 
 io_uring/kbuf.c                                                              |    1 
 io_uring/napi.c                                                              |   31 
 io_uring/rsrc.c                                                              |   25 
 io_uring/rw.c                                                                |    4 
 io_uring/timeout.c                                                           |    3 
 kernel/bpf/arena.c                                                           |   10 
 kernel/bpf/arraymap.c                                                        |    2 
 kernel/bpf/cgroup.c                                                          |   28 
 kernel/bpf/core.c                                                            |   10 
 kernel/bpf/cpumap.c                                                          |   30 
 kernel/bpf/devmap.c                                                          |    1 
 kernel/bpf/hashtab.c                                                         |   23 
 kernel/bpf/helpers.c                                                         |   11 
 kernel/bpf/stackmap.c                                                        |  102 -
 kernel/bpf/syscall.c                                                         |   19 
 kernel/bpf/trampoline.c                                                      |   19 
 kernel/bpf/verifier.c                                                        |  173 ++-
 kernel/cgroup/cpuset-internal.h                                              |    5 
 kernel/cgroup/cpuset.c                                                       |   27 
 kernel/dma/direct.c                                                          |   21 
 kernel/events/core.c                                                         |  213 ++-
 kernel/locking/osq_lock.c                                                    |   62 -
 kernel/printk/internal.h                                                     |    2 
 kernel/printk/nbcon.c                                                        |   26 
 kernel/printk/printk.c                                                       |   52 
 kernel/sched/deadline.c                                                      |   89 +
 kernel/sched/fair.c                                                          |    9 
 kernel/sched/idle.c                                                          |   16 
 kernel/sched/pelt.c                                                          |    2 
 kernel/sched/sched.h                                                         |   31 
 kernel/sched/syscalls.c                                                      |   42 
 kernel/sched/topology.c                                                      |   16 
 kernel/time/timekeeping.c                                                    |    8 
 kernel/trace/bpf_trace.c                                                     |   13 
 kernel/trace/trace_eprobe.c                                                  |   83 -
 kernel/trace/trace_fprobe.c                                                  |    8 
 kernel/trace/trace_kprobe.c                                                  |   11 
 kernel/trace/trace_probe.c                                                   |   12 
 kernel/trace/trace_probe_tmpl.h                                              |   14 
 kernel/trace/trace_uprobe.c                                                  |    8 
 kernel/tsacct.c                                                              |   10 
 lib/bootconfig.c                                                             |    7 
 lib/iov_iter.c                                                               |    6 
 lib/seq_buf.c                                                                |    2 
 lib/test_sysctl.c                                                            |    2 
 mm/gup.c                                                                     |   17 
 mm/internal.h                                                                |   11 
 mm/khugepaged.c                                                              |   14 
 mm/ksm.c                                                                     |    4 
 mm/memory_hotplug.c                                                          |   44 
 mm/mempolicy.c                                                               |    4 
 mm/page_alloc.c                                                              |   44 
 net/9p/client.c                                                              |  154 --
 net/9p/mod.c                                                                 |    2 
 net/9p/protocol.c                                                            |   12 
 net/9p/trans_fd.c                                                            |  194 ---
 net/9p/trans_rdma.c                                                          |  133 --
 net/9p/trans_usbg.c                                                          |   14 
 net/9p/trans_virtio.c                                                        |    8 
 net/9p/trans_xen.c                                                           |    4 
 net/ax25/ax25_in.c                                                           |   30 
 net/ax25/ax25_std_in.c                                                       |   23 
 net/batman-adv/bat_iv_ogm.c                                                  |    2 
 net/bluetooth/hci_conn.c                                                     |   23 
 net/bluetooth/hci_core.c                                                     |   54 
 net/bluetooth/hci_event.c                                                    |   68 +
 net/bluetooth/hci_sync.c                                                     |  122 +-
 net/bluetooth/l2cap_core.c                                                   |    5 
 net/bluetooth/l2cap_sock.c                                                   |    3 
 net/bluetooth/mgmt.c                                                         |   45 
 net/bridge/br_arp_nd_proxy.c                                                 |    6 
 net/bridge/br_if.c                                                           |    6 
 net/bridge/netfilter/nf_conntrack_bridge.c                                   |    2 
 net/core/dev.c                                                               |   12 
 net/core/filter.c                                                            |  143 ++
 net/core/gro.c                                                               |   11 
 net/core/lwt_bpf.c                                                           |   60 +
 net/core/netdev-genl.c                                                       |    6 
 net/core/skbuff.c                                                            |   18 
 net/core/sock_reuseport.c                                                    |   26 
 net/dccp/ipv4.c                                                              |    3 
 net/dccp/ipv6.c                                                              |    9 
 net/ipv4/fib_trie.c                                                          |   14 
 net/ipv4/fou_core.c                                                          |   31 
 net/ipv4/igmp.c                                                              |    2 
 net/ipv4/inet_connection_sock.c                                              |   93 +
 net/ipv4/inet_hashtables.c                                                   |   19 
 net/ipv4/inet_timewait_sock.c                                                |    6 
 net/ipv4/ip_fragment.c                                                       |    4 
 net/ipv4/ip_input.c                                                          |    2 
 net/ipv4/ip_output.c                                                         |    8 
 net/ipv4/ip_tunnel.c                                                         |    6 
 net/ipv4/netfilter/arp_tables.c                                              |    5 
 net/ipv4/netfilter/ip_tables.c                                               |    5 
 net/ipv4/netfilter/nf_reject_ipv4.c                                          |   12 
 net/ipv4/route.c                                                             |   31 
 net/ipv4/syncookies.c                                                        |   12 
 net/ipv4/tcp.c                                                               |    5 
 net/ipv4/tcp_fastopen.c                                                      |    2 
 net/ipv4/tcp_input.c                                                         |   19 
 net/ipv4/tcp_ipv4.c                                                          |   27 
 net/ipv4/tcp_metrics.c                                                       |    3 
 net/ipv4/tcp_minisocks.c                                                     |    2 
 net/ipv4/udp.c                                                               |    7 
 net/ipv4/udp_offload.c                                                       |    9 
 net/ipv4/xfrm4_input.c                                                       |    2 
 net/ipv4/xfrm4_protocol.c                                                    |    2 
 net/ipv6/calipso.c                                                           |   12 
 net/ipv6/exthdrs.c                                                           |    5 
 net/ipv6/exthdrs_core.c                                                      |    7 
 net/ipv6/icmp.c                                                              |    7 
 net/ipv6/ip6_fib.c                                                           |   50 
 net/ipv6/ip6_output.c                                                        |   13 
 net/ipv6/ip6mr.c                                                             |   43 
 net/ipv6/mip6.c                                                              |    9 
 net/ipv6/netfilter/ip6_tables.c                                              |    5 
 net/ipv6/netfilter/nf_reject_ipv6.c                                          |   13 
 net/ipv6/route.c                                                             |   10 
 net/ipv6/seg6_iptunnel.c                                                     |   46 
 net/ipv6/seg6_local.c                                                        |  124 +-
 net/ipv6/sit.c                                                               |    2 
 net/ipv6/tcp_ipv6.c                                                          |   17 
 net/ipv6/udp.c                                                               |    5 
 net/iucv/af_iucv.c                                                           |    9 
 net/mac80211/airtime.c                                                       |    2 
 net/mac80211/ibss.c                                                          |   25 
 net/mac80211/ieee80211_i.h                                                   |    4 
 net/mac80211/link.c                                                          |   13 
 net/mac80211/mlme.c                                                          |   12 
 net/mac80211/ocb.c                                                           |   21 
 net/mac80211/rate.c                                                          |    1 
 net/mac80211/rx.c                                                            |    7 
 net/mac80211/s1g.c                                                           |    8 
 net/mac80211/tx.c                                                            |    6 
 net/mctp/af_mctp.c                                                           |    2 
 net/mptcp/options.c                                                          |   12 
 net/netfilter/core.c                                                         |   17 
 net/netfilter/ipvs/ip_vs_app.c                                               |    2 
 net/netfilter/ipvs/ip_vs_core.c                                              |   12 
 net/netfilter/nf_conntrack_helper.c                                          |   20 
 net/netfilter/nf_conntrack_sip.c                                             |    4 
 net/netfilter/nf_dup_netdev.c                                                |   18 
 net/netfilter/nf_flow_table_core.c                                           |    1 
 net/netfilter/nf_flow_table_ip.c                                             |    2 
 net/netfilter/nf_nat_masquerade.c                                            |    4 
 net/netfilter/nf_tables_api.c                                                |   21 
 net/netfilter/nf_tables_offload.c                                            |    3 
 net/netfilter/nfnetlink_hook.c                                               |   20 
 net/netfilter/nft_ct.c                                                       |  119 +-
 net/netfilter/nft_fwd_netdev.c                                               |   28 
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
 net/rxrpc/rxperf.c                                                           |   32 
 net/rxrpc/sendmsg.c                                                          |   44 
 net/sched/act_ife.c                                                          |   13 
 net/sched/sch_teql.c                                                         |    9 
 net/sctp/sm_make_chunk.c                                                     |   45 
 net/sctp/sm_statefuns.c                                                      |   16 
 net/sctp/socket.c                                                            |    4 
 net/sctp/stream.c                                                            |    2 
 net/sctp/stream_interleave.c                                                 |   38 
 net/smc/af_smc.c                                                             |   10 
 net/smc/smc.h                                                                |    1 
 net/smc/smc_close.c                                                          |   14 
 net/smc/smc_core.c                                                           |    8 
 net/smc/smc_diag.c                                                           |   12 
 net/smc/smc_sysctl.c                                                         |    6 
 net/socket.c                                                                 |   11 
 net/sunrpc/clnt.c                                                            |    6 
 net/sunrpc/rpc_pipe.c                                                        |    1 
 net/sunrpc/xprtsock.c                                                        |    2 
 net/tipc/bearer.c                                                            |   33 
 net/tls/tls_device.c                                                         |   24 
 net/tls/tls_sw.c                                                             |   25 
 net/unix/garbage.c                                                           |    3 
 net/vmw_vsock/af_vsock.c                                                     |    3 
 net/vmw_vsock/virtio_transport.c                                             |   16 
 net/wireless/nl80211.c                                                       |    9 
 net/wireless/scan.c                                                          |    3 
 net/wireless/util.c                                                          |    6 
 net/xdp/xsk.c                                                                |    5 
 net/xdp/xsk_buff_pool.c                                                      |   43 
 net/xfrm/xfrm_replay.c                                                       |    6 
 security/keys/key.c                                                          |   10 
 security/keys/keyctl.c                                                       |    2 
 security/keys/keyring.c                                                      |   25 
 security/keys/request_key.c                                                  |   14 
 sound/core/memalloc.c                                                        |    2 
 sound/drivers/aloop.c                                                        |   23 
 sound/drivers/pcmtest.c                                                      |   66 -
 sound/hda/hdac_controller.c                                                  |   10 
 sound/pci/Kconfig                                                            |    1 
 sound/pci/hda/cs35l56_hda.c                                                  |    2 
 sound/pci/hda/hda_codec.c                                                    |    1 
 sound/pci/hda/hda_jack.c                                                     |   79 -
 sound/pci/hda/hda_jack.h                                                     |    1 
 sound/pci/hda/patch_realtek.c                                                |   52 
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c                                |   16 
 sound/soc/codecs/aw88399.c                                                   |   13 
 sound/soc/codecs/aw88399.h                                                   |    5 
 sound/soc/codecs/max98090.c                                                  |   22 
 sound/soc/codecs/rt1015.c                                                    |   81 +
 sound/soc/codecs/rt5645.c                                                    |    7 
 sound/soc/codecs/sta32x.c                                                    |  101 +
 sound/soc/codecs/wcd939x.c                                                   |   10 
 sound/soc/codecs/wcd939x.h                                                   |    1 
 sound/soc/codecs/wm_adsp.c                                                   |   10 
 sound/soc/mediatek/mt8188/mt8188-audsys-clk.c                                |   12 
 sound/soc/meson/axg-fifo.c                                                   |   28 
 sound/soc/soc-core.c                                                         |   16 
 sound/soc/sof/amd/Kconfig                                                    |    6 
 sound/soc/sof/amd/acp-dsp-offset.h                                           |   10 
 sound/soc/sof/amd/acp.c                                                      |  141 ++
 sound/soc/sof/amd/acp.h                                                      |    5 
 sound/soc/sof/amd/pci-acp70.c                                                |    7 
 sound/soc/sof/intel/hda-codec.c                                              |    4 
 sound/soc/sof/ipc4-topology.c                                                |    2 
 sound/usb/caiaq/device.c                                                     |   11 
 sound/usb/misc/ua101.c                                                       |   29 
 sound/usb/mixer.c                                                            |   23 
 sound/usb/mixer.h                                                            |    2 
 sound/usb/pcm.c                                                              |    6 
 tools/bootconfig/test-bootconfig.sh                                          |   18 
 tools/include/nolibc/types.h                                                 |    6 
 tools/perf/builtin-lock.c                                                    |   61 -
 tools/perf/tests/pe-file-parsing.c                                           |    2 
 tools/perf/util/disasm.c                                                     |    4 
 tools/perf/util/evlist.c                                                     |    6 
 tools/perf/util/evsel.c                                                      |   61 +
 tools/perf/util/evsel.h                                                      |    1 
 tools/perf/util/symbol.c                                                     |    9 
 tools/testing/cxl/test/cxl.c                                                 |    6 
 tools/testing/selftests/bpf/prog_tests/kfunc_dynptr_param.c                  |    2 
 tools/testing/selftests/cgroup/test_cpuset_prs.sh                            |    1 
 tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc       |    4 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc       |    2 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_syntax_errors.tc         |    2 
 tools/testing/selftests/net/packetdrill/tcp_bidir_fast_retransmit_nosack.pkt |   42 
 tools/testing/selftests/proc/proc-pid-vm.c                                   |    2 
 tools/testing/shared/linux/cleanup.h                                         |    2 
 virt/kvm/eventfd.c                                                           |    7 
 virt/lib/irqbypass.c                                                         |   44 
 729 files changed, 10813 insertions(+), 5004 deletions(-)

Aaditya Kansal (1):
      ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server

Aamir Ahmed (1):
      wifi: mt76: mt7996: validate TLV length in mt7996_mcu_ie_countdown()

Abbott Liu (1):
      initrd: flush deferred fput() before mounting root

Abel Vesa (3):
      arm64: dts: qcom: x1-crd: Mark the EC reset gpio as reserved
      arm64: dts: qcom: x1e78100-t14s: Mark the EC reset gpio as reserved
      arm64: dts: qcom: x1-asus-vivobook-s15: Mark the EC reset gpio as reserved

Adrian Ambrozewicz (1):
      gpiolib: clear the event clock flags when a line is released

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

Alexander Duyck (2):
      fbnic: Wait for the outbound flush to complete on mailbox teardown
      net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist

Alexander Goodkind (1):
      net: ethernet: mediatek: preserve sibling PPE bindings

Alexander Sarmanow (1):
      iio: light: vcnl4035: Fix reversed ALS mode bit

Alexandr (1):
      ALSA: hda/realtek: Enable mute and mic-mute LEDs on HP ENVY 17-cr0xxx

Alexandra Winter (1):
      s390/ism: Zerorize dmb at allocation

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
      bpf: Adjust pc-relative insn copied into its own patch
      bpf: Fix overflow of jump offset in may_goto expansion
      bpf: Don't converge a loop on an iterator that was created anew
      bpf: Don't let an extension reach further into the context than its target

Alison Schofield (2):
      cxl/hdm: Restore commit_end when decoder enumeration fails
      cxl/port: Bound switch decoder target array access by nr_targets

Amir Goldstein (1):
      ovl: report the requested redirect_dir mode in conflicting options

Anandu Padinhare (1):
      net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path

Andrea Amer (1):
      iio: afe: rescale: expose offset if rescaler or source has one

Andrea Mayer (1):
      seg6: fix transport header for inner IPv4 with IP options

Andrea Parri (4):
      iov_iter: take an unsigned long segment count in import_iovec()
      sched/deadline: Fix spurious -EPERM for migration-disabled tasks
      sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE
      sched/core: Fix cpuset_mutex double unlock in __sched_setscheduler()

Andrei Vagin (2):
      x86/fpu: Fix potential underflow in xstate_calculate_size()
      proc: report SIGEV_NONE in /proc/pid/timers if target task has died

Andrey Misiurov (3):
      xen/gntdev: fix deadlock between map ioctl and mmap
      sctp: fix ASCONF address change on single-homed hosts
      smb: client: fix OOB write when compounding SMB2_IOCTL with encryption

Anfernee Cao (1):
      mmc: mmci: fix DMA channel leak when mmc_add_host() fails

Anil Kaushik (1):
      netlink: Do not call the unbind callback with the table locked

Anup Vishwakarma (2):
      mailbox: qcom-ipcc: Remove redundant mbox_controller_unregister() on probe failure
      mailbox: arm_mhu_db: Remove redundant mbox_controller_unregister() on probe failure

Arnav Kapoor (2):
      iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes
      iio: proximity: sx9324: fix out-of-bounds read of scan period table

Arvind Yadav (1):
      drm/xe: Rebind BOs evicted before the first LR queue

Avi Weiss (16):
      gpio: omap: Propagate runtime PM failures in probe and request
      block: report the correct discard alignment in sysfs
      net: skbuff: reject zero MPLS TTL before decrementing
      NFSv4.1: retain MDS I/O until both thresholds are met
      NFS: honor UTIME_NOW atime with explicit mtime
      NFS: update ctime for atime-only UTIME_NOW requests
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

Baek Kyu, Kim (2):
      gpiolib: Propagate emulated drive errors when setting arrays
      iio: dac: mcp4725: Update the cached DAC value only on success

Baochen Qiang (1):
      wifi: ath12k: fix truncated TX buffer DMA address in MSDU ext descriptor

Baokun Li (1):
      writeback: use a per-sb counter to drain inode wb switches at umount

Baoli Zhang (1):
      ASoC: SOF: ipc4-topology: Fix pin format leak in process widget setup

Bart Van Assche (1):
      mctp i3c: Fix locking in an error path

Bartosz Golaszewski (5):
      gpio: mpc8xxx: use a helper variable to store the address of pdev->dev
      power: sequencing: qcom-wcn: improve support for wcn6855
      software node: only let the owner release a managed node
      gpio: sodaville: fix use-after-free bug when registering the irqchip
      gpio: virtuser: fix interrupt leak and UAF

Bas Nieuwenhuizen (1):
      drm/amdgpu: Check cs flags.

Beata Michalska (1):
      arm64: errata: Add Cortex-A715/A720 AMU core counter workaround

Benjamin Segall (1):
      perf: Fix racy update of cpc->hrtimer_interval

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

Billy Tsai (1):
      dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs

Binbin Deng (3):
      Bluetooth: hci_core: Initialize IRK before publication
      Bluetooth: hci_core: Initialize link key before publication
      Bluetooth: hci_core: Initialize LTK before publication

Bjorn Helgaas (1):
      nvme: fix various comment typos

Breno Leitao (1):
      net: ena: Keep the RX buffer mapped if skb allocation fails

Brian Ellis (1):
      usb: gadget: u_serial: fix NULL deref in gs_close() after failed open

Bryam Vargas (1):
      net/iucv: take a private, writable frame before rewriting it in place

Catherine L (1):
      Bluetooth: btintel: fix buffer over-read in fw payload

Cen Zhang (6):
      Bluetooth: hci_sync: Copy the LE accept list under hdev->lock
      Bluetooth: hci_sync: Protect resolving-list lookups
      Bluetooth: hci_core: Keep link-key filtering inside RCU
      Bluetooth: hci_sync: Copy the resolving-list IRK under RCU
      Bluetooth: hci_core: Initialize advertising RPA work only once
      ALSA: aloop: Keep shared timer callbacks alive through close

Cen Zhang (Microsoft) (2):
      ipv6: fix fib6 walker UAF on NLM_F_REPLACE
      netfilter: xt_recent: do not call remove_proc_entry() under recent_lock

Changyul Lee (2):
      net/mlx5: macsec: Don't remove fs_id when adding a rule fails
      iio: trigger: free the trigger ID after device_del()

Chase Hiltz (1):
      ipv4: route: don't blackhole in-use routes when retiring fnhe routes

Chaz Bailey (1):
      usb: typec: nb7vpq904m: Set client data in probe to avoid crash on remove

Chen Cheng (2):
      dm snapshot: split discards on chunk boundaries
      dm snapshot: fix discard writing into the next COW chunk

Cheng Yongkang (5):
      io_uring/timeout: don't rearm a multishot timeout on cancel
      io_uring/rsrc: keep the old file when a file update fails
      net: bridge: disable MRP ports before the FDB flush in del_nbp()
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

Chris Lu (3):
      Bluetooth: btmtk: drop zero-length ISO packets from endpoint padding
      Bluetooth: btmtk: bound the ISO payload length by the controller's MTU
      Bluetooth: btmtk: derive the firmware ISO setting from MTK_ISO_THRESHOLD

Chris Mason (16):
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
      net: skbuff: uncharge trimmed zerocopy frags on error
      tcp: Drop any segments if DEFER_CONNECT is set.
      backing-file: pass RWF_NOAPPEND to synchronous writes
      vt: serialise the producers of the flip buffer

Christian Aurich Zanettini Martins (1):
      nvme-tcp: fix use-after-free in nvme_tcp_free_ctrl()

Christian Brauner (2):
      coredump: prevent TIF_NOTIFY_SIGNAL from interrupting coredumps
      aio: don't let exit_aio() return before complete() is done

Christian Loehle (2):
      cpufreq: Serialize global boost updates
      cpufreq: Preserve global boost state on failed updates

Chuck Lever (1):
      tls: Honor O_NONBLOCK in tls_sw_splice_read()

Cinq Prairie (1):
      io_uring/napi: don't end the single NAPI busy poll early on need_resched()

Colton Pawielski (1):
      net: 8139cp: keep Rx masked while NAPI is scheduled

Cosmin Ratiu (2):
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
      xfs: refuse a pNFS LAYOUTCOMMIT of a range without blocks

Daniel Borkmann (1):
      bpf: Rebase the exception callback subprog when dead subprogs are removed

Daniel Gomez (1):
      radix-tree: add missing cleanup.h

Daniel Machon (2):
      net: lan966x: don't free XDP buffers in fdma tx clear with budget 0
      net: sparx5/lan969x: release the in-flight slot of a stale TX skb

Danish Khateeb (1):
      tools/nolibc: fix FD_SET(), FD_CLR() and FD_ISSET() on 64-bit

Daniël Trujillo (1):
      ipv4: fib_trie: prevent speculative out-of-bounds child access

Dave Hansen (1):
      x86/mm: Ensure write visibility during LDT installation

Dave Jiang (1):
      ACPI: APEI: GHES: Validate memory error section length before payload access

David Carlier (1):
      tracing/eprobe: Install the trigger for every instance that enables the eprobe

David Howells (3):
      rxrpc: Fix lack of short-send handling in rxrpc_kernel_send_data()
      rxrpc: Fix aborting in rxperf test server
      rxrpc: Fix sendmsg length

David Laight (1):
      net/9p: Replace strlen() strcpy() pair with strscpy()

Davidlohr Bueso (2):
      cxl/test: Map mock device nodes to an online node
      mctp: accept MSG_CMSG_COMPAT in recvmsg

Deepanshu Kartikey (1):
      batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Denis V. Lunev (1):
      ovl: release the upperdir/workdir in-use locks before the umount sync

Devin Wittmayer (1):
      wifi: mt76: take rcu_read_lock in the USB/SDIO tx completion path

Dheeraj Kumar Srivastava (1):
      iommu/amd: Clear amd_iommu_snp_en if snp_rmptable_init() fails

Dmitry Baryshkov (2):
      regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI
      drm/msm/a5xx: don't read the GPMU registers on GPUs without a GPMU

Dmitry Morgun (1):
      fs/ntfs3: check return values in indx_delete_entry()

Dmitry Torokhov (2):
      Input: destroy force-feedback device on input unregistration
      gpiolib: of: return -ENOENT from of_gpio_count() stub

Donggeun Yoo (1):
      iommufd: Keep reserved IOVA ranges when a replace within one IOAS fails

Eduardo Mucelli Rezende Oliveira (1):
      bootconfig: Trim unquoted values at end of file

Edward Adam Davis (1):
      dm cache: reject kcopyd client destory if it setup failed

Eric Biggers (1):
      tpm: Check return value of crypto_kpp_set_secret()

Eric Dumazet (21):
      tcp: do not let tcp_collapse() drive sk_forward_alloc negative
      soreuseport: annotate data-races around reuse->socks[] and num_socks
      inet: reduce inet_csk_clone_lock() indent level
      inet: consolidate inet_csk_clone_lock()
      tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()
      tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
      tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND
      calipso: do not charge request socket options to the listener
      bonding: fix slave_cnt leak on XDP enslave failure
      fou: gue: check IP version of held packets for direct IP encapsulation
      net: rfs: add sock_rps_delete_flow() helper
      tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF
      udp: do not use a cross-family sk_rx_dst in early demux
      net: gro: compare skb->protocol in gro_list_prepare()
      nsh: limit recursion in nsh_gso_segment()
      sit: charge ip_tunnel_prl_entry allocations to memcg
      tcp: use the echoed source route in cookie_v4_check()
      ip6mr: clear skb->cb[] in reg_vif_xmit()
      ppp: linearize and segment bridged packets when required
      tun: clear stale skb->protocol of NAPI frags skbs
      net: gro: do not undo remote checksum offload on merged packets

Eric Sandeen (4):
      fs/fs_parse: add back fsparam_u32hex
      net/9p: move structures and macros to header files
      9p: create a v9fs_context structure to hold parsed options
      9p: convert to the new mount API

Erni Sri Satya Vennela (1):
      hv_netvsc: Stop PPI parsing on invalid metadata

Fabricio Akio (1):
      power: supply: qcom_smbx: set the charge enable after software control

Felix Fietkau (3):
      wifi: mt76: mt7996: enable the SKU power limit table
      wifi: mt76: mt7996: fix the hw-queues debugfs queue requests
      wifi: mt76: mt7921: fix of_node reference leaks in regd update

Felix Radensky (1):
      hwmon: (pmbus/mp2975) Get vout fault limits dynamically

Feng Ning (1):
      staging: media: atomisp: use array3_size() for overflow-safe allocation

Fernando Fernandez Mancera (3):
      net/smc: fix limit_smc_hs sysctl on big-endian architecture
      netfilter: nft_reject: prevent unbounded recursion in output hooks
      netfilter: x_tables: check target name before accessing verdict

Filipe Manana (2):
      btrfs: fix fiemap merging compressed extents
      btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing

Filippo Falezza (1):
      wifi: ath10k: Stop unanswered temperature reads

Florian Fainelli (5):
      net: dsa: b53: Enable IGMP and MLD control packet CPU copies
      net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
      net: dsa: b53: restore the NSP IMP port 2 Gbps mode
      MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
      MIPS: SB1250: Validate and update IRQ affinity

Florian Westphal (2):
      netfilter: nft_ct: expectation timeouts are passed in milliseconds
      netfilter: nat: zero newrange before filling it in

Frederic Konrad (1):
      spi: cadence-quadspi: Fix race between DMA completion and transfer start

Fredric Cover (1):
      smb: client: fix out-of-bounds read in dfs_parse_target_referral()

Furong Xu (1):
      net: stmmac: Set dma_sync_size to zero for discarded frames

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

Greg Kroah-Hartman (2):
      mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()
      Linux 6.12.120

Gregory Price (Meta) (3):
      mm/mmzone: read the zoneref slot once in zonelist_zone()
      mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()
      mm/page_alloc: detect zonelist rebuilds from memory hot-add

Guanghui Yang (1):
      btrfs: roll back sprout setup after device add failure

Guanglei Zhu (1):
      tpm: eventlog: check the payload size before reading tag events

Guangshuo Li (4):
      gpio: mpc8xxx: Fix potential use-after-free of IRQ domain
      gpio: brcmstb: fix UAF after IRQ domain setup failure
      misc: bcm-vk: fix DMA allocation memory leak
      iio: accel: kxsd9: Fix potential use-after-free on removal

Guillaume Nault (2):
      ipv4: Convert ip_route_input_noref() to dscp_t.
      tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.

Guixin Liu (3):
      nvme-tcp: Validate the queue state under the queue lock in the address attribute
      cxl/cdat: Fix uninitialized stack use in bandwidth gathering
      cxl/region: Unregister the pmem region when the bridge is unbound

Guixiong Wei (1):
      KEYS: do not let an unmatched key decide the search result

Guodong Xu (1):
      riscv: dts: starfive: jh7110-common: revised device node

Hakan Abay (1):
      ACPI: PM: Add unused power resource quirk for Casper Excalibur G900

Hal Feng (1):
      riscv: dts: starfive: Correct pwm nodes

Hamza Mahfooz (1):
      net: mana: report RX checksum offload for IPv6

Hao Sun (2):
      bpf: Fix uninit read for non-fetch atomics on partially spilled slots
      bpf: Fix uninit read for helper mem args on partially spilled slots

Haobin Wu (1):
      9p: skip intermediate directory entry name copy in p9dirent_read()

Harald Freudenberger (2):
      s390/zcrypt: Make apfs a real unsigned int field
      s390/zcrypt: Fix and improve zcrypt reply message verification checks

Henry Hu (1):
      ksmbd: fix iface_list use-after-free during server reset

Henry Martin (1):
      sctp: fix skb_over_panic when adding addresses with a pending delete of another family

Hongjian Dai (1):
      spi: pic32-sqi: fail transfer when the BD ring is exhausted

Hui Peng (2):
      udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
      USB: serial: garmin_gps: validate packet data length in nat_receive()

Hui Su (3):
      sched/pelt: Fix u32 truncation of the PELT period count
      sched/topology: Balance cluster static-key updates
      perf evsel: Restrict incremental open error unwind

Hungyu Lin (5):
      isofs: handle Rock Ridge long-form dates before 1900
      vfs: preserve subsecond timestamps at filesystem time limits
      coda: honor the append state of each write
      tsacct: Keep task begin times stable across suspend
      timekeeping: Read getboottime64() offsets under the sequence counter

HyeongJun An (1):
      fs/adfs: bound directory entry name length in adfs_fplus_getnext()

Hyunwoo Kim (1):
      tcp: fix NULL pointer dereference when restarting a Fast Open listener

Ian Ray (1):
      mmc: sdhci-esdhc-imx: map unsupported driver type to Type B

Ian Rogers (2):
      perf evsel: Clamp sample_id size for ksymbol, bpf, and text_poke events
      perf lock contention: Filter events before creating lock_stat

Igor Pylypiv (1):
      ata: libata-sata: allow re-enabling NCQ with the same queue_depth

Igor Velkov (4):
      mmc: meson-gx: report busy from DAT0 alone
      mmc: meson-gx: honour the busy timeout for R1b commands
      mmc: meson-gx: report the longest busy wait the controller can do
      mmc: meson-gx: name the limit of the CMD_CFG timeout field

Imre Kaloz (2):
      scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts
      MIPS: SGI-IP30: fix the defconfig defaults for the Bridge PROM and RTC

Ismail Tarim (1):
      Bluetooth: btmtk: fix error handling in btmtk_usb_isointf_init()

Iustin Stolniceanu (1):
      net: phy: c45: select BASE-T1 type for the forced speed

Ivan Vecera (1):
      dpll: notify about a reference sync pair only if it was added

Jacob Moroni (1):
      RDMA/core: Clear driver_udata before destroying objects in rdma_core

Jaewon Jung (1):
      selftests/ftrace: Add missing spaces after ! in probe syntax tests

Jakub Kicinski (1):
      eth: bnxt: don't leak buffers when XDP agg buffer allocation fails

Jamal Hadi Salim (3):
      net/sched: sch_teql: reject qdiscs from another network namespace
      net/sched: act_ife: encode configured zero metadata values
      net/sched: act_ife: require a full Ethernet header on egress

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

Jarkko Sakkinen (2):
      KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
      KEYS: Verify the key identity in __key_unlink_begin

Jay Vadayath (1):
      dm-raid: bound array_position before indexing failed_devices

Jean-Baptiste Maneyrol (1):
      iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change

Jean-Paul Sergent (1):
      net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Jeff Layton (2):
      statx: don't leak STATX_ATTR_CHANGE_MONOTONIC in stx_attributes_mask
      nfs: fix utimensat() for atime with delegated timestamps

Jens Axboe (2):
      io_uring: enable toggle of iowait usage when waiting on CQEs
      net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

Jerome Brunet (1):
      ASoC: meson: axg-fifo: request the irq with the clock enabled

Jerome Marchand (1):
      bpf: Specify access type of bpf_sysctl_get_name args

Jerome Mohm (1):
      vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore

Jesse Zhang (2):
      drm/amdkfd: skip GPUs without a VM when checkpointing the BO mappings
      drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()

Jia Jia (3):
      scsi: target: Validate REGISTER AND MOVE TransportID length
      vhost-scsi: preserve event ordering
      vhost-scsi: do not relock event vq mutex on send_evt fallback

Jiabin Deng (1):
      net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported

Jiahao Xu (1):
      net: usb: cdc_ncm: don't underflow the NDP room check

Jiale Yao (4):
      wifi: ath12k: avoid IDR mutation during pending mgmt TX cleanup
      misc: ibmvmc: initialize HMC state before device registration
      iio: gyro: bmg160: reject duplicate event disable
      iio: imu: kmx61: reject duplicate event disable

Jianping Li (1):
      misc: fastrpc: Allocate entire reserved memory for Audio PD in probe

Jingbo Xu (1):
      fuse: don't bump attr_version for async direct read completion

Jiri Olsa (2):
      bpf: Avoid changing callchain in bpf_get_stack_pe
      bpf: Avoid changing callchain in bpf_get_stackid_pe

Jiri Slaby (SUSE) (1):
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
      wifi: nl80211: reject zero RNR/MBSSID elements

Johannes Thumshirn (2):
      btrfs: zoned: only change active zone counter on successful (de)activation
      btrfs: zoned: don't wait for ordered extents in do_zone_finish()

Johannes Weiner (1):
      mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES

John Ogness (1):
      printk: Avoid multiple unregistration in unregister_console_locked()

Joonhoe Kim (2):
      ASoC: codecs: wcd939x: read the SoundWire port switches per channel
      usb: typec: mux: fsa4480: Keep the USB 2.0 switch on in DP-only modes

Jose Fernandez (Anthropic) (1):
      bpf: Fix jited line info off by the CFI preamble

Josef Bacik (42):
      bpf: Clamp the trace length in __bpf_get_stack() again
      ext2: only flush DIRSYNC directories on every change
      nvmet-tcp: ask for the TLS record type on every receive
      nvmet-tcp: limit the connections accepted per work run
      mm/userfaultfd: wake all waiters on unregister
      bpf: Use the frame mem type in devmap egress XDP
      bpf: Don't hand out a linked element as extra element
      bpf: Keep a program until its bpf_wq callback has ended
      bpf: Count sleepable callbacks as sleepable map users
      bpf: Assume no bounds for buffers behind a tail call
      bpf: Assume no bounds for a writable tp with tail calls
      bpf, cpumap: Hold the device of frames in the queue
      bpf: Let bpf_dynptr_write() mark a global function
      bpf: Don't take a dynptr argument for a local dynptr
      bpf: Follow the head if an skb is written from a slice
      block: don't enter reclaim under rq_qos_mutex
      blk-mq: don't trust the cookie in blk_mq_poll()
      mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone
      mm/memory_hotplug: resize zones under their seqlock
      mm/page_alloc: keep the pagesets of an empty zone
      comedi: addi_apci_1500: fix clearing of the gate enable
      comedi: ni_660x: don't poll without a DMA channel
      comedi: ni_tio: Fix overflow of the clock period
      comedi: vmk80xx: report failed transfers of the K8061
      iio: accel: adxl380: don't stay in standby on -EINVAL
      iio: addac: ad74413r: fix the values of set_multiple
      iio: hid-sensors: fix a division by zero
      iio: sx9310: use the data of the I2C table
      misc: vmw_vmci: wait for callbacks in event unsubscribe
      serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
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

Joshua Murphy (1):
      net/9p/fd: support ipv6 for trans=tcp

Jouni Högander (1):
      drm/i915/psr: Disable linked plane sel fetch as well

Ju Nan (1):
      pinctrl: stm32: Fix the unit of the hwspinlock timeout

Jude Gyimah (1):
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

KP Singh (1):
      bpf: Reject NULL data/sig in bpf_verify_pkcs7_signature

Kalpesh Solanki (1):
      tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK

Karl Mehltretter (1):
      iio: trigger: Return an error when the trigger has no free irq

Karol Wachowski (1):
      accel/ivpu: Defer recovery until probe completes

Kavitha Daula (1):
      xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()

Kees Cook (1):
      seq_buf: Do not print an empty line from an overflowed seq_buf_do_printk()

Kevin Dewald (4):
      Bluetooth: hci_event: Clear explicit connect state on LE connection
      Bluetooth: MGMT: Clear disabled connection parameters when loading none
      Bluetooth: MGMT: Fix discovery stuck after a failed Stop Discovery
      Bluetooth: hci_event: Fix LE link drop on remote features command status

Kim Wooseok (2):
      wifi: rtl8xxxu: unwind incomplete receive startup
      wifi: rtl8xxxu: preserve RX requests across recoverable transfer errors

Kirtikumar Anandrao Ramchandani (1):
      dm: Reject table setup after queue or disk teardown

Konrad Dybcio (1):
      power: sequencing: qcom-wcn: fix bluetooth-wifi copypasta for WCN6855

Krittikun Wongnin (1):
      ACPI: PM: Add Acer Aspire A515-53G to dmi_leave_unused_power_resources_on[]

Krystian Kaniewski (1):
      usb: gadget: u_serial: pin ports while TTYs are installed

Kumar Kartikeya Dwivedi (1):
      bpf: Check fastcall stack contract once for all stack accesses

Kuniyuki Iwashima (5):
      ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
      af_unix: Remove gc_in_progress check in unix_peek_fpl().
      tcp: Do not allow buggy transitions between ehash and lhash2.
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

Lachlan Hodges (1):
      wifi: mac80211: don't seed an S1G sta's last_rate

Lance Yang (1):
      mm/ksm: fix userfaultfd protection during merge and unmerge

Laveesh Bansal (1):
      netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()

Leon Romanovsky (1):
      PCI/P2PDMA: Do not tear down the allocate attribute on registration failure

Li RongQing (3):
      team: fix promisc/allmulti leak in team_port_add error path
      ublk: use global index for reported zones
      cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

Li Youhong (1):
      dm-raid: fix use-after-free in raid_dtr()

LiangCheng Wang (1):
      ASoC: max98090: keep the MIC boost across mic input power-up

Linfeng Sun (7):
      vdpa_sim: serialize IOTLB updates with dataplane access
      vdpa: invalidate DMA mappings before releasing memory
      vhost: reject invalid IOTLB update permissions
      vhost-scsi: validate event queue descriptor direction
      vhost-scsi: reject delayed virtqueue setup
      vhost: reject backend enable without a kick file
      vhost-vdpa: initialize state before publishing cdev

Linus Walleij (3):
      dmaengine: ste_dma40: Fix cyclic transfer residue
      dmaengine: ste_dma40: Recover coalesced cyclic callbacks
      dmaengine: ste_dma40: Preserve the LCPA I/O address space

Long Li (1):
      xfs: only assert new size for datafork during truncate extents

Lorenzo Bianconi (6):
      net: stmmac: drop split frames on AF_XDP zero-copy RX
      net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
      net: stmmac: fix TX coalesce race and div-by-zero in XDP/legacy path
      net: stmmac: set real_num_tx_queues to max(offset + count)
      net: stmmac: align real_num_tx_queues to mqprio configuration
      netfilter: flowtable: reset transport header after nf_flow_encap_pop()

Luiz Augusto von Dentz (1):
      Bluetooth: Fix not updating of hdev->commands[] after reset

Luiz Capitulino (Red Hat) (1):
      powerpc/watchdog: disable watchdog when watchdog_thresh=0

Mahanta Jambigi (1):
      net/smc: fix lgr/lnk lifetime vs diag reader race

Maksim Krasutski (1):
      ALSA: hda/realtek: Fix mute LEDs on HP ENVY 17-cr1xxx

Mani Tofigh (3):
      eventpoll: wake the next waiter when a woken waiter is killed
      blk-mq: take quiesce_lock when removing a queue from the tag set
      nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Manuel Ebner (1):
      docs, kprobes: Fix bracket

Maoxia (1):
      virtio_pci: add missing newline to the pmcsr error message

Marco Giunta (1):
      ASoC: aw88399: skip BSTS check when boost converter is bypassed

Marek Szyprowski (1):
      dma-direct: Restore arch_dma_alloc() for the DMA_ATTR_NO_KERNEL_MAPPING case

Mario Limonciello (1):
      drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence

Mark Bloch (1):
      net/mlx5: Lag, free steering resources on LAG destroy failure

Mark Brown (1):
      arm64: suspend: Save POR_EL0 over suspend

Mark Korenberg (1):
      ublk: publish a new device by its id only once it is set up

Masami Hiramatsu (Google) (5):
      tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
      tracing/eprobe: Disallow attaching eprobes to fprobe events
      tracing/probes: Check enabled and busy state before unlinking sibling probes
      tracing/probes: Fix user-space dereference string array store type
      tracing/probes: Reject array count on non-dereference string sources

Matthew Whitehead (1):
      scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Matthew Wood (1):
      bpf, arm64: Fix racy plt target update in bpf_arch_text_poke()

Matthias Dittrich (1):
      ACPI: PM: Add quirk for Acer Swift 3 SF314-56G (MX250)

Max Kellermann (1):
      fs/read_write: make default_llseek() killable

Maximilian Czirr (1):
      iio: hid-sensor: Fix scale for magnetic north heading

Mehmet Fide (3):
      wifi: ath9k_htc: start ANI when an AP interface begins to beacon
      wifi: mac80211: abort chanswitch when leaving an IBSS
      wifi: ath9k_htc: do not start ANI before the first channel is set

Melissa Wen (1):
      drm/amd/display: declare amdgpu_dm_atomic_state_template as an event class

Miaoqing Pan (1):
      wifi: ath11k: fix NULL dereference in ahb remove when QMI init incomplete

Michail Andreas Michalopoulos (1):
      netfilter: flowtable: extend ct timeout of offloaded GRE flows

Michal Wilczynski (1):
      drm/imagination: Align rogue_fwif_hwrtdata to 64 bytes

Michał Kopeć (1):
      ALSA: hda/core: Stop capability walk on empty capability header

Mike Rapoport (Microsoft) (1):
      LoongArch: Restore KFENCE pages through DMW on resume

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

Mingbing Zhai (1):
      virtio_balloon: initialize wakeup_lock before virtqueues are set up

Munique Feitoza (1):
      drm/nouveau: Fix CE channel creation on pre-Kepler GPUs

Myeonghun Pak (2):
      serial: sh-sci: Unregister UART on sysfs setup failure
      ASoC: rt5645: Shut down the button timer on removal

Naman Gulati (1):
      netdev-genl: ignore NETDEV_UNREGISTER rebroadcasts

Namhyung Kim (2):
      perf symbol: Fix symbol loading from libbfd
      perf symbol: Add missing symsrc__destroy() for libbfd

Namjae Jeon (4):
      ksmbd: disconnect on invalid encryption transform flags
      ksmbd: cache the resolved share path for durable reconnects
      ksmbd: fix durable reconnects for root shares
      ksmbd: return complete and aligned stream information

Nguyen Dinh Phi (1):
      vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT

Nicolas Frattaroli (1):
      drm/panthor: Revisit reqs_lock handling in flush/reset paths

Nicolin Chen (1):
      iommu/arm-smmu-v3: Don't rb_erase() a never-inserted stream node

Nikhil Gautam (1):
      iio: atlas-ezo: Fix humidity channel read support

Niklas Cassel (14):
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

Nikola Z. Ivanov (1):
      team: Add matching error label for failed action

Ofri Zangi (1):
      tls: fix async encryption race on weakly ordered architectures

Olivier Kaloudoff (1):
      usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)

Omar Ramadan (1):
      amt: tear down every amt device on an unregistering lower

Or Har-Toov (1):
      net/mlx5e: Add missing Ethernet multicast octets to vport_rx_bytes sum

Pablo Mazzini (1):
      hwmon: (sy7636a) fix negative temperatures

Pablo Neira Ayuso (4):
      netfilter: nft_ct: move custom expectation support to helper
      netfilter: nft_fwd_netdev: add device and headroom validate with neigh forwarding
      netfilter: nf_dup_netdev: add nf_dev_xmit_recursion*() helpers and use them
      netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload

Pauli Virtanen (1):
      Bluetooth: hci_sync: fix mesh adv timeout units

Paulo Alcantara (5):
      smb: client: reclaim credits for decrypted reads with no matching mid
      smb: client: don't block dying tasks waiting for writeback on close
      smb: client: don't block dying tasks waiting for writeback on fsync
      smb: client: flush deferred handles of other names before a hard link open
      smb: client: issue writes from a worker if the task is dying

Pengpeng Hou (6):
      irqchip/sifive-plic: Avoid signed shift in interrupt enable mask
      drm/bridge: sii902x: validate I2S data lane values
      ASoC: sta32x: make power restoration transactional
      phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures
      ASoC: rt1015: make control calibration failures observable
      irqchip/mst-intc: Validate the DT interrupt range

Peter Zijlstra (10):
      sched/deadline: Fix dl_server time accounting
      sched/deadline: Fix dl_server stop condition
      sched: Provide idle_rq() helper
      locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
      locking/osq: Fix unlink queue corruption
      perf/core: Simplify the perf_pmu_register() error path
      perf/core: Simplify perf_pmu_register()
      perf/core: Merge struct pmu::pmu_disable_count into struct perf_cpu_pmu_context::pmu_disable_count
      perf/core: Add this_cpc() helper
      perf/core: Detach 'struct perf_cpu_pmu_context' and 'struct pmu' lifetimes

Petr Mladek (1):
      printk: Allow to use the printk kthread immediately even for 1st nbcon

Phat Dinh (1):
      perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit

Phil Sutter (1):
      netfilter: nfnetlink: Fix for interrupted hook dumps

Pierre Barre (1):
      9p: fix access mode flags being ORed instead of replaced

Pooyan Azad (1):
      zram: fix short reads from block_state

Prathamesh Deshpande (1):
      net/mlx5e: IPoIB, Fix QPN lookup race

Puranjay Mohan (1):
      bpf: Look at frame 0 when telling async callback entries apart

Qihang (1):
      xen/privcmd: fix double free when an irqfd is shut down twice

Qing Ming (1):
      dlm: validate node weights before building member array

Qingfang Deng (1):
      tcp: initialize send sequence numbers before deferring TFO

Quanye Yang (1):
      RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq

Radhey Shyam Pandey (1):
      usb: dwc3: xilinx: fix system suspend and resume PHY handling

Rafael J. Wysocki (7):
      ACPI: glue: Reduce debug noise from acpi_device_notify()
      ACPI: glue: Rework the success message in acpi_device_notify()
      ACPI: glue: Carry out companion lookup under bus_type_sem
      ACPI: glue: Rearrange acpi_bind_one() to avoid breakage
      PM: runtime: Update last_busy in rpm_resume() for active devices
      cpufreq: intel_pstate: Clear last written P-state value on suspend
      cpufreq: Cache post-resolution target frequency in __resolve_freq()

Richard Fitzgerald (3):
      firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
      ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()
      ALSA: hda: cs35l56: Stop cs_dsp before calling cs_dsp_power_down()

Ridong Chen (1):
      cgroup/cpuset: Don't revive invalid partition without active CPU on hotplug

Rishabh Jain (1):
      usb: pci-quirks: always assert xHCI OS ownership

Rishikesh Jethwani (2):
      tls: keep TX and RX hardware offload on the same device
      tls: only install push_pending_record for a TX context

Roman Demidov (1):
      drm/msm/a6xx: check pm_runtime_resume_and_get during resume

Rosen Penev (3):
      spi: acpi: only look up the IRQ of confirmed SPI devices
      drm/nouveau/fifo: map Kepler video engine contexts non-privileged
      MIPS: Avoid dead code/data elimination when using recordmcount

Runyu Xiao (1):
      mei: vsc-tp: initialize IRQ state before requesting interrupt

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

Sasha Levin (7):
      Revert "drm/nouveau/devinit/gf100-: try to avoid double-running vbios scripts"
      ALSA: memalloc: Free the new pages when WC DMA mapping fails
      ACPI: scan: Print the offline failure message in acpi_bus_offline()
      ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()
      locking/atomic: arc, hexagon, openrisc: Define arch_cmpxchg_local()
      selftests/proc: proc-pid-vm: fix unused variable warning on non-x86
      9p: fix memory leak in v9fs_init_fs_context error path

Sean Christopherson (2):
      irqbypass: Take ownership of producer/consumer token tracking
      x86/cpuid: Mark CPUID function 0x23 as being indexed

Sean Young (2):
      media: rc: Replace open coded krealloc() for keymap
      media: rc: Add missing locking for keymap

Sebastian Andrzej Siewior (1):
      netfilter: nf_dup_netdev: Move the recursion counter struct netdev_xmit

Sergei Nizovtsev (1):
      ALSA: caiaq: Kill EP1 URB before unregistering the input device

Sergii Ushakov (1):
      virtio-blk: clamp max_segments to virtqueue ring size

Serhat Kumral (1):
      RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler

Shakeel Butt (1):
      kernfs: don't repeat or skip an entry when readdir resumes

Shao Mingyin (2):
      virtio-blk: Fix zone append sector reporting in batched completion
      ata: libata-scsi: set the field pointer when rejecting CDL

Shashank Mohan Jain (1):
      iio: magnetometer: mmc35240: leave cache-only mode before the cache sync

Shawn Lin (1):
      phy: rockchip: naneng-combphy: Fix TX detect RX termination errata

Shen Lichuan (1):
      power: supply: Correct multiple typos in comments

Shuai Zhang (2):
      Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping
      power: sequencing: qcom-wcn: increase WCN7850 power-up delay

Shubham Antil (1):
      xfrm: zero-initialise km_event in the replay-notify path

Shuran Liu (1):
      bpf: Fix verifier assumptions of bpf_d_path's output buffer

Siddharth Chintamaneni (2):
      io_uring/kbuf: initialize arg->out_len from arg->max_len in io_buffers_select()
      fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Sinan Polat (1):
      dm-integrity: don't recalculate with HMAC because of a dirty bitmap

Sinan Turunc (1):
      ALSA: ua101: Bound packet copies by the PCM buffer size

Sonali Pradhan (1):
      usb: gadget: f_midi: fix UAF race during IN request handling

Srinivas Pandruvada (1):
      iio: hid-sensors: fix fractional part for unit exponents -7 and -8

Stanislav Aleksandrov (3):
      hwmon: (max31760) Fix the local temperature limit registers
      hwmon: (max31760) Leave standby mode at probe
      hwmon: (max31760) Report 0 RPM before the first fan speed measurement

Stefan Haberland (2):
      s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
      s390/dasd: Don't trust userspace-supplied result field in format check

Stefano Garzarella (1):
      9p: fix privport option setting wrong RDMA field

Steven Rostedt (1):
      tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc

Sudeep Holla (2):
      ACPI: PCC: Free channel on OpRegion deactivation
      hwmon: (scmi) Check channel config allocation

Takashi Iwai (5):
      ALSA: usb-audio: Fix UAC2 mixer unit request handling
      ALSA: pcmtest: Fix leak at probe error
      ALSA: aloop: Avoid a bad mixure of guard() and goto
      ALSA: hda: Use linked list for jack table
      tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path

Tal Zussman (1):
      ceph: wait for pending fscache write in write_folio_nounlock()

Tao Gong (1):
      net: dsa: mt7530: trap frames to conduit in MFC on EN7581 and AN7583

Tapio Reijonen (1):
      net: dsa: microchip: initialize the IRQ access mutex

Tengda Wu (1):
      perf llvm: Fix memory leak of args->fileloc in symbol__disassemble_llvm()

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

Tyler Baker (1):
      ASoC: soc-core: copy the DAI link names into the card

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

Vijendar Mukunda (8):
      ASoC: SOF: amd: remove else condition in resume sequence
      ASoC: SOF: amd: add ACP7.1 platform support
      ASoC: SOF: amd: enable ACP_PME_EN register for ACP7.0 & ACP7.1 platforms
      ASoC: SOF: amd: enable soundwire host wake irq mask
      ASoC: SOF: amd: add soundwire wake irq handling
      ASoC: SOF: amd: guard adata->sdw dereferences with NULL check in IRQ handler
      ASoC: SOF: amd: fix amd_sof_acp_remove() teardown ordering
      ASoC: SOF: amd: fix amd_sof_acp_probe() error unwind ordering

Viktor Menshin (1):
      ALSA: hda/realtek: Fix hiss/crackle on Lenovo Xiaoxin 14 GT (17aa:3912)

Vinay Belgaumkar (1):
      drm/xe: Toggle the D3Cold enable flag at runtime resume

Viresh Kumar (2):
      cpufreq: staticize cpufreq_boost_trigger_state()
      cpufreq: Force sync policy boost with global boost on sysfs update

Vlad Poenaru (1):
      bnxt_en: Don't keep MSI-X vectors added before FW reserves them

Vladimir Zapolskiy (2):
      drm/panel: visionox-r66451: Send the brightness value MSB first
      drm/panel: visionox-r66451: Wait longer after the panel reset

Wahid Khan (1):
      wifi: cfg80211: don't truncate the merged MBSSID profile length

Waiman Long (2):
      cgroup/cpuset: Do housekeeping check before converting invalid partition to valid
      cgroup/cpuset: Prevent recursive call of remote_cpus_update() via update_cpumasks_hier()

Weijiang Zhou (1):
      dm-verity: don't restart or panic on errors during system shutdown

Weiming Shi (2):
      netfilter: nft_fwd_netdev: use recursion counter in neigh egress path
      sctp: reset stored flag for each association

Wenbo Sun (1):
      amt: use ipv6_hdr() in amt_mldv1_leave_handler()

Wenwen Fu (1):
      tracing: skip boot kprobe setup when no events were requested

Woojin Ji (1):
      bpf: Zero-extend the index in inlined bpf_get_func_arg()

Xia Yan (1):
      ipv6: fix cached route reuse for control messages

Xiang Mei (1):
      vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()

Xu Rao (1):
      usb: xhci: disable the correct slot on alloc_dev failure

Yang Xiuwei (3):
      io_uring: fail soft links on negative IOU_COMPLETE results
      io_uring/futex: fail soft links when cancelling a wait
      io_uring/rw: fail soft links on IOPOLL short or error IO

Yao Zi (1):
      phy: rockchip: naneng-combphy: Add SoC prefix to register definitions

Yaohan Li (1):
      dm: avoid double-dropping the zone reset submission reference

Yaroslav Dudkov (1):
      ipv6: ignore link state in gateway check

Yehyeong Lee (2):
      xen/pvcalls: unwind pvcalls_new_active_socket() step by step
      xen/pvcalls: destroy the per-socket workqueue on release

Yibo Tan (1):
      sysctl: unregister tables before freeing bitmap

Yifan Zhang (5):
      Bluetooth: validate retained LE Create CIS command length
      Bluetooth: validate retained LE Set CIG Parameters command length
      ksmbd: require NUL-terminated EA names
      tracing/probes: bound symstr stores to reserved length
      smb: client: bound invalid NTLMSSP signature diagnostic

Yingjie Wang (4):
      nvmet-tcp: validate the TLS handshake timeout
      ipv6: reject routes without an inet6_dev
      dm mpath: cap queue_if_no_path_timeout_secs
      dm thin: avoid wrapping no_space_timeout

Yishai Hadas (3):
      RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to match device DMA write access
      RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when XRC cap is absent
      RDMA/mlx5: Set QP event handler before firmware QPC insertion

Yizhou Zhao (3):
      9p: use fc->net_ns for network namespace in RDMA and socket transports
      net/9p/usbg: fix descriptor cleanup use-after-free
      net/9p/usbg: Fix use-after-free on usb9pfs_clear_tx

Yu Zhang (3):
      vhost-vdpa: drop the parent's vq callback before the call fd is released
      gpio: virtuser: remove the debugfs files before freeing the line data
      usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF

Yu-Hsiang Tseng (1):
      iio: acpi: Accept comma separated values in ROTM strings

Yuan Chen (2):
      bpf: Keep target extended until its last freplace link detaches
      bpf: Roll back freplace link state when bpf_arch_text_poke() fails

YuanZhe Liu (2):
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

Zesen Liu (1):
      bpf: Fix memory access flags in helper prototypes

Zhao Feng (1):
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

Zhewei Yuan (1):
      tcp: Fix fastreuse cache initialization on first bind

Zhi-Jun You (4):
      net: ethernet: mtk_wed: skip ring reset in wdma_tx_ring_setup for WED v3
      net: ethernet: mtk_wed: fix reset condition for rx wdma
      net: ethernet: mtk_wed: free up rings during detach
      net: ethernet: mtk_wed: setup WDMA_RING_TX(0) for non-DBDC MT7986

Zhiqi Zhang (1):
      bootconfig: Allow keys with the maximum supported depth

Zhou Minqiang (1):
      PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove

Zijun Hu (2):
      fs/fs_parse: Delete macro fsparam_u32hex()
      Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path

Zixuan Chai (1):
      seg6: validate state in netfilter continuations

Zizhi Wo (2):
      fs: aio: reject partial mremap to avoid Null-pointer-dereference error
      block: partitions: reject GPT entries with starting_lba > ending_lba

bui duc phuc (1):
      ASoC: mediatek: mt8188: fix clk leak on error in audsys_clk_register

guolingxing (1):
      btrfs: verity: propagate orphan insertion errors when enabling verity

liuyong (1):
      smb: client: compare owner and group SIDs using their encoded lengths

shao.mingyin@zte.com.cn (2):
      dm log userspace: drop the device reference on error
      dm mpath: fix buffer overflow in parse_hw_handler()

wuyuehong (1):
      dm snapshot: fix discard_granularity unit in snapshot_io_hints

xietangxin (1):
      dm-crypt: reject integrity_key_size with non-authenc AEAD ciphers

zhangguopeng (1):
      block: Replace sprintf() with sysfs_emit()

