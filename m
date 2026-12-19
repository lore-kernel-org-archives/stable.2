Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685849;
	b=T6OvLFJVpufOBneWMICL8V3fWX4qCRNz917Sm2HspYL7J5bNAO5vTlOTvcm3zRkonIlJ
	 WriUAwIO4N0L5OlZ69Yz1e+ZGDHe2v0ypRCZYDL7oUskm874Po6/3RUd7df0aJeXRVTnA
	 MefYfAURvuqczAUBQVUxLoPLP4SAPegt+f3aDR9KyHTALvp6lM1uQYVK69/sPRWxMQQHn
	 1wFPCw3zWkeAoUN5j8+dO67aXwrXoxF8YaF1lGHqI9CbqJPOoF5AVlktQ9Phsy1XJQ6YF
	 z4aTT13onYANNfQ7AiS+HXCZh/f1XGBxSLfeq6xH9JGWubNhD5aVhEa+CKBkogRF18g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OiQbKUhEIb9fLbW3k7DqjNPlTjolcZiAC86q4mRyXZw=;
	b=X8Pcq5f+HD9apjAen71I2FudYZmUNbcnqJP3+ymcHhh8gxuxAYKdCz/9IhzSpr09otsn
	 x8icl+y+tS97pe0+2/S7THpzrbsnEV0owB4C4puGUDIYSyAXrTatN2jbWTgfrHkls3nIV
	 5Pjw1f5pteT994e9lks5naBdby9xrdisKpk1L1/E/4uQ9f4Vs2BU9PV+TxqUhsoWf4vHV
	 rf01ZGuYMJkgt73/qHdQPwhoZ0AeH6810R+KNWXY2vV31QTGRo8z71eDHoohYmnZVFoo/
	 PB+0gq6EBoss4HrCq7EUQXsM39Frn0Porlrr8o552IbKSrV/A+YwccJWCd4nUQ+JyVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KFVS1xIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC23606A332;
	Sat, 19 Dec 2026 13:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KFVS1xIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2931F000DC;
	Sat, 19 Dec 2026 13:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797685849;
	bh=OiQbKUhEIb9fLbW3k7DqjNPlTjolcZiAC86q4mRyXZw=;
	h=From:To:Cc:Subject:Date;
	b=KFVS1xIAgVKRYD8g68eFW9BTAM+vh86eebHWDkQngKRm4ulWE62JHDak0xVr9xLwZ
	 1S86l7+asI4NzHoJjrH0Fv6ZW08/7OwDc2TOXKI/Dwad2Wwj3sqsZ9fXUYpqzzM9Fb
	 9YahnGQrD8DXdn53cPUhRPzuWJvr7ZVzYkj7kV8A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.12.123
Date: Sat, 19 Dec 2026 14:02:07 +0100
Message-ID: <2026121908-congress-levers-c5c0@gregkh>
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

I'm announcing the release of the 6.12.123 kernel.

All users of the 6.12 kernel series must upgrade.

The updated 6.12.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.12.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/bpf/map_sockmap.rst                                |    4 
 Documentation/networking/ip-sysctl.rst                           |    4 
 Documentation/security/keys/core.rst                             |    7 
 Documentation/watchdog/watchdog-parameters.rst                   |    7 
 Makefile                                                         |    2 
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi                 |    1 
 arch/arm64/boot/dts/nvidia/tegra194.dtsi                         |    3 
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts                          |    2 
 arch/arm64/include/asm/neon-intrinsics.h                         |   24 
 arch/arm64/kernel/pi/map_kernel.c                                |    1 
 arch/arm64/lib/Makefile                                          |    3 
 arch/arm64/lib/xor-neon-init.c                                   |   40 
 arch/arm64/lib/xor-neon.c                                        |   48 -
 arch/arm64/lib/xor-neon.h                                        |   37 
 arch/arm64/mm/proc.S                                             |    1 
 arch/parisc/boot/compressed/vmlinux.lds.S                        |    3 
 arch/parisc/include/asm/uaccess.h                                |    5 
 arch/parisc/kernel/smp.c                                         |   11 
 arch/parisc/kernel/unwind.c                                      |   17 
 arch/riscv/include/asm/pgtable.h                                 |    1 
 arch/s390/kernel/machine_kexec.c                                 |    7 
 arch/x86/entry/entry_64.S                                        |    8 
 arch/x86/include/asm/nospec-branch.h                             |   86 +
 arch/x86/kernel/cpu/bugs.c                                       |   39 
 arch/x86/kernel/cpu/hygon.c                                      |   27 
 arch/x86/kernel/kprobes/opt.c                                    |    2 
 arch/x86/lib/retpoline.S                                         |    6 
 block/bio.c                                                      |   43 
 block/blk-lib.c                                                  |   35 
 block/blk-merge.c                                                |    8 
 block/blk-mq.c                                                   |   81 +
 block/mq-deadline.c                                              |    2 
 drivers/accel/qaic/qaic_data.c                                   |   16 
 drivers/ata/ahci.c                                               |   14 
 drivers/bluetooth/btintel.c                                      |   11 
 drivers/bluetooth/btrtl.c                                        |    9 
 drivers/bluetooth/h4_recv.h                                      |    5 
 drivers/bluetooth/hci_h4.c                                       |    5 
 drivers/bluetooth/hci_mrvl.c                                     |   14 
 drivers/bluetooth/hci_serdev.c                                   |   46 -
 drivers/bluetooth/hci_vhci.c                                     |    5 
 drivers/char/mem.c                                               |    2 
 drivers/clk/samsung/clk-exynos-audss.c                           |   33 
 drivers/clk/samsung/clk-exynos5-subcmu.c                         |   27 
 drivers/cpuidle/cpuidle-psci-domain.c                            |   10 
 drivers/cxl/core/region.c                                        |   11 
 drivers/dma-buf/dma-fence.c                                      |    9 
 drivers/firmware/efi/efi-pstore.c                                |   39 
 drivers/firmware/efi/efi.c                                       |    6 
 drivers/firmware/efi/libstub/arm64.c                             |    1 
 drivers/firmware/efi/vars.c                                      |    4 
 drivers/gpio/gpio-cros-ec.c                                      |   26 
 drivers/gpio/gpio-mvebu.c                                        |  182 ++--
 drivers/gpio/gpio-omap.c                                         |   12 
 drivers/gpio/gpio-pca953x.c                                      |   15 
 drivers/gpio/gpio-tps6586x.c                                     |    3 
 drivers/gpio/gpio-twl6040.c                                      |    3 
 drivers/gpio/gpio-virtuser.c                                     |    4 
 drivers/gpio/gpiolib-cdev.c                                      |  126 ++
 drivers/gpio/gpiolib-of.c                                        |   15 
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c                          |    6 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c                          |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c                       |   32 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c                          |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                           |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                         |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c                           |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_process.c                         |    1 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                             |   50 -
 drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c             |    6 
 drivers/gpu/drm/amd/display/dc/link/link_detection.c             |   15 
 drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c           |    4 
 drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c         |    4 
 drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c           |    4 
 drivers/gpu/drm/ast/Kconfig                                      |    9 
 drivers/gpu/drm/ast/ast_mm.c                                     |   13 
 drivers/gpu/drm/bridge/nwl-dsi.c                                 |    6 
 drivers/gpu/drm/bridge/tc358762.c                                |    6 
 drivers/gpu/drm/etnaviv/etnaviv_drv.c                            |    4 
 drivers/gpu/drm/i915/display/intel_alpm.c                        |    4 
 drivers/gpu/drm/i915/display/intel_vdsc.c                        |    8 
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c                   |    4 
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c                        |    2 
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
 drivers/gpu/drm/mediatek/mtk_hdmi.c                              |    9 
 drivers/gpu/drm/meson/meson_dw_hdmi.c                            |    4 
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c                            |    4 
 drivers/gpu/drm/msm/msm_gpu.h                                    |   24 
 drivers/gpu/drm/msm/msm_gpu_devfreq.c                            |    3 
 drivers/gpu/drm/msm/msm_submitqueue.c                            |    2 
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml                |    1 
 drivers/gpu/drm/nouveau/dispnv50/disp.c                          |    2 
 drivers/gpu/drm/nouveau/nouveau_fence.c                          |    1 
 drivers/gpu/drm/nouveau/nvkm/core/intr.c                         |    4 
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c                  |   10 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c                 |    3 
 drivers/gpu/drm/stm/Kconfig                                      |    1 
 drivers/gpu/drm/ttm/ttm_bo_util.c                                |   20 
 drivers/gpu/drm/v3d/v3d_drv.h                                    |    6 
 drivers/gpu/drm/v3d/v3d_gem.c                                    |    3 
 drivers/gpu/drm/v3d/v3d_sched.c                                  |    9 
 drivers/gpu/drm/vc4/vc4_dsi.c                                    |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                              |    6 
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c                             |   17 
 drivers/gpu/drm/xe/xe_gt_pagefault.c                             |    5 
 drivers/gpu/drm/xe/xe_guc_hwconfig.c                             |   19 
 drivers/gpu/drm/xe/xe_guc_submit.c                               |   16 
 drivers/gpu/drm/xe/xe_oa.c                                       |   16 
 drivers/hwmon/Kconfig                                            |    4 
 drivers/hwmon/aquacomputer_d5next.c                              |    5 
 drivers/hwmon/da9052-hwmon.c                                     |   44 -
 drivers/hwmon/emc2305.c                                          |    2 
 drivers/hwmon/it87.c                                             |   55 -
 drivers/hwmon/pmbus/Kconfig                                      |    5 
 drivers/hwmon/pmbus/ltc4286.c                                    |    1 
 drivers/hwmon/pmbus/xdp710.c                                     |    1 
 drivers/hwmon/tmp513.c                                           |    9 
 drivers/hwmon/vexpress-hwmon.c                                   |    4 
 drivers/i2c/busses/i2c-octeon-core.c                             |    4 
 drivers/i2c/busses/i2c-qcom-geni.c                               |    2 
 drivers/i2c/busses/i2c-sh_mobile.c                               |    5 
 drivers/iio/adc/mcp3564.c                                        |    3 
 drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c             |    5 
 drivers/iio/dac/ad5758.c                                         |    4 
 drivers/iio/light/hid-sensor-als.c                               |   16 
 drivers/infiniband/core/nldev.c                                  |    5 
 drivers/infiniband/hw/bnxt_re/ib_verbs.c                         |    4 
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c                       |   73 +
 drivers/infiniband/hw/irdma/verbs.c                              |    3 
 drivers/infiniband/hw/mlx4/mr.c                                  |    3 
 drivers/infiniband/hw/mlx5/fs.c                                  |   37 
 drivers/infiniband/hw/mthca/mthca_memfree.c                      |    2 
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c                    |   13 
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
 drivers/input/touchscreen/sx8654.c                               |    7 
 drivers/input/touchscreen/wacom_w8001.c                          |    2 
 drivers/md/dm-raid.c                                             |    6 
 drivers/md/md.c                                                  |   31 
 drivers/md/md.h                                                  |    3 
 drivers/md/raid5.c                                               |   14 
 drivers/media/common/videobuf2/videobuf2-core.c                  |   89 +-
 drivers/media/pci/intel/ipu6/ipu6-dma.c                          |   44 -
 drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c                    |    2 
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c                   |    6 
 drivers/media/pci/intel/ipu6/ipu6-mmu.c                          |    2 
 drivers/media/pci/intel/ipu6/ipu6-mmu.h                          |    2 
 drivers/media/pci/intel/ivsc/mei_csi.c                           |   15 
 drivers/memory/atmel-ebi.c                                       |   27 
 drivers/memory/fsl_ifc.c                                         |  107 +-
 drivers/memstick/core/memstick.c                                 |    2 
 drivers/memstick/core/ms_block.c                                 |   13 
 drivers/memstick/core/mspro_block.c                              |    9 
 drivers/memstick/host/rtsx_usb_ms.c                              |    2 
 drivers/misc/fastrpc.c                                           |   19 
 drivers/mmc/core/block.c                                         |    1 
 drivers/mmc/core/card.h                                          |    1 
 drivers/mmc/core/core.c                                          |   19 
 drivers/mmc/core/quirks.h                                        |    9 
 drivers/mmc/core/sd.c                                            |    4 
 drivers/mmc/core/sdio_bus.c                                      |   24 
 drivers/mmc/host/dw_mmc.c                                        |    5 
 drivers/mmc/host/mmci.c                                          |    5 
 drivers/mmc/host/mmci_stm32_sdmmc.c                              |   28 
 drivers/mmc/host/sh_mmcif.c                                      |   23 
 drivers/mmc/host/sunxi-mmc.c                                     |    6 
 drivers/mtd/chips/cfi_cmdset_0002.c                              |   13 
 drivers/mtd/nand/spi/core.c                                      |    2 
 drivers/net/amt.c                                                |   46 -
 drivers/net/bonding/bond_main.c                                  |    9 
 drivers/net/can/flexcan/flexcan-core.c                           |   12 
 drivers/net/can/spi/mcp251x.c                                    |   36 
 drivers/net/can/usb/gs_usb.c                                     |    2 
 drivers/net/ethernet/amazon/ena/ena_com.c                        |    2 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                     |    1 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                        |   80 +
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c                   |   47 -
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c                 |    3 
 drivers/net/ethernet/freescale/fec_main.c                        |   21 
 drivers/net/ethernet/google/gve/gve_main.c                       |   22 
 drivers/net/ethernet/huawei/hinic/hinic_main.c                   |    5 
 drivers/net/ethernet/huawei/hinic/hinic_port.c                   |   28 
 drivers/net/ethernet/intel/ice/ice_lag.c                         |    5 
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c                      |   42 
 drivers/net/ethernet/intel/ice/ice_sriov.c                       |   14 
 drivers/net/ethernet/mediatek/mtk_eth_soc.c                      |    8 
 drivers/net/ethernet/mellanox/mlx5/core/diag/fs_tracepoint.h     |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en.h                     |   23 
 drivers/net/ethernet/mellanox/mlx5/core/en/reporter_tx.c         |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en/xsk/rx.c              |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c         |   16 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h         |    4 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c      |   56 -
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c       |   18 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c                |   17 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c                 |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c                  |   11 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                  |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                  |    8 
 drivers/net/ethernet/mellanox/mlx5/core/esw/acl/egress_lgcy.c    |    2 
 drivers/net/ethernet/mellanox/mlx5/core/esw/acl/ingress_lgcy.c   |    2 
 drivers/net/ethernet/mellanox/mlx5/core/esw/bridge.c             |   20 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c           |    8 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c       |    2 
 drivers/net/ethernet/mellanox/mlx5/core/fs_cmd.c                 |    2 
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.c                |    1 
 drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c            |  433 ++++------
 drivers/net/ethernet/mellanox/mlx5/core/health.c                 |   12 
 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c             |   14 
 drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h             |    2 
 drivers/net/ethernet/mellanox/mlx5/core/lib/macsec_fs.c          |    8 
 drivers/net/ethernet/mellanox/mlx5/core/lib/vxlan.c              |   24 
 drivers/net/ethernet/mellanox/mlx5/core/main.c                   |    1 
 drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h              |    1 
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c                   |    3 
 drivers/net/ethernet/mellanox/mlx5/core/steering/fs_dr.c         |    2 
 drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c              |   12 
 drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c          |    6 
 drivers/net/ethernet/pensando/ionic/ionic_dev.h                  |    3 
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c              |    7 
 drivers/net/ethernet/pensando/ionic/ionic_lif.c                  |   10 
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c              |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                     |    1 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                |   32 
 drivers/net/gtp.c                                                |    2 
 drivers/net/ipvlan/ipvlan_main.c                                 |   12 
 drivers/net/phy/bcm-phy-ptp.c                                    |   19 
 drivers/net/tap.c                                                |    2 
 drivers/net/team/team_core.c                                     |    8 
 drivers/net/tun.c                                                |    4 
 drivers/net/veth.c                                               |    9 
 drivers/net/virtio_net.c                                         |    3 
 drivers/net/wireless/ath/ath10k/wmi.c                            |    2 
 drivers/net/wireless/ath/ath9k/ath9k.h                           |    3 
 drivers/net/wireless/ath/ath9k/beacon.c                          |   10 
 drivers/net/wireless/ath/ath9k/htc.h                             |    2 
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c                  |   10 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c        |    3 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c          |    2 
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c                      |    2 
 drivers/nvdimm/namespace_devs.c                                  |   11 
 drivers/nvme/host/core.c                                         |   41 
 drivers/nvme/host/fc.c                                           |   26 
 drivers/nvme/host/nvme.h                                         |    5 
 drivers/nvme/host/pci.c                                          |   15 
 drivers/nvme/host/pr.c                                           |    6 
 drivers/nvme/host/tcp.c                                          |    5 
 drivers/nvme/host/trace.c                                        |    2 
 drivers/nvme/target/admin-cmd.c                                  |    1 
 drivers/nvme/target/auth.c                                       |   67 -
 drivers/nvme/target/configfs.c                                   |   11 
 drivers/nvme/target/fc.c                                         |   28 
 drivers/nvme/target/zns.c                                        |   34 
 drivers/nvmem/core.c                                             |    4 
 drivers/nvmem/imx-ocotp-scu.c                                    |    7 
 drivers/nvmem/layouts/onie-tlv.c                                 |    9 
 drivers/nvmem/sprd-efuse.c                                       |   17 
 drivers/parisc/eisa.c                                            |    2 
 drivers/pci/probe.c                                              |   26 
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c                        |    5 
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c                   |    5 
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c                     |    4 
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c                 |    4 
 drivers/pinctrl/pinctrl-ocelot.c                                 |    4 
 drivers/pinctrl/pinctrl-scmi.c                                   |   53 +
 drivers/pinctrl/qcom/pinctrl-msm.c                               |   17 
 drivers/pinctrl/qcom/pinctrl-sc8180x.c                           |    1 
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c                         |   11 
 drivers/pmdomain/core.c                                          |    5 
 drivers/pmdomain/imx/gpc.c                                       |   28 
 drivers/pmdomain/imx/imx8m-blk-ctrl.c                            |    4 
 drivers/pmdomain/renesas/rcar-sysc.c                             |    7 
 drivers/pmdomain/samsung/exynos-pm-domains.c                     |    1 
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
 drivers/scsi/qla2xxx/qla_os.c                                    |   74 +
 drivers/scsi/scsi_lib.c                                          |    7 
 drivers/slimbus/messaging.c                                      |   10 
 drivers/slimbus/qcom-ngd-ctrl.c                                  |   12 
 drivers/soc/tegra/pmc.c                                          |   21 
 drivers/spi/spi-omap2-mcspi.c                                    |    7 
 drivers/spi/spi-zynqmp-gqspi.c                                   |    3 
 drivers/target/iscsi/iscsi_target.c                              |   14 
 drivers/target/iscsi/iscsi_target_erl0.c                         |   18 
 drivers/target/iscsi/iscsi_target_erl0.h                         |    1 
 drivers/target/iscsi/iscsi_target_login.c                        |    1 
 drivers/target/iscsi/iscsi_target_nego.c                         |    4 
 drivers/target/target_core_user.c                                |    7 
 drivers/tee/optee/notif.c                                        |    2 
 drivers/tee/tee_shm.c                                            |    2 
 drivers/thermal/intel/int340x_thermal/int3400_thermal.c          |    3 
 drivers/thermal/intel/intel_hfi.c                                |   27 
 drivers/thunderbolt/xdomain.c                                    |   12 
 drivers/tty/serial/rp2.c                                         |    4 
 drivers/tty/tty_io.c                                             |    2 
 drivers/ufs/core/ufshcd.c                                        |    1 
 drivers/ufs/host/ufs-sprd.c                                      |    8 
 drivers/ufs/host/ufshcd-pci.c                                    |    4 
 drivers/usb/class/cdc-acm.c                                      |    6 
 drivers/usb/core/hcd.c                                           |   17 
 drivers/usb/core/quirks.c                                        |   40 
 drivers/usb/dwc3/core.c                                          |    1 
 drivers/usb/dwc3/gadget.c                                        |    2 
 drivers/usb/dwc3/host.c                                          |    4 
 drivers/usb/gadget/configfs.c                                    |    3 
 drivers/usb/gadget/function/f_ecm.c                              |    8 
 drivers/usb/gadget/function/f_fs.c                               |    2 
 drivers/usb/gadget/function/f_hid.c                              |   34 
 drivers/usb/gadget/function/f_loopback.c                         |    7 
 drivers/usb/gadget/function/f_midi2.c                            |   57 +
 drivers/usb/gadget/function/f_ncm.c                              |   38 
 drivers/usb/gadget/function/f_phonet.c                           |    5 
 drivers/usb/gadget/function/f_printer.c                          |   14 
 drivers/usb/gadget/function/f_tcm.c                              |    4 
 drivers/usb/gadget/function/f_uac2.c                             |    6 
 drivers/usb/gadget/function/u_audio.c                            |   17 
 drivers/usb/gadget/function/uvc_configfs.c                       |    3 
 drivers/usb/gadget/udc/core.c                                    |   10 
 drivers/usb/gadget/udc/m66592-udc.c                              |   10 
 drivers/usb/gadget/udc/pch_udc.c                                 |    8 
 drivers/usb/gadget/udc/r8a66597-udc.c                            |   12 
 drivers/usb/gadget/udc/tegra-xudc.c                              |    9 
 drivers/usb/host/pci-quirks.c                                    |   22 
 drivers/usb/host/xhci-ring.c                                     |    6 
 drivers/usb/host/xhci.c                                          |   25 
 drivers/usb/mtu3/mtu3_core.c                                     |    5 
 drivers/usb/mtu3/mtu3_dr.c                                       |    2 
 drivers/usb/musb/musb_core.c                                     |   31 
 drivers/usb/musb/musb_dsps.c                                     |   11 
 drivers/usb/phy/phy-gpio-vbus-usb.c                              |    8 
 drivers/usb/serial/f81232.c                                      |    3 
 drivers/usb/serial/mct_u232.c                                    |    2 
 drivers/usb/storage/unusual_devs.h                               |   19 
 drivers/usb/typec/ucsi/ucsi_acpi.c                               |   30 
 drivers/vdpa/mlx5/net/mlx5_vnet.c                                |    4 
 drivers/vfio/device_cdev.c                                       |    5 
 drivers/vfio/vfio_main.c                                         |    7 
 drivers/video/fbdev/core/fbmem.c                                 |    5 
 drivers/video/fbdev/core/fbsysfs.c                               |   59 +
 drivers/watchdog/aspeed_wdt.c                                    |    9 
 drivers/watchdog/da9063_wdt.c                                    |   13 
 drivers/watchdog/dw_wdt.c                                        |    1 
 drivers/watchdog/imx2_wdt.c                                      |   13 
 drivers/watchdog/sbsa_gwdt.c                                     |    9 
 drivers/watchdog/watchdog_dev.c                                  |    3 
 fs/btrfs/reflink.c                                               |    8 
 fs/btrfs/volumes.c                                               |    1 
 fs/btrfs/zoned.c                                                 |   47 +
 fs/btrfs/zoned.h                                                 |    3 
 fs/dcache.c                                                      |    4 
 fs/efivarfs/vars.c                                               |    2 
 fs/erofs/super.c                                                 |    5 
 fs/ext4/dir.c                                                    |    2 
 fs/ext4/ext4.h                                                   |    2 
 fs/ext4/extents.c                                                |   80 +
 fs/ext4/extents_status.c                                         |   32 
 fs/ext4/fast_commit.c                                            |   71 +
 fs/ext4/ialloc.c                                                 |    7 
 fs/ext4/indirect.c                                               |    2 
 fs/ext4/inline.c                                                 |   36 
 fs/ext4/inode.c                                                  |   52 -
 fs/ext4/ioctl.c                                                  |    6 
 fs/ext4/mballoc.c                                                |    2 
 fs/ext4/migrate.c                                                |   40 
 fs/ext4/orphan.c                                                 |    8 
 fs/ext4/page-io.c                                                |    2 
 fs/ext4/super.c                                                  |    9 
 fs/ext4/xattr.c                                                  |    8 
 fs/fhandle.c                                                     |    9 
 fs/fuse/virtio_fs.c                                              |   58 +
 fs/iomap/buffered-io.c                                           |   39 
 fs/jbd2/checkpoint.c                                             |   10 
 fs/jbd2/commit.c                                                 |   13 
 fs/jbd2/journal.c                                                |   25 
 fs/namei.c                                                       |    4 
 fs/namespace.c                                                   |   17 
 fs/nfs/super.c                                                   |    2 
 fs/ntfs3/file.c                                                  |   27 
 fs/pnode.c                                                       |   15 
 fs/smb/client/cifs_unicode.c                                     |    6 
 fs/smb/client/cifsacl.c                                          |    2 
 fs/smb/client/cifsglob.h                                         |    3 
 fs/smb/client/compress/lz77.c                                    |    6 
 fs/smb/client/misc.c                                             |   13 
 fs/smb/client/smb1ops.c                                          |   14 
 fs/smb/client/smb2ops.c                                          |   73 +
 fs/smb/client/smb2pdu.c                                          |   25 
 fs/smb/common/smb2pdu.h                                          |    4 
 fs/smb/server/misc.c                                             |    3 
 fs/smb/server/smb2pdu.c                                          |   19 
 fs/smb/server/smb2pdu.h                                          |   12 
 fs/smb/server/vfs.c                                              |    5 
 fs/zonefs/super.c                                                |    6 
 include/asm-generic/tlb.h                                        |   10 
 include/drm/ttm/ttm_bo.h                                         |   15 
 include/linux/bio.h                                              |    2 
 include/linux/blk_types.h                                        |    3 
 include/linux/bootconfig.h                                       |   24 
 include/linux/bpf.h                                              |    3 
 include/linux/bpf_lsm.h                                          |    4 
 include/linux/dma-fence.h                                        |    6 
 include/linux/fs.h                                               |    1 
 include/linux/migrate.h                                          |    1 
 include/linux/mlx5/driver.h                                      |   33 
 include/linux/mlx5/fs.h                                          |    4 
 include/linux/mlx5/mlx5_ifc.h                                    |    4 
 include/linux/netdevice.h                                        |   14 
 include/linux/pci.h                                              |    2 
 include/linux/skbuff.h                                           |   10 
 include/linux/skbuff_ref.h                                       |   44 +
 include/linux/swap.h                                             |    2 
 include/linux/user_events.h                                      |   18 
 include/media/videobuf2-core.h                                   |    8 
 include/net/inet_connection_sock.h                               |    3 
 include/net/ip.h                                                 |   12 
 include/net/ipv6.h                                               |    1 
 include/net/netfilter/nf_conntrack_helper.h                      |   15 
 include/net/request_sock.h                                       |    2 
 include/net/tcp.h                                                |   13 
 include/net/xfrm.h                                               |   12 
 include/sound/soc.h                                              |    1 
 include/target/iscsi/iscsi_target_core.h                         |    3 
 include/trace/stages/init.h                                      |    4 
 include/uapi/linux/pci_regs.h                                    |    5 
 init/main.c                                                      |   23 
 io_uring/kbuf.h                                                  |   12 
 io_uring/net.c                                                   |    2 
 io_uring/rsrc.c                                                  |   37 
 io_uring/rsrc.h                                                  |    4 
 io_uring/sqpoll.c                                                |    6 
 ipc/msg.c                                                        |   14 
 kernel/bpf/bpf_inode_storage.c                                   |   40 
 kernel/bpf/bpf_lsm.c                                             |    2 
 kernel/bpf/core.c                                                |   27 
 kernel/bpf/helpers.c                                             |    2 
 kernel/bpf/trampoline.c                                          |    2 
 kernel/bpf/verifier.c                                            |   16 
 kernel/cgroup/cgroup.c                                           |   31 
 kernel/cgroup/freezer.c                                          |   13 
 kernel/events/core.c                                             |  160 ++-
 kernel/events/uprobes.c                                          |   24 
 kernel/fork.c                                                    |    8 
 kernel/sched/core.c                                              |   28 
 kernel/sched/idle.c                                              |    7 
 kernel/sched/pelt.c                                              |    4 
 kernel/sched/sched.h                                             |   15 
 kernel/trace/bpf_trace.c                                         |    5 
 kernel/trace/ftrace.c                                            |   26 
 kernel/trace/ring_buffer.c                                       |   82 +
 kernel/trace/trace.c                                             |   16 
 kernel/trace/trace.h                                             |    1 
 kernel/trace/trace_events_filter.c                               |   55 -
 kernel/trace/trace_events_user.c                                 |    8 
 kernel/trace/trace_hwlat.c                                       |   41 
 kernel/trace/trace_probe.c                                       |   11 
 kernel/trace/trace_probe.h                                       |    1 
 kernel/trace/trace_probe_tmpl.h                                  |   50 -
 kernel/trace/tracing_map.c                                       |    8 
 kernel/workqueue.c                                               |   58 +
 lib/test_maple_tree.c                                            |  197 ++++
 lib/xarray.c                                                     |    3 
 mm/damon/core.c                                                  |    7 
 mm/filemap.c                                                     |    8 
 mm/huge_memory.c                                                 |   50 -
 mm/hugetlb.c                                                     |   26 
 mm/internal.h                                                    |    1 
 mm/madvise.c                                                     |   65 -
 mm/memory.c                                                      |    5 
 mm/migrate.c                                                     |  146 ++-
 mm/migrate_device.c                                              |   27 
 mm/mmap.c                                                        |    6 
 mm/mmu_gather.c                                                  |    2 
 mm/vmscan.c                                                      |   12 
 net/6lowpan/6lowpan_i.h                                          |   13 
 net/6lowpan/core.c                                               |    2 
 net/batman-adv/send.c                                            |    1 
 net/bluetooth/6lowpan.c                                          |   18 
 net/bluetooth/hci_conn.c                                         |   15 
 net/bluetooth/hci_sync.c                                         |  131 ++-
 net/bluetooth/l2cap_core.c                                       |   63 +
 net/bluetooth/l2cap_sock.c                                       |    4 
 net/bluetooth/mgmt.c                                             |   19 
 net/bluetooth/smp.c                                              |   13 
 net/bridge/br_mdb.c                                              |   29 
 net/bridge/br_private.h                                          |    1 
 net/bridge/br_vlan.c                                             |   31 
 net/can/bcm.c                                                    |   55 +
 net/can/isotp.c                                                  |   53 -
 net/can/j1939/bus.c                                              |   34 
 net/can/j1939/j1939-priv.h                                       |    1 
 net/can/j1939/transport.c                                        |   14 
 net/core/dev.c                                                   |   17 
 net/core/filter.c                                                |   22 
 net/core/flow_dissector.c                                        |   10 
 net/core/neighbour.c                                             |   17 
 net/core/request_sock.c                                          |   24 
 net/core/skbuff.c                                                |  271 ++++--
 net/core/skmsg.c                                                 |   13 
 net/core/sock.c                                                  |    7 
 net/core/sock_map.c                                              |    9 
 net/core/stream.c                                                |    6 
 net/dcb/dcbnl.c                                                  |    7 
 net/devlink/netlink.c                                            |    5 
 net/ieee802154/core.c                                            |    2 
 net/ieee802154/nl802154.c                                        |    2 
 net/ipv4/fib_trie.c                                              |    3 
 net/ipv4/fou_core.c                                              |    9 
 net/ipv4/icmp.c                                                  |   12 
 net/ipv4/inet_connection_sock.c                                  |   53 -
 net/ipv4/inet_hashtables.c                                       |   10 
 net/ipv4/inet_timewait_sock.c                                    |    5 
 net/ipv4/ip_gre.c                                                |    1 
 net/ipv4/ip_output.c                                             |    9 
 net/ipv4/tcp.c                                                   |    2 
 net/ipv4/tcp_bpf.c                                               |   95 +-
 net/ipv4/tcp_cong.c                                              |    6 
 net/ipv4/tcp_fastopen.c                                          |    2 
 net/ipv4/tcp_input.c                                             |    5 
 net/ipv4/tcp_ipv4.c                                              |   36 
 net/ipv4/tcp_metrics.c                                           |    2 
 net/ipv4/tcp_output.c                                            |    2 
 net/ipv4/tcp_timer.c                                             |    3 
 net/ipv4/udp.c                                                   |    1 
 net/ipv6/addrconf.c                                              |    6 
 net/ipv6/exthdrs.c                                               |   47 -
 net/ipv6/exthdrs_core.c                                          |   25 
 net/ipv6/icmp.c                                                  |   23 
 net/ipv6/ioam6_iptunnel.c                                        |   16 
 net/ipv6/ip6_gre.c                                               |    6 
 net/ipv6/ip6_output.c                                            |   17 
 net/ipv6/netfilter/nf_conntrack_reasm.c                          |   28 
 net/ipv6/raw.c                                                   |    5 
 net/ipv6/seg6_local.c                                            |  147 ++-
 net/ipv6/tcp_ipv6.c                                              |   37 
 net/ipv6/udp.c                                                   |    6 
 net/l2tp/l2tp_ip6.c                                              |    5 
 net/mac80211/driver-ops.c                                        |    1 
 net/mac80211/driver-ops.h                                        |    2 
 net/mac80211/drop.h                                              |    1 
 net/mac80211/iface.c                                             |   40 
 net/mac80211/parse.c                                             |    9 
 net/mac80211/rx.c                                                |    6 
 net/mac80211/tdls.c                                              |   21 
 net/mac80211/tx.c                                                |    7 
 net/mac802154/iface.c                                            |    5 
 net/mac802154/rx.c                                               |    4 
 net/mac802154/scan.c                                             |   41 
 net/mptcp/mptcp_diag.c                                           |   26 
 net/mptcp/options.c                                              |    4 
 net/mptcp/protocol.c                                             |   53 +
 net/mptcp/protocol.h                                             |   18 
 net/mptcp/subflow.c                                              |    4 
 net/netfilter/ipvs/ip_vs_core.c                                  |    3 
 net/netfilter/ipvs/ip_vs_proto_sctp.c                            |    7 
 net/netfilter/ipvs/ip_vs_proto_tcp.c                             |    7 
 net/netfilter/ipvs/ip_vs_proto_udp.c                             |    6 
 net/netfilter/ipvs/ip_vs_sync.c                                  |    9 
 net/netfilter/nf_conntrack_expect.c                              |   15 
 net/netfilter/nf_conntrack_netlink.c                             |   36 
 net/netfilter/nf_nat_core.c                                      |   46 -
 net/netfilter/nfnetlink_queue.c                                  |    8 
 net/netlink/af_netlink.c                                         |   42 
 net/netlink/diag.c                                               |   20 
 net/packet/af_packet.c                                           |   19 
 net/rds/af_rds.c                                                 |    4 
 net/rds/tcp.h                                                    |    1 
 net/rds/tcp_recv.c                                               |   66 +
 net/sched/act_gate.c                                             |   34 
 net/sctp/chunk.c                                                 |    3 
 net/sctp/outqueue.c                                              |    7 
 net/sctp/primitive.c                                             |    3 
 net/sctp/sm_make_chunk.c                                         |    8 
 net/sctp/sm_statefuns.c                                          |    3 
 net/tipc/bcast.c                                                 |    3 
 net/tipc/monitor.c                                               |   19 
 net/tipc/socket.c                                                |    5 
 net/unix/garbage.c                                               |   17 
 net/vmw_vsock/vsock_bpf.c                                        |    1 
 net/wireless/core.c                                              |  115 +-
 net/wireless/nl80211.c                                           |    3 
 net/wireless/scan.c                                              |   14 
 net/wireless/util.c                                              |    4 
 net/x25/af_x25.c                                                 |    2 
 net/xdp/xsk.c                                                    |    2 
 net/xfrm/espintcp.c                                              |    5 
 net/xfrm/xfrm_ipcomp.c                                           |    2 
 net/xfrm/xfrm_policy.c                                           |   24 
 net/xfrm/xfrm_state.c                                            |   94 +-
 net/xfrm/xfrm_user.c                                             |   45 -
 scripts/Makefile.extrawarn                                       |    1 
 security/bpf/hooks.c                                             |    2 
 security/keys/encrypted-keys/encrypted.c                         |    1 
 security/keys/gc.c                                               |   13 
 security/keys/internal.h                                         |    2 
 security/keys/key.c                                              |  160 ++-
 security/keys/keyctl.c                                           |    5 
 security/keys/process_keys.c                                     |   50 -
 security/keys/trusted-keys/trusted_core.c                        |    1 
 security/safesetid/lsm.c                                         |    8 
 security/selinux/avc.c                                           |   20 
 security/selinux/hooks.c                                         |   99 +-
 security/selinux/include/conditional.h                           |    2 
 security/selinux/selinuxfs.c                                     |   23 
 security/selinux/ss/services.c                                   |   29 
 sound/core/compress_offload.c                                    |    4 
 sound/core/memalloc.c                                            |    8 
 sound/core/oss/pcm_oss.c                                         |    4 
 sound/core/pcm_lib.c                                             |    2 
 sound/core/pcm_memory.c                                          |    5 
 sound/core/pcm_native.c                                          |   18 
 sound/pci/hda/patch_realtek.c                                    |    5 
 sound/soc/codecs/tas2781-fmwlib.c                                |    4 
 sound/soc/codecs/wcd934x.c                                       |    6 
 sound/soc/fsl/fsl_asrc.c                                         |    5 
 sound/soc/fsl/fsl_easrc.c                                        |    5 
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c                      |   30 
 sound/soc/meson/aiu-fifo-i2s.c                                   |   15 
 sound/soc/meson/aiu-fifo-spdif.c                                 |   14 
 sound/soc/meson/aiu-fifo.c                                       |    3 
 sound/soc/qcom/qdsp6/audioreach.c                                |    8 
 sound/soc/soc-card.c                                             |   14 
 sound/soc/soc-component.c                                        |   38 
 sound/soc/soc-dai.c                                              |   18 
 sound/soc/soc-link.c                                             |   18 
 sound/soc/soc-pcm.c                                              |   18 
 sound/soc/soc-utils.c                                            |   27 
 sound/usb/mixer.c                                                |   20 
 sound/usb/mixer_quirks.c                                         |    2 
 sound/usb/mixer_scarlett.c                                       |   16 
 sound/usb/usx2y/usbusx2yaudio.c                                  |    4 
 tools/bootconfig/Makefile                                        |    1 
 tools/bootconfig/main.c                                          |   21 
 tools/bootconfig/test-bootconfig.sh                              |   48 +
 tools/gpio/gpio-watch.c                                          |    2 
 tools/perf/arch/x86/util/intel-bts.c                             |    1 
 tools/perf/arch/x86/util/intel-pt.c                              |    1 
 tools/perf/builtin-record.c                                      |    2 
 tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json   |    5 
 tools/perf/pmu-events/jevents.py                                 |    2 
 tools/perf/util/hist.c                                           |    2 
 tools/perf/util/mmap.c                                           |    4 
 tools/testing/selftests/lib.mk                                   |    6 
 tools/testing/selftests/powerpc/Makefile                         |    3 
 tools/testing/selftests/powerpc/pmu/Makefile                     |    3 
 672 files changed, 7917 insertions(+), 3313 deletions(-)

Aaradhana Sahu (1):
      wifi: mac80211: Handle AP_VLAN in station link changes

Aditya Prakash Srivastava (1):
      ext4: use fsdata to track inline data write state and fix race

Adrian Ambrozewicz (4):
      gpiolib: cdev: don't sleep in the SRCU read section in read()
      gpiolib: cdev: don't report a failed line read as an edge
      gpiolib: cdev: do not free line IRQs again after the chip is removed
      gpiolib: cdev: don't leak the IRQ name when the chip is removed

Adriana Kobylak (1):
      tools/bootconfig: Makefile: Create destination directory

Aldo Ariel Panzardo (3):
      usb: gadget: configfs: zero-terminate Unicode property data
      usb: gadget: ncm: validate the NDP chain before parsing
      usb: gadget: f_printer: use the active RX list in soft reset

Aleksei Berezin (1):
      usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI

Alex Kononov (1):
      usb: xhci: Demote isoch buffer overrun message to debug level

Alex Williamson (1):
      vfio: Reject a second cdev open before mutating shared device state

Alexander Bendezu (1):
      usb: gadget: f_phonet: don't call gether_get_ifname() on a non-u_ether netdev

Alexander Egorenkov (3):
      s390/sclp: Bail out on invalid GDS entry
      s390/sclp_tty: Bail out on invalid GDS entry
      s390/sclp_ocf: Fix calculation GDS values length

Alexei Starovoitov (6):
      bpf, sockmap: Don't let an SK_PASS verdict cover the next message
      bpf, sockmap: Subtract all dropped bytes from the return value
      net: Leave sk_stream_wait_memory() once the socket is dead
      bpf, sockmap: Clear the redirect target before the sk_msg prog runs
      bpf, sockmap: Check that the redirected message is the cork
      bpf, sockmap: Keep the rest of the cork after a redirect

Alexey Charkov (1):
      usb: gadget: udc: Clear a pending connection when starting the UDC

Alice Mikityanska (1):
      net: ipv4: Fix UDP length overflow with PMTU discover and big MTU

Alison Schofield (1):
      cxl/region: Reject a repeat write of an endpoint decoder to targetN

Amaan Cheval (1):
      gve: do not verify the XDP configuration on program or pool removal

Amir Abudubai (1):
      Bluetooth: L2CAP: Fix size check for receive buffer space

Amir Hosseini (1):
      tcp: avoid table_perturb overflow on single node hosts

Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

Anandu Krishnan E (1):
      misc: fastrpc: drop the DSP-response reference on channel removal

Andrea Mayer (3):
      seg6: ensure packet data is writable before modifying SRH and IPv6 DA
      ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
      ipv6: rpl: unclone the skb before modifying the packet

Andreas Kemnade (1):
      gpio: tc358762: fix reset gpio handling

Andrew Kreimer (1):
      net: hinic: Fix typo in dev_err message

Andrew Stellman (1):
      nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs

Andrey Misiurov (1):
      ieee802154: keep the original error after a netns rollback

Andy Taylor (1):
      Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Anfernee Cao (1):
      pmdomain: core: clear states after freeing them

Anh Nguyen Hoang (2):
      devlink: fix bus name copy size in notify filter set
      smb: client: fix shift of SID authority[0] in sid_to_key_str()

Ankit Nautiyal (1):
      drm/i915/dsc: Fix QP table index calculation for bpp selection

Antoine Tenart (1):
      tracing/probes: Fix race between probe execution and event file removal

Anuj Bolewar (1):
      usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Ard Biesheuvel (6):
      xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
      arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
      efi/zboot: arm64: Add missing barrier after cache maintenance
      efi: Don't destroy runtime workqueue on efisubsys_init() failure
      efi: efivars: Don't dereference NULL __efivars in efivar_lock()
      efi: pstore: Make pstore_disable parameter read-only again

Arina Kharlamova (1):
      hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Arka Mondal (1):
      iio: dac: ad5758: Fix the 4 mA to 20 mA current range

Arnav Kapoor (2):
      iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE
      iio: adc: mcp3564: reject devices without match data

Arpith Alexander (1):
      media: ivsc: csi: Add sensor node in bound callback

Artem Utkin (1):
      ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card

Atish Patra (1):
      x86/entry: Make SafeRET robust also against NMIs

Avi Weiss (2):
      nvme-tcp: wait for in-flight TLS handshake callback
      net: ena: avoid double-counting TX DMA mappings on failure

Baek Kyu, Kim (1):
      xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE

Bartosz Golaszewski (3):
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied
      pinctrl: qcom: fix incorrect pull-up reporting

BeaCox (1):
      mmc: dw_mmc: drain bh_work on host removal

Ben Grisdale (2):
      regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
      drm/mediatek: dsi: Fix handling of long packet reads

Benjamin Marzinski (2):
      md/raid5: Fix UAF on IO across the reshape position
      dm-raid: only requeue bios when dm is suspending

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Björn Töpel (1):
      bnxt_en: Acknowledge the NQ before completing NAPI

Bo Cao (1):
      bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Bommu Krishnaiah (1):
      drm/xe/oa: Zero OA buffer at allocation

Boyan Liu (1):
      usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Breno Leitao (1):
      iomap: don't update i_size of block devices on buffered write

Brian Norris (1):
      tracing: Properly match strings that start with numbers

Cen Zhang (4):
      Bluetooth: hci_conn: Initialize the device before hash insertion
      Bluetooth: vhci: Flush suspend work after removing debugfs
      Bluetooth: vhci: Serialize packet reception with device creation
      xfrm: hold migrated states through rollback

Chaithanya Lagisetty (1):
      usb: gadget: f_loopback: fix descriptor leak on unbind

Changyul Lee (4):
      slimbus: messaging: hold lock until transaction is completed
      net/mlx5e: Hold sync_lock while resetting VXLAN ports
      drm/amdkfd: lock event_mutex while counting events for CRIU
      memstick: core: Remove the host ID after device_del()

ChenXiaoSong (1):
      smb: move create_durable_reconn to common/smb2pdu.h

Chengyu Liu (3):
      usb: phy: gpio-vbus: free the interrupt before cancelling the work
      usb: musb: cancel the delayed works after quiescing the interrupt
      usb: musb: dsps: free the VBUS interrupt before the child teardown

Chien Kun Niu (1):
      xhci: Give back URB under lock in xhci_urb_dequeue()

Chris Mason (10):
      mm/migrate_device: fix ksmd oops on a migrated KSM page
      tcp: drain the queues of a listen() that fails
      bpf, sockmap: Give no progs to a TCP listener
      bpf, sockmap: Check the target of an egress redirect before each send
      bpf, sockmap: Check the TCP state in recvmsg()
      bpf, sockmap: Don't copy 0 bytes into a full cork
      iomap: don't punch delalloc under a dirty EOF block
      tcp: don't let __tcp_set_rto() return 0
      tcp: bound the rto_min of a route in tcp_rto_min()
      bpf: Destroy inode storage after an RCU grace period

Christian Aurich Zanettini Martins (1):
      ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate

Christian Brauner (5):
      namespace: allow bind mounts of ephemeral procfs files again
      fs: reintroduce SB_I_MULTIROOT
      ipv4: use check_net()
      fhandle: only warn about disconnected directories
      net: don't leak pidfds through a short SO_PEERPIDFD optlen

Christian Göttsche (5):
      selinux: do not cache permissive grants after enabling enforcing mode
      selinux: keep pending boolean values across policy loads
      selinux: prevent stale AVC insertions after policy changes
      selinux: restore the context string on -ESTALE retry
      selinux: zero-initialize permission name array in masked av dump

Christoph Hellwig (2):
      block: remove bio_add_zone_append_page
      block: add a BIO_MAX_SIZE constant and use it

Christophe Kerello (2):
      mmc: mmci: stm32: release the delay block before enabling it
      mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Chun-Yi Lee (1):
      Bluetooth: SMP: Fail if local and remote public key X coords match

Clément Le Goffic (5):
      pinctrl: scmi: map the schmitt trigger enable to its SCMI type
      pinctrl: scmi: send the drive strength in microamperes
      pinctrl: scmi: report an off setting as not set
      pinctrl: scmi: send the settings without argument as enabled
      pinctrl: scmi: refuse an inexact drive strength in milliamperes

Cong Nguyen (1):
      gpio: omap: do not unprepare the debounce clock twice on probe failure

Cosmin Ratiu (3):
      net/mlx5: hw counters: Make fc_stats & fc_pool private
      net/mlx5: hw counters: Use kvmalloc for bulk query buffer
      net/mlx5: hw counters: Replace IDR+lists with xarray

Cunhao Lu (1):
      usb: core: hcd: Skip PHY rollback on failed autoresume

Curtis McBurney (1):
      net: keep txq->trans_start on repeated netif_tx_stop_queue()

Daejun Park (3):
      jbd2: don't start a fast commit while the journal is marked empty
      ext4: skip holes when shrinking the extent tree in fast commit replay
      ext4: don't cache unzeroed blocks as written after a failed zeroout

Dan Carpenter (1):
      drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()

Daniel Machon (2):
      net: sparx5/lan969x: don't report host FDB entries to the bridge
      net: sparx5: fix RX ring stall on frames from inactive ports

Daniel Quolke (1):
      USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver

Daniel Schaefer (1):
      iio: light: hid-sensor-als: Don't read past the end of short fields

Daniel Wade (2):
      mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
      scsi: target: iscsi: Queue login_work under sk_callback_lock

Daniel Wagner (1):
      nvmet-fc: inline nvmet_fc_free_hostport

Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending IO messages
      drm/i915/pxp: access the component data under lock when sending stream messages

Danny Zimmer (1):
      USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad

Dario Binacchi (1):
      pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Dave Jiang (1):
      nvdimm/namespace: Nest mapping locks under the bus lock

David Carlier (2):
      tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
      tracing: Do not cache the event across trace_pipe splice calls

David Collin (1):
      usb: dwc3: host: fix dangling xhci pointer on init failure

David Hildenbrand (Arm) (8):
      mm/vmscan: flush deferred writable TLB entries before unlocking the folio
      mm/huge_memory: flush dirty file PMDs before removing rmap
      net: skbuff: limit folio refcount when splicing from sockets
      net: skbuff: limit folio refcount when copying skb frag references
      mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
      mm/migrate: allocate destination folios before locking a batch
      mm/huge_memory: use NOFS when allocating while splitting folios
      mm/hugetlb: charge the copy made at fork to the parent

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

Ding Feng (1):
      statmount: retry an overflowed seq buffer before any other check

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Dmitry Antipov (1):
      tcp_bpf: propagate error code in tcp_bpf_sendmsg()

Dmitry Torokhov (3):
      gpio: cros-ec: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow

Dominik Maier (2):
      mptcp: gate diag sequence counters on CAP_NET_ADMIN
      perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER

Dragos Tatulea (1):
      net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Eason (1):
      Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026

Eduard Zateev (1):
      wifi: mac80211: use owner vif for AP VLAN station TXQs

Eduard Zingerman (1):
      bpf: Simplify sanitize_err() signature

Eduardo Mucelli Rezende Oliveira (2):
      tools/bootconfig: Preserve arrays starting with an empty value
      tools/bootconfig: Reject extra positional operands

Elkin Cruz (1):
      smb: client: unlock reconnect_mutex before putting session on terminate

Emil Tsalapatis (2):
      bpf: Use dedicated workqueue for freeing BPF programs
      bpf: Make perf_event_read_output accessible in all program types.

Eric Dumazet (5):
      inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
      tcp: purge Fast Open RST queue when listen() fails
      netlink: do not free nlk->groups while lockless readers can use it
      ipv6: fix potential UAF caused by ip6_forward_proxy_check()
      net: init shinfo->gso_segs from qdisc_pkt_len_init()

Ethan Nelson-Moore (1):
      watchdog: it87_wdt: remove documentation references to removed module parameters

Fan Wu (1):
      ext4: fix discard work use-after-free on failed mount

Fang Xieyan (2):
      usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
      usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer

Fei Shao (1):
      drm/mediatek: Validate gamma_lut size

Felix Hoffmann (1):
      can: j1939: avoid address-claim timer deadlock

Felix K. (2):
      wifi: ath9k: fix beacon slot selection once TSF exceeds 2^39 us
      wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us

Felix Kuehling (1):
      drm/amdkfd: Check ownership of device pages for DMA mapping

Fernand Sieber (1):
      sched/deadline: Don't charge core-sched forced idle to the DL servers

Fil Dunsky (1):
      Input: sx8654 - use the SX8650 soft-reset register

Filipe Manana (1):
      btrfs: fix zeroing tail of copied inline extent when reflinking

Florian Westphal (1):
      netfilter: conntrack: limit master chain depth

Frank Sorenson (1):
      smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2

Frédéric Mahé (1):
      drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained

Fuad Tabba (2):
      arm64: pi: Add an ISB after mapping the FDT in the initial ID map
      arm64: mm: Add an ISB after remapping the KPTI page-table slot

Gabor Juhos (1):
      mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions

Gaurav Suman (1):
      ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec

Greg Kroah-Hartman (1):
      Linux 6.12.123

Gu Bin (2):
      perf hist: Fix branch_info index for sample weight
      tools: gpio: gpio-watch: do not clobber errno on read error

Guangshuo Li (5):
      zonefs: check multiplication overflow in zonefs_fname_to_fno()
      drm/amdgpu: Fix potential stale ACP domain on initialization failure
      slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
      memstick: ms_block: Fix potential block buffer leak
      pmdomain: imx: gpc: remove all initialized power domains

Guenter Roeck (2):
      hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices
      watchdog: dw_wdt: Stop ping worker on system suspend

Guicai Ma (1):
      KEYS: Protect key instantiation and rejection against type removal

Guixin Liu (6):
      nvmet: bound zone append to BIO_MAX_VECS segments
      nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
      nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
      nvme: guard nvme_strlen() against all-space strings
      nvme: mask the status before checking for Host Identifier Inconsistent
      nvme: trace the Set Features Save bit from the right position

Guo Zihao (1):
      Input: xen-kbdfront - bound the backend-supplied keycode

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Haishuang Yan (2):
      fou: unclone skb before changing the outer header on receive
      virtio_net: Disable AF_XDP pools on queues above curr_queue_pairs

Hamza Mahfooz (1):
      ext4: validate inode block references during fast commit replay

Hangbin Liu (1):
      ipv6: ioam6: do not modify shared tuninfo eh.nexthdr

Hans de Goede (1):
      mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Hao Ge (1):
      ALSA: pcm: derive the audio timestamp for the DEFAULT type

Haowen Bai (1):
      usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible

Haowen Tu (1):
      USB: serial: f81232: drain work on failed open

Haoxiang Li (1):
      drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Heikki Krogerus (1):
      usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Hengyu Liang (1):
      ext4: do not report inline conversion allocation failures as fs errors

Henry Martin (4):
      net: initialize sk_peer_lock in cloned sockets
      net: fix xfrm_state refcount underflow and leak in skb_ext COW
      mm: report all-zero cachestat for DAX mappings
      bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read

Henry Zhang (2):
      drm/vc4: dsi: Register the PHY clock provider with devm
      drm/vc4: dsi: Set the transfer result before completing the transfer

Hex Lindqvist (1):
      Bluetooth: btintel: Don't log unsupported debug features as an error

Himal Prasad Ghimiray (1):
      drm/xe/guc: Scale suspend wait timeout with preempt timeout

Ho Jie Feng (3):
      memstick: mspro_block: don't hand a finished request back to the host
      memstick: mspro_block: wait for running dispatches in mspro_block_stop()
      memstick: ms_block: don't erase the old block of an unmapped LBA

Hou Tao (1):
      virtiofs: use GFP_NOFS when enqueuing request through kworker

Hsiu-Hsien Lee (1):
      ext4: don't fail journal recovery on an incomplete fast commit

Hungyu Lin (1):
      block: fix discard alignment for non-power-of-two granularities

Hyunho Song (2):
      ipc/msg: keep expelled receivers from taking new messages
      ipc/msg: serialize receive permission checks with IPC_SET

Hyunjung Ko (1):
      phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free

Hyunwoo Kim (1):
      mptcp: fix use-after-free of the subflow context on the delegated list

Ian Forbes (2):
      drm/vmwgfx: Never destroy STDU zero's Screen Target
      drm/vmwgfx: Check whether CRTC is active when updating planes

Ian Rogers (2):
      wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver
      perf jevents: Don't encode MSRs with no value

Ibrahim Elshahed (2):
      sched/core: Don't take the idle fast path while the core is forced idle
      sched/core: Clear a stale rq->core_pick after dequeue

Ido Schimmel (1):
      bridge: mcast: Fix source list rollback on failure

Igor Sousa (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)

Ilpo Järvinen (1):
      PCI: Add dword #defines for Bus Number + Secondary Latency Timer

Ingo Rohloff (1):
      usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.

Ismaïl Bahloul (1):
      ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits

Iván Ezequiel Rodriguez (1):
      mm: use PFN_PHYS() in phys_mem_access_prot()

J Sangster (1):
      ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

Jacob Keller (1):
      ice: avoid rebuilding if MSI-X vector count is unchanged

Jacob Moroni (2):
      RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
      RDMA/irdma: Do not allow rereg_mr to revive defunct MRs

JaeGwon Go (1):
      thunderbolt: Send header-only XDomain properties changed response

Jaeyeong Lee (1):
      wifi: cfg80211: initialize BSS nodes after failed rehash

Jakub Sitnicki (2):
      net: Make skb_ext_put_sp() idempotent
      net: Make skb_ext_put_mctp() idempotent

Jamal Hadi Salim (1):
      net/sched: act_gate: bound the cycle time and start time arithmetic

James Buck (1):
      watchdog: sbsa_gwdt: restore WOR on resume

James Clark (3):
      net: stmmac: xgmac: fix disabling flexible PPS output
      net: phy: broadcom: fix two-step P2P timestamping
      net: phy: broadcom: fix one-step P2P timestamping

James Hilliard (2):
      nvmem: core: validate DT cell bits before allocating the name
      nvmem: layouts: onie-tlv: check both field header and value bounds

James Sawyer (1):
      ipv4: do not trust ICMP-locked PMTU while forwarding

Jan Kara (1):
      ext4: Fix maximum orphan file size check

Jarkko Sakkinen (2):
      KEYS: Return user session keyring on lookup
      KEYS: Reject keyring creation with overridden credentials

Jason Xing (2):
      xsk: set network header on skb at generic transmit
      net: reset the mac header in __dev_direct_xmit()

Jay Hilton (1):
      perf/core: Use the elapsed period for frequency-mode period adjustment

Jeff Barnes (1):
      tracing/user_events: Fail fork when event state duplication fails

Jens Axboe (2):
      io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
      io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Jens Emil Schulz Østergaard (2):
      pinctrl: ocelot: use a raw spinlock for the GPIO regmap
      pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus

Jeremy Dean Clifton (1):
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

Jiayuan Chen (1):
      tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

Jie Zhang (3):
      drm/msm/devfreq: Record idle_time at GPU idle onset
      drm/msm/a6xx: Fix GMU shutdown idle check
      drm/msm: Fix sched_prio inversion within a ring

Jingxuan Xie (1):
      af_packet: prepare the virtio header before reserving an RX frame

Jingyi Sun (1):
      sched/pelt: Avoid 32-bit overflow in accumulate_sum()

Jinjie Ruan (1):
      net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

Jinke Han (1):
      x86/kprobes: Fix boundary check in insn_jump_into_range()

Jiri Slaby (SUSE) (1):
      serial: rp2: remove ports on IRQ request failure in probe

Joas Antonio dos Santos (1):
      Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response

Joe Damato (2):
      bnxt_en: return the RING_FREE status to callers
      bnxt_en: check HWRM response if completion never arrives

Johan Hovold (2):
      USB: serial: mct_u232: fix NULL-deref on open() failure
      tty: reset ldisc to N_TTY on reopen after hangup

Johannes Berg (5):
      wifi: mac80211: only operate on TDLS peers in the TDLS code
      wifi: cfg80211: restore netns_immutable on failures
      wifi: cfg80211: undo netns switch if renaming the wiphy fails
      wifi: cfg80211: get the wiphy out of a dying network namespace
      wifi: mac80211: fix TPE in channel switch wrapper parsing

Johannes Thumshirn (1):
      btrfs: zoned: fix possible race for reserved_active_zones

John David Anglin (1):
      parisc: uaccess: Avoid double evaluation of ptr in __get_user()

John Garry (1):
      scsi: core: Clear cmd->flags for terminal queuing error

Jonathan Bastari Thamrin (1):
      mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region()

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Josef Bacik (4):
      blk-mq: set up a queue under tag_list_lock
      bpf, sockmap: Write sg.start when recvmsg() faults
      bpf, sockmap: Don't let an SK_DROP verdict stick
      bpf, sockmap: Clear the resume state of a stopped psock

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
      xfrm: fix selector matching for IPv6 atomic fragments

Kaixuan Li (1):
      ext4: don't read past the UAPI struct in GROUP_ADD

Kalesh Singh (1):
      mm: swap: make swap_header badpages a flexible array

Kalpesh Solanki (2):
      bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
      tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK

Keisuke Tsukuda (2):
      usb: gadget: f_hid: keep GET_REPORT request across disable
      net: fec: fix TSO DMA mapping failure handling

Keith Busch (1):
      blk-mq: set RQF_USE_SCHED when the operation is known

Konstantin Komarov (1):
      fs/ntfs3: disable readahead for compressed files

Krzysztof Karas (1):
      drm/i915/gem: Free sg table on failure to acquire second folio

Krzysztof Kozlowski (2):
      memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal
      memory: atmel-ebi: Disable SMC clock on probe failure

Kuninori Morimoto (1):
      ASoC: add common snd_soc_ret() and use it

Kuniyuki Iwashima (10):
      af_unix: Unify scc_index when finalising SCC in __unix_walk_scc().
      neighbour: Enforce min/max to NDTPA_INTERVAL_PROBE_TIME_MS.
      tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().
      tcp: Fix reqsk abort condition on ICMP errors.
      tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().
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
      ip_gre: clear the optional GRE fields in ipgre_header()
      ip6_gre: clear the optional GRE fields in ip6gre_header()
      ip6_gre: return the full header length from ip6gre_header()
      gtp: don't account echo responses to the ingress device
      tipc: check the monitor record length before reading it
      sctp: use GFP_ATOMIC for ASCONF primitives
      sctp: pick the AUTH key by the data chunk type that is sent

Laurence Oberman (1):
      scsi: scsi_dh_alua: Set handler_data before alua_initialize()

Lee Jones (14):
      thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
      thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
      thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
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

Levi Zim (1):
      tcp_bpf: Fix copied value in tcp_bpf_sendmsg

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

Lin Tzu Yang (3):
      nvmet: fix one-byte overflow in configfs string show callbacks
      gpio: virtuser: report the right dev_name before the device is live
      gpio: virtuser: fix one-byte overflow in lookup entry key show

Linus Walleij (1):
      ASoC: wsa881x: Move custom workaround to gpiolib-of

Liu Chao (2):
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

Lorenzo Stoakes (ARM) (1):
      mm/migrate_device: fix use-after-free of the anon rmap

Louis Sautier (1):
      scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Louis-Alexis Eyraud (1):
      ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error

Luca Leonardo Scorcia (1):
      drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167

Luděk Habarta (1):
      drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Luigi Santivetti (1):
      drm/imagination: use appropriate poll function for non-iomem

Luiz Augusto von Dentz (1):
      Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb

Lukas Czerner (1):
      ext4: fix failed migrate freeing extent tree blocks

Lyude Paul (1):
      usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers

MD Danish Anwar (1):
      arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C

Maciek Machnikowski (1):
      ice: ptp: serialize E825 PHY timer start with PTP lock and incval

Mani Tofigh (1):
      net: don't leave napi->timer queued when deleting a napi

Manik Bajpai (1):
      media: intel/ipu6: serialize vma_list accesses in the DMA ops

Maoyi Xie (1):
      ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Marc Kleine-Budde (1):
      can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB

Marek Szyprowski (4):
      usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit
      clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks
      clk: samsung: exynos5-subcmu: Defer probe until power domains are available
      clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe

Mario Limonciello (2):
      PCI: Cache bridge firmware secondary bus number
      Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"

Mark Korenberg (1):
      btrfs: zoned: finish the zones of a relocated block group

Markus Klotzbuecher (1):
      spi: omap2-mcspi: lock the DMA request bit updates

Masami Hiramatsu (Google) (2):
      bootconfig: Exclude alignment padding from bootconfig max size
      uprobes: Add missing read memory barrier in prepare_uprobe()

Massimo Toscanelli (2):
      usb: gadget: f_ecm: do not notify from ecm_set_alt()
      usb: gadget: f_ncm: do not notify from ncm_set_alt()

Mateusz Nowicki (1):
      mmc: mmci: do not count a data CRC error as a complete transfer

Mathias Nyman (1):
      xhci: check for halted host before accessing virt devices in xhci_check_args()

Matt Turner (4):
      parisc: align the boot wrapper's page-aligned BSS
      parisc: Don't enable interrupts in ipi_interrupt()
      parisc: Don't sleep with pdc_lock held when taking down a CPU
      parisc: unwind: Stop at interruptions from user space

Matthew Brost (1):
      drm/xe: Bump the LRU on a successful page fault

Matthieu Baerts (NGI0) (3):
      mptcp: push queued data on subflows falling back at the handshake
      mptcp: keep an orphan while it can send its data
      mptcp: wake up blocked senders when no sf left

Maíra Canal (2):
      drm/v3d: Fix return if scheduler initialization fails
      drm/v3d: Serialize the scheduler timeout handlers

Mehmet Ilhan Bayoglu (1):
      usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

Melbin K Mathew (3):
      fbdev: bound mode sysfs output to the sysfs buffer
      fbdev: clear fb_info->mode before deleting a videomode
      fbdev: serialize mode sysfs access with lock_fb_info()

Miao Li (1):
      usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0

Michael Chan (1):
      bnxt_en: Refactor TX ring free logic

Michael Haener (2):
      mmc: add ISSI IS22TF128G to fixed secure erase time quirk
      mmc: core: saturate erase timeout instead of overflowing

Michael McAllister (1):
      Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev

Michael Strauss (1):
      drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable

Michail Andreas Michalopoulos (1):
      smb: compress: fix LZ77 match length on big-endian

Michal Luczaj (1):
      net: splice: Drop unused @pipe

Michal Pecio (2):
      usb: hcd: Cancel BH giveback works on removal
      usb: xhci: Fix ep0 maxpacket update on enabled slots

Mika Westerberg (1):
      thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY

Mike Rapoport (Microsoft) (1):
      s390/kdump: Write protect the crash kernel memory by its virtual address

Mikko Perttunen (2):
      arm64: tegra: Override ethernet FIFO sizes on Tegra194
      soc/tegra: pmc: Support nested PMC power domains

Miklos Szeredi (2):
      virtiofs: retry request submission from the worker on -ENOMEM
      virtiofs: zero the reply region of the argument buffer

Ming Lei (1):
      block: move blk_mq_add_queue_tag_set() after blk_mq_map_swqueue()

Miroslav Cimerman (1):
      btrfs: zoned: skip missing devices when releasing active zone reservations

Mohammad Shahid (1):
      tcp: fix division by zero in tcp_cong_avoid_ai()

Moshe Shemesh (1):
      net/mlx5: fs, add counter object to flow destination

Myeonghun Pak (6):
      usb: mtu3: Prevent dr_work rearm during teardown
      usb: gadget: tegra-xudc: Unregister VBUS notifier
      usb: gadget: tegra-xudc: Disable reset delayed works
      usb: gadget: m66592-udc: Free the IRQ before unmapping registers
      usb: gadget: pch_udc: Disable VBUS work before removing the gadget
      memstick: rtsx_usb_ms: disable poll_card work on removal

Namjae Jeon (1):
      ksmbd: fix durable reconnect context parsing

Nguyen Cong Thanh (1):
      can: mcp251x: deliver the TX echo before RX frames of the same pass

Nguyen Minh Tien (1):
      usb: musb: Disable the D+ pullup during system suspend

Nguyen Ngoc Thang (1):
      rds: free zerocopy cookies when the socket is destroyed

Nhat Tran (1):
      watchdog: core: Don't report time left for a stopped watchdog

Nickolai Zeldovich (2):
      riscv: mm: Define PAGE_KERNEL_RO
      xarray: clear the new head's parent before freeing the old head

Nicolas Dichtel (2):
      skbuff: kill skb_flow_get_ports()
      net: remove '__' from __skb_flow_get_ports()

Nikhil P. Rao (2):
      ionic: reject Tx ring sizes below the minimum
      ionic: limit TSO segments to the minimum Tx ring size

Nikolaos Gkarlis (2):
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command

Nikolay Aleksandrov (1):
      net: bridge: vlan: fix bugs caused by switchdev deletion errors

Nilesh Javali (1):
      scsi: qla2xxx: Take the port from ISP control/status

Oliver F. Brown (1):
      phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow

Oliver Hartkopp (3):
      can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state
      can: bcm: copy the CAN frames outside of lock_sock()
      can: isotp: reject socket options while a transfer is active

Omar Ramadan (2):
      amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP
      amt: make pre-query report drops visible

Orgad Shaneh (1):
      mtd: cfi_cmdset_0002: also clamp the write buffer of an x16 part strapped to x8

Pablo Neira Ayuso (3):
      netfilter: nf_nat: unregister and release hooks on error
      netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
      netfilter: nf_conntrack_reasm: do not set transport header to fragment header

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Paul Moses (2):
      perf record: Skip affinity for per-thread mmap buffers
      tcp: Skip congestion control updates for the same instance

Pavel Begunkov (2):
      io_uring/rsrc: export io_check_coalesce_buffer
      io_uring: don't vmap single page regions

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

Petr Vaganov (2):
      mac802154: fix uninit-value in ieee802154_header_create()
      selinux: fix uninit-value in selinux_socket_connect_helper()

Phat Dinh (1):
      perf/core: Fix UAF from remove_on_exec with perf_event_open()

Philipp Stanner (2):
      dma-buf: dma-fence: Fix timestamp misordering
      drm/amdgpu: Fix timestamp misordering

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

Przemek Kitszel (1):
      ice: lock VF config while changing its MSI-X vector count

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Qiliang Yuan (2):
      ext4: fix shrinker scan budget accounting in ext4_es_scan()
      jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()

Qing Wang (1):
      perf/core: Preserve parent lost counts in inherited group reads

Ricardo Ribalda (1):
      media: videobuf2: publish buffers in bufs_bitmap under mmap_lock

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Robertus Diawan Chris (1):
      ASoC: soc-utils: Add missing va_end in snd_soc_ret()

Roman Gushchin (1):
      6lowpan: fix netdev_priv() type confusion in lowpan_event()

Rosen Penev (8):
      gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      gpio: mvebu: fix Armada XP per-CPU mask register save/restore
      gpio: mvebu: restore suspend-time irq masks under gc->lock
      gpio: mvebu: don't re-mask irqs unmasked during early resume
      gpio: mvebu: don't request the PWM GPIO under a spinlock
      gpio: mvebu: report the PWM line's own enable bit
      hwmon: (it87) Clamp limit values before converting them
      hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Ruide Cao (3):
      ipv6: udp: revalidate flowlabel after ancillary data
      ipv6: raw: revalidate flowlabel after ancillary data
      l2tp: revalidate IPv6 flowlabel after ancillary data

Runyu Xiao (1):
      memory: fsl_ifc: guard optional NAND IRQ cleanup

Ryan Brue (2):
      drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP
      usb: mtu3: don't run gadget completion callbacks with interrupts disabled

SJ Park (1):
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

Shakeel Butt (2):
      cgroup/freezer: test the freeze trap bit under siglock
      cgroup: don't lose a task in css_task_iter when a migration fails

Shao Mingyin (2):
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

Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

Shunsuke Nagashima (1):
      wifi: ath10k: fix status of bundled mgmt tx completions

Simon Mikuda (3):
      Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
      Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
      Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Simon Schippers (2):
      veth: wake a stopped peer txq beyond real_num_tx_queues
      veth: wake the peer txq when deleting NAPI

Sinan Turunc (1):
      ALSA: usx2y: Account for every period a URB completes

Sreeraj S Kurup (4):
      ALSA: compress: Set metadata_set only after successful callback
      nvmet: clean up DH group state on initialization failure
      nvmet: reject invalid write-protect feature values
      ALSA: memalloc: Fix DMA allocation retry cleanup

Stanley Jhu (1):
      scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Stefan Ghetu (1):
      nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len

Stefan Metzmacher (1):
      smb: client: use a counter for the nonce of encrypted messages

Stephen Smalley (1):
      selinux: check FILE__MAP when rechecking remapped backing files

Steven Rostedt (2):
      tracing/probes: Zero out faulted dereferenced fields
      ftrace: Use guard for match_records()

Sung Byeongchan (1):
      safesetid: use real GID for GID policy lookup

Sungwoo Kim (1):
      ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Suyuan Wang (3):
      i2c: sh_mobile: Disable runtime PM on probe failure
      drm/imagination: Destroy the common FW object when HWRT data setup fails
      drm/imagination: Don't truncate the layer count in max_rts

Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

TAKANO Mitsuhiro (1):
      perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT

Takashi Iwai (4):
      ALSA: pcm: Reject hw_params with buffer size changes while mmapped
      ALSA: pcm: Prohibit linking from/to OSS substream
      ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
      ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors

Tanmay Jagdale (1):
      i2c: octeon: Fix infinite loop in clock divisor calculation

Tao Zou (1):
      scsi: target: tcmu: Fix inode use-after-free in global data block pool

Tariq Toukan (1):
      net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure

Tejun Heo (1):
      workqueue: Fix drain_workqueue() missing work items chained across pwqs

ThangNN99 (1):
      ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()

Thomas Fourier (1):
      memstick: ms_block: fix double free in msb_ftl_initialize() error path

Thomas Hellström (1):
      drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

Thomas Touhey (1):
      usb: storage: add quirks for CASIO calculators

Thomas Zimmermann (1):
      drm/ast: Add an option to disable Write-Combine

Tina Zhang (1):
      x86/cpu/hygon: Work around XSAVES Erratum 1386

Todd Freed (5):
      ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
      ipv6: don't send redirects for decrypted skbs
      ipv4: icmp: don't quote decrypted payload in icmp errors
      net/mlx5e: ring the tx doorbell when an accel offload drops a packet
      net: don't fragment decrypted skbs

Tomasz Figa (2):
      media: videobuf2: Attach deduplicated DMA-buf using maximum plane length
      media: videobuf2: Fix dma_buf reference leak on __prepare_dmabuf() error path

Tomás Senart (1):
      io_uring/net: recheck buffer exhaustion after bundled receives

Tristan Madani (1):
      wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary

Tung Nguyen (3):
      tipc: fix memory leak on error path in tipc_mcast_xmit()
      tipc: reject implicit connection using service-range sent from connection-oriented socket
      tipc: reject SYN sent from a connection-oriented socket to a datagram server

Tvrtko Ursulin (1):
      drm/etnaviv: Release context id on failure

Tzung-Bi Shih (2):
      Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
      Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails

Umesh Nerlige Ramappa (6):
      drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
      drm/i915/pmu: Use a delayed wakeref put in get_rc6()
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer

Uri Dar (1):
      net/mlx5: Enter error state on surprise removal

Uros Bizjak (1):
      bpf: Include <linux/prandom.h> instead of <linux/random.h>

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

Vinayak Katoch (1):
      misc: fastrpc: fix NULL rpdev dereference when session alloc fails

Vincent Donnefort (3):
      tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
      ring-buffer: Avoid reader_lock deadlock during panic
      ring-buffer: Let the reader spin on head page update

Vincent Jardin (1):
      ipv6: check the scope of the best source address candidate in a VRF

Vineet Gupta (1):
      kbuild: move gcc's -Wconstant-logical-operand to W=2

Vitor Soares (1):
      wifi: brcmfmac: skip bus_reset cancel when the work was never initialized

Wajeeh Atrash (1):
      net: ena: set admin device pointer before queue allocations

Walter Weber (1):
      ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering

Wang Haoran (1):
      IB/usnic: fix wild pointer dereference in usnic_ib_qp_grp_dump_rows()

Weibin Liu (1):
      scsi: mpt3sas: Validate data_out size before SMP link-reset check

Weidong Wang (2):
      scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
      net/rds: tcp: bound the memory held for an incoming message

Weihong Guan (4):
      Bluetooth: hci_sync: Set random address on the set's handle
      Bluetooth: hci_sync: Remove an advertising set by its handle
      Bluetooth: hci_sync: Drop the command's sk reference
      USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F

Weiqin Zhu (1):
      usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A

Wenbo Sun (3):
      net: dcb: flush rewrite table on device unregister
      team: validate the length of U32 and S32 option data
      ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Wentao Guan (1):
      inet: reject unhashed sockets during timewait purge

Wentao Liang (2):
      net/x25: release the route on a nonblocking connect
      Input: pinephone-keyboard - fix firmware node reference leak

Wenwu Hou (1):
      tracing/hwlat: Do the latency calculations in nanoseconds

William Tu (2):
      net/mlx5e: Move async ICOSQ lock into ICOSQ struct
      net/mlx5e: Use regular ICOSQ for triggering NAPI

Xiang Mei (3):
      udp: unlink GSO segments before per-segment receive
      wifi: cfg80211: don't parse the SNAP header of a too-short A-MSDU subframe
      wifi: nl80211: reject ADD_LINK for an already valid link ID

Xiangwu Lai (1):
      scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove

Xiaolei Wang (1):
      mmc: core: use GFP_NOIO for SD cache flush buffers

Xin Long (1):
      sctp: validate SACK pull length against chunk length, not skb length

Xinsheng Zhu (1):
      usb: gadget: f_ncm: prevent double-free of OS descriptor table

Xu Rao (1):
      usb: gadget: f_printer: Fix fsync waiting for active transfers

Xuanqiang Luo (1):
      mac802154: avoid extra skb references in RX queues

Yao Sang (1):
      nvme: fix command effects log lifetime for multipath heads

Yaohan Li (2):
      scsi: ufs: core: Disable exception work before removing hwmon
      usb: gadget: u_audio: call period elapsed under the stream lock

Ye Weihua (2):
      ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
      ASoC: fsl_easrc: fix lock leak in release_context()

Yehyeong Lee (2):
      scsi: target: iscsi: Run the Time2Retain handler in process context
      usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC

Yichong Chen (6):
      ext4: clear journal restart indication after inserting extent
      ext4: don't clobber the migration error in ext4_ext_migrate()
      ext4: cap migration extent length at EXT_INIT_MAX_LEN
      ext4: don't free the tmp_inode tree after a partial migration swap
      ext4: drop tmp inode ownership before migration cleanup
      ext4: fix the logical block counter overflow in indirect migration

Yifan Feng (3):
      erofs: keep the current mount options on remount
      ftrace: Reject "!!" in front of a set_ftrace_filter command
      mm/damon/core: do not overwrite wmarks.activated in damos_commit()

Yifan Zhang (1):
      mac802154: validate pinned interface before beacon transmission

Yifei Sun (1):
      ipv4: keep scanning the leaf when a nexthop object is unusable

Yige Jiang (1):
      drm/mediatek: Keep the mutex node reference across deferred binds

Yingjie Wang (1):
      usb: gadget: midi2: copy configfs strings for live functions

Youssef Samir (1):
      accel/qaic: Harden checks in BO execute and wait IOCTLs

Yu Zhang (2):
      usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock
      usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure

YuanZhe Liu (1):
      wifi: mac80211: handle failure to re-add interface on address change

Yuanfu Xie (1):
      watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled

Yuchao Zhang (1):
      wifi: mac80211: drop oversized fragments to avoid extra_len overflow

Yuho Choi (2):
      nvme-pci: shut down the controller if disabling the HMB fails on suspend
      pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yuwei Chen (1):
      pmdomain: samsung: fix device node leak in exynos_pd_probe()

Zhan Xusheng (1):
      ext4: fix readdir position truncation on 32-bit kernels

Zhang Jiao (1):
      parisc: fix incorrect resource flags assignment in eisa_probe()

Zhang Yi (1):
      ext4: fix extent status cache clearing when truncating inline data

ZhangGuoDong (1):
      smb: client: fix file name conversion on big-endian systems

Zhao Li (2):
      Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
      wifi: mac80211: parse wrapper TPE elements without an extension offset

ZhaoJinming (1):
      Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Zhenwen Liang (5):
      tracing: Order var_set against the variable value in tracing_map
      KEYS: encrypted: Wait for RCU callbacks before module unload
      KEYS: trusted: Wait for RCU callbacks before module unload
      nvme-tcp: avoid overflow in the R2T length check
      smb: client: use clear_and_wake_up_bit() for the inode flag bits

Zhikai Zhai (1):
      drm/amd/display: Power up eDP when detect link

Zhiling Zou (1):
      xfrm: ipcomp: account full fragment pages in truesize

Zhu Ling (1):
      mmc: core: Mark the end of a truncated scatterlist

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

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

guolingxing (8):
      ext4: report unwritten extent conversion failures as writeback errors
      jbd2: check return value of blkdev_issue_flush() when checkpointing
      ext4: record writeback error when discarding pages on failed delalloc
      ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
      ext4: check return value of blkdev_issue_flush() when initializing inode tables
      ext4: check return value of blkdev_issue_flush() when starting a fast commit
      jbd2: check return value of blkdev_issue_flush() when committing
      jbd2: check return value of blkdev_issue_flush() for async commits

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

