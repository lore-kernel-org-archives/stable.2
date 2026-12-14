Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264487;
	b=UHya7I6XNztmxtlccUjryL0VyYzNgCx2yFqK/BhYByF4YSLhakJsclJomgGUu4bTRMWm
	 9XZXLXuA0AaHRx7oagiyWCLJQzlvYiH/LG7eJszoxMUuP+bEdz0rPPa23dp35nOfyxk8n
	 qTrpRqHa3CH97r1W6Un4OHFJ+M/s+xSEvR5MuxNq1teDfvhctgLQT9UezATJ9n+Ptv13p
	 55rDihrPvEor1LZxfPu12jQHhn4rC5olA6izABVElxIpDOFm59C1yE/scvOqAgYu/FzN6
	 2HG5Sng4jxESnUWP7rgWF7C3ICvNl8y8T9IqnqbAfvQKp61EbRMq9PfOwF677/lcAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=94/jCNaxNTOnws2NH+pSPDzzNeJoUO2vcOsiKmxlWAg=;
	b=nlXeeEYljdt1rQ+bBGedwgzlKvfjG2+LNgTNDYzY43fdRBtAunOlT6ghxISShnsJwN4l
	 IBFZ0ipjMYWusxZ59f2AebLJvqZBu0zJoAVyTSoEfjLoHi1CtCET44QV/GjZ/XxeQq7L6
	 yS60AX8f268svrFfwOyu96liDMZkqlK2ODKaEzraKd6zLcUM7xREW0WSJ1DloRJ5kPybI
	 oO1UQ/Dz/95e7NbyGfP53qWXsF+hMeDHDrePBXacEmAU09ZuaMMtIGjl+b2nY/s6O3lgG
	 bXpCQVAE5g0vNmLYrSXt2xbJ8rl3Orn6FBul/zRyqv+WHBTMTAi0q2IUmiESZPGvqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G0tDW4jG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7AD606A32E;
	Mon, 14 Dec 2026 16:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G0tDW4jG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4CA1F01565;
	Mon, 14 Dec 2026 16:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797264486;
	bh=94/jCNaxNTOnws2NH+pSPDzzNeJoUO2vcOsiKmxlWAg=;
	h=From:To:Cc:Subject:Date;
	b=G0tDW4jGpmUTezWRG5RyMgCtXYY3DvPHFbYysu+1BuWO9rhbI+AFgrnjr/xNx6PFK
	 ZQpQC7M0bhEBB/LS3VaayyA8o/1Uyn2LQVhA0oXLk9uK0Cv7q8MjFMxxobUqZVLC8z
	 mrrUpKgBO9vI4ykXpv0g0OVgV1Ln24/hW/RU6c/4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.18.68
Date: Mon, 14 Dec 2026 16:47:16 +0100
Message-ID: <2026121417-mumps-sulfate-987a@gregkh>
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

I'm announcing the release of the 6.18.68 kernel.

All users of the 6.18 kernel series must upgrade.

The updated 6.18.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.18.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/arch/arm64/silicon-errata.rst                     |   10 
 Documentation/devicetree/bindings/watchdog/arm,sp805.yaml       |    1 
 Documentation/driver-api/serial/driver.rst                      |    2 
 Documentation/networking/ip-sysctl.rst                          |    2 
 Documentation/networking/kcm.rst                                |    3 
 Documentation/networking/tls.rst                                |    7 
 Makefile                                                        |    2 
 arch/arm64/Kconfig                                              |   12 
 arch/arm64/kernel/cpu_errata.c                                  |    8 
 arch/arm64/kernel/cpufeature.c                                  |    1 
 arch/arm64/kvm/vgic/vgic-its.c                                  |   17 
 arch/arm64/kvm/vgic/vgic.c                                      |  157 +-
 arch/arm64/net/bpf_jit_comp.c                                   |    7 
 arch/loongarch/include/asm/inst.h                               |   21 
 arch/loongarch/kernel/inst.c                                    |   28 
 arch/loongarch/kvm/intc/eiointc.c                               |    1 
 arch/loongarch/kvm/intc/ipi.c                                   |    1 
 arch/loongarch/kvm/intc/pch_pic.c                               |    1 
 arch/loongarch/kvm/mmu.c                                        |   12 
 arch/loongarch/net/bpf_jit.c                                    |    5 
 arch/parisc/kernel/irq.c                                        |    4 
 arch/s390/kernel/cert_store.c                                   |   31 
 arch/um/kernel/time.c                                           |   16 
 arch/x86/coco/sev/vc-handle.c                                   |   35 
 arch/x86/entry/entry_64.S                                       |    7 
 arch/x86/include/asm/nospec-branch.h                            |   83 -
 arch/x86/include/asm/sev-common.h                               |    1 
 arch/x86/kernel/cpu/bugs.c                                      |   39 
 arch/x86/kernel/cpu/hygon.c                                     |    3 
 arch/x86/kernel/cpu/resctrl/monitor.c                           |    1 
 arch/x86/kernel/fpu/core.c                                      |   37 
 arch/x86/kvm/lapic.c                                            |   79 -
 arch/x86/kvm/mmu/mmu.c                                          |   49 
 arch/x86/kvm/vmx/common.h                                       |    5 
 arch/x86/kvm/vmx/tdx.c                                          |    4 
 arch/x86/kvm/x86.c                                              |    2 
 arch/x86/kvm/xen.c                                              |    7 
 arch/x86/lib/retpoline.S                                        |    6 
 block/bdev.c                                                    |    6 
 block/bio-integrity.c                                           |    5 
 block/bio.c                                                     |   10 
 block/blk-lib.c                                                 |   35 
 block/blk-merge.c                                               |    8 
 drivers/ata/libata-core.c                                       |    1 
 drivers/block/virtio_blk.c                                      |   31 
 drivers/block/xen-blkback/xenbus.c                              |    9 
 drivers/bluetooth/btintel_pcie.c                                |   24 
 drivers/bluetooth/hci_ath.c                                     |    3 
 drivers/bluetooth/hci_bcsp.c                                    |    3 
 drivers/bluetooth/hci_h4.c                                      |  126 --
 drivers/bluetooth/hci_h5.c                                      |    3 
 drivers/bluetooth/hci_uart.h                                    |   39 
 drivers/char/mem.c                                              |    2 
 drivers/char/virtio_console.c                                   |    9 
 drivers/clk/qcom/gcc-glymur.c                                   |   26 
 drivers/dpll/dpll_core.c                                        |    4 
 drivers/firewire/core-topology.c                                |    2 
 drivers/firmware/efi/libstub/efistub.h                          |    8 
 drivers/firmware/efi/libstub/x86-stub.c                         |    4 
 drivers/gpio/gpio-loongson.c                                    |    2 
 drivers/gpio/gpio-mxc.c                                         |    9 
 drivers/gpio/gpio-pxa.c                                         |   25 
 drivers/gpio/gpio-sifive.c                                      |    2 
 drivers/gpio/gpio-virtuser.c                                    |   33 
 drivers/gpio/gpio-xlp.c                                         |    2 
 drivers/gpio/gpiolib.c                                          |   12 
 drivers/gpio/gpiolib.h                                          |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c                         |   27 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c                         |   35 
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c                 |   28 
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h                 |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                          |   50 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h                          |   13 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c                |   22 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                          |    1 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c                          |    1 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                        |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                           |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c          |    8 
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c                          |   13 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c               |   12 
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c                      |    3 
 drivers/gpu/drm/drm_pagemap.c                                   |    4 
 drivers/gpu/drm/mediatek/Kconfig                                |   11 
 drivers/gpu/drm/mediatek/Makefile                               |    1 
 drivers/gpu/drm/mediatek/mtk_crtc.c                             |   29 
 drivers/gpu/drm/mediatek/mtk_dp.c                               |   20 
 drivers/gpu/drm/mediatek/mtk_drm_drv.c                          |    2 
 drivers/gpu/drm/mediatek/mtk_dsi.c                              |    9 
 drivers/gpu/drm/mediatek/mtk_hdmi.c                             |  557 ----------
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c                      |  444 +++++++
 drivers/gpu/drm/mediatek/mtk_hdmi_common.h                      |  188 +++
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h                        |    1 
 drivers/gpu/drm/panthor/panthor_drv.c                           |    4 
 drivers/gpu/drm/xe/regs/xe_gt_regs.h                            |    1 
 drivers/gpu/drm/xe/xe_configfs.c                                |    6 
 drivers/gpu/drm/xe/xe_device.c                                  |    8 
 drivers/gpu/drm/xe/xe_device.h                                  |    4 
 drivers/gpu/drm/xe/xe_gt.c                                      |   42 
 drivers/gpu/drm/xe/xe_gt_types.h                                |    9 
 drivers/gpu/drm/xe/xe_guc.c                                     |    1 
 drivers/gpu/drm/xe/xe_guc_submit.c                              |   67 -
 drivers/gpu/drm/xe/xe_hwmon.c                                   |   78 -
 drivers/gpu/drm/xe/xe_lmtt.c                                    |   60 -
 drivers/gpu/drm/xe/xe_lmtt.h                                    |    5 
 drivers/gpu/drm/xe/xe_migrate.c                                 |   12 
 drivers/gpu/drm/xe/xe_pat.c                                     |   11 
 drivers/gpu/drm/xe/xe_pat.h                                     |    4 
 drivers/gpu/drm/xe/xe_pm.c                                      |   22 
 drivers/gpu/drm/xe/xe_survivability_mode.c                      |    6 
 drivers/hid/hid-logitech-hidpp.c                                |   15 
 drivers/irqchip/irq-gic-v3-its.c                                |    3 
 drivers/media/common/videobuf2/videobuf2-core.c                 |   88 -
 drivers/misc/mei/hw-me-regs.h                                   |    1 
 drivers/misc/mei/pci-me.c                                       |    1 
 drivers/mmc/host/sdhci-esdhc-imx.c                              |   18 
 drivers/mtd/nand/raw/nand_samsung.c                             |    6 
 drivers/net/bonding/bond_main.c                                 |    8 
 drivers/net/can/dev/netlink.c                                   |   15 
 drivers/net/dsa/mv88e6xxx/chip.c                                |    2 
 drivers/net/ethernet/adaptec/starfire.c                         |    6 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                       |   21 
 drivers/net/ethernet/google/gve/gve.h                           |    7 
 drivers/net/ethernet/google/gve/gve_main.c                      |  189 ++-
 drivers/net/ethernet/google/gve/gve_tx_dqo.c                    |    3 
 drivers/net/ethernet/huawei/hinic/hinic_main.c                  |    5 
 drivers/net/ethernet/huawei/hinic/hinic_port.c                  |   28 
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c                  |    3 
 drivers/net/ethernet/intel/ice/ice_base.c                       |    7 
 drivers/net/ethernet/intel/ice/ice_ethtool.c                    |    9 
 drivers/net/ethernet/intel/ice/ice_lib.c                        |    3 
 drivers/net/ethernet/intel/ice/ice_main.c                       |    2 
 drivers/net/ethernet/intel/ice/ice_txrx.c                       |    3 
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c           |    9 
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c                 |   16 
 drivers/net/ethernet/mellanox/mlx4/en_tx.c                      |   42 
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c               |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c             |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c       |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c        |   61 -
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c     |   25 
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c               |    9 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c               |   16 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h                |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                 |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                 |   75 -
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h               |   14 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c      |   36 
 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c            |    2 
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/rule.c     |    2 
 drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c                 |    3 
 drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c                 |    8 
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c                |   24 
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h                |    1 
 drivers/net/ethernet/meta/fbnic/fbnic_pci.c                     |   16 
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c                    |   14 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c           |   34 
 drivers/net/ethernet/microchip/lan966x/lan966x_main.c           |   16 
 drivers/net/ethernet/microchip/lan966x/lan966x_main.h           |   10 
 drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c         |   11 
 drivers/net/ethernet/microsoft/mana/mana_bpf.c                  |    9 
 drivers/net/ethernet/microsoft/mana/mana_en.c                   |   14 
 drivers/net/ethernet/realtek/r8169_main.c                       |   13 
 drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c             |    3 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c               |    5 
 drivers/net/ethernet/tehuti/tn40.h                              |    1 
 drivers/net/ethernet/tehuti/tn40_mdio.c                         |   14 
 drivers/net/ipvlan/ipvlan.h                                     |   10 
 drivers/net/ipvlan/ipvlan_main.c                                |  138 +-
 drivers/net/ipvlan/ipvtap.c                                     |   23 
 drivers/net/pfcp.c                                              |    2 
 drivers/net/phy/phy_device.c                                    |    7 
 drivers/net/pse-pd/tps23881.c                                   |   22 
 drivers/net/tap.c                                               |    6 
 drivers/net/wireless/ath/ath12k/dp_mon.c                        |    8 
 drivers/net/wireless/ath/ath12k/mac.c                           |   14 
 drivers/net/wireless/realtek/rtw88/coex.c                       |    3 
 drivers/net/wireless/realtek/rtw88/pci.c                        |   16 
 drivers/net/wireless/realtek/rtw88/rtw8822bu.c                  |    2 
 drivers/net/wireless/realtek/rtw88/rx.c                         |   27 
 drivers/net/wireless/realtek/rtw88/rx.h                         |    6 
 drivers/net/wireless/realtek/rtw88/sdio.c                       |    8 
 drivers/net/wireless/realtek/rtw88/usb.c                        |    9 
 drivers/net/xen-netback/common.h                                |    1 
 drivers/net/xen-netback/hash.c                                  |   10 
 drivers/net/xen-netback/interface.c                             |    3 
 drivers/net/xen-netback/netback.c                               |   15 
 drivers/net/xen-netfront.c                                      |    3 
 drivers/nvme/host/auth.c                                        |   13 
 drivers/nvme/host/core.c                                        |   22 
 drivers/nvme/host/fc.c                                          |    2 
 drivers/nvme/host/hwmon.c                                       |    2 
 drivers/nvme/host/multipath.c                                   |   27 
 drivers/nvme/host/pci.c                                         |    8 
 drivers/nvme/host/tcp.c                                         |   22 
 drivers/nvme/target/auth.c                                      |   16 
 drivers/nvme/target/configfs.c                                  |   97 +
 drivers/nvme/target/core.c                                      |   12 
 drivers/nvme/target/debugfs.c                                   |    9 
 drivers/nvme/target/fabrics-cmd.c                               |    2 
 drivers/nvme/target/fc.c                                        |   23 
 drivers/nvme/target/nvmet.h                                     |   36 
 drivers/nvme/target/passthru.c                                  |   57 -
 drivers/nvme/target/pr.c                                        |    3 
 drivers/nvme/target/tcp.c                                       |   15 
 drivers/nvme/target/zns.c                                       |   13 
 drivers/pinctrl/meson/pinctrl-meson8.c                          |    6 
 drivers/pinctrl/pinctrl-scmi.c                                  |  117 +-
 drivers/pinctrl/qcom/pinctrl-milos.c                            |    2 
 drivers/pinctrl/qcom/pinctrl-sm8250.c                           |    2 
 drivers/pmdomain/rockchip/pm-domains.c                          |    2 
 drivers/scsi/mpt3sas/mpt3sas_scsih.c                            |   26 
 drivers/target/iscsi/iscsi_target.c                             |   14 
 drivers/target/iscsi/iscsi_target_erl0.c                        |   20 
 drivers/target/iscsi/iscsi_target_erl0.h                        |    1 
 drivers/target/iscsi/iscsi_target_login.c                       |    1 
 drivers/target/target_core_sbc.c                                |    6 
 drivers/tty/serial/8250/8250_core.c                             |   33 
 drivers/tty/serial/serial_core.c                                |   52 
 drivers/tty/serial/serial_txx9.c                                |    7 
 drivers/ufs/core/ufs-debugfs.c                                  |    8 
 drivers/ufs/core/ufs-hwmon.c                                    |   12 
 drivers/ufs/core/ufshcd-priv.h                                  |   14 
 drivers/ufs/core/ufshcd.c                                       |   70 +
 drivers/ufs/host/ufs-exynos.c                                   |   34 
 drivers/ufs/host/ufs-hisi.c                                     |   23 
 drivers/ufs/host/ufs-mediatek.c                                 |   51 
 drivers/ufs/host/ufs-qcom.c                                     |   24 
 drivers/ufs/host/ufs-sprd.c                                     |    3 
 drivers/ufs/host/ufshcd-pci.c                                   |    6 
 drivers/usb/cdns3/cdns3-imx.c                                   |    8 
 drivers/usb/class/cdc-acm.c                                     |   12 
 drivers/usb/dwc2/core.h                                         |    1 
 drivers/usb/dwc2/gadget.c                                       |   21 
 drivers/usb/dwc2/hcd.c                                          |   15 
 drivers/usb/dwc3/dwc3-am62.c                                    |    4 
 drivers/usb/dwc3/host.c                                         |    2 
 drivers/usb/gadget/composite.c                                  |    4 
 drivers/usb/gadget/function/f_fs.c                              |   10 
 drivers/usb/gadget/function/f_tcm.c                             |    4 
 drivers/usb/gadget/function/u_ether.c                           |   84 -
 drivers/usb/gadget/legacy/inode.c                               |    1 
 drivers/usb/gadget/udc/bdc/bdc_udc.c                            |    3 
 drivers/usb/gadget/udc/pch_udc.c                                |   26 
 drivers/usb/gadget/udc/snps_udc_plat.c                          |    8 
 drivers/usb/host/ehci-orion.c                                   |    6 
 drivers/usb/host/oxu210hp-hcd.c                                 |   23 
 drivers/usb/isp1760/isp1760-hcd.c                               |   11 
 drivers/usb/renesas_usbhs/mod_host.c                            |    7 
 drivers/usb/storage/ene_ub6250.c                                |  110 +
 drivers/usb/storage/onetouch.c                                  |    8 
 drivers/usb/storage/scsiglue.c                                  |    4 
 drivers/usb/storage/shuttle_usbat.c                             |    4 
 drivers/usb/storage/transport.c                                 |   31 
 drivers/usb/storage/transport.h                                 |    5 
 drivers/usb/storage/unusual_ene_ub6250.h                        |    2 
 drivers/usb/typec/anx7411.c                                     |    2 
 drivers/usb/typec/class.c                                       |    2 
 drivers/usb/typec/mux/tusb1046.c                                |   14 
 drivers/usb/usbip/vhci_rx.c                                     |    1 
 drivers/usb/usbip/vudc_tx.c                                     |    2 
 drivers/virtio/virtio.c                                         |    4 
 drivers/virtio/virtio_balloon.c                                 |   22 
 drivers/virtio/virtio_mem.c                                     |    2 
 drivers/virtio/virtio_ring.c                                    |    7 
 drivers/watchdog/arm_smc_wdt.c                                  |    2 
 drivers/watchdog/bd96801_wdt.c                                  |    1 
 drivers/watchdog/ebc-c384_wdt.c                                 |    1 
 drivers/watchdog/max77620_wdt.c                                 |    1 
 drivers/watchdog/meson_gxbb_wdt.c                               |    1 
 drivers/watchdog/npcm_wdt.c                                     |   17 
 drivers/watchdog/rzv2h_wdt.c                                    |    6 
 drivers/watchdog/sbsa_gwdt.c                                    |   30 
 drivers/watchdog/sp805_wdt.c                                    |   17 
 drivers/xen/events/events_base.c                                |   11 
 drivers/xen/xen-pciback/conf_space.c                            |   15 
 fs/btrfs/direct-io.c                                            |   24 
 fs/btrfs/disk-io.c                                              |   13 
 fs/btrfs/extent_io.c                                            |    2 
 fs/btrfs/ioctl.c                                                |    8 
 fs/btrfs/transaction.c                                          |    9 
 fs/btrfs/zoned.c                                                |   28 
 fs/btrfs/zoned.h                                                |    6 
 fs/dcache.c                                                     |    5 
 fs/erofs/data.c                                                 |    1 
 fs/erofs/super.c                                                |   18 
 fs/ext4/file.c                                                  |    6 
 fs/fhandle.c                                                    |    5 
 fs/file_attr.c                                                  |    2 
 fs/hugetlbfs/inode.c                                            |   18 
 fs/iomap/direct-io.c                                            |    3 
 fs/jbd2/journal.c                                               |   17 
 fs/kernfs/file.c                                                |   10 
 fs/libfs.c                                                      |    2 
 fs/namei.c                                                      |    4 
 fs/namespace.c                                                  |   33 
 fs/nfs/inode.c                                                  |   68 -
 fs/nfs/super.c                                                  |    2 
 fs/ntfs3/attrib.c                                               |    6 
 fs/ocfs2/journal.c                                              |    1 
 fs/ocfs2/quota_local.c                                          |   13 
 fs/pnode.c                                                      |    6 
 fs/pnode.h                                                      |    2 
 fs/smb/client/cifsfs.c                                          |  117 +-
 fs/smb/client/cifsglob.h                                        |   17 
 fs/smb/client/cifsproto.h                                       |    4 
 fs/smb/client/cifssmb.c                                         |   55 
 fs/smb/client/connect.c                                         |   69 +
 fs/smb/client/file.c                                            |  277 ++++
 fs/smb/client/misc.c                                            |   16 
 fs/smb/client/smb2file.c                                        |   18 
 fs/smb/client/smb2pdu.c                                         |   71 -
 fs/smb/client/trace.h                                           |    2 
 fs/stat.c                                                       |   11 
 fs/xfs/libxfs/xfs_rtrefcount_btree.c                            |    3 
 fs/xfs/xfs_bmap_util.c                                          |   60 -
 fs/xfs/xfs_fsmap.c                                              |    2 
 include/acpi/acpi_bus.h                                         |   14 
 include/asm-generic/tlb.h                                       |   16 
 include/linux/blk_types.h                                       |    3 
 include/linux/bootconfig.h                                      |   24 
 include/linux/bpf.h                                             |   10 
 include/linux/bpf_verifier.h                                    |   12 
 include/linux/btf.h                                             |    1 
 include/linux/fs.h                                              |    1 
 include/linux/if_vlan.h                                         |    2 
 include/linux/initrd.h                                          |    2 
 include/linux/io_uring_types.h                                  |   13 
 include/linux/ipv6.h                                            |    1 
 include/linux/jbd2.h                                            |    1 
 include/linux/kernfs.h                                          |    2 
 include/linux/migrate.h                                         |    1 
 include/linux/mm_types.h                                        |    3 
 include/linux/mroute_base.h                                     |    2 
 include/linux/netlink.h                                         |    3 
 include/linux/sched/isolation.h                                 |    2 
 include/linux/serial_core.h                                     |    2 
 include/linux/skbuff_ref.h                                      |   50 
 include/linux/tcp.h                                             |    3 
 include/linux/trace_events.h                                    |    2 
 include/linux/user_events.h                                     |   16 
 include/net/bluetooth/hci.h                                     |    2 
 include/net/bluetooth/hci_core.h                                |    1 
 include/net/bluetooth/hci_h4.h                                  |   60 +
 include/net/bluetooth/hci_sync.h                                |    1 
 include/net/bluetooth/l2cap.h                                   |    5 
 include/net/bluetooth/rfcomm.h                                  |    2 
 include/net/esp.h                                               |   51 
 include/net/gso.h                                               |   33 
 include/net/inet_common.h                                       |    2 
 include/net/inet_connection_sock.h                              |    5 
 include/net/ip_vs.h                                             |    5 
 include/net/ipv6.h                                              |   78 -
 include/net/mana/mana.h                                         |    5 
 include/net/netns/ipv6.h                                        |    1 
 include/net/request_sock.h                                      |    2 
 include/net/rose.h                                              |    1 
 include/net/sock.h                                              |    8 
 include/net/tcp.h                                               |   30 
 include/net/tls.h                                               |    1 
 include/net/xfrm.h                                              |   14 
 include/target/iscsi/iscsi_target_core.h                        |    3 
 include/trace/events/btrfs.h                                    |    2 
 include/uapi/linux/net_dropmon.h                                |    2 
 include/ufs/ufshcd.h                                            |   17 
 init/initramfs.c                                                |   10 
 init/main.c                                                     |   31 
 io_uring/cancel.c                                               |   26 
 io_uring/filetable.c                                            |    3 
 io_uring/io_uring.c                                             |   18 
 io_uring/kbuf.c                                                 |    3 
 io_uring/memmap.c                                               |   22 
 io_uring/net.c                                                  |   27 
 io_uring/register.c                                             |    2 
 io_uring/tctx.c                                                 |   13 
 io_uring/zcrx.c                                                 |   18 
 io_uring/zcrx.h                                                 |    1 
 kernel/bpf/arena.c                                              |   19 
 kernel/bpf/arraymap.c                                           |   21 
 kernel/bpf/bpf_struct_ops.c                                     |    1 
 kernel/bpf/btf.c                                                |   10 
 kernel/bpf/core.c                                               |   28 
 kernel/bpf/cpumask.c                                            |    2 
 kernel/bpf/helpers.c                                            |   39 
 kernel/bpf/liveness.c                                           |   36 
 kernel/bpf/syscall.c                                            |   18 
 kernel/bpf/token.c                                              |    1 
 kernel/bpf/verifier.c                                           |  191 ++-
 kernel/cgroup/cgroup.c                                          |   29 
 kernel/cgroup/cpuset.c                                          |  140 +-
 kernel/fork.c                                                   |   39 
 kernel/futex/requeue.c                                          |   11 
 kernel/liveupdate/kexec_handover.c                              |   10 
 kernel/sched/core.c                                             |   50 
 kernel/sched/deadline.c                                         |    2 
 kernel/sched/ext.c                                              |  138 +-
 kernel/sched/isolation.c                                        |   11 
 kernel/signal.c                                                 |    3 
 kernel/time/tick-sched.c                                        |    6 
 kernel/trace/bpf_trace.c                                        |    9 
 kernel/trace/trace.c                                            |   13 
 kernel/trace/trace.h                                            |   18 
 kernel/trace/trace_events.c                                     |    2 
 kernel/trace/trace_events_filter.c                              |   16 
 kernel/trace/trace_events_hist.c                                |   11 
 kernel/trace/trace_events_trigger.c                             |    5 
 kernel/trace/trace_events_user.c                                |    8 
 kernel/trace/trace_recursion_record.c                           |    2 
 kernel/user_namespace.c                                         |    9 
 kernel/workqueue.c                                              |   14 
 lib/bootconfig.c                                                |   17 
 lib/buildid.c                                                   |   37 
 mm/filemap.c                                                    |   18 
 mm/huge_memory.c                                                |   67 -
 mm/hugetlb.c                                                    |   21 
 mm/internal.h                                                   |    4 
 mm/madvise.c                                                    |   65 -
 mm/memcontrol.c                                                 |    2 
 mm/memory.c                                                     |   11 
 mm/migrate.c                                                    |  205 ++-
 mm/migrate_device.c                                             |   42 
 mm/mmap_lock.c                                                  |   27 
 mm/mmu_gather.c                                                 |    4 
 mm/page_alloc.c                                                 |    9 
 mm/page_owner.c                                                 |   14 
 mm/swap.c                                                       |    6 
 mm/swapfile.c                                                   |    7 
 mm/userfaultfd.c                                                |    1 
 mm/vmscan.c                                                     |   46 
 net/8021q/vlan_dev.c                                            |   10 
 net/ax25/af_ax25.c                                              |   38 
 net/bluetooth/Makefile                                          |    2 
 net/bluetooth/hci_conn.c                                        |   24 
 net/bluetooth/hci_event.c                                       |   39 
 net/bluetooth/hci_h4.c                                          |  165 ++
 net/bluetooth/hci_sync.c                                        |  381 +++++-
 net/bluetooth/l2cap_core.c                                      |   41 
 net/bluetooth/mgmt.c                                            |   29 
 net/bluetooth/mgmt_config.c                                     |    8 
 net/bluetooth/rfcomm/core.c                                     |   23 
 net/bluetooth/rfcomm/sock.c                                     |   41 
 net/bluetooth/rfcomm/tty.c                                      |   55 
 net/bluetooth/smp.c                                             |   31 
 net/bpf/test_run.c                                              |    3 
 net/bridge/netfilter/nf_conntrack_bridge.c                      |   16 
 net/can/j1939/socket.c                                          |    2 
 net/core/bpf_sk_storage.c                                       |    4 
 net/core/dev.c                                                  |   45 
 net/core/dev_addr_lists.c                                       |    3 
 net/core/filter.c                                               |   24 
 net/core/gro.c                                                  |    2 
 net/core/gro_cells.c                                            |    3 
 net/core/request_sock.c                                         |   24 
 net/core/skbuff.c                                               |  106 +
 net/core/skmsg.c                                                |   12 
 net/core/sock.c                                                 |   40 
 net/core/sock_map.c                                             |    3 
 net/core/sock_reuseport.c                                       |    3 
 net/ieee802154/6lowpan/reassembly.c                             |    3 
 net/ieee802154/core.c                                           |    2 
 net/ipv4/af_inet.c                                              |   10 
 net/ipv4/esp4.c                                                 |    9 
 net/ipv4/inet_connection_sock.c                                 |   60 -
 net/ipv4/inet_timewait_sock.c                                   |    3 
 net/ipv4/ipmr.c                                                 |  104 -
 net/ipv4/syncookies.c                                           |    3 
 net/ipv4/tcp.c                                                  |   11 
 net/ipv4/tcp_ao.c                                               |   14 
 net/ipv4/tcp_cong.c                                             |    3 
 net/ipv4/tcp_input.c                                            |   14 
 net/ipv4/tcp_ipv4.c                                             |    9 
 net/ipv4/tcp_metrics.c                                          |    8 
 net/ipv4/tcp_minisocks.c                                        |   14 
 net/ipv4/tcp_offload.c                                          |   10 
 net/ipv4/tcp_timer.c                                            |    3 
 net/ipv4/udp_offload.c                                          |    5 
 net/ipv6/anycast.c                                              |    3 
 net/ipv6/esp6.c                                                 |    9 
 net/ipv6/exthdrs_core.c                                         |   25 
 net/ipv6/ip6_fib.c                                              |    3 
 net/ipv6/ip6_flowlabel.c                                        |   46 
 net/ipv6/ip6_offload.c                                          |   33 
 net/ipv6/ip6_output.c                                           |   22 
 net/ipv6/ip6mr.c                                                |   76 -
 net/ipv6/route.c                                                |   22 
 net/ipv6/sysctl_net_ipv6.c                                      |   49 
 net/ipv6/tcp_ipv6.c                                             |    4 
 net/ipv6/tcpv6_offload.c                                        |   11 
 net/kcm/kcmsock.c                                               |   16 
 net/key/af_key.c                                                |    9 
 net/l2tp/l2tp_netlink.c                                         |   10 
 net/mac802154/main.c                                            |    2 
 net/mac802154/scan.c                                            |    6 
 net/mptcp/options.c                                             |   23 
 net/mptcp/protocol.c                                            |   39 
 net/mptcp/protocol.h                                            |   24 
 net/mptcp/subflow.c                                             |   34 
 net/ncsi/ncsi-manage.c                                          |    4 
 net/ncsi/ncsi-rsp.c                                             |   12 
 net/netfilter/ipvs/ip_vs_conn.c                                 |  123 +-
 net/netfilter/ipvs/ip_vs_ctl.c                                  |  111 +
 net/netfilter/ipvs/ip_vs_sync.c                                 |    2 
 net/netfilter/nf_conntrack_core.c                               |    1 
 net/netfilter/nf_conntrack_extend.c                             |   31 
 net/netfilter/nf_conntrack_standalone.c                         |    3 
 net/netfilter/nf_synproxy_core.c                                |   39 
 net/netfilter/nf_tables_api.c                                   |    2 
 net/netfilter/nft_synproxy.c                                    |    8 
 net/netfilter/xt_IDLETIMER.c                                    |    7 
 net/netlink/af_netlink.c                                        |    6 
 net/netlink/genetlink.c                                         |    5 
 net/netrom/af_netrom.c                                          |   39 
 net/openvswitch/actions.c                                       |   80 -
 net/phonet/af_phonet.c                                          |    4 
 net/rose/af_rose.c                                              |   42 
 net/rose/rose_link.c                                            |   32 
 net/rose/rose_route.c                                           |   62 +
 net/rose/rose_subr.c                                            |    9 
 net/rxrpc/output.c                                              |    4 
 net/rxrpc/peer_object.c                                         |    6 
 net/sched/act_csum.c                                            |   10 
 net/sched/sch_dualpi2.c                                         |    2 
 net/sched/sch_fq_pie.c                                          |    2 
 net/sched/sch_teql.c                                            |   30 
 net/sctp/chunk.c                                                |    3 
 net/sctp/socket.c                                               |    5 
 net/tipc/crypto.c                                               |    5 
 net/tipc/link.c                                                 |   13 
 net/tipc/netlink.c                                              |    3 
 net/tipc/socket.c                                               |   12 
 net/tls/tls_main.c                                              |   10 
 net/tls/tls_sw.c                                                |   90 +
 net/vmw_vsock/vsock_bpf.c                                       |   45 
 net/x25/af_x25.c                                                |    1 
 net/xdp/xdp_umem.c                                              |   22 
 net/xdp/xsk.c                                                   |   17 
 net/xfrm/espintcp.c                                             |    3 
 net/xfrm/xfrm_compat.c                                          |   18 
 net/xfrm/xfrm_device.c                                          |    4 
 net/xfrm/xfrm_interface_bpf.c                                   |   19 
 net/xfrm/xfrm_interface_core.c                                  |   22 
 net/xfrm/xfrm_ipcomp.c                                          |    2 
 net/xfrm/xfrm_iptfs.c                                           |   17 
 net/xfrm/xfrm_output.c                                          |    5 
 net/xfrm/xfrm_policy.c                                          |   56 -
 net/xfrm/xfrm_replay.c                                          |   14 
 net/xfrm/xfrm_state.c                                           |   66 -
 net/xfrm/xfrm_user.c                                            |    5 
 scripts/Makefile.autofdo                                        |    2 
 scripts/Makefile.extrawarn                                      |    1 
 security/keys/trusted-keys/trusted_tee.c                        |   86 +
 security/security.c                                             |   14 
 security/selinux/hooks.c                                        |    2 
 security/selinux/xfrm.c                                         |    3 
 sound/core/oss/pcm_oss.c                                        |    3 
 sound/core/timer.c                                              |   50 
 sound/hda/codecs/realtek/alc269.c                               |    7 
 sound/soc/amd/yc/acp6x-mach.c                                   |    7 
 sound/soc/codecs/nau8822.c                                      |    2 
 sound/soc/codecs/tas2770.c                                      |    9 
 sound/soc/codecs/tas2770.h                                      |   10 
 sound/soc/fsl/fsl_asrc.c                                        |    2 
 sound/soc/fsl/fsl_asrc_dma.c                                    |   46 
 sound/soc/fsl/fsl_asrc_m2m.c                                    |   15 
 sound/soc/fsl/fsl_easrc.c                                       |    2 
 sound/usb/endpoint.c                                            |   12 
 sound/usb/fcp.c                                                 |    7 
 tools/bootconfig/main.c                                         |  136 +-
 tools/bootconfig/test-bootconfig.sh                             |   17 
 tools/lib/bpf/libbpf.c                                          |   17 
 tools/testing/selftests/bpf/prog_tests/percpu_array_inner_map.c |   57 +
 tools/testing/selftests/bpf/progs/verifier_may_goto_1.c         |    1 
 tools/testing/selftests/cgroup/test_cpuset_prs.sh               |   13 
 tools/testing/selftests/ublk/Makefile                           |    3 
 tools/virtio/virtio-trace/trace-agent.c                         |    2 
 tools/virtio/virtio_test.c                                      |    2 
 virt/kvm/kvm_main.c                                             |   55 
 virt/kvm/kvm_mm.h                                               |    2 
 virt/kvm/pfncache.c                                             |   12 
 581 files changed, 8627 insertions(+), 4042 deletions(-)

0xkato (1):
      ntfs3: fix OOB write in attr_wof_frame_info()

Aibing Chen (1):
      net/mlx5: fix a stack over-read in the QP debugfs

Aldo Ariel Panzardo (1):
      usb: gadget: composite: pass the validated interface index

Alexander Duyck (2):
      fbnic: Cover all of the HW stats with the stats lock
      fbnic: Initialize and reset the HW stats before they can be read

Alexandre Cassen (1):
      net/mlx5: HWS, fix action STE double free on rule update

Alexei Lazar (1):
      net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Alexei Starovoitov (19):
      bpf: Don't let bpf_arena_free_pages() see a half-set user range
      bpf: Set a dst for test runs of lwt_in progs
      bpf: Don't let lwt_in progs call into IPv6 when it is disabled
      bpf: Don't move a MAP_FIXED address in arena_get_unmapped_area()
      bpf: Emit timed may_goto for JITed progs only
      bpf: Check that an extension fits the hook of its target
      bpf: Take the attach type of the target for tail calls of an extension
      bpf: Compare what a hook tells next to its prototype at tail calls
      bpf: Reserve cookie and ip in the trampoline for tail calls
      bpf: Leave nothing behind in the frame of bpf_throw()
      bpf: Require CAP_PERFMON for the dump of all storages of sockets
      bpf, arm64: Restore the shadow call stack pointer after an exception
      bpf: Fix slices behind the end of an XDP packet
      bpf, sockmap: Keep the parser and sk_data_ready in sync
      libbpf: Fix struct_ops members 59-61 and optional struct_ops maps
      bpf: Check the type of R0 at the exit of a struct_ops program
      bpf: Undo insn aux changes of a failed speculative path
      bpf: Emit nospec after calls and atomics that write to the stack
      bpf: Check that a program and a struct_ops map are for the same struct

Alice Mikityanska (10):
      net/ipv6: Drop HBH for BIG TCP on TX side
      net/ipv6: Drop HBH for BIG TCP on RX side
      net/ipv6: Remove jumbo_remove step from TX path
      net/mlx5e: Remove jumbo_remove step from TX path
      net/mlx4: Remove jumbo_remove step from TX path
      ice: Remove jumbo_remove step from TX path
      bnxt_en: Remove jumbo_remove step from TX path
      gve: Remove jumbo_remove step from TX path
      net: mana: Remove jumbo_remove step from TX path
      net/ipv6: Remove HBH helpers

Alice Ryhl (1):
      workqueue: fix cancel_work_sync() on ordered workqueues

Amir Tzin (1):
      net/mlx5: Fix left shift overflow calculating sf_bar_length

Andrea Parri (2):
      io_uring: close poll activation race when enabling rings
      io_uring/cancel: arm local work wakeups only for submitter

Andrea Righi (1):
      sched_ext: Preserve rq tracking across local DSQ dispatch

Andrew Morton (1):
      ocfs2: unregister the JBD2 shrinker before journal shutdown

Andrew Stellman (4):
      nvme-auth: validate DH value length when reusing a group
      nvme-fc: initialize result on transport failure
      tipc: free the tunnel packets when failover tunnelling stops early
      nvme-hwmon: clamp threshold input before Kelvin conversion

Andrey Misiurov (2):
      ieee802154: keep the original error after a netns rollback
      pfcp: drop packets until the device is initialised

Andrii Tereshchenko (2):
      xfrm: iptfs: make room before copying a continuation in reassembly
      xfrm/compat: pass on the translated length of a socket policy

Andy Shevchenko (1):
      ASoC: fsl_asrc: Replace dma_request_slave_channel() by dma_request_chan()

AngeloGioacchino Del Regno (3):
      drm/mediatek: mtk_hdmi: Improve mtk_hdmi_get_all_clk() flexibility
      drm/mediatek: mtk_hdmi: Add HDMI IP version configuration to pdata
      drm/mediatek: mtk_hdmi: Split driver and add common probe function

Anil Kaushik (1):
      genetlink: Reject joining multicast groups no family owns

Anton Protopopov (3):
      bpf: save the start of functions in bpf_prog_aux
      bpf: generalize and export map_get_next_key for arrays
      bpf: make bpf_insn_successors to return a pointer

Antonio Vázquez Blanco (1):
      mei: me: add ice lake point LP iTouch DID

Arina Kharlamova (1):
      selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Artemii Mashanov (1):
      net: mlx4_en: report the actual RX classification rule count

Aryan Arora (1):
      mac802154: Cancel scan work synchronously during hardware teardown

Ashish Kalra (1):
      x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown

Atish Patra (1):
      x86/entry: Make SafeRET robust also against NMIs

Aurelien DESBRIERES (1):
      Bluetooth: hci_uart: Fix NULL deref in recv callbacks when priv is uninitialized

Avi Weiss (3):
      fs/stat: reject invalid flags for empty paths
      bpf: Prevent reopening BPF token inodes
      bpf: Clear invalid tail bits when populating a cpumask

Ayushman Rout (1):
      bpf: Fix bpf_dynptr_copy() for overlapping ranges in one packet

Baek Kyu, Kim (2):
      xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
      gpio: avoid undersized array bitmap in get fastpath

Baolin Wang (2):
      mm: vmscan: remove folio_test_private() check in pageout()
      mm: vmscan: simplify the folio refcount check in pageout()

Bartosz Golaszewski (3):
      pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
      pinctrl: qcom: milos: mark egpio as a GPIO pin function
      gpiolib: synchronize updates of descriptor labels

Beata Michalska (1):
      arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Benjamin Cheng (1):
      drm/amdgpu: wait for tlb flush before freeing BO

Bernard Pidoux (6):
      rose: answer a packet on a logical channel we do not know
      rose: test the length before the next byte in the facility loops
      rose: count the length byte when checking the facilities length
      ax25: let the application read data that arrived before DISC
      netrom: let the application read data that arrived before DISC
      rose: let the application read data that arrived before CLEAR

Bin Luo (1):
      nvmet-fc: put queue ref after FCP IOD cleanup

Bitterblue Smith (2):
      wifi: rtw88: coex: Ignore BT info byte 5 from RTL8821A
      wifi: rtw88: Add more validation for the RX descriptor

Björn Töpel (1):
      bpf: Use the checked TCP header length in the syncookie helpers

Blake Alexander (1):
      net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO

Bommu Krishnaiah (1):
      drm/xe: Hold a fence reference while waiting for migration

Brad Fitzpatrick (1):
      um: time-travel: don't use uninitialized fds from START ACK

Brendan Jackman (1):
      mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()

Caleb Sander Mateos (1):
      io_uring/memmap: return bool from io_mem_alloc_compound()

Can Guo (1):
      scsi: ufs: core: Introduce a new ufshcd vops negotiate_pwr_mode()

Carlos Maiolino (1):
      xfs: force all shared extent swap to use rmap shared path

Cen Zhang (8):
      xfrm: keep the mode module pinned until destroy_state returns
      xfrm: keep old state references until migration deletion completes
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC
      Bluetooth: SMP: Protect link keys during LTK derivation
      Bluetooth: SMP: Protect LTK encryption with RCU
      Bluetooth: hci_sync: Fix remaining advertising instance UAFs
      Bluetooth: hci_sync: Use controller handles for periodic advertising

Cheng Yongkang (1):
      usbip: clear actual_length after a failed receive

Chengfeng Ye (1):
      netfilter: conntrack: wait for RCU readers before freeing the hash

Chris Down (2):
      cgroup: Fix divide error on long fractions in cgroup_parse_float()
      kho: don't release incoming bootmem areas when kho_init() fails

Chris Mason (23):
      io_uring/net: don't copy msg_name on a recvmsg retry
      io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
      io_uring: free the task context after a grace period
      io_uring: free the ring after a grace period
      io_uring/filetable: don't install O_PATH files
      io_uring/cancel: always walk links under timeout_lock
      io_uring/net: don't count the buffers of a send bundle
      io_uring/net: restore the cmsg buffer on recvmsg retry
      tcp: do not pass a BPF reqsk to an MPTCP listener
      fork: clear p->mm when copy_process() fails
      lsm: put the copy up creds when an LSM hook fails
      bpf: Reject raw tracepoint links on coming modules
      bpf: Reject kprobe_multi links on coming modules
      bpf: Read the pid ns once in bpf_task_from_vpid()
      lib/buildid: Check FMODE_READ before __kernel_read()
      lib/buildid: Check the offset before __kernel_read()
      lib/buildid: Check the file type before __kernel_read()
      lib/buildid: Limit the number of ELF notes per parse
      tcp: drain the queues of a listen() that fails
      mm/migrate_device: fix ksmd oops on a migrated KSM page
      mptcp: clear inet_opt in the child of an IPv6 listener
      mptcp: drain the queues of a listen() that fails
      mptcp: initialize drop_req in subflow_init_req()

Christian Brauner (7):
      namespace: allow bind mounts of ephemeral procfs files again
      fhandle: only warn about disconnected directories
      user: don't let a chrooted task join a user namespace
      ext4: don't use the kiocb after a direct read was queued
      libfs: end offset readdir at positions past DIR_OFFSET_EOD
      fs: reintroduce SB_I_MULTIROOT
      net: don't leak pidfds through a short SO_PEERPIDFD optlen

Christian König (2):
      drm/amdgpu: fix TLB invalidation fence handling v4
      drm/amdgpu: nuke amdgpu_userq_fence_slab v2

Christoph Hellwig (1):
      block: add a BIO_MAX_SIZE constant and use it

Chuck Lever (1):
      tls: Consume empty data records in tls_sw_splice_read()

ChunYuZhiQiang (1):
      can: dev: can_tdc_fill_info(): don't read automatic TDCV if interface is down

Clément Le Goffic (4):
      pinctrl: scmi: send the drive strength in microamperes
      pinctrl: scmi: report an off setting as not set
      pinctrl: scmi: send the settings without argument as enabled
      pinctrl: scmi: refuse an inexact drive strength in milliamperes

Cosmin Ratiu (4):
      xfrm: replay: Fix late packet handling with ESN crypto offload
      net/mlx5e: Serialize ipsec encap reservations with eswitch operations
      net/mlx5e: Block E-Switch mode changes during IPsec policy creation
      net/mlx5e: Block E-Switch mode changes during IPsec state creation

Daejun Park (1):
      erofs: apply the stacked fs check to extra file-backed devices

Dan Carpenter (2):
      pinctrl: scmi: Add SCMI_PIN_INPUT_VALUE
      pinctrl: scmi: ignore PIN_CONFIG_PERSIST_STATE

Daniel Charles (1):
      drm/xe/pm: Apply tile workarounds after PCODE initialization

Daniel Machon (3):
      net: lan966x: use a dedicated device for DMA operations
      net: lan966x: return an error for XDP frames that are not queued
      net: sparx5/lan969x: only check the DSM calendar on sparx5

Daniel Wade (2):
      net: af_key: fix use-after-free in dump_sp() on policy migrate
      mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Daniele Palmas (1):
      USB: cdc-acm: add control line state quirk for Telit QCX216 modems

Darong Lu (1):
      ipvs: wait grace period before reusing destinations

David Carlier (1):
      tracing/filters: Fix glob matching on zero size string fields

David Collin (1):
      usb: dwc3: host: fix props[] overflow when all quirks are enabled

David Francis (1):
      drm/amdkfd: Acquire buffers in CRIU queue restore (again)

David Hildenbrand (Arm) (12):
      hugetlbfs: fix integer overflow in fallocate()
      mm/hugetlb: fix mremap() racing with page migration
      mm/mmu_gather: delay rmap removal on UP as well
      mm: flush stale TLB entries before installing a CoW'ed folio
      net: skbuff: limit folio refcount when splicing from sockets
      net: skbuff: limit folio refcount when splicing pages into skbs
      mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
      mm/vmscan: flush deferred writable TLB entries before unlocking the folio
      mm/migrate: allocate destination folios before locking a batch
      mm/huge_memory: flush dirty file PMDs before removing rmap
      mm/huge_memory: use NOFS when allocating while splitting folios
      net: skbuff: limit folio refcount when copying skb frag references

David Wei (1):
      io_uring/memmap: fix non-compound alloc fallback with memcg accounting

David Yang (2):
      watchdog: sp805: re-enable the clock in the restart handler
      dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding

Debarghya Kundu (1):
      gve: Fix backward stats when interface goes down or configuration is adjusted

Diego Oliva (1):
      smb: client: reject short or out-of-range FIND response parameters

Dimitri Daskalakis (1):
      eth: fbnic: wait on the correct queues in fbnic_queue_stop()

Ding Feng (1):
      statmount: retry an overflowed seq buffer before any other check

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dnyaneshwar Bhadane (1):
      drm/xe/pat: Return error from xe_pat_init_early() on unknown platform

Dominik Maier (1):
      inet: release newly acquired port on inet_csk_listen_start() hash error

Donggeun Yoo (1):
      userfaultfd: clear the inherited uffd bit in move_swap_pte()

Douglas Anderson (1):
      kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

Eduard Zingerman (1):
      bpf: Extract program_returns_void() for clarity

Elkin Cruz (1):
      phonet: fix use-after-free in can_respond()

Eric Dumazet (5):
      net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
      ipmr, ip6mr: queue netlink route queries out of band
      net: do not delay zero-copy skbs in skb_attempt_defer_free()
      inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
      tcp: purge Fast Open RST queue when listen() fails

Eric Sandeen (1):
      xfs: pass proper leaf argument from xfs_rtrefcountbt_broot_realloc()

FUJITA Tomonori (1):
      net: tn40xx: terminate the PHY software node property array

Fabrice Gasnier (2):
      usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
      usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary

Fan Wu (1):
      kernfs: recheck of->released after acquiring the active reference

Fang Xieyan (1):
      usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check

Felipe Pereira Stival (1):
      tls: don't hide a queued KeyUpdate from poll()

Fengnan Chang (1):
      iomap: disable I/O polling when direct I/O must wait

Fernand Sieber (1):
      sched/core: Rank DL server picks as deadline in the core-wide pick

Fernando Fernandez Mancera (1):
      netfilter: synproxy: prevent unbounded recursion in transmit path

Filipe Manana (3):
      btrfs: fix barrier usage in btrfs_record_root_in_trans()
      btrfs: tracepoints: fix wrong order when printing extent map type
      btrfs: fix return value to report partial success for direct IO writes

Florian Westphal (1):
      netfilter: synproxy: fix double tsoff application in server ACK TSecr

Geliang Tang (1):
      mptcp: fix dummy mapping of overlapping segments

Greg Kroah-Hartman (2):
      Revert "USB: cdc-acm: refuse writes after disconnect"
      Linux 6.18.68

Gu Bin (2):
      tools/virtio/virtio-trace: fix swapped read/write label in path error
      tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Guangshuo Li (1):
      usb-storage: onetouch: Fix potential use-after-free on input failure

Guannan Wang (1):
      bpf: Use array_map_meta_equal for percpu array inner map replacement

Guixin Liu (5):
      nvmet-fc: clear the DMA address of the fod that failed mapping
      nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
      nvmet: bound zone append to BIO_MAX_VECS segments
      nvmet: read CRTO from the capability register
      nvmet: zero the reservation report tail beyond NUMD

Guoshuai Yang (1):
      xfrm: esp: reset outer TCP GSO metadata on espintcp input

Günther Noack (1):
      HID: logitech-hidpp: Check bounds when deleting force-feedback effects

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Haoxiang Li (2):
      drm/mediatek: dp: Unregister child devices on probe failure
      drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Heiko Carstens (3):
      s390/cert_store: Fix return code handling in invalidate_keyring_keys()
      s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()
      s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()

Hengyu Liang (2):
      ALSA: pcm: oss: Refine slave hw_params after setting format
      bdev: do not report a statx block size below the block size

Henry Martin (3):
      net: zero the tail of ha->addr when allocating address list entries
      mm: report all-zero cachestat for DAX mappings
      net: initialize sk_peer_lock in cloned sockets

Hiroaki Yamamoto (1):
      wifi: rtw88: Add BUFFALO WI-U3-866DHP to the USB ID list

Hongyu Xie (2):
      usb-storage: add usb_stor_bulk_transfer_buf_timeout()
      usb-storage: ene_ub6250: don't let the card-type probe hang forever

Hou Tao (1):
      nvme-pci: handle the missed doorbell write due to passthrough req

Hugo Sales (1):
      drm/amd/display: Hold the VRR vblank reference only on active CRTCs

Hui Peng (1):
      can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Hui Zhu (1):
      mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()

Hungyu Lin (3):
      net/tcp-ao: fix reset key lookup for IPv4 segments on IPv6 listeners
      filemap: prefault writes starting beyond EOF
      block: fix discard alignment for non-power-of-two granularities

Hyunjung Ko (1):
      l2tp: reject short IPv6 address attributes

Hyunwoo Kim (1):
      mptcp: fix use-after-free of the subflow context on the delegated list

Ian Rogers (8):
      xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()
      net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
      watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
      drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Ivan Vecera (1):
      dpll: send the device delete notification on the last unregistration

Ivy Lopez (1):
      net: starfire: fix ioaddr sign-extension causing ioremap() failure

Iván Ezequiel Rodriguez (1):
      mm: use PFN_PHYS() in phys_mem_access_prot()

Jaeyeong Lee (1):
      netfilter: conntrack: prevent helper extension relocation

Jagmeet Randhawa (1):
      drm/xe/guc: Do not attribute a TDR disable to a pending suspend

Jakub Kicinski (4):
      ice: don't unintentionally switch to symmetric RSS hash
      iavf: don't unintentionally switch to symmetric RSS hash
      tls: Break the connection after a burst of empty data records
      bonding: fix the program leak when XDP is replaced

Jamal Hadi Salim (2):
      net: xfrm: interface: restore dst_orig on every xfrm interface
      net/sched: sch_teql: unshare the header before writing and fix retry strip

James Calligeros (1):
      ASoC: tas2770: Configure transmit clock edge when setting DAI format

James Clark (1):
      net: stmmac: dwmac-socfpga: disable split header on Agilex 5

Jarkko Sakkinen (2):
      KEYS: trusted: TEE: Synchronize session lifetime
      s390/cert_store: Hold keyring->sem while reading the keyring

Jeff Barnes (1):
      tracing/user_events: Fail fork when event state duplication fails

Jeff Layton (2):
      NFS: don't let delegated c/mtime stamps go backward
      NFS: stamp after the server's ctime when truncating under delegated times

Jens Axboe (1):
      io_uring/tctx: add separate lock for list of tctx's in ctx

Jerome Mohm (2):
      vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
      vsock/bpf: release sock lock while waiting for data in recvmsg

Jesse Zhang (1):
      drm/amdgpu: release the IMU firmware with the other GFX microcode

Jiaming Fan (1):
      drm/amdgpu: unwind module init on failure

Jianbo Liu (3):
      xfrm: Give GC list nodes their own storage
      xfrm: Serialize device state teardown
      xfrm: Wait for an RCU grace period before freeing device state

Jiayi Zhang (1):
      tap: do not take consumer_lock in tap_sock_destruct()

Jiayuan Chen (6):
      tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()
      tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
      tcp: fix spurious RST when SYN_RECV race is lost
      tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
      bpf: Fix stale skb->csum in bpf_redirect_neigh()
      tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

Jin Qi (1):
      net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Jinjie Ruan (1):
      net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

Jiwoo Kim (3):
      futex: Don't check lock_ptr of an unqueued requeue-PI waiter
      xen-netback: serialise multicast filter list updates across queues
      xen-netback: reset the hash configuration when the control ring goes away

Johannes Thumshirn (1):
      btrfs: zoned: don't release active zone reservations for conventional zones

John Garry (1):
      nvme-multipath: put module reference when delayed removal work is canceled

Josef Bacik (13):
      hugetlbfs: fix unmapping folios from private VMAs
      usbip: vudc: free the unlink item if the send fails
      mptcp: pm: don't let listeners pin their netns
      usb: gadget: f_fs: let the request keep its fence
      usb: dwc2: wait for the TT clear in endpoint_disable
      usb: gadget: bdc: the resume callback is optional
      usb: gadget: snps_udc_plat: lock out the interrupt
      usb: host: ehci-orion: fix the probe without DT
      usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
      usb: isp1760: wait for the TT clear in endpoint_disable
      usb: renesas_usbhs: link URBs with interrupts disabled
      usb: typec: anx7411: zero on-stack alt mode descriptors
      usb: typec: mux: tusb1046: fix oops on accessory modes

Joseph Kain (1):
      net: stop defer_count outliving the deferred-free list

Juan Agustin Niccolini (1):
      tls: set the copy cursor before cloning plaintext

Juan Raul Rodriguez Gil (1):
      ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Juergen Gross (3):
      xen/events: take xenbus device reference for events
      xen/blkback: avoid freeing xenbus-device before end of use
      xen/pciback: fix config space access validation

Julian Anastasov (1):
      ipvs: fix problems during connection deletion

Jun Yang (2):
      rxrpc: Fix kvec overflow when padding a path-MTU probe ACK
      net/sched: act_csum: reject over-long packets before adding the offset

Junyoung Jang (1):
      tcp: do not BUG on an unreadable urgent byte

Jure Rebernik (1):
      r8169: clear RxOverflow before unmasking interrupts

Jérémy Jean (2):
      xfrm: fix selector matching for IPv6 atomic fragments
      xfrm: fix IPv6 first-fragment protocol decode

KaFai Wan (1):
      bpf: Fix insn_aux_data leak on verifier err_free_env path

Kang Chen (1):
      sched_ext: make DSQ iterator stay drained after NULL

Kang Yang (1):
      wifi: ath12k: set MSDU payload correctly

Karl Mehltretter (1):
      media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Karthik Poosa (1):
      drm/xe/hwmon: Fix pcode power limit handling

Kiran K (1):
      Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access()

Kory Maincent (1):
      net: pse-pd: tps23881: Fix reported power class

Kuen-Han Tsai (2):
      usb: gadget: u_ether: Fix NULL pointer deref in debug logging
      usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Kuniyuki Iwashima (6):
      ipvlan: Convert ipvl_port.count to refcount_t.
      ipvlan: Protect ipvl_port.ipvlans with mutex.
      ipv6: Flush rt->from in rt6_uncached_list_flush_dev().
      tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().
      tcp: Apply max RTO to non-TFO SYN+ACK.
      net: Add sk_clone().

Kyle Zeng (5):
      LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
      KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
      tracing: Validate user addresses in faultable buffer copies
      net: openvswitch: make transport checksums writable
      xfrm: serialize SA activation with state deletion

Kyuwon Cho (10):
      sctp: pick the AUTH key by the data chunk type that is sent
      ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
      ipv6: anycast: delete the anycast route under idev->lock
      tipc: compute the rekeying delay without wrapping
      tipc: require a NUL-terminated media name
      sctp: keep the port of a bound socket when adding an address fails
      tipc: initialize the whole connect retry delay
      xsk: keep the charged page count when pinning a umem fails
      ipv6: skip walkers of other tables when a route leaves the tree
      vlan: drop the promisc/allmulti references on the real device on delete

Lad Prabhakar (1):
      net: stmmac: Advertise TX checksum offload only when supported

Lance Yang (1):
      mm: fix deferred split queue races during migration

Laurence Oberman (1):
      scsi: mpt3sas: Fix off-by-one in NVMe PRP list transfer size limit

Lee Jones (4):
      watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation
      tracing/histograms: Reject non-string fields for synthetic string fields
      watchdog: npcm: Enable clock before checking running state in probe
      watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback

Lee Keon-Hyeong (2):
      mac802154: free a replaced child
      mac802154: look up children by extended address

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Lin Tzu Yang (3):
      nvmet: use scnprintf() in the passthru device_path show
      gpio: virtuser: refuse the atomic attributes for lines that can sleep
      nvmet: fix one-byte overflow in configfs string show callbacks

Lorenzo Stoakes (ARM) (2):
      mm/vma: drop mm asynchronously in vma_start_read()
      mm/migrate_device: fix use-after-free of the anon rmap

Louis Thiery (1):
      io_uring/net: don't charge the folio offset to truesize for managed frags

Louis-Alexis Eyraud (1):
      drm/mediatek: mtk_hdmi: Drop redundant clock retrieval in mtk_hdmi_get_cec_dev

Luca Leonardo Scorcia (2):
      drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Luiz Augusto von Dentz (3):
      Bluetooth: Move H:4 reassembly into the Bluetooth core
      Bluetooth: hci_sync: Update the CIS host feature when enabling LE
      Bluetooth: L2CAP: Hold incoming data until encryption key size is known

Luke Wang (1):
      mmc: sdhci-esdhc-imx: wait for data transfer completion before reset

Luxiao Xu (1):
      netfilter: bridge: detach conntrack template on invalid IP frames

Ma Xinmeng (1):
      netfilter: nf_tables: only disable tables on a dormant transition

Maciej Fijalkowski (1):
      ipvlan: unregister upper devices outside pnodes_lock

Magnus Karlsson (1):
      xsk: parse Tx batches in packet units for all shared-UMEM pools

Mani Tofigh (1):
      net: don't leave napi->timer queued when deleting a napi

Maoyi Xie (2):
      ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern
      ipv6: flowlabel: enforce per-netns limit for unprivileged callers

Marc Zyngier (3):
      KVM: arm64: vgic-its: Stop the VM when handling MOVALL
      irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
      KVM: arm64: vgic: Linearise AP list pruning process

Mario Limonciello (1):
      ACPI: utils: Ignore leading root scope prefix in string _UID match

Mario Limonciello (AMD) (1):
      amdkfd: Only ignore -ENOENT for KFD init failuires

Mark Korenberg (1):
      btrfs: zoned: don't treat a negative zone reservation as free zones

Mark Syms (1):
      xen-netfront: unregister the XDP rxq before destroying its page_pool

Martin Blumenstingl (1):
      pinctrl: meson: meson8: fix I2S pin group names

Masami Hiramatsu (Google) (8):
      bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
      bootconfig: Fix xbc_node_compose_key_after() for value nodes
      bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
      bootconfig: Free the initrd memory used by bootconfig
      tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags
      tracing: Hold file reference in splice buffer_ref
      tools/bootconfig: Consolidate xbc_init() to error message wrapper
      bootconfig: Exclude alignment padding from bootconfig max size

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Matt Turner (1):
      parisc: Let RCU watch interrupts taken from idle

Matthew Brost (1):
      drm/pagemap: Fix folio allocation fallback and use-after-put

Matthieu Baerts (NGI0) (7):
      net: add __sk_net_refcnt_upgrade() with a GFP mask
      mptcp: do not use a raised snd_wnd for the send window
      mptcp: don't leak an orphan when the PM closes its last subflow
      mptcp: don't send a FIN before the pending data on fallback
      mptcp: push queued data on subflows falling back at the handshake
      mptcp: use sk instead of casting msk in check_fully_established()
      mptcp: push queued data on passive TFO subflows becoming established

Miaoqing Pan (1):
      wifi: ath12k: Fix failure to create ath12k_dp_peer on MLO reconnect

Michael S. Tsirkin (2):
      vhost: split out-of-order used ring batches at every wrap
      Revert "vhost: split out-of-order used ring batches at every wrap"

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Myeonghun Pak (1):
      usb: dwc3-am62: shut down refclk on remove

Nguyen Ngoc Thang (5):
      xfrm: iptfs: force a dst reference before queueing an skb
      netfilter: nft_synproxy: only handle pure SYN and ACK packets
      net: phy: don't require RTNL to detach a PHY from an unregistered netdev
      Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS
      ALSA: usb-audio: fix list_add double-add in push_back_to_ready_list

Nguyen Thanh Nhat (1):
      ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Nhat Pham (2):
      mm/swap: skip relocation of tableless clusters
      mm: vmscan: allow writeout of swapcache folios without anon mappings

Nickolai Zeldovich (1):
      sched/deadline: Fix this_bw on class change of a dying task

Nicolas Brainez (1):
      efistub/x86: Fix the size type of the Apple properties protocol

Niklas Cassel (1):
      ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F

Nikolay Aleksandrov (1):
      net: keep skbs that carry a socket out of gro_cells gro

Nilay Shroff (1):
      nvmet: introduce struct nvmet_passthru

Oleg Nesterov (1):
      signal: fix lockup in complete_signal() racing with mt exec

Orgad Shaneh (1):
      net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

Paulo Alcantara (4):
      smb: client: retry writeback on interrupts and allocation failures
      smb: client: retry writeback after losing the connection, share or handle
      smb: client: let umount -f stop waiting for reconnects on hard mounts
      smb: client: don't replay handle reopens inside SMB2_open()

Pavel Begunkov (2):
      io_uring/zcrx: cache fallback availability in zcrx ctx
      io_uring/zcrx: don't sync dma-bufs

Peng Fan (1):
      nvme: use assign_bit() where applicable

Pin-yen Lin (1):
      gve: Fix link flap after ethtool ops

Ping-Ke Shih (1):
      wifi: rtw88: validate RX rate to prevent out-of-bound

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Qiliang Yuan (3):
      nvme-multipath: keep a large delayed_removal_secs from wrapping around
      nvme-multipath: apply delayed_removal_secs changes to a pending removal
      ipv6: reject released nexthop object routes in ip6_dst_check()

Qiqi Liu (1):
      mm/page_alloc: apply per-task GFP context in bulk allocator

Qu Wenruo (3):
      btrfs: fix anon_dev leak when snapshot creation races with a root read
      btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
      btrfs: fix the fsverity callback where unexpected range is verified

Quanye Yang (1):
      mptcp: push pending data after a sendmsg copy fault

Raag Jadav (2):
      drm/xe: Unplug the drm device on probe failure
      drm/xe/gt: Use GT ordered workqueue for wedging

Rafael Alejandro Diaz Cruz (1):
      USB: gadget: Fix UAF in gadgetfs_fill_super()

Raghavendra Rao Ananta (2):
      KVM: arm64: vgic-its: Bound PINTID during ITE table restore
      KVM: arm64: vgic-its: Add signal checks in scan_its_table()

Ralf Lici (1):
      ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Ridong Chen (2):
      cgroup/cpuset: Reset partition data when an invalid partition stays invalid
      cpuset: generalize the validate_partition() interface

Rishikesh Jethwani (1):
      kcm: reject TLS on attached TCP sockets

Rongen Wang (1):
      ALSA: timer: Protect the slave instance flags with the timer lock

Rosen Penev (1):
      drm/mediatek: Simplify mtk_crtc allocation

Ruslan Valiyev (1):
      serial: core: fix NULL pointer dereference in serial_core_unregister_port()

Ryan Prinz (1):
      ieee802154: 6lowpan: validate fragment offset against datagram size

Ryan Roberts (1):
      arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list

SJ Park (1):
      mm/internal: define mmdrop_async() out of CONFIG_MMU guard

Sasha Levin (1):
      selftests/ublk: use the configured kernel UAPI headers

Satyanarayana K V P (2):
      drm/xe/guc: Protect timeout handling from device unplug
      drm/xe/pf: Program LMTT directory pointer from each GT's init path

Sean Christopherson (15):
      KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code
      KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE
      KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
      KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps
      KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC
      KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield
      KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
      KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
      KVM: WARN if there are in-flight memslot updates when a VM's process exits
      KVM: Set mn_active_invalidate_count when the VM's mm is released
      KVM: Invalidate all GFN=>PFN caches when VM and/or its process is dying
      x86/fpu: Bail early from guest XFD update if XFD isn't supported
      x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if guest FPU isn't in-use
      x86/fpu: Ensure guest FPU is resident in hardware when updating actual XFD MSR
      KVM: VMX: Ensure pCPU is valid before sending IPI to deliver posted IRQ

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

SeungJong Ha (1):
      net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Sewook Seo (1):
      xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Shakeel Butt (1):
      memcg: flush nr_charged_bytes when the obj stock trylock fails

Shance Luo (1):
      x86/CPU: Fix FPDSS on Hygon

Shao Mingyin (3):
      nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
      nvmet: fix the CSTS state iteration in debugfs
      nvmet: validate the LBA format count of a passthrough namespace

Shashank Mohan Jain (1):
      ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Shay Drory (1):
      net/mlx5e: TC, use the owner eswitch for encap neigh updates

Shivam Madlani (1):
      ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

Shivank Garg (2):
      mm/migrate: rename PAGE_ migration flags to FOLIO_
      mm/migrate: use migrate_info field instead of private

Shuai Liu (1):
      mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Shubhang Kaushik (Ampere) (1):
      sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs

Sihyeon Park (1):
      net/ncsi: bound channel walks by a valid Channel Count

Simon Mikuda (9):
      Bluetooth: hci_event: Don't report a cancelled PA sync as failed
      Bluetooth: hci_event: Terminate PA sync transferred while not pending
      Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
      Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size
      Bluetooth: hci_event: Don't keep the handle of a failed PA sync
      Bluetooth: hci_event: Terminate a PA sync nobody accepts
      Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Sk Anirban (1):
      drm/xe/survivability: Fix infinite loop in aux info traversal

Sreeraj S Kurup (1):
      nvmet: synchronize DH-CHAP secret removal

Stanley Jhu (1):
      scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors

Stefan Ghetu (1):
      ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Steven Rostedt (1):
      tracing: Fix crash on lseek of recursed_functions file in WRONLY mode

Stjepan Poljak (1):
      virtio_ring: reject a split ring size that is not a power of two again

Stuart Summers (1):
      drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()

Suyuan Wang (4):
      tipc: restore write readiness when a socket's group goes away
      net/x25: inherit the listening socket's security label on accept
      net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
      smb: client: don't use read data that failed signature verification

Takashi Iwai (1):
      ALSA: usb-audio: Don't queue playback URBs after stop

Takashi Sakamoto (1):
      firewire: core: fix use-after-free in build_tree() error path

Taniya Das (1):
      clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs

Tanuj Sharma (1):
      net: rose: fix OOB read in CCITT facility parsing

Tao Cui (2):
      sched_ext: Reject DSQ iterator kfuncs in tracing programs
      LoongArch: KVM: Clear device pointer in irqchip destroy callbacks

Tariq Toukan (2):
      net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
      net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure

Tejun Heo (2):
      sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP
      sched_ext: Fix this_rq() assumptions in dispatch kfuncs

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: clear the entire mapping when partially unmapping

Tian Xuechen (5):
      gpio: mxc: Register syscore callbacks after the platform driver
      gpio: loongson: Fix potential use-after-free on unbind
      gpio: sifive: Unregister the GPIO chip on unbind
      gpio: xlp: Unregister the GPIO chip on unbind
      gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

Tianyi Gao (1):
      ice: do not report CHECKSUM_COMPLETE when an XDP program is attached

Tiezhu Yang (1):
      LoongArch: BPF: Make use of beqz and bnez for trampoline branches

Tony Luck (1):
      x86/resctrl: Add SNC support for Granite Rapids "D" CPU

Tuo Li (1):
      drm/panthor: Fix NULL pointer dereference in sync signal cleanup

Umesh Nerlige Ramappa (1):
      drm/xe/guc: Reject a duplicate deregister-done G2H

Uwe Kleine-König (The Capable Hub) (2):
      serial: txx9: Drop usage of uart_match_port()
      serial: 8250: Make uart_match_port() a 8250 specific function

Vasileios Almpanis (1):
      usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Vinay Belgaumkar (1):
      drm/xe: Access GT MMIO after pcode init

Vineet Gupta (1):
      kbuild: move gcc's -Wconstant-logical-operand to W=2

Waiman Long (2):
      cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()
      tick/sched: Make tick_nohz_full_mask and HK_TYPE_KERNEL_NOISE cpumask consistent

Weiming Shi (1):
      nvmet-tcp: reserve connect header digest and align PDUs

Wenbo Sun (1):
      ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Wentao Guan (1):
      inet: reject unhashed sockets during timewait purge

Willem de Bruijn (2):
      net: gso: cow head on tcp fraglist fallback to skb_segment
      net: gso: fall back to skb_segment when fraglist cannot satisfy checksum

William A. Kennington III (1):
      USB: cdc-acm: refuse writes after disconnect

Xiangwu Lai (1):
      scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator

Xu Yang (1):
      usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data

Yao Zi (1):
      pmdomain: rockchip: Only put clocks that have been successfully obtained

Yaohan Li (1):
      virtio_console: defer HVC polling out of the virtqueue callback

Yasuaki Torimaru (1):
      xfrm: account XFRMA_MARK in xfrm_sa_len()

Ye Liu (1):
      mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()

Yehyeong Lee (3):
      nvme: reject a controller type change on reinitialization
      scsi: target: iscsi: Run the Time2Retain handler in process context
      usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC

Yige Jiang (1):
      virtio: Release the OF node when unregistering the device

Yiran Qiu (1):
      netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

YuanZhe Liu (2):
      usb: storage: shuttle_usbat: set the ATA sector size at device init
      usb-storage: reject too small values in max_sectors_store()

Yuho Choi (1):
      virtio-mem: only mark the device ready in kdump mode with vmcore support

Yunye Zhao (1):
      virtio_blk: freeze the virtqueue layout at probe time

Zakaria Belkadi (1):
      block: bounce user PI when writes may remap reference tags

Zhan Xusheng (1):
      erofs: reset buf->off in erofs_init_metabuf()

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

Zhiling Zou (2):
      netfilter: xt_IDLETIMER: restrict to init_net
      xfrm: ipcomp: account full fragment pages in truesize

Zhiqi Zhang (1):
      net/sched: dualpi2: refresh head timestamps after trimming

Zhu Jun (2):
      tools/bootconfig: Reject short reads of configuration data
      tools/bootconfig: Report initrd append failures

Zi-Hao Huang (1):
      drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Zihan Xi (1):
      ipvs: avoid stack overflow from recursive connection expiration

Ziheng Wei (1):
      ALSA: FCP: avoid leaking uninitialized heap memory in fcp_ioctl_cmd()

Zijie Zhao (1):
      ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

koraynilay (1):
      vfs: fix file_getattr hint to request xflags

yong liu (1):
      scsi: target: core: Disable protection processing for zero-block transfers

zoan37 (3):
      drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys
      drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
      drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable

