Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685837;
	b=n6FvYLHYS0ydzXWRjisWTv6lHGNwljR4qpTLV8n09H3eXcYZCuI46zMehh17fvoI9b8/
	 awyd3bLUzixY5V7V7g6QIU4dgUPQ0nXeHWCeMqr9fJpktvLKEf3zMX8VNMgU54VNDRaDL
	 NpmRArXLd+ws1suQniRoZHnG9aPDrDk03wiiYUzCJiGcJwI9uWEulEEzZ74yU9waSvupD
	 qEXQme8Spgu3CK617m3FYEbDYTgyAJEaM7UAM2Q0iMi15EGpj/VbvUPK9e1ag6aVzBrQS
	 aDavYxrwRX0qa6T+9R0yt6ZEzWFhT4y2cl6zJU1w63MIOK/NZbia78JPT5Ebi2K+sBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CN742vx2WrGcxnVbKHamevgHEQu/plL8LDsJU12Rzxs=;
	b=VcPpVpaxsdie2Mgb/Nz6/HpktTCLORnYoMWc/OpHOuFtidvNdG48M+k9lguxmz9X+/5T
	 XdEJqNVsLpM0ETjFbIxkyuw7RPrUGzgBMO5oLvIs8+Yh5XqDPD7SdeZH2Nou/dlVxF0ut
	 P+hkWDgNdTfd9hmm1BiEsgzq5ACKRqrwiRlaIdiA/dSK7VNQY1LRpKMb9gX2mO3irqLUY
	 zjmAv1DDIfLVdvrUnkg7xIyuESfpSzHsDa4DL9nM0JiWFIw0M4AvMQlcmP6CDM8hPNCsp
	 jNHtuSKR/XSNv+Bb49SMzLW/I4QjZ7Q83A7oylsdDCkZg9nM7yTnRhmwEm4B2htzRDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FN6t7AFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63590606A32F;
	Sat, 19 Dec 2026 13:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FN6t7AFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B13571F000DA;
	Sat, 19 Dec 2026 13:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797685837;
	bh=CN742vx2WrGcxnVbKHamevgHEQu/plL8LDsJU12Rzxs=;
	h=From:To:Cc:Subject:Date;
	b=FN6t7AFexLoHxPdWRKMiZIWKaQs0PPt6Ke5BwHKeFG0V2zy2gDIWUyNGmNJHeJ2yG
	 ohJ2SAvItjgzO3B9iY5CV8zgzO8c4QALXQ5qNRVL55Cr4jqzCK8kNItOMMqcPPdTWj
	 9jLG5Ctnfabt1UHqB86L1DNeb0Y+e+qnjYV8XZaY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.6.166
Date: Sat, 19 Dec 2026 14:00:33 +0100
Message-ID: <2026121934-mandarin-unseen-9713@gregkh>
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

I'm announcing the release of the 6.6.166 kernel.

All users of the 6.6 kernel series must upgrade.

The updated 6.6.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.6.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/bpf/map_sockmap.rst                                |    4 
 Documentation/networking/ip-sysctl.rst                           |    2 
 Documentation/security/keys/core.rst                             |    7 
 Documentation/watchdog/watchdog-parameters.rst                   |    7 
 Makefile                                                         |    2 
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi                 |    1 
 arch/arm64/boot/dts/nvidia/tegra194.dtsi                         |    3 
 arch/arm64/include/asm/neon-intrinsics.h                         |   24 
 arch/arm64/lib/Makefile                                          |    3 
 arch/arm64/lib/xor-neon-init.c                                   |   40 
 arch/arm64/lib/xor-neon.c                                        |   48 
 arch/arm64/lib/xor-neon.h                                        |   37 
 arch/arm64/mm/proc.S                                             |    1 
 arch/parisc/boot/compressed/vmlinux.lds.S                        |    3 
 arch/parisc/include/asm/uaccess.h                                |    5 
 arch/parisc/kernel/smp.c                                         |   11 
 arch/parisc/kernel/unwind.c                                      |   17 
 arch/riscv/include/asm/pgtable.h                                 |    1 
 arch/x86/entry/entry_64.S                                        |    8 
 arch/x86/include/asm/kvm_host.h                                  |    2 
 arch/x86/include/asm/nospec-branch.h                             |   86 -
 arch/x86/kernel/cpu/bugs.c                                       |   39 
 arch/x86/kernel/cpu/hygon.c                                      |   27 
 arch/x86/kernel/kprobes/opt.c                                    |    2 
 arch/x86/kvm/hyperv.h                                            |   32 
 arch/x86/kvm/kvm_onhyperv.h                                      |   20 
 arch/x86/kvm/lapic.c                                             |    5 
 arch/x86/kvm/svm/hyperv.h                                        |    4 
 arch/x86/kvm/svm/nested.c                                        |   10 
 arch/x86/kvm/svm/svm_onhyperv.c                                  |   10 
 arch/x86/kvm/vmx/nested.c                                        |   10 
 arch/x86/kvm/vmx/vmx.c                                           |   14 
 arch/x86/kvm/x86.c                                               |    4 
 arch/x86/lib/retpoline.S                                         |    6 
 block/bio.c                                                      |   33 
 block/blk-lib.c                                                  |   28 
 drivers/ata/ahci.c                                               |   14 
 drivers/ata/libata-core.c                                        |  520 +++++-----
 drivers/ata/libata-sata.c                                        |    2 
 drivers/ata/libata-scsi.c                                        |    9 
 drivers/ata/libata-sff.c                                         |   10 
 drivers/ata/libata-transport.c                                   |    6 
 drivers/ata/pata_it821x.c                                        |    4 
 drivers/ata/sata_sil.c                                           |    2 
 drivers/bluetooth/btintel.c                                      |   11 
 drivers/bluetooth/btrtl.c                                        |    9 
 drivers/bluetooth/hci_h4.c                                       |    5 
 drivers/bluetooth/hci_mrvl.c                                     |   14 
 drivers/bluetooth/hci_serdev.c                                   |   46 
 drivers/bluetooth/hci_vhci.c                                     |    5 
 drivers/char/mem.c                                               |    2 
 drivers/clk/samsung/clk-exynos-audss.c                           |   33 
 drivers/clk/samsung/clk-exynos5-subcmu.c                         |   27 
 drivers/cpuidle/cpuidle-psci-domain.c                            |   10 
 drivers/cxl/core/region.c                                        |   11 
 drivers/dma-buf/dma-fence.c                                      |    9 
 drivers/firmware/efi/efi.c                                       |    6 
 drivers/firmware/efi/libstub/arm64.c                             |    1 
 drivers/firmware/efi/libstub/efistub.h                           |    8 
 drivers/firmware/efi/libstub/x86-stub.c                          |    4 
 drivers/firmware/efi/vars.c                                      |    4 
 drivers/gpio/gpio-davinci.c                                      |    9 
 drivers/gpio/gpio-mmio.c                                         |    4 
 drivers/gpio/gpio-mvebu.c                                        |  192 ++-
 drivers/gpio/gpio-mxc.c                                          |    9 
 drivers/gpio/gpio-omap.c                                         |   18 
 drivers/gpio/gpio-pca953x.c                                      |   15 
 drivers/gpio/gpio-sifive.c                                       |    2 
 drivers/gpio/gpio-tps6586x.c                                     |    3 
 drivers/gpio/gpio-twl6040.c                                      |    3 
 drivers/gpio/gpiolib-cdev.c                                      |   10 
 drivers/gpio/gpiolib-of.c                                        |   15 
 drivers/gpio/gpiolib.c                                           |  158 ++-
 drivers/gpio/gpiolib.h                                           |   11 
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c                          |    6 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c                          |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c                       |   29 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c                          |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                           |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                         |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                             |   50 
 drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c             |    6 
 drivers/gpu/drm/amd/display/dc/link/link_detection.c             |   15 
 drivers/gpu/drm/ast/Kconfig                                      |    9 
 drivers/gpu/drm/ast/ast_mm.c                                     |   13 
 drivers/gpu/drm/bridge/nwl-dsi.c                                 |    6 
 drivers/gpu/drm/bridge/tc358762.c                                |    6 
 drivers/gpu/drm/etnaviv/etnaviv_drv.c                            |    4 
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c                   |    4 
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c                        |    2 
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c                |   24 
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c                         |    7 
 drivers/gpu/drm/mediatek/mtk_drm_crtc.c                          |   12 
 drivers/gpu/drm/mediatek/mtk_drm_drv.c                           |    1 
 drivers/gpu/drm/mediatek/mtk_dsi.c                               |    6 
 drivers/gpu/drm/mediatek/mtk_hdmi.c                              |    9 
 drivers/gpu/drm/meson/meson_dw_hdmi.c                            |    4 
 drivers/gpu/drm/msm/msm_gpu_devfreq.c                            |    3 
 drivers/gpu/drm/nouveau/nouveau_fence.c                          |    1 
 drivers/gpu/drm/nouveau/nvkm/core/intr.c                         |    4 
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c                 |    3 
 drivers/gpu/drm/stm/Kconfig                                      |    1 
 drivers/gpu/drm/vc4/vc4_dsi.c                                    |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                              |    6 
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c                             |   10 
 drivers/hwmon/Kconfig                                            |    4 
 drivers/hwmon/aquacomputer_d5next.c                              |    5 
 drivers/hwmon/emc2305.c                                          |    2 
 drivers/hwmon/it87.c                                             |   55 -
 drivers/hwmon/tmp513.c                                           |    9 
 drivers/hwmon/vexpress-hwmon.c                                   |    4 
 drivers/i2c/busses/i2c-qcom-geni.c                               |    2 
 drivers/i2c/busses/i2c-sh_mobile.c                               |    5 
 drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c             |    5 
 drivers/iio/dac/ad5758.c                                         |    4 
 drivers/iio/light/hid-sensor-als.c                               |   16 
 drivers/infiniband/core/nldev.c                                  |    5 
 drivers/infiniband/hw/bnxt_re/ib_verbs.c                         |    4 
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c                       |   73 +
 drivers/infiniband/hw/irdma/verbs.c                              |    3 
 drivers/infiniband/hw/mlx4/mr.c                                  |    3 
 drivers/infiniband/hw/mthca/mthca_memfree.c                      |    2 
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c                    |   13 
 drivers/input/keyboard/atkbd.c                                   |   24 
 drivers/input/keyboard/matrix_keypad.c                           |   10 
 drivers/input/keyboard/pinephone-keyboard.c                      |   30 
 drivers/input/misc/axp20x-pek.c                                  |    6 
 drivers/input/misc/xen-kbdfront.c                                |   19 
 drivers/input/mouse/cyapa_gen5.c                                 |   31 
 drivers/input/rmi4/rmi_driver.c                                  |    2 
 drivers/input/touchscreen/raydium_i2c_ts.c                       |   18 
 drivers/input/touchscreen/sx8654.c                               |    7 
 drivers/input/touchscreen/wacom_w8001.c                          |    2 
 drivers/media/pci/intel/ivsc/mei_csi.c                           |   15 
 drivers/memory/fsl_ifc.c                                         |  107 +-
 drivers/memstick/core/memstick.c                                 |    2 
 drivers/memstick/core/ms_block.c                                 |   13 
 drivers/memstick/core/mspro_block.c                              |    9 
 drivers/misc/fastrpc.c                                           |   19 
 drivers/mmc/core/block.c                                         |    1 
 drivers/mmc/core/card.h                                          |    1 
 drivers/mmc/core/core.c                                          |   19 
 drivers/mmc/core/quirks.h                                        |    9 
 drivers/mmc/core/sd.c                                            |    4 
 drivers/mmc/core/sdio_bus.c                                      |   24 
 drivers/mmc/host/mmci.c                                          |    5 
 drivers/mmc/host/mmci_stm32_sdmmc.c                              |   28 
 drivers/mmc/host/sh_mmcif.c                                      |   23 
 drivers/mmc/host/sunxi-mmc.c                                     |    6 
 drivers/mtd/chips/cfi_cmdset_0002.c                              |   13 
 drivers/mtd/nand/spi/core.c                                      |    2 
 drivers/net/amt.c                                                |   46 
 drivers/net/bonding/bond_main.c                                  |    9 
 drivers/net/can/spi/mcp251x.c                                    |   36 
 drivers/net/can/usb/gs_usb.c                                     |    2 
 drivers/net/ethernet/amazon/ena/ena_com.c                        |    2 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                     |    1 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                        |    9 
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c                   |   47 
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c                 |    3 
 drivers/net/ethernet/freescale/fec_main.c                        |   21 
 drivers/net/ethernet/huawei/hinic/hinic_main.c                   |    5 
 drivers/net/ethernet/huawei/hinic/hinic_port.c                   |   28 
 drivers/net/ethernet/intel/ice/ice_lag.c                         |    5 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                  |    8 
 drivers/net/ethernet/mellanox/mlx5/core/health.c                 |   12 
 drivers/net/ethernet/mellanox/mlx5/core/lib/vxlan.c              |   24 
 drivers/net/ethernet/mellanox/mlx5/core/main.c                   |    1 
 drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h              |    1 
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c                   |    3 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c            |    4 
 drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c              |   12 
 drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c          |    6 
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c              |    1 
 drivers/net/ethernet/via/via-rhine.c                             |   12 
 drivers/net/gtp.c                                                |    5 
 drivers/net/ipvlan/ipvlan_main.c                                 |   12 
 drivers/net/phy/bcm-phy-ptp.c                                    |    3 
 drivers/net/tap.c                                                |    2 
 drivers/net/team/team_core.c                                     |    8 
 drivers/net/tun.c                                                |    4 
 drivers/net/usb/ipheth.c                                         |   23 
 drivers/net/wireless/ath/ath10k/wmi.c                            |    2 
 drivers/net/wireless/ath/ath9k/ath9k.h                           |    3 
 drivers/net/wireless/ath/ath9k/beacon.c                          |   10 
 drivers/net/wireless/ath/ath9k/htc.h                             |    2 
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c                  |   10 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c        |    3 
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c          |    2 
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c                      |    2 
 drivers/nvdimm/namespace_devs.c                                  |   11 
 drivers/nvme/host/core.c                                         |   42 
 drivers/nvme/host/fc.c                                           |   26 
 drivers/nvme/host/nvme.h                                         |    4 
 drivers/nvme/host/pci.c                                          |   15 
 drivers/nvme/host/pr.c                                           |    4 
 drivers/nvme/host/tcp.c                                          |    2 
 drivers/nvme/host/trace.c                                        |    2 
 drivers/nvme/target/admin-cmd.c                                  |    1 
 drivers/nvme/target/auth.c                                       |   67 -
 drivers/nvme/target/configfs.c                                   |   13 
 drivers/nvme/target/zns.c                                        |   34 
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
 drivers/pinctrl/qcom/pinctrl-msm.c                               |   17 
 drivers/pinctrl/qcom/pinctrl-sc8180x.c                           |    1 
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c                         |   11 
 drivers/pmdomain/imx/gpc.c                                       |   28 
 drivers/pmdomain/imx/imx8m-blk-ctrl.c                            |    4 
 drivers/pmdomain/renesas/rcar-sysc.c                             |    7 
 drivers/pmdomain/samsung/exynos-pm-domains.c                     |    1 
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
 drivers/spi/spi-omap2-mcspi.c                                    |    7 
 drivers/spi/spi-zynqmp-gqspi.c                                   |    3 
 drivers/target/iscsi/iscsi_target.c                              |   14 
 drivers/target/iscsi/iscsi_target_erl0.c                         |   18 
 drivers/target/iscsi/iscsi_target_erl0.h                         |    1 
 drivers/target/iscsi/iscsi_target_login.c                        |    1 
 drivers/target/iscsi/iscsi_target_nego.c                         |    4 
 drivers/target/target_core_user.c                                |    7 
 drivers/tee/optee/notif.c                                        |    2 
 drivers/thermal/intel/int340x_thermal/int3400_thermal.c          |    3 
 drivers/thermal/intel/intel_hfi.c                                |    5 
 drivers/thunderbolt/xdomain.c                                    |   12 
 drivers/tty/serial/rp2.c                                         |    4 
 drivers/tty/tty_io.c                                             |    2 
 drivers/ufs/host/ufs-sprd.c                                      |    8 
 drivers/ufs/host/ufshcd-pci.c                                    |    4 
 drivers/usb/class/cdc-acm.c                                      |    6 
 drivers/usb/core/hcd.c                                           |    4 
 drivers/usb/core/quirks.c                                        |   40 
 drivers/usb/dwc2/gadget.c                                        |    4 
 drivers/usb/dwc3/core.c                                          |    1 
 drivers/usb/dwc3/gadget.c                                        |    2 
 drivers/usb/dwc3/host.c                                          |    4 
 drivers/usb/gadget/configfs.c                                    |    3 
 drivers/usb/gadget/function/f_ecm.c                              |    8 
 drivers/usb/gadget/function/f_fs.c                               |   32 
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
 drivers/usb/gadget/udc/r8a66597-udc.c                            |   12 
 drivers/usb/gadget/udc/tegra-xudc.c                              |    6 
 drivers/usb/host/pci-quirks.c                                    |   22 
 drivers/usb/host/xhci-ring.c                                     |    6 
 drivers/usb/host/xhci.c                                          |   20 
 drivers/usb/mtu3/mtu3_core.c                                     |    5 
 drivers/usb/musb/musb_core.c                                     |   31 
 drivers/usb/musb/musb_dsps.c                                     |   11 
 drivers/usb/phy/phy-gpio-vbus-usb.c                              |    8 
 drivers/usb/serial/f81232.c                                      |    3 
 drivers/usb/serial/mct_u232.c                                    |    2 
 drivers/usb/storage/unusual_devs.h                               |   19 
 drivers/usb/typec/ucsi/ucsi_acpi.c                               |   31 
 drivers/virtio/virtio.c                                          |    4 
 drivers/watchdog/aspeed_wdt.c                                    |    9 
 drivers/watchdog/da9063_wdt.c                                    |   13 
 drivers/watchdog/dw_wdt.c                                        |    1 
 drivers/watchdog/imx2_wdt.c                                      |   13 
 drivers/watchdog/sbsa_gwdt.c                                     |    9 
 drivers/watchdog/watchdog_dev.c                                  |    3 
 fs/btrfs/file.c                                                  |   24 
 fs/btrfs/volumes.c                                               |    1 
 fs/btrfs/zoned.c                                                 |   44 
 fs/btrfs/zoned.h                                                 |    3 
 fs/dcache.c                                                      |    4 
 fs/efivarfs/vars.c                                               |    2 
 fs/erofs/super.c                                                 |    5 
 fs/ext4/dir.c                                                    |    2 
 fs/ext4/ext4.h                                                   |    1 
 fs/ext4/extents.c                                                |   80 +
 fs/ext4/extents_status.c                                         |   32 
 fs/ext4/fast_commit.c                                            |   71 -
 fs/ext4/ialloc.c                                                 |    7 
 fs/ext4/indirect.c                                               |    2 
 fs/ext4/inline.c                                                 |   14 
 fs/ext4/inode.c                                                  |   26 
 fs/ext4/ioctl.c                                                  |    6 
 fs/ext4/migrate.c                                                |   40 
 fs/ext4/orphan.c                                                 |    8 
 fs/ext4/page-io.c                                                |    2 
 fs/ext4/super.c                                                  |    3 
 fs/ext4/xattr.c                                                  |    8 
 fs/fuse/virtio_fs.c                                              |   41 
 fs/iomap/buffered-io.c                                           |    5 
 fs/jbd2/checkpoint.c                                             |   10 
 fs/jbd2/commit.c                                                 |   13 
 fs/jbd2/journal.c                                                |   31 
 fs/namei.c                                                       |    4 
 fs/namespace.c                                                   |    9 
 fs/nfs/delegation.c                                              |   13 
 fs/nfs/nfs4_fs.h                                                 |    1 
 fs/nfs/nfs4proc.c                                                |   29 
 fs/nfs/nfs4state.c                                               |   12 
 fs/nfs/super.c                                                   |    2 
 fs/ocfs2/journal.c                                               |    1 
 fs/pnode.c                                                       |   15 
 fs/smb/client/cifs_unicode.c                                     |    6 
 fs/smb/client/cifsacl.c                                          |    2 
 fs/smb/client/cifsglob.h                                         |    3 
 fs/smb/client/misc.c                                             |   13 
 fs/smb/client/smb1ops.c                                          |   14 
 fs/smb/client/smb2ops.c                                          |   93 +
 fs/smb/client/smb2pdu.c                                          |   25 
 fs/smb/common/smb2pdu.h                                          |    4 
 fs/smb/server/mgmt/tree_connect.c                                |    9 
 fs/smb/server/misc.c                                             |    3 
 fs/smb/server/smb2pdu.c                                          |   19 
 fs/smb/server/smb2pdu.h                                          |   12 
 fs/smb/server/vfs.c                                              |    5 
 fs/xfs/xfs_bmap_util.c                                           |   49 
 fs/zonefs/super.c                                                |    6 
 include/asm-generic/tlb.h                                        |   10 
 include/linux/bio.h                                              |    2 
 include/linux/bootconfig.h                                       |   24 
 include/linux/bpf_lsm.h                                          |    4 
 include/linux/dma-fence.h                                        |    6 
 include/linux/fs.h                                               |    1 
 include/linux/gpio/driver.h                                      |   11 
 include/linux/libata.h                                           |   71 -
 include/linux/migrate.h                                          |    1 
 include/linux/netdevice.h                                        |   14 
 include/linux/netlink.h                                          |    3 
 include/linux/nfs_xdr.h                                          |    1 
 include/linux/pci.h                                              |    2 
 include/linux/skbuff.h                                           |   15 
 include/linux/swap.h                                             |    2 
 include/linux/trace_events.h                                     |    2 
 include/linux/user_events.h                                      |   18 
 include/net/bluetooth/hci.h                                      |    2 
 include/net/dropreason-core.h                                    |    6 
 include/net/inet_connection_sock.h                               |    3 
 include/net/ip.h                                                 |   12 
 include/net/ipv6.h                                               |    4 
 include/net/netfilter/nf_conntrack_helper.h                      |   15 
 include/net/request_sock.h                                       |    2 
 include/net/tcp.h                                                |   13 
 include/net/xfrm.h                                               |   34 
 include/sound/soc.h                                              |    1 
 include/target/iscsi/iscsi_target_core.h                         |    3 
 include/trace/stages/init.h                                      |    4 
 include/uapi/linux/net_dropmon.h                                 |    2 
 include/uapi/linux/pci_regs.h                                    |    5 
 init/main.c                                                      |   23 
 io_uring/sqpoll.c                                                |    6 
 ipc/msg.c                                                        |   14 
 kernel/bpf/bpf_inode_storage.c                                   |   40 
 kernel/bpf/bpf_lsm.c                                             |    2 
 kernel/bpf/verifier.c                                            |   16 
 kernel/cgroup/cgroup.c                                           |   31 
 kernel/cgroup/freezer.c                                          |   13 
 kernel/events/core.c                                             |  107 +-
 kernel/events/uprobes.c                                          |   24 
 kernel/fork.c                                                    |    8 
 kernel/sched/pelt.c                                              |    4 
 kernel/trace/bpf_trace.c                                         |    7 
 kernel/trace/ftrace.c                                            |   26 
 kernel/trace/ring_buffer.c                                       |   79 +
 kernel/trace/trace.c                                             |   27 
 kernel/trace/trace.h                                             |   19 
 kernel/trace/trace_events.c                                      |    2 
 kernel/trace/trace_events_filter.c                               |   41 
 kernel/trace/trace_events_trigger.c                              |    5 
 kernel/trace/trace_events_user.c                                 |    8 
 kernel/trace/trace_hwlat.c                                       |   41 
 kernel/trace/trace_probe.c                                       |   11 
 kernel/trace/trace_probe.h                                       |    1 
 kernel/trace/trace_probe_tmpl.h                                  |   50 
 kernel/trace/tracing_map.c                                       |    8 
 kernel/workqueue.c                                               |   50 
 lib/test_maple_tree.c                                            |  162 +++
 lib/xarray.c                                                     |    3 
 mm/damon/core.c                                                  |    4 
 mm/filemap.c                                                     |    8 
 mm/huge_memory.c                                                 |   53 -
 mm/internal.h                                                    |    2 
 mm/madvise.c                                                     |   64 -
 mm/memory.c                                                      |   11 
 mm/migrate.c                                                     |  149 +-
 mm/migrate_device.c                                              |   27 
 mm/mmu_gather.c                                                  |    2 
 mm/vmscan.c                                                      |   12 
 net/6lowpan/6lowpan_i.h                                          |   13 
 net/6lowpan/core.c                                               |    2 
 net/batman-adv/send.c                                            |    1 
 net/bluetooth/6lowpan.c                                          |   18 
 net/bluetooth/hci_conn.c                                         |   17 
 net/bluetooth/hci_sync.c                                         |   29 
 net/bluetooth/l2cap_core.c                                       |   63 -
 net/bluetooth/l2cap_sock.c                                       |    4 
 net/bluetooth/mgmt.c                                             |   19 
 net/bluetooth/smp.c                                              |   13 
 net/bridge/br_mdb.c                                              |   29 
 net/bridge/br_private.h                                          |    1 
 net/can/bcm.c                                                    |   55 +
 net/can/isotp.c                                                  |   53 -
 net/can/j1939/bus.c                                              |   34 
 net/can/j1939/j1939-priv.h                                       |    1 
 net/can/j1939/transport.c                                        |   14 
 net/core/dev.c                                                   |   16 
 net/core/filter.c                                                |   22 
 net/core/flow_dissector.c                                        |   10 
 net/core/gro_cells.c                                             |    5 
 net/core/request_sock.c                                          |   24 
 net/core/skbuff.c                                                |  268 +++--
 net/core/skmsg.c                                                 |   13 
 net/core/sock.c                                                  |   11 
 net/core/sock_map.c                                              |    9 
 net/core/stream.c                                                |    6 
 net/dcb/dcbnl.c                                                  |    7 
 net/ieee802154/core.c                                            |    2 
 net/ieee802154/nl802154.c                                        |    2 
 net/ipv4/fib_trie.c                                              |    3 
 net/ipv4/fou_core.c                                              |    9 
 net/ipv4/icmp.c                                                  |    2 
 net/ipv4/inet_connection_sock.c                                  |   53 -
 net/ipv4/inet_hashtables.c                                       |   10 
 net/ipv4/inet_timewait_sock.c                                    |    5 
 net/ipv4/ip_gre.c                                                |    1 
 net/ipv4/ip_vti.c                                                |    4 
 net/ipv4/netfilter.c                                             |    2 
 net/ipv4/tcp.c                                                   |    2 
 net/ipv4/tcp_bpf.c                                               |   95 +
 net/ipv4/tcp_cong.c                                              |    6 
 net/ipv4/tcp_fastopen.c                                          |    2 
 net/ipv4/tcp_input.c                                             |    5 
 net/ipv4/tcp_ipv4.c                                              |   22 
 net/ipv4/tcp_metrics.c                                           |    2 
 net/ipv4/tcp_output.c                                            |    2 
 net/ipv4/tcp_timer.c                                             |    3 
 net/ipv4/udp.c                                                   |    1 
 net/ipv4/xfrm4_input.c                                           |    2 
 net/ipv6/addrconf.c                                              |    6 
 net/ipv6/exthdrs_core.c                                          |   32 
 net/ipv6/icmp.c                                                  |    2 
 net/ipv6/ip6_fib.c                                               |    3 
 net/ipv6/ip6_gre.c                                               |    6 
 net/ipv6/ip6_input.c                                             |    5 
 net/ipv6/ip6_output.c                                            |    3 
 net/ipv6/ip6_tunnel.c                                            |    4 
 net/ipv6/ip6_vti.c                                               |    4 
 net/ipv6/netfilter.c                                             |    2 
 net/ipv6/netfilter/nf_conntrack_reasm.c                          |   28 
 net/ipv6/raw.c                                                   |    5 
 net/ipv6/seg6_local.c                                            |    7 
 net/ipv6/sysctl_net_ipv6.c                                       |   49 
 net/ipv6/tcp_ipv6.c                                              |   28 
 net/ipv6/udp.c                                                   |    6 
 net/ipv6/xfrm6_input.c                                           |    2 
 net/l2tp/l2tp_ip6.c                                              |    5 
 net/mac80211/drop.h                                              |    1 
 net/mac80211/iface.c                                             |   40 
 net/mac80211/rx.c                                                |    6 
 net/mac80211/tx.c                                                |    7 
 net/mac802154/iface.c                                            |    5 
 net/mac802154/rx.c                                               |    4 
 net/mac802154/scan.c                                             |   41 
 net/mptcp/mptcp_diag.c                                           |   26 
 net/mptcp/options.c                                              |    7 
 net/mptcp/protocol.c                                             |   62 -
 net/mptcp/protocol.h                                             |   18 
 net/mptcp/subflow.c                                              |    4 
 net/netfilter/ipvs/ip_vs_core.c                                  |    3 
 net/netfilter/ipvs/ip_vs_proto_sctp.c                            |    7 
 net/netfilter/ipvs/ip_vs_proto_tcp.c                             |    7 
 net/netfilter/ipvs/ip_vs_proto_udp.c                             |    6 
 net/netfilter/ipvs/ip_vs_sync.c                                  |    9 
 net/netfilter/nf_conntrack_expect.c                              |   15 
 net/netfilter/nf_conntrack_netlink.c                             |   36 
 net/netfilter/nf_nat_proto.c                                     |    2 
 net/netfilter/nf_synproxy_core.c                                 |   21 
 net/netlink/af_netlink.c                                         |    6 
 net/netlink/genetlink.c                                          |    5 
 net/packet/af_packet.c                                           |   19 
 net/rds/af_rds.c                                                 |    4 
 net/sched/act_gate.c                                             |   34 
 net/sctp/chunk.c                                                 |    3 
 net/sctp/outqueue.c                                              |    7 
 net/sctp/primitive.c                                             |    3 
 net/sctp/sm_make_chunk.c                                         |    8 
 net/sctp/sm_statefuns.c                                          |    3 
 net/sunrpc/xprtrdma/verbs.c                                      |   13 
 net/tipc/bcast.c                                                 |    3 
 net/tipc/monitor.c                                               |   19 
 net/tipc/socket.c                                                |    5 
 net/unix/af_unix.c                                               |    2 
 net/vmw_vsock/vsock_bpf.c                                        |    1 
 net/wireless/nl80211.c                                           |    3 
 net/wireless/scan.c                                              |   14 
 net/wireless/util.c                                              |    4 
 net/x25/af_x25.c                                                 |    2 
 net/xdp/xsk.c                                                    |    2 
 net/xfrm/espintcp.c                                              |    5 
 net/xfrm/xfrm_input.c                                            |   27 
 net/xfrm/xfrm_interface_core.c                                   |    4 
 net/xfrm/xfrm_ipcomp.c                                           |    2 
 net/xfrm/xfrm_policy.c                                           |  324 ++----
 net/xfrm/xfrm_state.c                                            |   69 +
 net/xfrm/xfrm_user.c                                             |   45 
 scripts/Makefile.extrawarn                                       |    1 
 security/bpf/hooks.c                                             |    1 
 security/keys/encrypted-keys/encrypted.c                         |    1 
 security/keys/gc.c                                               |   13 
 security/keys/internal.h                                         |    2 
 security/keys/key.c                                              |  160 ++-
 security/keys/keyctl.c                                           |    5 
 security/keys/process_keys.c                                     |   50 
 security/keys/trusted-keys/trusted_core.c                        |    1 
 security/safesetid/lsm.c                                         |    8 
 security/security.c                                              |   17 
 security/selinux/avc.c                                           |   20 
 security/selinux/hooks.c                                         |   99 +
 security/selinux/ss/services.c                                   |   11 
 sound/core/compress_offload.c                                    |    4 
 sound/core/memalloc.c                                            |    8 
 sound/core/oss/pcm_oss.c                                         |    4 
 sound/core/pcm_lib.c                                             |    2 
 sound/core/pcm_memory.c                                          |    5 
 sound/core/pcm_native.c                                          |   18 
 sound/pci/hda/patch_realtek.c                                    |    5 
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
 sound/soc/soc-card.c                                             |   14 
 sound/soc/soc-component.c                                        |   38 
 sound/soc/soc-dai.c                                              |   18 
 sound/soc/soc-link.c                                             |   18 
 sound/soc/soc-pcm.c                                              |   18 
 sound/soc/soc-utils.c                                            |   27 
 sound/usb/mixer.c                                                |   20 
 sound/usb/mixer_scarlett.c                                       |   16 
 sound/usb/usx2y/usbusx2yaudio.c                                  |    4 
 tools/bootconfig/Makefile                                        |    1 
 tools/bootconfig/main.c                                          |   21 
 tools/bootconfig/test-bootconfig.sh                              |   48 
 tools/gpio/gpio-watch.c                                          |    2 
 tools/perf/arch/x86/util/intel-bts.c                             |    1 
 tools/perf/arch/x86/util/intel-pt.c                              |    1 
 tools/perf/builtin-record.c                                      |    2 
 tools/perf/pmu-events/jevents.py                                 |    2 
 tools/perf/util/hist.c                                           |    2 
 tools/perf/util/mmap.c                                           |    4 
 tools/testing/selftests/lib.mk                                   |    6 
 tools/testing/selftests/powerpc/Makefile                         |    3 
 tools/testing/selftests/powerpc/pmu/Makefile                     |   46 
 582 files changed, 6504 insertions(+), 3079 deletions(-)

Adrian Ambrozewicz (1):
      gpiolib: cdev: don't report a failed line read as an edge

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

Alexey Charkov (2):
      net: via-rhine: Stop the NIC on platform device shutdown
      usb: gadget: udc: Clear a pending connection when starting the UDC

Alison Schofield (1):
      cxl/region: Reject a repeat write of an endpoint decoder to targetN

Amir Abudubai (1):
      Bluetooth: L2CAP: Fix size check for receive buffer space

Amir Hosseini (1):
      tcp: avoid table_perturb overflow on single node hosts

Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

Anandu Krishnan E (1):
      misc: fastrpc: drop the DSP-response reference on channel removal

Andreas Kemnade (1):
      gpio: tc358762: fix reset gpio handling

Andreas Ziegler (1):
      KVM: nSVM: Restore !CONFIG_KVM_HYPERV stub for nested_svm_is_l2_tlb_flush_hcall()

Andrew Kreimer (1):
      net: hinic: Fix typo in dev_err message

Andrew Morton (1):
      ocfs2: unregister the JBD2 shrinker before journal shutdown

Andrew Stellman (1):
      nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs

Andrey Misiurov (1):
      ieee802154: keep the original error after a netns rollback

Andy Taylor (1):
      Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Anh Nguyen Hoang (1):
      smb: client: fix shift of SID authority[0] in sid_to_key_str()

Anil Kaushik (1):
      genetlink: Reject joining multicast groups no family owns

Antoine Tenart (1):
      tracing/probes: Fix race between probe execution and event file removal

Anuj Bolewar (1):
      usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Ard Biesheuvel (5):
      xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
      arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
      efi/zboot: arm64: Add missing barrier after cache maintenance
      efi: Don't destroy runtime workqueue on efisubsys_init() failure
      efi: efivars: Don't dereference NULL __efivars in efivar_lock()

Arka Mondal (1):
      iio: dac: ad5758: Fix the 4 mA to 20 mA current range

Arnav Kapoor (1):
      iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE

Arpith Alexander (1):
      media: ivsc: csi: Add sensor node in bound callback

Artem Utkin (1):
      ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card

Atish Patra (1):
      x86/entry: Make SafeRET robust also against NMIs

Avi Weiss (1):
      net: ena: avoid double-counting TX DMA mappings on failure

Baek Kyu, Kim (2):
      xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
      gpio: avoid undersized array bitmap in get fastpath

Bartosz Golaszewski (10):
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied
      pinctrl: qcom: fix incorrect pull-up reporting
      gpiolib: make gpiochip_get_desc() public
      gpiolib: reluctantly provide gpio_device_get_chip()
      gpiolib: provide gpiod_to_gpio_device()
      gpio: remove GPIO device from the list unconditionally in error path
      gpio: add the can_sleep flag to struct gpio_device
      gpio: add SRCU infrastructure to struct gpio_device
      gpiolib: protect gpio_chip with SRCU in array_info paths in multi get/set

Ben Grisdale (2):
      regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
      drm/mediatek: dsi: Fix handling of long packet reads

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Björn Töpel (1):
      bnxt_en: Acknowledge the NQ before completing NAPI

Bo Cao (1):
      bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Boyan Liu (1):
      usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Breno Leitao (1):
      iomap: don't update i_size of block devices on buffered write

Brian Norris (1):
      tracing: Properly match strings that start with numbers

Carlos Maiolino (1):
      xfs: force all shared extent swap to use rmap shared path

Cen Zhang (3):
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

Chris Mason (11):
      mm/migrate_device: fix ksmd oops on a migrated KSM page
      lsm: put the copy up creds when an LSM hook fails
      tcp: drain the queues of a listen() that fails
      bpf, sockmap: Give no progs to a TCP listener
      bpf, sockmap: Check the target of an egress redirect before each send
      bpf, sockmap: Check the TCP state in recvmsg()
      bpf, sockmap: Don't copy 0 bytes into a full cork
      tcp: don't let __tcp_set_rto() return 0
      tcp: bound the rto_min of a route in tcp_rto_min()
      bpf: Reject kprobe_multi links on coming modules
      bpf: Destroy inode storage after an RCU grace period

Christian Aurich Zanettini Martins (1):
      ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate

Christian Brauner (4):
      namespace: allow bind mounts of ephemeral procfs files again
      fs: reintroduce SB_I_MULTIROOT
      ipv4: use check_net()
      net: don't leak pidfds through a short SO_PEERPIDFD optlen

Christian Göttsche (3):
      selinux: do not cache permissive grants after enabling enforcing mode
      selinux: prevent stale AVC insertions after policy changes
      selinux: restore the context string on -ESTALE retry

Christoph Hellwig (1):
      block: remove bio_add_zone_append_page

Christophe Kerello (2):
      mmc: mmci: stm32: release the delay block before enabling it
      mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Chun-Yi Lee (1):
      Bluetooth: SMP: Fail if local and remote public key X coords match

Cong Nguyen (1):
      gpio: omap: do not unprepare the debounce clock twice on probe failure

Cunhao Lu (1):
      usb: core: hcd: Skip PHY rollback on failed autoresume

Curtis McBurney (1):
      net: keep txq->trans_start on repeated netif_tx_stop_queue()

Daejun Park (3):
      jbd2: don't start a fast commit while the journal is marked empty
      ext4: skip holes when shrinking the extent tree in fast commit replay
      ext4: don't cache unzeroed blocks as written after a failed zeroout

Damien Le Moal (4):
      ata: libata: Change ata_dev_knobble() to return a bool
      ata: libata: Rename ata_dma_blacklisted()
      ata: libata: Use QUIRK instead of HORKAGE
      ata: libata-core: disable LPM on ADATA SU680 SSD

Dan Carpenter (1):
      drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()

Daniel Borkmann (1):
      ipv6: Implement limits on extension header parsing

Daniel Machon (3):
      net: sparx5/lan969x: don't report host FDB entries to the bridge
      net: sparx5: fix RX ring stall on frames from inactive ports
      net: lan966x: return an error for XDP frames that are not queued

Daniel Quolke (1):
      USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver

Daniel Schaefer (1):
      iio: light: hid-sensor-als: Don't read past the end of short fields

Daniel Wade (2):
      mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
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

David Carlier (2):
      tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
      tracing: Do not cache the event across trace_pipe splice calls

David Collin (1):
      usb: dwc3: host: fix dangling xhci pointer on init failure

David Hildenbrand (Arm) (7):
      mm/vmscan: flush deferred writable TLB entries before unlocking the folio
      mm: flush stale TLB entries before installing a CoW'ed folio
      mm/huge_memory: flush dirty file PMDs before removing rmap
      mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
      mm/migrate: allocate destination folios before locking a batch
      mm/huge_memory: use NOFS when allocating while splitting folios
      net: skbuff: limit folio refcount when splicing from sockets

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

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Dmitry Antipov (1):
      tcp_bpf: propagate error code in tcp_bpf_sendmsg()

Dmitry Torokhov (2):
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow

Dominik Maier (1):
      mptcp: gate diag sequence counters on CAP_NET_ADMIN

Dong Chenchen (2):
      net: iptunnel: fix stale transport header during tunnel decapsulation
      xfrm: Fix dev use-after-free in xfrm async resumption

Doruk Tan Ozturk (1):
      net: usb: ipheth: fix carrier_work UAF on disconnect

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

Eric Dumazet (5):
      inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
      tcp: purge Fast Open RST queue when listen() fails
      net: skbuff: do not leave stale header offsets after pskb_carve()
      net: restrict SO_RESERVE_MEM to TCP sockets and cap max value
      ipv6: fix potential UAF caused by ip6_forward_proxy_check()

Ethan Nelson-Moore (1):
      watchdog: it87_wdt: remove documentation references to removed module parameters

Fabrice Gasnier (1):
      usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected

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

Fernando Fernandez Mancera (1):
      netfilter: synproxy: prevent unbounded recursion in transmit path

Fil Dunsky (1):
      Input: sx8654 - use the SX8650 soft-reset register

Filipe Manana (1):
      btrfs: fix return value to report partial success for direct IO writes

Florian Westphal (5):
      netfilter: conntrack: limit master chain depth
      xfrm: pass struct net to xfrm_decode_session wrappers
      xfrm: move mark and oif flowi decode into common code
      xfrm: policy: replace session decode with flow dissector
      xfrm: policy: fix layer 4 flowi decoding

Frank Sorenson (1):
      smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2

Fuad Tabba (1):
      arm64: mm: Add an ISB after remapping the KPTI page-table slot

Gabor Juhos (1):
      mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions

Gaurav Suman (1):
      ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec

Greg Kroah-Hartman (1):
      Linux 6.6.166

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

Guillaume Nault (1):
      xfrm: Clear low order bits of ->flowi4_tos in decode_session4().

Guixin Liu (4):
      nvmet: bound zone append to BIO_MAX_VECS segments
      nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
      nvme: guard nvme_strlen() against all-space strings
      nvme: trace the Set Features Save bit from the right position

Guo Zihao (1):
      Input: xen-kbdfront - bound the backend-supplied keycode

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Haishuang Yan (1):
      fou: unclone skb before changing the outer header on receive

Hamza Mahfooz (1):
      ext4: validate inode block references during fast commit replay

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

Ian Forbes (1):
      drm/vmwgfx: Check whether CRTC is active when updating planes

Ian Rogers (1):
      perf jevents: Don't encode MSRs with no value

Ido Schimmel (1):
      bridge: mcast: Fix source list rollback on failure

Igor Sousa (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)

Ilpo Järvinen (1):
      PCI: Add dword #defines for Bus Number + Secondary Latency Timer

Ingo Rohloff (2):
      usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
      usb: gadget: f_fs: register cancellation handler only after request queueing

Iván Ezequiel Rodriguez (1):
      mm: use PFN_PHYS() in phys_mem_access_prot()

J Sangster (1):
      ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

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

James Clark (2):
      net: stmmac: xgmac: fix disabling flexible PPS output
      net: phy: broadcom: fix two-step P2P timestamping

James Hilliard (1):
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

Jens Axboe (1):
      io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop

Jens Emil Schulz Østergaard (2):
      pinctrl: ocelot: use a raw spinlock for the GPIO regmap
      pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus

Jernej Skrabec (1):
      mmc: sunxi: Report manual stop errors correctly

Jerome Mohm (1):
      vsock/bpf: do not count psock->ingress_skb as data to read

Jesse Zhang (1):
      drm/amdgpu: reject userptr BOs at address 0

Jiaming Zhang (1):
      ext4: clear in-inode xattr space before adding the first xattr

Jianbo Liu (3):
      net/mlx5e: Copy back only replay_esn after an IPsec ESN update
      xfrm: Give GC list nodes their own storage
      xfrm: Serialize offload stats updates with x->lock

Jiawen Liu (1):
      gpio: omap: handle debounce clock preparation failure

Jiayuan Chen (1):
      tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

Jie Zhang (1):
      drm/msm/devfreq: Record idle_time at GPU idle onset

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

Joe Damato (1):
      bnxt_en: check HWRM response if completion never arrives

Johan Hovold (2):
      USB: serial: mct_u232: fix NULL-deref on open() failure
      tty: reset ldisc to N_TTY on reopen after hangup

John David Anglin (1):
      parisc: uaccess: Avoid double evaluation of ptr in __get_user()

John Garry (1):
      scsi: core: Clear cmd->flags for terminal queuing error

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Josef Bacik (3):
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

Jérémy Jean (2):
      xfrm: fix selector matching for IPv6 atomic fragments
      xfrm: fix IPv6 first-fragment protocol decode

Kaixuan Li (1):
      ext4: don't read past the UAPI struct in GROUP_ADD

Kalesh Singh (1):
      mm: swap: make swap_header badpages a flexible array

Kalpesh Solanki (2):
      bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave
      tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK

Keisuke Tsukuda (1):
      net: fec: fix TSO DMA mapping failure handling

Krzysztof Karas (1):
      drm/i915/gem: Free sg table on failure to acquire second folio

Krzysztof Kozlowski (2):
      memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal
      gpiolib: add gpiod_to_gpio_device() stub for !GPIOLIB

Kuninori Morimoto (1):
      ASoC: add common snd_soc_ret() and use it

Kuniyuki Iwashima (7):
      af_unix: Return immediately when manage_oob() returns NULL for 0-length buffer.
      tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().
      tcp: Fix reqsk abort condition on ICMP errors.
      tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
      tcp: Skip active TFO blackhole detection for passive sockets.
      tcp: Correct wscale mismatch in tcp_acceptable_seq().

Kwonyong Lee (Null2Root) (1):
      perf: Fix use-after-free read of ctx->task in event_function_call()

Kyle Farrell (2):
      usb: gadget: u_audio: don't exceed maxpacket when adding a residue frame
      usb: gadget: f_uac2: prevent invalid bInterval auto-selection

Kyuwon Cho (8):
      wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
      ip_gre: clear the optional GRE fields in ipgre_header()
      ip6_gre: clear the optional GRE fields in ip6gre_header()
      ip6_gre: return the full header length from ip6gre_header()
      tipc: check the monitor record length before reading it
      sctp: use GFP_ATOMIC for ASCONF primitives
      sctp: pick the AUTH key by the data chunk type that is sent
      ipv6: skip walkers of other tables when a route leaves the tree

Laurence Oberman (1):
      scsi: scsi_dh_alua: Set handler_data before alua_initialize()

Lee Jones (11):
      thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
      thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()
      i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
      Input: axp20x-pek - skip IRQ handling during sleep without input device
      Input: cyapa - validate firmware image size in cyapa_pip_check_fw()
      Input: matrix_keypad - only stop and start active device across sleep
      Input: pinephone-keyboard - request IRQ before registering input device
      Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
      Input: wacom_w8001 - use reinit_completion() in w8001_command()
      Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
      watchdog: da9063: Stop ping worker on system suspend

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

Lin Tzu Yang (2):
      nvmet: fix one-byte overflow in configfs string show callbacks
      nvmet: use scnprintf() in the passthru device_path show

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

Luiz Augusto von Dentz (1):
      Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb

Lukas Czerner (1):
      ext4: fix failed migrate freeing extent tree blocks

Lyude Paul (1):
      usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers

Mani Tofigh (1):
      net: don't leave napi->timer queued when deleting a napi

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

Mark Syms (1):
      smb: client: don't truncate the file when punching a hole

Markus Klotzbuecher (1):
      spi: omap2-mcspi: lock the DMA request bit updates

Masami Hiramatsu (Google) (4):
      bootconfig: Exclude alignment padding from bootconfig max size
      tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags
      tracing: Hold file reference in splice buffer_ref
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

Matthieu Baerts (NGI0) (5):
      mptcp: push queued data on passive TFO subflows becoming established
      mptcp: push queued data on subflows falling back at the handshake
      mptcp: don't leak an orphan when the PM closes its last subflow
      mptcp: keep an orphan while it can send its data
      mptcp: wake up blocked senders when no sf left

Mehmet Ilhan Bayoglu (1):
      usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

Miao Li (1):
      usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0

Michael Ellerman (1):
      selftests/powerpc: Convert pmu Makefile to for loop style

Michael Haener (2):
      mmc: add ISSI IS22TF128G to fixed secure erase time quirk
      mmc: core: saturate erase timeout instead of overflowing

Michael McAllister (1):
      Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev

Michal Dzik (1):
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Michal Luczaj (1):
      net: splice: Drop unused @pipe

Mika Westerberg (1):
      thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY

Mikko Perttunen (1):
      arm64: tegra: Override ethernet FIFO sizes on Tegra194

Miklos Szeredi (1):
      virtiofs: zero the reply region of the argument buffer

Miroslav Cimerman (1):
      btrfs: zoned: skip missing devices when releasing active zone reservations

Mohammad Shahid (1):
      tcp: fix division by zero in tcp_cong_avoid_ai()

Myeonghun Pak (2):
      usb: gadget: tegra-xudc: Unregister VBUS notifier
      usb: gadget: m66592-udc: Free the IRQ before unmapping registers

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

Nicholas Carlini (1):
      ksmbd: fix share_conf UAF in tree_conn disconnect

Nickolai Zeldovich (2):
      riscv: mm: Define PAGE_KERNEL_RO
      xarray: clear the new head's parent before freeing the old head

Nicolas Brainez (1):
      efistub/x86: Fix the size type of the Apple properties protocol

Nicolas Dichtel (2):
      skbuff: kill skb_flow_get_ports()
      net: remove '__' from __skb_flow_get_ports()

Niklas Cassel (6):
      ata: libata-core: Add ATA_HORKAGE_NOLPM for Crucial CT240BX500SSD1
      ata: libata-core: Add ATA_HORKAGE_NOLPM for AMD Radeon S3 SSD
      ata: libata-core: Add ATA_HORKAGE_NOLPM for Apacer AS340
      ata: libata-core: Add ATA_HORKAGE_NOLPM for all Crucial BX SSD1 models
      ata: libata-core: Disable LPM on ST2000DM008-2FR102
      ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F

Nikolaos Gkarlis (2):
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command
      RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command

Nikolay Aleksandrov (1):
      net: keep skbs that carry a socket out of gro_cells gro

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

Pablo Neira Ayuso (2):
      netfilter: nf_conntrack_reasm: do not set transport header to fragment header
      netfilter: nf_conntrack_reasm: Implement limits on extension header parsing

Patrick Delaunay (1):
      cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Paul Moses (2):
      perf record: Skip affinity for per-thread mmap buffers
      tcp: Skip congestion control updates for the same instance

Pengpeng Hou (4):
      drm/stm: select REGMAP_MMIO
      hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS
      hwmon: (lan966x) Select the MMIO regmap backend
      hwmon: (ltq-cputemp) depend on HWMON=y

Perry Yuan (2):
      drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
      drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()

Peter Zijlstra (1):
      perf: Fix perf_remove_from_context() event scheduling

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

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Qiliang Yuan (2):
      ext4: fix shrinker scan budget accounting in ext4_es_scan()
      jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()

Qing Wang (1):
      perf/core: Preserve parent lost counts in inherited group reads

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Rob Herring (1):
      gpio: Use device_get_match_data()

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

Ryan Brue (1):
      usb: mtu3: don't run gadget completion callbacks with interrupts disabled

SJ Park (1):
      mm/damon/core: make kdamond freezable

Saad Anjum (1):
      pinctrl: mediatek: common-v2: Fix of_iomap() error check

Samarth Narang (1):
      mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Sanman Pradhan (1):
      nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Saravanan Vajravel (1):
      RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command

Sasha Levin (3):
      Revert "xprtrdma: Fix ep kref imbalance on ADDR_CHANGE"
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

Shashank Mohan Jain (1):
      ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Shenghao Ding (1):
      ASoC: tas2781: Fix wrong config count used in fw header parsing

Shirong Zhao (2):
      hwmon: (tmp513) avoid divide by zero from rounded-down current LSB
      hwmon: (emc2305) fix division by zero for a small tach reading

Shiva kumar Martalu Gachanti (1):
      usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub

Shunsuke Nagashima (1):
      wifi: ath10k: fix status of bundled mgmt tx completions

Simon Mikuda (1):
      Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length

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

Suyuan Wang (1):
      i2c: sh_mobile: Disable runtime PM on probe failure

Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

Takashi Iwai (4):
      ALSA: pcm: Reject hw_params with buffer size changes while mmapped
      ALSA: pcm: Prohibit linking from/to OSS substream
      ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
      ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors

Tao Zou (1):
      scsi: target: tcmu: Fix inode use-after-free in global data block pool

Tejun Heo (1):
      workqueue: Fix drain_workqueue() missing work items chained across pwqs

ThangNN99 (1):
      ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()

Thomas Fourier (1):
      memstick: ms_block: fix double free in msb_ftl_initialize() error path

Thomas Touhey (1):
      usb: storage: add quirks for CASIO calculators

Thomas Zimmermann (1):
      drm/ast: Add an option to disable Write-Combine

Tian Xuechen (2):
      gpio: mxc: Register syscore callbacks after the platform driver
      gpio: sifive: Unregister the GPIO chip on unbind

Tina Zhang (1):
      x86/cpu/hygon: Work around XSAVES Erratum 1386

Todd Freed (1):
      net/mlx5e: ring the tx doorbell when an accel offload drops a packet

Tristan Madani (1):
      wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary

Trond Myklebust (1):
      NFSv4: nfs4_do_open() is incorrectly triggering state recovery

Tung Nguyen (3):
      tipc: fix memory leak on error path in tipc_mcast_xmit()
      tipc: reject implicit connection using service-range sent from connection-oriented socket
      tipc: reject SYN sent from a connection-oriented socket to a datagram server

Tvrtko Ursulin (1):
      drm/etnaviv: Release context id on failure

Tzung-Bi Shih (2):
      Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails
      Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails

Umesh Nerlige Ramappa (2):
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H

Uri Dar (1):
      net/mlx5: Enter error state on surprise removal

Usama Arif (2):
      perf/core: Don't let BPF programs read an uninitialized sample address
      perf/core: Fix perf_sample_data reuse across software events

Uwe Kleine-König (1):
      gpio: omap: Convert to platform remove callback returning void

Valerio Setti (1):
      ASoC: meson: aiu-fifo: prevent sleeping when spinlock is held

Vinayak Katoch (1):
      misc: fastrpc: fix NULL rpdev dereference when session alloc fails

Vincent Donnefort (2):
      tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
      ring-buffer: Let the reader spin on head page update

Vincent Jardin (1):
      ipv6: check the scope of the best source address candidate in a VRF

Vineet Gupta (1):
      kbuild: move gcc's -Wconstant-logical-operand to W=2

Vitaly Kuznetsov (4):
      KVM: x86: Move Hyper-V partition assist page out of Hyper-V emulation context
      KVM: x86: Introduce helper to check if auto-EOI is set in Hyper-V SynIC
      KVM: x86: Introduce helper to check if vector is set in Hyper-V SynIC
      KVM: x86: Introduce helper to handle Hyper-V paravirt TLB flush requests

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

Weidong Wang (1):
      scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Weihong Guan (2):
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

Yang Erkun (1):
      nfs: use nfsi->rwsem to protect traversal of the file lock list

Yao Sang (1):
      nvme: fix command effects log lifetime for multipath heads

Yaohan Li (1):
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

Yifan Feng (2):
      erofs: keep the current mount options on remount
      ftrace: Reject "!!" in front of a set_ftrace_filter command

Yifan Zhang (1):
      mac802154: validate pinned interface before beacon transmission

Yifei Sun (1):
      ipv4: keep scanning the leaf when a nexthop object is unusable

Yige Jiang (2):
      virtio: Release the OF node when unregistering the device
      drm/mediatek: Keep the mutex node reference across deferred binds

Yingjie Wang (1):
      usb: gadget: midi2: copy configfs strings for live functions

Yu Zhang (1):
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

ZhangGuoDong (1):
      smb: client: fix file name conversion on big-endian systems

Zhao Li (1):
      Bluetooth: MGMT: Retain the selected legacy advertising schedule ID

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

zhangchujun (1):
      efivarfs: fix off-by-one in efivar_validate() variable name matching

Štěpán Dalecký (1):
      phy: marvell: a3700-comphy: Guard missing polarity argument

