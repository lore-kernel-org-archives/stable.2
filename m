Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264494;
	b=SzJMORAX9cQemu/Y7xgFYke/zZYHjxexFqi8w6PyMZ2PayU2cQTfFrY1nmMd/exA0qyx
	 Q8Y0pZh1J0Ui/IBfnfKnKr8pTK8wK9LGm8LdqucMz/MkI5T6wgWEtvbkEuiBlHuBxZn88
	 dagjrZPR+3yiVjm+WGS+jAoociZtUFiNTlSdjw9yQM2jbMgK4GjdXdHAj4zwMdZ2A29zQ
	 Y9/pD6tjeuJhf32lniYmxxEIGBU/T206KmTsJDX4jGciv/pmBCfd6CZuR+SKUh5VdFDys
	 kipCGzRad1oU8oZNSeaM1iAlrbl6YQh/PqlTA+BlHl9p2eHmMKMXpUTAydOBU+V0RgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cfLECZj6bG9e1IwsjZe07YewjKXIapNaoRAJkjyuOek=;
	b=J6BJByuMgk5y+tJCNLY3f7tLRJvGrYUItZbEJw35lFVC8nKkSrcYpTRdsjrqEVK+7s9o
	 eIG0mMMYUmRQj7WFyQcg8D7gbnEUIe/ZJOqWFNcPkn+9ObPJYUu2r9yC/7bvi0Yh5XMTX
	 d49ONe9F5C8tEczE2uGWG4+CnXCE0hUBrR+DrlUWFgz++jZp/l9wWdSiOZyHcs4Bz/ZVW
	 guPttNNwd9uBDsL1jXV2Fw9On9YFbO9GgeHfMEQby5qlWdq5PechHRzApgYMFfYFYOCbx
	 P0lSopHPmtgg9lPpPZ31QQfcV3pK8KZ4ludWvrQu1zzL2vwvfhblCMqPEIW/IhRg7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0h37hRP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2527E606A33A;
	Mon, 14 Dec 2026 16:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0h37hRP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170E91F01566;
	Mon, 14 Dec 2026 16:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797264494;
	bh=cfLECZj6bG9e1IwsjZe07YewjKXIapNaoRAJkjyuOek=;
	h=From:To:Cc:Subject:Date;
	b=h0h37hRPpSseMiDSi9+U3jUkgRgDjiDsW6nUYfTu80tESxj6Rcrdam9Mn09R21HbP
	 69ngYvOpr9Oo+WGP+/vR7CMIVCQcOGQ1cdkP6oojdpgM/1byfe9NJfixWKz9N7drml
	 UmpvOQJSHSAcsY4mFErei6dbNYuclehowWy6OTlc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 7.3.9
Date: Mon, 14 Dec 2026 16:47:25 +0100
Message-ID: <2026121426-overreach-stallion-f1c6@gregkh>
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

I'm announcing the release of the 7.3.9 kernel.

All users of the 7.3 kernel series must upgrade.

The updated 7.3.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-7.3.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/admin-guide/mm/kho.rst                          |    2 
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml      |    3 
 Documentation/devicetree/bindings/watchdog/arm,sp805.yaml     |    1 
 Documentation/driver-api/serial/driver.rst                    |    2 
 Documentation/networking/ip-sysctl.rst                        |    2 
 Documentation/networking/kcm.rst                              |    3 
 Makefile                                                      |    2 
 arch/arm64/kvm/vgic/vgic-its.c                                |   17 
 arch/arm64/kvm/vgic/vgic.c                                    |  157 ++---
 arch/loongarch/kvm/mmu.c                                      |   12 
 arch/parisc/kernel/irq.c                                      |    4 
 arch/riscv/kvm/gstage.c                                       |    9 
 arch/riscv/kvm/mmu.c                                          |    2 
 arch/s390/kvm/s390/vsie.c                                     |   18 
 arch/um/kernel/time.c                                         |   16 
 arch/x86/coco/sev/vc-handle.c                                 |   35 +
 arch/x86/entry/entry_64.S                                     |    7 
 arch/x86/include/asm/nospec-branch.h                          |   83 +--
 arch/x86/include/asm/sev-common.h                             |    1 
 arch/x86/kernel/cpu/bugs.c                                    |   39 -
 arch/x86/kernel/cpu/hygon.c                                   |   32 +
 arch/x86/kernel/cpu/mce/amd.c                                 |    5 
 arch/x86/kernel/fpu/core.c                                    |   37 -
 arch/x86/kvm/lapic.c                                          |   67 +-
 arch/x86/kvm/mmu/mmu.c                                        |   49 +
 arch/x86/kvm/vmx/common.h                                     |    5 
 arch/x86/kvm/vmx/tdx.c                                        |    4 
 arch/x86/kvm/x86.c                                            |    2 
 arch/x86/kvm/xen.c                                            |    7 
 arch/x86/lib/retpoline.S                                      |    6 
 block/bdev.c                                                  |    6 
 block/bio-integrity.c                                         |    5 
 block/blk-lib.c                                               |   28 -
 drivers/ata/libata-core.c                                     |    1 
 drivers/ata/libata-scsi.c                                     |    3 
 drivers/block/xen-blkback/xenbus.c                            |    9 
 drivers/char/mem.c                                            |    2 
 drivers/char/virtio_console.c                                 |    9 
 drivers/clk/qcom/gcc-glymur.c                                 |   26 
 drivers/dpll/dpll_core.c                                      |    4 
 drivers/dpll/zl3073x/chan.c                                   |   60 +-
 drivers/dpll/zl3073x/chan.h                                   |    2 
 drivers/dpll/zl3073x/dpll.c                                   |  165 +++++-
 drivers/dpll/zl3073x/dpll.h                                   |    6 
 drivers/firewire/core-topology.c                              |    2 
 drivers/firmware/efi/libstub/efistub.h                        |    8 
 drivers/firmware/efi/libstub/x86-stub.c                       |    4 
 drivers/gpio/gpio-ep93xx.c                                    |    3 
 drivers/gpio/gpio-loongson.c                                  |    2 
 drivers/gpio/gpio-mxc.c                                       |    9 
 drivers/gpio/gpio-pxa.c                                       |   25 
 drivers/gpio/gpio-sifive.c                                    |    2 
 drivers/gpio/gpio-virtuser.c                                  |   33 +
 drivers/gpio/gpio-xlp.c                                       |    2 
 drivers/gpio/gpiolib-of.c                                     |    7 
 drivers/gpio/gpiolib.c                                        |    1 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                        |    6 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c    |   12 
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c                    |    3 
 drivers/gpu/drm/bridge/nwl-dsi.c                              |    6 
 drivers/gpu/drm/bridge/tc358762.c                             |    6 
 drivers/gpu/drm/i915/display/intel_plane.c                    |   42 +
 drivers/gpu/drm/mediatek/mtk_crtc.c                           |   26 
 drivers/gpu/drm/mediatek/mtk_dp.c                             |   20 
 drivers/gpu/drm/mediatek/mtk_drm_drv.c                        |    2 
 drivers/gpu/drm/mediatek/mtk_dsi.c                            |    9 
 drivers/gpu/drm/mediatek/mtk_hdmi.c                           |    3 
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c                    |    6 
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h                      |    1 
 drivers/gpu/drm/panthor/panthor_drv.c                         |    4 
 drivers/gpu/drm/panthor/panthor_mmu.c                         |   58 +-
 drivers/gpu/drm/xe/xe_configfs.c                              |    6 
 drivers/gpu/drm/xe/xe_device.c                                |    2 
 drivers/gpu/drm/xe/xe_device_types.h                          |    2 
 drivers/gpu/drm/xe/xe_guc_hwconfig.c                          |   19 
 drivers/gpu/drm/xe/xe_guc_submit.c                            |   34 +
 drivers/gpu/drm/xe/xe_hwmon.c                                 |   16 
 drivers/gpu/drm/xe/xe_migrate.c                               |   12 
 drivers/gpu/drm/xe/xe_pagefault.c                             |  108 ++--
 drivers/gpu/drm/xe/xe_pci_sriov.c                             |    1 
 drivers/gpu/drm/xe/xe_survivability_mode.c                    |   27 -
 drivers/gpu/drm/xe/xe_svm.c                                   |  122 +++-
 drivers/gpu/drm/xe/xe_svm.h                                   |   44 +
 drivers/gpu/drm/xe/xe_userptr.c                               |   19 
 drivers/gpu/drm/xe/xe_vm.c                                    |  113 ++--
 drivers/gpu/drm/xe/xe_vm_types.h                              |   29 -
 drivers/hwmon/pmbus/Kconfig                                   |    5 
 drivers/hwmon/pmbus/ltc4286.c                                 |    1 
 drivers/irqchip/irq-gic-v3-its.c                              |    3 
 drivers/media/common/videobuf2/videobuf2-core.c               |   88 +--
 drivers/media/platform/amd/isp4/isp4_video.c                  |    8 
 drivers/mtd/nand/raw/nand_samsung.c                           |    6 
 drivers/mtd/nand/spi/core.c                                   |   23 
 drivers/net/dsa/mv88e6xxx/chip.c                              |    2 
 drivers/net/ethernet/adaptec/starfire.c                       |    6 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                     |    3 
 drivers/net/ethernet/google/gve/gve_main.c                    |   64 +-
 drivers/net/ethernet/huawei/hinic/hinic_main.c                |    5 
 drivers/net/ethernet/huawei/hinic/hinic_port.c                |   28 -
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c                |    3 
 drivers/net/ethernet/intel/ice/ice_base.c                     |    7 
 drivers/net/ethernet/intel/ice/ice_ethtool.c                  |    9 
 drivers/net/ethernet/intel/ice/ice_lib.c                      |    3 
 drivers/net/ethernet/intel/ice/ice_main.c                     |    2 
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c         |    9 
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c               |   16 
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c             |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c           |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c     |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c             |    9 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h              |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c               |    3 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c    |    7 
 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c          |    2 
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/rule.c   |    2 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c         |   34 -
 drivers/net/ethernet/microchip/lan966x/lan966x_main.c         |   16 
 drivers/net/ethernet/microchip/lan966x/lan966x_main.h         |   10 
 drivers/net/ethernet/microchip/sparx5/sparx5_calendar.c       |   11 
 drivers/net/ethernet/microsoft/mana/gdma_main.c               |    5 
 drivers/net/ethernet/microsoft/mana/mana_en.c                 |   76 +-
 drivers/net/ethernet/microsoft/mana/mana_ethtool.c            |   26 
 drivers/net/ethernet/realtek/r8169_main.c                     |   13 
 drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c           |    3 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c             |    5 
 drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c         |    2 
 drivers/net/ethernet/tehuti/tn40.h                            |    1 
 drivers/net/ethernet/tehuti/tn40_mdio.c                       |   14 
 drivers/net/ipvlan/ipvlan_main.c                              |   12 
 drivers/net/pfcp.c                                            |    2 
 drivers/net/pse-pd/tps23881.c                                 |   22 
 drivers/net/tap.c                                             |    6 
 drivers/net/xen-netback/common.h                              |    1 
 drivers/net/xen-netback/hash.c                                |   10 
 drivers/net/xen-netback/interface.c                           |    3 
 drivers/net/xen-netback/netback.c                             |   15 
 drivers/net/xen-netfront.c                                    |    3 
 drivers/nvme/host/auth.c                                      |   13 
 drivers/nvme/host/core.c                                      |   19 
 drivers/nvme/host/fc.c                                        |    2 
 drivers/nvme/host/hwmon.c                                     |    2 
 drivers/nvme/host/multipath.c                                 |   27 -
 drivers/nvme/host/pci.c                                       |    8 
 drivers/nvme/host/tcp.c                                       |   22 
 drivers/nvme/target/auth.c                                    |   16 
 drivers/nvme/target/configfs.c                                |   97 +++
 drivers/nvme/target/core.c                                    |   12 
 drivers/nvme/target/debugfs.c                                 |    9 
 drivers/nvme/target/fabrics-cmd.c                             |    2 
 drivers/nvme/target/fc.c                                      |   23 
 drivers/nvme/target/nvmet.h                                   |   36 +
 drivers/nvme/target/passthru.c                                |   57 +-
 drivers/nvme/target/pr.c                                      |    3 
 drivers/nvme/target/tcp.c                                     |   15 
 drivers/nvme/target/zns.c                                     |   13 
 drivers/pci/probe.c                                           |    1 
 drivers/pinctrl/meson/pinctrl-meson8.c                        |    6 
 drivers/pinctrl/pinctrl-rockchip.c                            |   58 --
 drivers/pinctrl/pinctrl-rockchip.h                            |    1 
 drivers/pinctrl/pinctrl-scmi.c                                |   82 ++-
 drivers/pinctrl/qcom/pinctrl-eliza.c                          |    2 
 drivers/pinctrl/qcom/pinctrl-hawi.c                           |    2 
 drivers/pinctrl/qcom/pinctrl-kaanapali.c                      |    2 
 drivers/pinctrl/qcom/pinctrl-maili.c                          |    2 
 drivers/pinctrl/qcom/pinctrl-milos.c                          |    2 
 drivers/pinctrl/qcom/pinctrl-sm6115.c                         |    2 
 drivers/pinctrl/qcom/pinctrl-sm8250.c                         |    2 
 drivers/platform/wmi/core.c                                   |    9 
 drivers/pmdomain/rockchip/pm-domains.c                        |    2 
 drivers/ptp/ptp_vmclock.c                                     |   63 ++
 drivers/scsi/mpt3sas/mpt3sas_scsih.c                          |   26 
 drivers/target/iscsi/iscsi_target.c                           |   14 
 drivers/target/iscsi/iscsi_target_erl0.c                      |   20 
 drivers/target/iscsi/iscsi_target_erl0.h                      |    1 
 drivers/target/iscsi/iscsi_target_login.c                     |    1 
 drivers/target/target_core_sbc.c                              |    6 
 drivers/tty/serial/8250/8250_core.c                           |   27 -
 drivers/tty/serial/serial_core.c                              |   27 -
 drivers/tty/serial/serial_txx9.c                              |    7 
 drivers/usb/cdns3/cdns3-imx.c                                 |    8 
 drivers/usb/class/cdc-acm.c                                   |   12 
 drivers/usb/dwc2/core.h                                       |    1 
 drivers/usb/dwc2/gadget.c                                     |   21 
 drivers/usb/dwc2/hcd.c                                        |   15 
 drivers/usb/dwc3/core.c                                       |    1 
 drivers/usb/dwc3/dwc3-am62.c                                  |    4 
 drivers/usb/dwc3/gadget.c                                     |    2 
 drivers/usb/dwc3/host.c                                       |    6 
 drivers/usb/gadget/composite.c                                |    4 
 drivers/usb/gadget/function/f_fs.c                            |   10 
 drivers/usb/gadget/function/f_tcm.c                           |    4 
 drivers/usb/gadget/function/u_ether.c                         |   84 +--
 drivers/usb/gadget/legacy/inode.c                             |    1 
 drivers/usb/gadget/udc/bdc/bdc_udc.c                          |    3 
 drivers/usb/gadget/udc/pch_udc.c                              |   26 
 drivers/usb/gadget/udc/snps_udc_plat.c                        |    8 
 drivers/usb/host/ehci-orion.c                                 |    6 
 drivers/usb/host/oxu210hp-hcd.c                               |   23 
 drivers/usb/isp1760/isp1760-hcd.c                             |   11 
 drivers/usb/renesas_usbhs/mod_host.c                          |    7 
 drivers/usb/storage/ene_ub6250.c                              |  110 ++--
 drivers/usb/storage/onetouch.c                                |    8 
 drivers/usb/storage/scsiglue.c                                |    4 
 drivers/usb/storage/shuttle_usbat.c                           |    4 
 drivers/usb/storage/transport.c                               |   31 -
 drivers/usb/storage/transport.h                               |    5 
 drivers/usb/storage/unusual_ene_ub6250.h                      |    2 
 drivers/usb/typec/anx7411.c                                   |    2 
 drivers/usb/typec/class.c                                     |    2 
 drivers/usb/typec/mux.c                                       |    2 
 drivers/usb/typec/mux/tusb1046.c                              |   14 
 drivers/usb/typec/tcpm/tcpm.c                                 |   14 
 drivers/usb/typec/ucsi/ucsi_acpi.c                            |   41 +
 drivers/usb/usbip/vhci_rx.c                                   |    1 
 drivers/usb/usbip/vudc_tx.c                                   |    2 
 drivers/virtio/virtio.c                                       |    4 
 drivers/virtio/virtio_balloon.c                               |   22 
 drivers/virtio/virtio_mem.c                                   |    2 
 drivers/virtio/virtio_ring.c                                  |    7 
 drivers/watchdog/Kconfig                                      |    1 
 drivers/watchdog/arm_smc_wdt.c                                |    2 
 drivers/watchdog/bd96801_wdt.c                                |    1 
 drivers/watchdog/ebc-c384_wdt.c                               |    1 
 drivers/watchdog/max77620_wdt.c                               |    1 
 drivers/watchdog/meson_gxbb_wdt.c                             |    1 
 drivers/watchdog/npcm_wdt.c                                   |   17 
 drivers/watchdog/rzv2h_wdt.c                                  |    6 
 drivers/watchdog/sbsa_gwdt.c                                  |   30 -
 drivers/watchdog/sp805_wdt.c                                  |   17 
 drivers/watchdog/watchdog_dev.c                               |    3 
 drivers/xen/events/events_base.c                              |   11 
 drivers/xen/xen-pciback/conf_space.c                          |   15 
 fs/btrfs/direct-io.c                                          |   24 
 fs/btrfs/disk-io.c                                            |   13 
 fs/btrfs/ioctl.c                                              |    8 
 fs/btrfs/tests/zoned-tests.c                                  |    2 
 fs/btrfs/transaction.c                                        |   11 
 fs/btrfs/volumes.c                                            |    3 
 fs/btrfs/zoned.c                                              |   65 ++
 fs/btrfs/zoned.h                                              |    9 
 fs/dcache.c                                                   |    5 
 fs/ext4/file.c                                                |   10 
 fs/fhandle.c                                                  |    5 
 fs/file_attr.c                                                |    2 
 fs/fs_struct.c                                                |   72 +-
 fs/hugetlbfs/inode.c                                          |   18 
 fs/iomap/buffered-io.c                                        |    9 
 fs/iomap/direct-io.c                                          |    3 
 fs/jbd2/journal.c                                             |   17 
 fs/kernfs/file.c                                              |   10 
 fs/namei.c                                                    |    4 
 fs/namespace.c                                                |   42 +
 fs/nfs/super.c                                                |    2 
 fs/ntfs/aops.c                                                |   60 ++
 fs/ntfs/attrib.c                                              |  111 +++-
 fs/ntfs/bdev-io.c                                             |    2 
 fs/ntfs/bitmap.c                                              |   56 ++
 fs/ntfs/bitmap.h                                              |    2 
 fs/ntfs/dir.c                                                 |    4 
 fs/ntfs/inode.c                                               |   23 
 fs/ntfs/inode.h                                               |    2 
 fs/ntfs/lcnalloc.c                                            |    2 
 fs/ntfs/logfile.c                                             |    4 
 fs/ntfs/mft.c                                                 |   32 -
 fs/ntfs/ntfs.h                                                |    4 
 fs/ntfs/super.c                                               |  186 ++++++
 fs/ntfs/volume.h                                              |    2 
 fs/ocfs2/journal.c                                            |    1 
 fs/ocfs2/quota_local.c                                        |   13 
 fs/pnode.c                                                    |    6 
 fs/pnode.h                                                    |    2 
 fs/read_write.c                                               |   13 
 fs/stat.c                                                     |   11 
 fs/xattr.c                                                    |   10 
 fs/xfs/libxfs/xfs_rtrefcount_btree.c                          |    3 
 fs/xfs/xfs_bmap_util.c                                        |   60 +-
 fs/xfs/xfs_file.c                                             |   17 
 fs/xfs/xfs_fsmap.c                                            |    2 
 include/acpi/acpi_bus.h                                       |   14 
 include/asm-generic/tlb.h                                     |   16 
 include/linux/bootconfig.h                                    |   24 
 include/linux/bpf_lsm.h                                       |    4 
 include/linux/fs/super_types.h                                |    1 
 include/linux/if_vlan.h                                       |    2 
 include/linux/initrd.h                                        |    2 
 include/linux/io_uring_types.h                                |    2 
 include/linux/jbd2.h                                          |    1 
 include/linux/kernfs.h                                        |    2 
 include/linux/migrate.h                                       |    1 
 include/linux/mm.h                                            |    2 
 include/linux/mm_types.h                                      |    4 
 include/linux/mtd/spinand.h                                   |    4 
 include/linux/netlink.h                                       |    3 
 include/linux/pci.h                                           |    2 
 include/linux/serial_core.h                                   |    2 
 include/linux/skbuff_ref.h                                    |   49 +
 include/linux/tcp.h                                           |    3 
 include/linux/trace_events.h                                  |    2 
 include/linux/user_events.h                                   |   16 
 include/net/bluetooth/hci.h                                   |    2 
 include/net/bluetooth/hci_sync.h                              |    1 
 include/net/bluetooth/rfcomm.h                                |    2 
 include/net/esp.h                                             |   51 +
 include/net/gso.h                                             |   33 +
 include/net/inet_connection_sock.h                            |    5 
 include/net/ip6_fib.h                                         |    1 
 include/net/ipv6.h                                            |    1 
 include/net/mana/gdma.h                                       |    6 
 include/net/mana/mana.h                                       |    9 
 include/net/netfilter/nf_conntrack_helper.h                   |   15 
 include/net/sock.h                                            |    1 
 include/net/tcp.h                                             |   31 -
 include/net/xfrm.h                                            |   26 
 include/target/iscsi/iscsi_target_core.h                      |    3 
 include/trace/events/btrfs.h                                  |    2 
 include/uapi/linux/net_dropmon.h                              |    2 
 init/initramfs.c                                              |   10 
 init/main.c                                                   |   31 -
 io_uring/bpf-ops.c                                            |    8 
 io_uring/cancel.c                                             |   21 
 io_uring/filetable.c                                          |    3 
 io_uring/io_uring.c                                           |   39 -
 io_uring/io_uring.h                                           |   21 
 io_uring/kbuf.c                                               |    3 
 io_uring/memmap.c                                             |    8 
 io_uring/net.c                                                |   27 -
 io_uring/openclose.c                                          |    5 
 io_uring/register.c                                           |   21 
 io_uring/tctx.c                                               |    3 
 io_uring/timeout.c                                            |    5 
 io_uring/zcrx.c                                               |    6 
 kernel/bpf/bpf_inode_storage.c                                |   40 -
 kernel/bpf/cpumask.c                                          |    2 
 kernel/bpf/helpers.c                                          |    7 
 kernel/bpf/token.c                                            |    1 
 kernel/cgroup/cgroup.c                                        |   29 -
 kernel/fork.c                                                 |   49 -
 kernel/futex/requeue.c                                        |   11 
 kernel/liveupdate/kexec_handover.c                            |   19 
 kernel/liveupdate/kexec_handover_debugfs.c                    |   19 
 kernel/liveupdate/kexec_handover_internal.h                   |    8 
 kernel/sched/ext/ext.c                                        |   33 -
 kernel/signal.c                                               |    3 
 kernel/trace/bpf_trace.c                                      |    9 
 kernel/trace/trace.c                                          |  130 +++-
 kernel/trace/trace.h                                          |   27 -
 kernel/trace/trace_events.c                                   |    8 
 kernel/trace/trace_events_filter.c                            |  169 ++----
 kernel/trace/trace_events_hist.c                              |   11 
 kernel/trace/trace_events_trigger.c                           |    5 
 kernel/trace/trace_events_user.c                              |    8 
 kernel/trace/trace_probe_tmpl.h                               |  103 +++
 kernel/trace/trace_recursion_record.c                         |    2 
 kernel/trace/trace_remote.c                                   |    1 
 kernel/user_namespace.c                                       |    9 
 kernel/workqueue.c                                            |   14 
 lib/bootconfig.c                                              |   17 
 lib/buildid.c                                                 |   37 +
 mm/damon/core.c                                               |   10 
 mm/filemap.c                                                  |   18 
 mm/folio.c                                                    |    6 
 mm/huge_memory.c                                              |   70 +-
 mm/hugetlb.c                                                  |   51 +
 mm/internal.h                                                 |    4 
 mm/kfence/core.c                                              |    2 
 mm/list_lru.c                                                 |   13 
 mm/madvise.c                                                  |   67 +-
 mm/memcontrol.c                                               |    4 
 mm/memory-failure.c                                           |    2 
 mm/memory.c                                                   |   29 -
 mm/migrate.c                                                  |  133 +++-
 mm/migrate_device.c                                           |  105 ++-
 mm/mmap_lock.c                                                |   25 
 mm/mmu_gather.c                                               |    4 
 mm/page_io.c                                                  |    2 
 mm/slub.c                                                     |    8 
 mm/swap.h                                                     |   10 
 mm/swapfile.c                                                 |  148 ++++-
 mm/util.c                                                     |    2 
 mm/vmalloc.c                                                  |    2 
 mm/vmscan.c                                                   |   27 -
 net/8021q/vlan_dev.c                                          |   10 
 net/bluetooth/hci_conn.c                                      |   38 +
 net/bluetooth/hci_event.c                                     |   27 -
 net/bluetooth/hci_h4.c                                        |    5 
 net/bluetooth/hci_sync.c                                      |   59 +-
 net/bluetooth/mgmt_config.c                                   |    8 
 net/bluetooth/rfcomm/core.c                                   |   23 
 net/bluetooth/rfcomm/sock.c                                   |   41 -
 net/bluetooth/rfcomm/tty.c                                    |   55 +-
 net/bluetooth/smp.c                                           |    2 
 net/bridge/netfilter/nf_conntrack_bridge.c                    |   16 
 net/can/j1939/socket.c                                        |    2 
 net/core/dev.c                                                |   31 -
 net/core/dev_addr_lists.c                                     |    3 
 net/core/filter.c                                             |   37 -
 net/core/gro_cells.c                                          |    3 
 net/core/skbuff.c                                             |  269 ++++++----
 net/core/sock.c                                               |   16 
 net/core/sock_reuseport.c                                     |    3 
 net/ieee802154/6lowpan/reassembly.c                           |    3 
 net/ieee802154/core.c                                         |    2 
 net/ipv4/esp4.c                                               |    9 
 net/ipv4/inet_connection_sock.c                               |   51 +
 net/ipv4/inet_timewait_sock.c                                 |    3 
 net/ipv4/syncookies.c                                         |    3 
 net/ipv4/tcp.c                                                |    2 
 net/ipv4/tcp_ao.c                                             |   14 
 net/ipv4/tcp_cong.c                                           |    3 
 net/ipv4/tcp_input.c                                          |   14 
 net/ipv4/tcp_ipv4.c                                           |    9 
 net/ipv4/tcp_metrics.c                                        |    8 
 net/ipv4/tcp_minisocks.c                                      |   14 
 net/ipv4/tcp_offload.c                                        |   10 
 net/ipv4/tcp_timer.c                                          |    3 
 net/ipv4/udp_offload.c                                        |    5 
 net/ipv6/anycast.c                                            |    3 
 net/ipv6/esp6.c                                               |    9 
 net/ipv6/exthdrs_core.c                                       |   25 
 net/ipv6/ip6_fib.c                                            |   47 +
 net/ipv6/ip6_output.c                                         |    2 
 net/ipv6/route.c                                              |   13 
 net/ipv6/sysctl_net_ipv6.c                                    |   49 +
 net/ipv6/tcp_ipv6.c                                           |    4 
 net/ipv6/tcpv6_offload.c                                      |   11 
 net/kcm/kcmsock.c                                             |   16 
 net/key/af_key.c                                              |    9 
 net/l2tp/l2tp_netlink.c                                       |   10 
 net/mac802154/main.c                                          |    2 
 net/mac802154/scan.c                                          |    6 
 net/mptcp/mptcp_diag.c                                        |   28 -
 net/mptcp/options.c                                           |   23 
 net/mptcp/protocol.c                                          |   46 +
 net/mptcp/protocol.h                                          |   24 
 net/mptcp/subflow.c                                           |   34 +
 net/ncsi/ncsi-manage.c                                        |    4 
 net/ncsi/ncsi-rsp.c                                           |   12 
 net/netfilter/nf_conntrack_core.c                             |    1 
 net/netfilter/nf_conntrack_expect.c                           |   15 
 net/netfilter/nf_conntrack_extend.c                           |   31 -
 net/netfilter/nf_conntrack_netlink.c                          |   36 -
 net/netfilter/nf_conntrack_standalone.c                       |    3 
 net/netfilter/nf_synproxy_core.c                              |   39 +
 net/netfilter/nf_tables_api.c                                 |    2 
 net/netfilter/nft_synproxy.c                                  |    8 
 net/netfilter/xt_IDLETIMER.c                                  |    7 
 net/netlink/af_netlink.c                                      |    6 
 net/netlink/genetlink.c                                       |    5 
 net/openvswitch/actions.c                                     |   80 +-
 net/phonet/af_phonet.c                                        |    4 
 net/rxrpc/output.c                                            |    4 
 net/rxrpc/peer_object.c                                       |    6 
 net/sched/act_csum.c                                          |   10 
 net/sched/sch_cake.c                                          |    4 
 net/sched/sch_dualpi2.c                                       |    2 
 net/sched/sch_fq_pie.c                                        |    2 
 net/sched/sch_teql.c                                          |   30 -
 net/sctp/chunk.c                                              |    3 
 net/sctp/socket.c                                             |    5 
 net/tipc/crypto.c                                             |    5 
 net/tipc/link.c                                               |   13 
 net/tipc/netlink.c                                            |    3 
 net/tipc/socket.c                                             |   12 
 net/tls/tls_main.c                                            |    3 
 net/tls/tls_sw.c                                              |   11 
 net/vmw_vsock/vmci_transport.c                                |    6 
 net/vmw_vsock/vsock_bpf.c                                     |   45 +
 net/x25/af_x25.c                                              |    1 
 net/xdp/xdp_umem.c                                            |   22 
 net/xdp/xsk.c                                                 |   19 
 net/xfrm/espintcp.c                                           |    5 
 net/xfrm/xfrm_compat.c                                        |   18 
 net/xfrm/xfrm_device.c                                        |    4 
 net/xfrm/xfrm_interface_bpf.c                                 |   19 
 net/xfrm/xfrm_interface_core.c                                |   22 
 net/xfrm/xfrm_ipcomp.c                                        |    2 
 net/xfrm/xfrm_iptfs.c                                         |   17 
 net/xfrm/xfrm_output.c                                        |    5 
 net/xfrm/xfrm_policy.c                                        |   61 +-
 net/xfrm/xfrm_replay.c                                        |   14 
 net/xfrm/xfrm_state.c                                         |  159 ++++-
 net/xfrm/xfrm_user.c                                          |   50 +
 scripts/Makefile.autofdo                                      |    3 
 scripts/Makefile.warn                                         |    1 
 security/bpf/hooks.c                                          |    2 
 security/security.c                                           |   14 
 security/selinux/hooks.c                                      |    2 
 security/selinux/xfrm.c                                       |    3 
 sound/hda/codecs/realtek/alc269.c                             |    6 
 sound/soc/amd/yc/acp6x-mach.c                                 |    7 
 sound/soc/codecs/nau8822.c                                    |    2 
 sound/usb/fcp.c                                               |    7 
 tools/bootconfig/main.c                                       |  136 ++---
 tools/bootconfig/test-bootconfig.sh                           |   17 
 tools/testing/selftests/bpf/prog_tests/prog_tests_framework.c |   27 +
 tools/testing/selftests/bpf/testing_helpers.c                 |   43 +
 tools/testing/selftests/bpf/testing_helpers.h                 |    3 
 tools/virtio/virtio-trace/trace-agent.c                       |    2 
 tools/virtio/virtio_test.c                                    |    2 
 virt/kvm/kvm_main.c                                           |   59 +-
 virt/kvm/kvm_mm.h                                             |    2 
 virt/kvm/pfncache.c                                           |   12 
 503 files changed, 6634 insertions(+), 2562 deletions(-)

Aibing Chen (1):
      net/mlx5: fix a stack over-read in the QP debugfs

Aldo Ariel Panzardo (1):
      usb: gadget: composite: pass the validated interface index

Alexander Sverdlin (1):
      gpio: ep93xx: skip IRQ state update before resource request

Alexandre Cassen (1):
      net/mlx5: HWS, fix action STE double free on rule update

Alice Ryhl (1):
      workqueue: fix cancel_work_sync() on ordered workqueues

Amir Tzin (1):
      net/mlx5: Fix left shift overflow calculating sf_bar_length

Andrea Parri (2):
      io_uring: close poll activation race when enabling rings
      io_uring/cancel: arm local work wakeups only for submitter

Andreas Kemnade (1):
      gpio: tc358762: fix reset gpio handling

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

Anil Kaushik (1):
      genetlink: Reject joining multicast groups no family owns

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

Avi Weiss (3):
      fs/stat: reject invalid flags for empty paths
      bpf: Prevent reopening BPF token inodes
      bpf: Clear invalid tail bits when populating a cpumask

Baek Kyu, Kim (2):
      xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
      gpio: avoid undersized array bitmap in get fastpath

Baolin Liu (1):
      ntfs: limit MFT mirror comparisons to system records

Bartosz Golaszewski (7):
      pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
      pinctrl: qcom: sm6115: mark egpio as a GPIO pin function
      pinctrl: qcom: milos: mark egpio as a GPIO pin function
      pinctrl: qcom: eliza: mark egpio as a GPIO pin function
      pinctrl: qcom: hawi: mark egpio as a GPIO pin function
      pinctrl: qcom: kaanapali: mark egpio as a GPIO pin function
      pinctrl: qcom: maili: mark egpio as a GPIO pin function

Bin Luo (1):
      nvmet-fc: put queue ref after FCP IOD cleanup

Björn Töpel (1):
      bpf: Use the checked TCP header length in the syncookie helpers

Blake Alexander (1):
      net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO

Bommu Krishnaiah (1):
      drm/xe: Hold a fence reference while waiting for migration

Boris Brezillon (2):
      drm/panthor: Avoid false positives in iova_mapped_as_huge_page()
      drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs

Brad Fitzpatrick (1):
      um: time-travel: don't use uninitialized fds from START ACK

Breno Leitao (1):
      iomap: don't update i_size of block devices on buffered write

Carlos Maiolino (1):
      xfs: force all shared extent swap to use rmap shared path

Cen Zhang (5):
      xfrm: keep the mode module pinned until destroy_state returns
      xfrm: keep old state references until migration deletion completes
      xfrm: hold migrated states through rollback
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC

Chad Aldreda (1):
      ptp: vmclock: keep the device state until the last file is closed

Changwoo Min (1):
      sched_ext: Reset task fields after ops.exit_task()

Cheng Yongkang (1):
      usbip: clear actual_length after a failed receive

Chengfeng Ye (1):
      netfilter: conntrack: wait for RCU readers before freeing the hash

Chris Down (3):
      kho: don't fail kho_init() when debugfs is disabled
      cgroup: Fix divide error on long fractions in cgroup_parse_float()
      kho: don't release incoming bootmem areas when kho_init() fails

Chris Mason (30):
      io_uring/net: don't copy msg_name on a recvmsg retry
      io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
      io_uring: free the ring after a grace period
      io_uring/filetable: don't install O_PATH files
      io_uring/timeout: hold timeout_lock for the link splice
      io_uring/cancel: always walk links under timeout_lock
      io_uring/net: don't count the buffers of a send bundle
      io_uring/net: restore the cmsg buffer on recvmsg retry
      tcp: do not pass a BPF reqsk to an MPTCP listener
      fork: clear p->mm when copy_process() fails
      mm/migrate_device: fix ksmd oops on a migrated KSM page
      lsm: put the copy up creds when an LSM hook fails
      fs: validate atomic writes after O_APPEND and limits
      bpf: Reject raw tracepoint links on coming modules
      bpf: Reject kprobe_multi links on coming modules
      bpf: Read the pid ns once in bpf_task_from_vpid()
      lib/buildid: Check FMODE_READ before __kernel_read()
      lib/buildid: Check the offset before __kernel_read()
      lib/buildid: Check the file type before __kernel_read()
      lib/buildid: Limit the number of ELF notes per parse
      bpf: Destroy inode storage after an RCU grace period
      tcp: drain the queues of a listen() that fails
      bpf: Don't use an unset inner transport header
      bpf: Keep skb->transport_header for ESP offload
      ipv6: do not wait for a running gc in ip6_dst_gc()
      sched_ext: Don't skip NONE tasks in sched_ext_dead()
      mptcp: clear inet_opt in the child of an IPv6 listener
      mptcp: drain the queues of a listen() that fails
      mptcp: initialize drop_req in subflow_init_req()
      mptcp: leave an orphan's DATA_FIN to the worker

Christian Aurich Zanettini Martins (1):
      fork: Don't let copy_exec_state() fail before rt_mutex_init_task()

Christian Brauner (9):
      namespace: allow bind mounts of ephemeral procfs files again
      fhandle: only warn about disconnected directories
      mount: don't let an empty mount namespace undo a chroot
      user: don't let a chrooted task join a user namespace
      fs: reintroduce SB_I_MULTIROOT
      fs: let pivot_root() move userspace_init_fs when nobody shares it
      fs: don't reset userspace_init_fs when PID 1 stops sharing it
      ext4: don't use the kiocb after a direct read was queued
      net: don't leak pidfds through a short SO_PEERPIDFD optlen

Clément Le Goffic (4):
      pinctrl: scmi: send the drive strength in microamperes
      pinctrl: scmi: report an off setting as not set
      pinctrl: scmi: send the settings without argument as enabled
      pinctrl: scmi: refuse an inexact drive strength in milliamperes

Cosmin Ratiu (1):
      xfrm: replay: Fix late packet handling with ESN crypto offload

Daniel Machon (3):
      net: lan966x: use a dedicated device for DMA operations
      net: lan966x: return an error for XDP frames that are not queued
      net: sparx5/lan969x: only check the DSM calendar on sparx5

Daniel Wade (2):
      net: af_key: fix use-after-free in dump_sp() on policy migrate
      mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Daniele Palmas (1):
      USB: cdc-acm: add control line state quirk for Telit QCX216 modems

David Carlier (2):
      tracing: Fix trace_event_file leak on read-only instances
      tracing/filters: Fix glob matching on zero size string fields

David Collin (2):
      usb: dwc3: host: fix dangling xhci pointer on init failure
      usb: dwc3: host: fix props[] overflow when all quirks are enabled

David Hildenbrand (Arm) (14):
      hugetlbfs: fix integer overflow in fallocate()
      mm/hugetlb: fix mremap() racing with page migration
      mm/khugepaged: mark ptes dirty and soft-dirty on mTHP collapse
      mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
      mm/migrate: allocate destination folios before locking a batch
      mm/mmu_gather: delay rmap removal on UP as well
      mm/vmscan: flush deferred writable TLB entries before unlocking the folio
      mm: flush stale TLB entries before installing a CoW'ed folio
      mm/huge_memory: flush dirty file PMDs before removing rmap
      net: skbuff: limit folio refcount when splicing from sockets
      net: skbuff: limit folio refcount when splicing pages into skbs
      mm/hugetlb: charge the copy made at fork to the parent
      mm/huge_memory: use NOFS when allocating while splitting folios
      net: skbuff: limit folio refcount when copying skb frag references

David Wei (1):
      io_uring/memmap: fix non-compound alloc fallback with memcg accounting

David Yang (2):
      watchdog: sp805: re-enable the clock in the restart handler
      dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding

Ding Feng (1):
      statmount: retry an overflowed seq buffer before any other check

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dominik Maier (3):
      xattr: require inode owner or CAP_FOWNER to write user.* xattrs on sockets
      inet: release newly acquired port on inet_csk_listen_start() hash error
      mptcp: gate diag sequence counters on CAP_NET_ADMIN

Douglas Anderson (1):
      kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

Elkin Cruz (1):
      phonet: fix use-after-free in can_respond()

Eric Dumazet (2):
      net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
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

Fei Shao (1):
      drm/mediatek: Validate gamma_lut size

Fengnan Chang (1):
      iomap: disable I/O polling when direct I/O must wait

Fernando Fernandez Mancera (1):
      netfilter: synproxy: prevent unbounded recursion in transmit path

Filipe Manana (4):
      btrfs: fix barrier usage in btrfs_record_root_in_trans()
      btrfs: tracepoints: fix wrong order when printing extent map type
      btrfs: fix return value to report partial success for direct IO writes
      btrfs: fix missing device freeze allow on btrfs_rm_device() failure

Florian Westphal (2):
      netfilter: conntrack: limit master chain depth
      netfilter: synproxy: fix double tsoff application in server ACK TSecr

Frieder Schrempf (1):
      mtd: spinand: Do not re-enable continuous reads vetoed during variant selection

Geliang Tang (1):
      mptcp: fix dummy mapping of overlapping segments

Gianfranco Mariotti (1):
      ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible

Greg Kroah-Hartman (2):
      Revert "USB: cdc-acm: refuse writes after disconnect"
      Linux 7.3.9

Gu Bin (2):
      tools/virtio/virtio-trace: fix swapped read/write label in path error
      tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Guangshuo Li (1):
      usb-storage: onetouch: Fix potential use-after-free on input failure

Guixin Liu (5):
      nvmet-fc: clear the DMA address of the fod that failed mapping
      nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
      nvmet: bound zone append to BIO_MAX_VECS segments
      nvmet: read CRTO from the capability register
      nvmet: zero the reservation report tail beyond NUMD

Guoshuai Yang (1):
      xfrm: esp: reset outer TCP GSO metadata on espintcp input

Haiyang Zhang (1):
      net: mana: Set 1 usec / 1 comp as default and minimum interrupt moderation

Hans de Goede (1):
      platform/wmi: Allow wmi module to load when acpi_disabled is set

Haobo Cheng (1):
      usb: typec: mux: initialize orientation switch array

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Haoxiang Li (2):
      drm/mediatek: dp: Unregister child devices on probe failure
      drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Heikki Krogerus (1):
      usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Hengyu Liang (2):
      io_uring/openclose: allow an empty path with O_EMPTYPATH
      bdev: do not report a statx block size below the block size

Henry Martin (4):
      net: initialize sk_peer_lock in cloned sockets
      net: zero the tail of ha->addr when allocating address list entries
      mm: report all-zero cachestat for DAX mappings
      net: fix xfrm_state refcount underflow and leak in skb_ext COW

Herbert Xu (1):
      mm: kvmalloc: Bail if called with soft or hard IRQs disabled

Himal Prasad Ghimiray (1):
      drm/xe/guc: Scale suspend wait timeout with preempt timeout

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
      block: fix discard alignment for non-power-of-two granularities
      filemap: prefault writes starting beyond EOF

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

Ihor Solodrai (1):
      selftests/bpf: Add compare_text_to_expected() helper

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Ivan Vecera (2):
      dpll: send the device delete notification on the last unregistration
      dpll: zl3073x: do not block DPLL callbacks while PTP ops wait

Ivy Lopez (1):
      net: starfire: fix ioaddr sign-extension causing ioremap() failure

Iván Ezequiel Rodriguez (1):
      mm: use PFN_PHYS() in phys_mem_access_prot()

Jaeyeong Lee (1):
      netfilter: conntrack: prevent helper extension relocation

Jakub Kicinski (2):
      ice: don't unintentionally switch to symmetric RSS hash
      iavf: don't unintentionally switch to symmetric RSS hash

Jakub Sitnicki (2):
      net: Make skb_ext_put_sp() idempotent
      net: Make skb_ext_put_mctp() idempotent

Jamal Hadi Salim (2):
      net: xfrm: interface: restore dst_orig on every xfrm interface
      net/sched: sch_teql: unshare the header before writing and fix retry strip

James Clark (1):
      net: stmmac: dwmac-socfpga: disable split header on Agilex 5

Jason Xing (1):
      xsk: set network header on skb at generic transmit

Jeff Barnes (1):
      tracing/user_events: Fail fork when event state duplication fails

Jerome Mohm (2):
      vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
      vsock/bpf: release sock lock while waiting for data in recvmsg

Jianbo Liu (4):
      xfrm: Give GC list nodes their own storage
      xfrm: Serialize device state teardown
      xfrm: Wait for an RCU grace period before freeing device state
      xfrm: Serialize offload stats updates with x->lock

Jiayi Zhang (1):
      tap: do not take consumer_lock in tap_sock_destruct()

Jiayuan Chen (6):
      tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()
      tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers
      tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
      tcp: fix spurious RST when SYN_RECV race is lost
      tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
      bpf: Fix stale skb->csum in bpf_redirect_neigh()

Jin Qi (1):
      net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Jinjie Ruan (1):
      net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

Jisheng Zhang (1):
      net: stmmac: fix uninitialized axi_blen array

Jiwoo Kim (3):
      futex: Don't check lock_ptr of an unqueued requeue-PI waiter
      xen-netback: serialise multicast filter list updates across queues
      xen-netback: reset the hash configuration when the control ring goes away

Johannes Thumshirn (2):
      btrfs: zoned: don't release active zone reservations for conventional zones
      btrfs: zoned: don't fail start_transaction() after a forced commit

Jonas Karlman (2):
      pinctrl: rockchip: Fix RK3506 pinctrl support
      pinctrl: rockchip: Fix pull configuration readback on RK3506

Josef Bacik (18):
      hugetlbfs: fix unmapping folios from private VMAs
      mm/migrate_device: allocate THP deferred split heads
      mm/migrate_device: don't collect a range twice
      mm/migrate_device: don't let go of the fault page
      mm/migrate_device: look up fault folio after a split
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
      usb: typec: tcpm: don't wait for the VDM discovery work

Juan Agustin Niccolini (1):
      tls: set the copy cursor before cloning plaintext

Juan Raul Rodriguez Gil (1):
      ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Juergen Gross (3):
      xen/events: take xenbus device reference for events
      xen/blkback: avoid freeing xenbus-device before end of use
      xen/pciback: fix config space access validation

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
      selftests/bpf: Skip compare_text subtest when stdout is not saved

Kamalesh Babulal (1):
      kho: docs: fix scratch_phys debugfs cross-reference

Karl Mehltretter (1):
      media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Karthik Poosa (1):
      drm/xe/hwmon: Improve mailbox power limit init and visibility

Kemeng Shi (1):
      mm, swap: fix potential NULL dereference when trying a sleep table allocation

Kory Maincent (1):
      net: pse-pd: tps23881: Fix reported power class

Kuen-Han Tsai (2):
      usb: gadget: u_ether: Fix NULL pointer deref in debug logging
      usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Kyle Zeng (5):
      RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding
      LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
      KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
      net: openvswitch: make transport checksums writable
      xfrm: serialize SA activation with state deletion

Kyuwon Cho (11):
      sctp: pick the AUTH key by the data chunk type that is sent
      ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
      net/sched: sch_cake: use rcu_dereference_bh() in the cake_mq sync loop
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

Liu Ying (1):
      drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

Lorenzo Stoakes (ARM) (2):
      mm/vma: drop mm asynchronously in vma_start_read()
      mm/migrate_device: fix use-after-free of the anon rmap

Louis Thiery (1):
      io_uring/net: don't charge the folio offset to truesize for managed frags

Luca Leonardo Scorcia (2):
      drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Luxiao Xu (1):
      netfilter: bridge: detach conntrack template on invalid IP frames

Ma Xinmeng (1):
      netfilter: nf_tables: only disable tables on a dormant transition

Magnus Karlsson (1):
      xsk: parse Tx batches in packet units for all shared-UMEM pools

Mani Tofigh (2):
      net: don't leave napi->timer queued when deleting a napi
      mm/swapfile: drop a large unmapped swap-in folio in unuse_pte()

Marc Zyngier (3):
      KVM: arm64: vgic-its: Stop the VM when handling MOVALL
      irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
      KVM: arm64: vgic: Linearise AP list pruning process

Marcin Bernatowicz (1):
      drm/xe/pf: Restore default PF scheduling on failed VF enable

Marek Szyprowski (1):
      usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit

Mario Limonciello (2):
      PCI: Cache bridge firmware secondary bus number
      ACPI: utils: Ignore leading root scope prefix in string _UID match

Mark Korenberg (2):
      btrfs: zoned: finish the zones of a relocated block group
      btrfs: zoned: don't treat a negative zone reservation as free zones

Mark Syms (1):
      xen-netfront: unregister the XDP rxq before destroying its page_pool

Martin Blumenstingl (1):
      pinctrl: meson: meson8: fix I2S pin group names

Masami Hiramatsu (Google) (11):
      bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
      bootconfig: Fix xbc_node_compose_key_after() for value nodes
      bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
      bootconfig: Free the initrd memory used by bootconfig
      tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags
      tracing: Reject backup instance opens only after autoremove is queued
      tracing: Hold file reference in splice buffer_ref
      tracing: Fix deadlock and UAF when rmdir races with backup autoremove
      tracing: Return EOF on empty readonly instances
      tools/bootconfig: Consolidate xbc_init() to error message wrapper
      bootconfig: Exclude alignment padding from bootconfig max size

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Matt Turner (1):
      parisc: Let RCU watch interrupts taken from idle

Matthew Brost (2):
      drm/xe: Fine grained page fault locking
      drm/xe: Bump the LRU on a successful page fault

Matthieu Baerts (NGI0) (7):
      net: add __sk_net_refcnt_upgrade() with a GFP mask
      mptcp: do not use a raised snd_wnd for the send window
      mptcp: don't leak an orphan when the PM closes its last subflow
      mptcp: don't send a FIN before the pending data on fallback
      mptcp: push queued data on subflows falling back at the handshake
      mptcp: use sk instead of casting msk in check_fully_established()
      mptcp: push queued data on passive TFO subflows becoming established

Michael J. Ruhl (1):
      drm/xe/vsec: VSEC requires soc-remapper

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Michal Wajdeczko (1):
      drm/xe/survivability: Report sysfs failure in one place

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Myeonghun Pak (1):
      usb: dwc3-am62: shut down refclk on remove

Namjae Jeon (1):
      ntfs: validate and reserve bad clusters at mount

Nguyen Ngoc Thang (2):
      xfrm: iptfs: force a dst reference before queueing an skb
      netfilter: nft_synproxy: only handle pure SYN and ACK packets

Nguyen Thanh Nhat (2):
      ALSA: hda/realtek: Add quirk for Acer Predator PHN16-71
      ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Nhat Pham (3):
      mm/swap: skip relocation of tableless clusters
      mm: vmscan: allow writeout of swapcache folios without anon mappings
      mm/swap: publish cluster tables after reacquiring allocator locks

Nhat Tran (1):
      watchdog: core: Don't report time left for a stopped watchdog

Nick Spooner (1):
      ata: libata-scsi: fix REQUESTED MAX LBA field for REMOVE ELEMENT AND TRUNCATE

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

Pavel Begunkov (1):
      io_uring/zcrx: don't sync dma-bufs

Peng Fan (1):
      nvme: use assign_bit() where applicable

Pengpeng Hou (2):
      watchdog: atcwdt200: select REGMAP_MMIO
      hwmon: (pmbus/ltc4286) support building the sensor as a module

Pin-yen Lin (1):
      gve: Fix link flap after ethtool ops

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Qiliang Yuan (3):
      nvme-multipath: keep a large delayed_removal_secs from wrapping around
      nvme-multipath: apply delayed_removal_secs changes to a pending removal
      ipv6: reject released nexthop object routes in ip6_dst_check()

Qu Wenruo (2):
      btrfs: fix anon_dev leak when snapshot creation races with a root read
      btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST

Quanye Yang (1):
      mptcp: push pending data after a sendmsg copy fault

Raag Jadav (1):
      drm/xe: Unplug the drm device on probe failure

Rafael Alejandro Diaz Cruz (1):
      USB: gadget: Fix UAF in gadgetfs_fill_super()

Raghavendra Rao Ananta (2):
      KVM: arm64: vgic-its: Bound PINTID during ITE table restore
      KVM: arm64: vgic-its: Add signal checks in scan_its_table()

Ralf Lici (1):
      ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Rishikesh Jethwani (1):
      kcm: reject TLS on attached TCP sockets

Ryan Prinz (1):
      ieee802154: 6lowpan: validate fragment offset against datagram size

Sean Christopherson (14):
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

Sechang Lim (1):
      io_uring/bpf-ops: validate loop_step before registration

Seifelden Abdelmonem (1):
      media: amd: isp4: hold buf_list_lock while sending buffers at stream start

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Sergio Lopez (1):
      vsock/vmci: reject datagram binds in local network namespaces

SeungJong Ha (1):
      net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Sewook Seo (1):
      xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Shakeel Butt (3):
      memcg: flush nr_charged_bytes when the obj stock trylock fails
      mm: list_lru: fix NULL deref when a folio moves to the root memcg
      mm: mglru: splice all generations when reparenting a memcg

Shance Luo (1):
      x86/CPU: Fix FPDSS on Hygon

Shao Mingyin (3):
      nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
      nvmet: fix the CSTS state iteration in debugfs
      nvmet: validate the LBA format count of a passthrough namespace

Shashank Mohan Jain (2):
      iomap: fix offset truncation in iomap_fill_dirty_folios() on 32-bit
      ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Shawn Shao (1):
      io_uring: enforce task restrictions on blind MSG_RING

Shay Drory (1):
      net/mlx5e: TC, use the owner eswitch for encap neigh updates

Shuai Liu (1):
      mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Sihyeon Park (1):
      net/ncsi: bound channel walks by a valid Channel Count

Simon Mikuda (10):
      Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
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

Steven Rostedt (3):
      tracing/probes: Zero out faulted dereferenced fields
      tracing: Free all event filters after RCU synchronization
      tracing: Fix crash on lseek of recursed_functions file in WRONLY mode

Stjepan Poljak (1):
      virtio_ring: reject a split ring size that is not a power of two again

Stuart Summers (1):
      drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()

SungHwan Jung (1):
      ALSA: hda/realtek: Fix mic mute LED on Acer Predator PHN16-71

Suyuan Wang (3):
      tipc: restore write readiness when a socket's group goes away
      net/x25: inherit the listening socket's security label on accept
      net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF

Takashi Sakamoto (1):
      firewire: core: fix use-after-free in build_tree() error path

Taniya Das (1):
      clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs

Tariq Toukan (2):
      net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
      net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure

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

Tina Zhang (1):
      x86/cpu/hygon: Work around XSAVES Erratum 1386

Tuo Li (1):
      drm/panthor: Fix NULL pointer dereference in sync signal cleanup

Uma Shankar (1):
      drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK

Umesh Nerlige Ramappa (2):
      drm/xe/guc: Reject a duplicate deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size

Usama Arif (1):
      eth: bnxt: fix the agg page pool recycle ring size

Uwe Kleine-König (The Capable Hub) (2):
      serial: txx9: Drop usage of uart_match_port()
      serial: 8250: Make uart_match_port() a 8250 specific function

Vasileios Almpanis (1):
      usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Vincent Donnefort (1):
      tracing/remotes: Align field offset in remote_event_format_show()

Vineet Gupta (1):
      kbuild: move gcc's -Wconstant-logical-operand to W=2

Wahid Khan (1):
      ntfs: convert a named $DATA stream safely when making room in a record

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

Xu Yang (1):
      usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data

Xuewen Wang (2):
      ntfs: bound the adjacent cluster in MFT bitmap extension
      ntfs: fix rollback after MFT bitmap run coalescing

Yao Zi (1):
      pmdomain: rockchip: Only put clocks that have been successfully obtained

Yaohan Li (1):
      virtio_console: defer HVC polling out of the virtqueue callback

Yasuaki Torimaru (1):
      xfrm: account XFRMA_MARK in xfrm_sa_len()

Yazen Ghannam (1):
      x86/mce/amd: Fix bank lookup in amd_mce_usable_address()

Yehyeong Lee (3):
      nvme: reject a controller type change on reinitialization
      scsi: target: iscsi: Run the Time2Retain handler in process context
      usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC

Yifan Feng (2):
      btrfs: tests: zoned: fix NULL check of the active bitmap
      mm/damon/core: fix damos_walk() hang with zero watermarks interval

Yige Jiang (1):
      virtio: Release the OF node when unregistering the device

Yiran Qiu (1):
      netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

YuanZhe Liu (2):
      usb: storage: shuttle_usbat: set the ATA sector size at device init
      usb-storage: reject too small values in max_sectors_store()

Yue Yang (1):
      ntfs: don't let a fatal signal interrupt metadata reads

Yuho Choi (1):
      virtio-mem: only mark the device ready in kdump mode with vmcore support

Yvan Janssens (1):
      KVM: s390: vsie: Rewind the PSW of ESA mode guests in the right format

Zakaria Belkadi (1):
      block: bounce user PI when writes may remap reference tags

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

Zhijian Han (1):
      mm: fix typos in various comments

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
      xfrm: espintcp: select receive path by skb protocol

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

