Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264480;
	b=vUmK/1mBthkMOelVp4rSo9pESmgkE5xGcl0ZDoFOoXhGSIDsWI7ebp/nVVJ3uWX8JaiI
	 lj3bOoRIQaGhI3PQUF+weg969I4wfeDLoPCazCRGby+q1I/lFIBXyiNLx5WcCSwcplhJE
	 GfBdVhimeAe1Tt7HrRRwnrzaK/KaKtCHY6kPnyyEvdaG4Jv6uJ5aAR6sM3Ia2LYlR5AEY
	 kYXsaT3cMBSAlfz1LaYE84caUvSpW9KAlvR9tqqDYy00FJMcgF4sDIagrpaPFQoRXx5+H
	 o1C4rZuVqfO9Qj5ZXBEWHqLeCUEGGcx+wVb+tOq7IV/EG1GvVMrff9NIm9xIvv5R0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ycam8ZiOfBJzlne3hIOuSJ7RM0pvOlF64MJN60AEwn4=;
	b=P8GYUUeST0FmvDVtiIG42sHa78MitLYi5Zjk/bgKdAtRxbUeF7TkFCQ+zvify7VfyQS0
	 fqArAmWAyVRjWSuyMBrY6G4PG0bm4fZwXBeRqZ6ut2QUVldgSlbD0pAF1BvvSG5fNj1Nq
	 100l/aEJmXhh9VUTb1nrNCcK9fLLhHEkMm2QZqEdq4CvwK/fCvlCof/9ygaaEq9/yvnw6
	 KUHhtWpHqOzHfgMCfS0JaJtjj5pbsF9T7bQ61AbL4pJdouyJZT9ldSwagDFEFcPR0hJ8S
	 nCcrbv/K65C9M7IRXE5rihRYwlNWzMdWhBdUlEES+A5rWnfm1bi/zd5thyyywusTdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ojuUmr3R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F78B606A68E;
	Mon, 14 Dec 2026 16:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ojuUmr3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74AA1F01565;
	Mon, 14 Dec 2026 16:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797264479;
	bh=ycam8ZiOfBJzlne3hIOuSJ7RM0pvOlF64MJN60AEwn4=;
	h=From:To:Cc:Subject:Date;
	b=ojuUmr3RoQuszy8tbmrrNePL8PPh3rxZ7SooA8BHXsGF+HSEBVfV4YwRF/V0o+vzF
	 era/B91Ke89z2qSHYMh65xHjdmJ3GeR9q4lN0xDY5a4I2lhLic7IKEEYU2MaDhZKyD
	 ax/7UqVHqdN3ri8kRCuOXL2CFRuv5izvUHCqAuaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.12.122
Date: Mon, 14 Dec 2026 16:47:10 +0100
Message-ID: <2026121411-hardly-drier-1349@gregkh>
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

I'm announcing the release of the 6.12.122 kernel.

All users of the 6.12 kernel series must upgrade.

The updated 6.12.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.12.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/arch/arm64/silicon-errata.rst                              |    8 
 Documentation/devicetree/bindings/watchdog/arm,sp805.yaml                |    1 
 Documentation/filesystems/9p.rst                                         |    2 
 Documentation/networking/kcm.rst                                         |    3 
 Documentation/networking/net_cachelines/tcp_sock.rst                     |    1 
 Makefile                                                                 |    2 
 arch/arm/configs/multi_v7_defconfig                                      |    1 
 arch/arm64/Kconfig                                                       |   12 
 arch/arm64/configs/defconfig                                             |    1 
 arch/arm64/include/asm/cputype.h                                         |    4 
 arch/arm64/kernel/cpu_errata.c                                           |    8 
 arch/arm64/kvm/vgic/vgic-its.c                                           |   19 
 arch/arm64/kvm/vgic/vgic.c                                               |  156 ++--
 arch/arm64/net/bpf_jit_comp.c                                            |    7 
 arch/loongarch/kvm/mmu.c                                                 |   12 
 arch/parisc/kernel/irq.c                                                 |    4 
 arch/riscv/include/asm/switch_to.h                                       |   30 
 arch/riscv/include/asm/vector.h                                          |    2 
 arch/riscv/kernel/kernel_mode_fpu.c                                      |    4 
 arch/riscv/kernel/signal.c                                               |    2 
 arch/riscv/mm/init.c                                                     |   14 
 arch/s390/kernel/cert_store.c                                            |   31 
 arch/um/kernel/time.c                                                    |   16 
 arch/x86/kernel/cpu/hygon.c                                              |    3 
 arch/x86/kernel/cpu/resctrl/monitor.c                                    |    1 
 arch/x86/kernel/fpu/core.c                                               |   37 -
 arch/x86/kvm/lapic.c                                                     |   79 +-
 arch/x86/kvm/mmu/mmu.c                                                   |   49 +
 arch/x86/kvm/vmx/vmx.c                                                   |    5 
 arch/x86/kvm/x86.c                                                       |    2 
 arch/x86/kvm/xen.c                                                       |    7 
 arch/x86/platform/efi/efi.c                                              |   34 
 arch/x86/platform/efi/quirks.c                                           |    1 
 block/blk-mq-sched.c                                                     |    5 
 drivers/acpi/device_pm.c                                                 |   73 --
 drivers/acpi/glue.c                                                      |    8 
 drivers/acpi/scan.c                                                      |   40 -
 drivers/ata/libata-core.c                                                |    1 
 drivers/block/virtio_blk.c                                               |   31 
 drivers/block/xen-blkback/xenbus.c                                       |    9 
 drivers/char/virtio_console.c                                            |    9 
 drivers/cpufreq/cpufreq.c                                                |  237 +++---
 drivers/cpufreq/intel_pstate.c                                           |   14 
 drivers/dpll/dpll_core.c                                                 |    4 
 drivers/firewire/core-topology.c                                         |    2 
 drivers/firmware/arm_ffa/driver.c                                        |    4 
 drivers/firmware/arm_scmi/transports/mailbox.c                           |    7 
 drivers/firmware/efi/libstub/efistub.h                                   |    8 
 drivers/firmware/efi/libstub/tpm.c                                       |    2 
 drivers/firmware/efi/libstub/x86-stub.c                                  |    4 
 drivers/gpio/gpio-brcmstb.c                                              |    6 
 drivers/gpio/gpio-davinci.c                                              |    5 
 drivers/gpio/gpio-em.c                                                   |    4 
 drivers/gpio/gpio-grgpio.c                                               |    5 
 drivers/gpio/gpio-loongson.c                                             |    2 
 drivers/gpio/gpio-lpc18xx.c                                              |    8 
 drivers/gpio/gpio-mlxbf2.c                                               |   29 
 drivers/gpio/gpio-mvebu.c                                                |    4 
 drivers/gpio/gpio-mxc.c                                                  |   13 
 drivers/gpio/gpio-mxs.c                                                  |    4 
 drivers/gpio/gpio-pxa.c                                                  |   26 
 drivers/gpio/gpio-regmap.c                                               |    5 
 drivers/gpio/gpio-rockchip.c                                             |    4 
 drivers/gpio/gpio-sa1100.c                                               |    2 
 drivers/gpio/gpio-sifive.c                                               |   73 +-
 drivers/gpio/gpio-sodaville.c                                            |    4 
 drivers/gpio/gpio-tb10x.c                                                |    5 
 drivers/gpio/gpio-twl4030.c                                              |    5 
 drivers/gpio/gpio-virtuser.c                                             |   33 
 drivers/gpio/gpio-xlp.c                                                  |    2 
 drivers/gpio/gpiolib.c                                                   |   49 -
 drivers/gpio/gpiolib.h                                                   |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c                                  |   11 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                   |    6 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                                   |    1 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c                                   |    1 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                                 |    6 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                                    |    5 
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c                   |   26 
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c                                   |   13 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c                        |   34 
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c                               |    3 
 drivers/gpu/drm/drm_fb_helper.c                                          |    3 
 drivers/gpu/drm/drm_managed.c                                            |    8 
 drivers/gpu/drm/drm_syncobj.c                                            |   45 -
 drivers/gpu/drm/i915/display/intel_fbdev.c                               |   21 
 drivers/gpu/drm/i915/display/intel_psr.c                                 |   43 -
 drivers/gpu/drm/mediatek/mtk_crtc.c                                      |   29 
 drivers/gpu/drm/mediatek/mtk_dp.c                                        |   20 
 drivers/gpu/drm/mediatek/mtk_dsi.c                                       |    9 
 drivers/gpu/drm/mediatek/mtk_hdmi.c                                      |    2 
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h                                 |    1 
 drivers/gpu/drm/nouveau/include/nvkm/engine/falcon.h                     |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c                          |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c                          |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/r535.c                           |    4 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c                          |    1 
 drivers/gpu/drm/panthor/panthor_drv.c                                    |    4 
 drivers/gpu/drm/scheduler/sched_entity.c                                 |   10 
 drivers/gpu/drm/vc4/vc4_crtc.c                                           |  133 +--
 drivers/gpu/drm/vc4/vc4_drv.h                                            |   33 
 drivers/gpu/drm/vc4/vc4_gem.c                                            |   84 --
 drivers/gpu/drm/vc4/vc4_hvs.c                                            |   12 
 drivers/gpu/drm/vc4/vc4_irq.c                                            |   37 -
 drivers/gpu/drm/vc4/vc4_validate.c                                       |   11 
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c                                  |    8 
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                                      |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c                                   |    2 
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c                             |    2 
 drivers/gpu/drm/xe/xe_device.c                                           |   13 
 drivers/gpu/drm/xe/xe_guc_submit.c                                       |   72 +-
 drivers/gpu/drm/xe/xe_hw_engine.c                                        |   17 
 drivers/gpu/drm/xe/xe_hwmon.c                                            |   24 
 drivers/gpu/drm/xe/xe_hwmon.h                                            |    2 
 drivers/gpu/drm/xe/xe_memirq.c                                           |    3 
 drivers/gpu/drm/xe/xe_migrate.c                                          |   12 
 drivers/gpu/drm/xe/xe_pat.c                                              |   12 
 drivers/gpu/drm/xe/xe_pat.h                                              |    4 
 drivers/gpu/drm/xe/xe_pm.c                                               |   22 
 drivers/gpu/drm/xe/xe_query.c                                            |    6 
 drivers/gpu/drm/xe/xe_sync.c                                             |   33 
 drivers/hid/hid-logitech-hidpp.c                                         |   15 
 drivers/hwmon/nct6775-core.c                                             |    6 
 drivers/infiniband/hw/irdma/main.c                                       |    3 
 drivers/input/joystick/xpad.c                                            |    4 
 drivers/input/mouse/elan_i2c_core.c                                      |    3 
 drivers/irqchip/Kconfig                                                  |    2 
 drivers/irqchip/irq-gic-v3-its.c                                         |    3 
 drivers/media/common/videobuf2/videobuf2-core.c                          |   88 +-
 drivers/misc/mei/hw-me-regs.h                                            |    1 
 drivers/misc/mei/pci-me.c                                                |    1 
 drivers/mtd/nand/raw/nand_samsung.c                                      |    6 
 drivers/net/bonding/bond_main.c                                          |   63 +
 drivers/net/can/dev/netlink.c                                            |    4 
 drivers/net/dsa/b53/b53_common.c                                         |   16 
 drivers/net/dsa/mv88e6xxx/chip.c                                         |    2 
 drivers/net/ethernet/adaptec/starfire.c                                  |    6 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                                |   21 
 drivers/net/ethernet/chelsio/inline_crypto/chtls/chtls_cm.c              |    6 
 drivers/net/ethernet/chelsio/inline_crypto/chtls/chtls_cm.h              |    2 
 drivers/net/ethernet/google/gve/gve.h                                    |    4 
 drivers/net/ethernet/google/gve/gve_main.c                               |  147 ++--
 drivers/net/ethernet/google/gve/gve_rx.c                                 |    8 
 drivers/net/ethernet/google/gve/gve_rx_dqo.c                             |    4 
 drivers/net/ethernet/google/gve/gve_tx_dqo.c                             |    3 
 drivers/net/ethernet/google/gve/gve_utils.c                              |   12 
 drivers/net/ethernet/google/gve/gve_utils.h                              |    2 
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c                           |    9 
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                               |   24 
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c                           |    3 
 drivers/net/ethernet/intel/ice/ice_ethtool.c                             |    9 
 drivers/net/ethernet/intel/ice/ice_txrx.c                                |    3 
 drivers/net/ethernet/intel/ice/ice_xsk.c                                 |   29 
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c                    |    9 
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c                          |   16 
 drivers/net/ethernet/mellanox/mlx4/en_tx.c                               |   42 -
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c                        |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c                   |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c                      |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c                |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c                 |   82 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c              |   41 -
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c                        |    9 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c                        |   20 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h                         |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c                          |   10 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                          |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                          |   75 --
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c                   |   10 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h                        |   14 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c               |   42 -
 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c                     |    2 
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c                           |    4 
 drivers/net/ethernet/microchip/lan966x/lan966x_fdma.c                    |   34 
 drivers/net/ethernet/microchip/lan966x/lan966x_main.c                    |   16 
 drivers/net/ethernet/microchip/lan966x/lan966x_main.h                    |   10 
 drivers/net/ethernet/microsoft/mana/mana_bpf.c                           |    9 
 drivers/net/ethernet/microsoft/mana/mana_en.c                            |   11 
 drivers/net/ethernet/realtek/r8169_main.c                                |   13 
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h                          |    3 
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c                      |    8 
 drivers/net/ethernet/stmicro/stmmac/stmmac.h                             |    9 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                        |  221 +++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h                         |    1 
 drivers/net/ethernet/tehuti/tn40.h                                       |    1 
 drivers/net/ethernet/tehuti/tn40_mdio.c                                  |   14 
 drivers/net/pfcp.c                                                       |    2 
 drivers/net/tap.c                                                        |    6 
 drivers/net/wireless/ath/ath12k/mac.c                                    |   27 
 drivers/net/xen-netback/common.h                                         |    1 
 drivers/net/xen-netback/hash.c                                           |   10 
 drivers/net/xen-netback/interface.c                                      |    3 
 drivers/net/xen-netback/netback.c                                        |   15 
 drivers/net/xen-netfront.c                                               |    3 
 drivers/nvme/host/auth.c                                                 |   13 
 drivers/nvme/host/core.c                                                 |    6 
 drivers/nvme/host/fc.c                                                   |    2 
 drivers/nvme/host/hwmon.c                                                |    2 
 drivers/nvme/host/nvme.h                                                 |   13 
 drivers/nvme/host/pci.c                                                  |    8 
 drivers/nvme/host/tcp.c                                                  |   22 
 drivers/nvme/target/admin-cmd.c                                          |   33 
 drivers/nvme/target/auth.c                                               |   81 +-
 drivers/nvme/target/configfs.c                                           |   90 ++
 drivers/nvme/target/core.c                                               |   12 
 drivers/nvme/target/debugfs.c                                            |    9 
 drivers/nvme/target/fc.c                                                 |   15 
 drivers/nvme/target/loop.c                                               |    2 
 drivers/nvme/target/nvmet.h                                              |   36 -
 drivers/nvme/target/passthru.c                                           |   57 +
 drivers/nvme/target/tcp.c                                                |   15 
 drivers/pinctrl/meson/pinctrl-meson8.c                                   |    6 
 drivers/pmdomain/rockchip/pm-domains.c                                   |    2 
 drivers/power/supply/power_supply_core.c                                 |    6 
 drivers/ptp/ptp_vclock.c                                                 |    2 
 drivers/spi/spi-tegra210-quad.c                                          |   13 
 drivers/target/target_core_sbc.c                                         |    6 
 drivers/ufs/core/ufs-debugfs.c                                           |    8 
 drivers/ufs/core/ufs-hwmon.c                                             |   12 
 drivers/ufs/core/ufs-sysfs.c                                             |   47 +
 drivers/ufs/host/ufs-mediatek.c                                          |   11 
 drivers/usb/cdns3/cdns3-imx.c                                            |    8 
 drivers/usb/class/cdc-acm.c                                              |   12 
 drivers/usb/dwc2/core.h                                                  |    1 
 drivers/usb/dwc2/gadget.c                                                |   21 
 drivers/usb/dwc2/hcd.c                                                   |   15 
 drivers/usb/dwc3/dwc3-am62.c                                             |    4 
 drivers/usb/gadget/composite.c                                           |    4 
 drivers/usb/gadget/function/f_fs.c                                       |   10 
 drivers/usb/gadget/function/f_tcm.c                                      |    3 
 drivers/usb/gadget/function/u_ether.c                                    |   84 +-
 drivers/usb/gadget/legacy/inode.c                                        |    1 
 drivers/usb/gadget/udc/bdc/bdc_udc.c                                     |    3 
 drivers/usb/gadget/udc/pch_udc.c                                         |   26 
 drivers/usb/gadget/udc/snps_udc_plat.c                                   |    8 
 drivers/usb/host/ehci-orion.c                                            |    6 
 drivers/usb/host/oxu210hp-hcd.c                                          |   23 
 drivers/usb/isp1760/isp1760-hcd.c                                        |   11 
 drivers/usb/renesas_usbhs/mod_host.c                                     |    7 
 drivers/usb/storage/ene_ub6250.c                                         |  110 ++-
 drivers/usb/storage/onetouch.c                                           |    8 
 drivers/usb/storage/scsiglue.c                                           |    4 
 drivers/usb/storage/shuttle_usbat.c                                      |    4 
 drivers/usb/storage/transport.c                                          |   31 
 drivers/usb/storage/transport.h                                          |    5 
 drivers/usb/storage/unusual_ene_ub6250.h                                 |    2 
 drivers/usb/typec/anx7411.c                                              |    2 
 drivers/usb/typec/class.c                                                |    2 
 drivers/usb/usbip/vhci_rx.c                                              |    1 
 drivers/usb/usbip/vudc_tx.c                                              |    2 
 drivers/vdpa/vdpa_user/vduse_dev.c                                       |   16 
 drivers/vhost/scsi.c                                                     |  122 +--
 drivers/vhost/vhost.c                                                    |    5 
 drivers/video/fbdev/core/fbcon.c                                         |   41 +
 drivers/video/fbdev/core/fbcon.h                                         |    1 
 drivers/virtio/virtio.c                                                  |    4 
 drivers/virtio/virtio_balloon.c                                          |   22 
 drivers/virtio/virtio_ring.c                                             |    7 
 drivers/watchdog/arm_smc_wdt.c                                           |    2 
 drivers/watchdog/bd96801_wdt.c                                           |    1 
 drivers/watchdog/ebc-c384_wdt.c                                          |    1 
 drivers/watchdog/max77620_wdt.c                                          |    1 
 drivers/watchdog/meson_gxbb_wdt.c                                        |    1 
 drivers/watchdog/npcm_wdt.c                                              |   17 
 drivers/watchdog/sbsa_gwdt.c                                             |   30 
 drivers/watchdog/sp805_wdt.c                                             |   17 
 drivers/xen/events/events_base.c                                         |   11 
 drivers/xen/xen-pciback/conf_space.c                                     |   15 
 fs/9p/v9fs.h                                                             |   26 
 fs/9p/vfs_addr.c                                                         |    3 
 fs/btrfs/bio.c                                                           |   36 -
 fs/btrfs/direct-io.c                                                     |   24 
 fs/btrfs/disk-io.c                                                       |   13 
 fs/btrfs/extent_io.c                                                     |    2 
 fs/btrfs/file-item.c                                                     |   19 
 fs/btrfs/file-item.h                                                     |    2 
 fs/btrfs/ioctl.c                                                         |    8 
 fs/btrfs/reflink.c                                                       |   15 
 fs/btrfs/transaction.c                                                   |    9 
 fs/btrfs/zoned.c                                                         |   36 -
 fs/btrfs/zoned.h                                                         |    6 
 fs/btrfs/zstd.c                                                          |   11 
 fs/erofs/super.c                                                         |   18 
 fs/ext4/file.c                                                           |    6 
 fs/fuse/file.c                                                           |    4 
 fs/gfs2/file.c                                                           |    2 
 fs/hugetlbfs/inode.c                                                     |   18 
 fs/iomap/direct-io.c                                                     |    3 
 fs/jbd2/journal.c                                                        |   17 
 fs/kernfs/file.c                                                         |   10 
 fs/libfs.c                                                               |    2 
 fs/lockd/svclock.c                                                       |    7 
 fs/nfs/inode.c                                                           |   54 +
 fs/nfsd/nfs4callback.c                                                   |   88 +-
 fs/nfsd/nfs4state.c                                                      |   20 
 fs/nfsd/state.h                                                          |    2 
 fs/nfsd/trace.h                                                          |    2 
 fs/ntfs3/attrib.c                                                        |    6 
 fs/ocfs2/file.c                                                          |    2 
 fs/ocfs2/journal.c                                                       |    1 
 fs/ocfs2/quota_local.c                                                   |   13 
 fs/smb/client/cifsfs.c                                                   |   10 
 fs/smb/client/dfs.c                                                      |  164 +++-
 fs/smb/client/dfs.h                                                      |   44 -
 fs/smb/client/file.c                                                     |    9 
 fs/smb/client/misc.c                                                     |    6 
 fs/smb/client/smb2pdu.c                                                  |   26 
 fs/smb/client/smb2transport.c                                            |    7 
 fs/smb/client/transport.c                                                |    8 
 fs/userfaultfd.c                                                         |   19 
 fs/xfs/xfs_bmap_util.c                                                   |   60 +
 include/acpi/acpi_bus.h                                                  |   14 
 include/asm-generic/tlb.h                                                |    6 
 include/drm/drm_fb_helper.h                                              |   13 
 include/drm/drm_managed.h                                                |   23 
 include/linux/bpf.h                                                      |   23 
 include/linux/btf.h                                                      |    1 
 include/linux/cpufreq.h                                                  |   10 
 include/linux/efi.h                                                      |    3 
 include/linux/filelock.h                                                 |    5 
 include/linux/fs.h                                                       |    2 
 include/linux/gpio/driver.h                                              |    5 
 include/linux/gpio/generic.h                                             |  120 +++
 include/linux/if_vlan.h                                                  |    2 
 include/linux/initrd.h                                                   |    2 
 include/linux/io_uring_types.h                                           |   15 
 include/linux/ipv6.h                                                     |    1 
 include/linux/jbd2.h                                                     |    1 
 include/linux/kernfs.h                                                   |    2 
 include/linux/maple_tree.h                                               |   48 -
 include/linux/mroute_base.h                                              |    2 
 include/linux/netlink.h                                                  |    3 
 include/linux/ptp_clock_kernel.h                                         |    2 
 include/linux/tcp.h                                                      |    5 
 include/linux/trace_events.h                                             |    2 
 include/linux/userfaultfd_k.h                                            |    5 
 include/net/af_unix.h                                                    |    6 
 include/net/bluetooth/hci.h                                              |    2 
 include/net/bluetooth/hci_core.h                                         |    1 
 include/net/bluetooth/hci_sync.h                                         |    1 
 include/net/bluetooth/l2cap.h                                            |    5 
 include/net/bluetooth/rfcomm.h                                           |    2 
 include/net/dropreason-core.h                                            |    6 
 include/net/esp.h                                                        |   51 +
 include/net/gso.h                                                        |   33 
 include/net/inet_common.h                                                |    2 
 include/net/inet_connection_sock.h                                       |    5 
 include/net/ip_vs.h                                                      |    1 
 include/net/ipv6.h                                                       |   80 --
 include/net/mana/mana.h                                                  |    5 
 include/net/rose.h                                                       |    1 
 include/net/sock.h                                                       |    1 
 include/net/tcp.h                                                        |   17 
 include/net/tls.h                                                        |    1 
 include/net/xfrm.h                                                       |   14 
 include/trace/events/btrfs.h                                             |    2 
 include/uapi/linux/net_dropmon.h                                         |    2 
 init/initramfs.c                                                         |   10 
 init/main.c                                                              |    8 
 io_uring/cancel.c                                                        |    3 
 io_uring/filetable.c                                                     |    3 
 io_uring/io_uring.c                                                      |   50 -
 io_uring/kbuf.c                                                          |    3 
 io_uring/net.c                                                           |   27 
 io_uring/register.c                                                      |    2 
 io_uring/tctx.c                                                          |   13 
 io_uring/timeout.c                                                       |   87 +-
 kernel/bpf/arena.c                                                       |   19 
 kernel/bpf/bpf_struct_ops.c                                              |    1 
 kernel/bpf/btf.c                                                         |   26 
 kernel/bpf/cgroup.c                                                      |   17 
 kernel/bpf/core.c                                                        |   28 
 kernel/bpf/hashtab.c                                                     |   64 -
 kernel/bpf/helpers.c                                                     |   24 
 kernel/bpf/inode.c                                                       |    5 
 kernel/bpf/syscall.c                                                     |   18 
 kernel/bpf/token.c                                                       |    1 
 kernel/bpf/verifier.c                                                    |  187 +++--
 kernel/cgroup/cgroup.c                                                   |   29 
 kernel/cgroup/cpuset.c                                                   |   11 
 kernel/dma/pool.c                                                        |   11 
 kernel/dma/swiotlb.c                                                     |   15 
 kernel/fork.c                                                            |   15 
 kernel/futex/requeue.c                                                   |   11 
 kernel/kprobes.c                                                         |    8 
 kernel/sched/core.c                                                      |   45 -
 kernel/sched/deadline.c                                                  |    2 
 kernel/sched/ext.c                                                       |   70 +-
 kernel/signal.c                                                          |    3 
 kernel/trace/bpf_trace.c                                                 |  136 +--
 kernel/trace/fgraph.c                                                    |   78 +-
 kernel/trace/ring_buffer.c                                               |   11 
 kernel/trace/trace.c                                                     |   11 
 kernel/trace/trace.h                                                     |   18 
 kernel/trace/trace_events.c                                              |    2 
 kernel/trace/trace_events_filter.c                                       |   36 -
 kernel/trace/trace_events_hist.c                                         |   11 
 kernel/trace/trace_events_trigger.c                                      |    5 
 kernel/trace/trace_recursion_record.c                                    |    2 
 kernel/user_namespace.c                                                  |    9 
 kernel/workqueue.c                                                       |   14 
 lib/bootconfig.c                                                         |   17 
 lib/buildid.c                                                            |   37 -
 mm/huge_memory.c                                                         |   32 
 mm/hugetlb.c                                                             |   21 
 mm/internal.h                                                            |    1 
 mm/memfd.c                                                               |   10 
 mm/memory.c                                                              |    6 
 mm/mmap.c                                                                |    4 
 mm/mmu_gather.c                                                          |    2 
 mm/page_alloc.c                                                          |   26 
 mm/page_owner.c                                                          |   10 
 mm/userfaultfd.c                                                         |   42 -
 mm/vma.c                                                                 |   14 
 net/8021q/vlan_dev.c                                                     |   10 
 net/ax25/af_ax25.c                                                       |   38 +
 net/bluetooth/hci_conn.c                                                 |   17 
 net/bluetooth/hci_debugfs.c                                              |   32 
 net/bluetooth/hci_event.c                                                |   33 
 net/bluetooth/hci_sync.c                                                 |  346 +++++++---
 net/bluetooth/l2cap_core.c                                               |   41 -
 net/bluetooth/l2cap_sock.c                                               |   18 
 net/bluetooth/mgmt.c                                                     |   29 
 net/bluetooth/mgmt_config.c                                              |    8 
 net/bluetooth/rfcomm/core.c                                              |   23 
 net/bluetooth/rfcomm/sock.c                                              |   41 -
 net/bluetooth/rfcomm/tty.c                                               |   55 -
 net/bluetooth/smp.c                                                      |   56 +
 net/bpf/test_run.c                                                       |    3 
 net/bridge/netfilter/nf_conntrack_bridge.c                               |   16 
 net/can/j1939/socket.c                                                   |    2 
 net/core/bpf_sk_storage.c                                                |    4 
 net/core/dev.c                                                           |   10 
 net/core/dev_addr_lists.c                                                |    3 
 net/core/filter.c                                                        |   24 
 net/core/gro.c                                                           |    2 
 net/core/gro_cells.c                                                     |    3 
 net/core/skbuff.c                                                        |   12 
 net/core/skmsg.c                                                         |   12 
 net/core/sock.c                                                          |    9 
 net/core/sock_map.c                                                      |    4 
 net/core/sock_reuseport.c                                                |    3 
 net/ieee802154/6lowpan/reassembly.c                                      |    3 
 net/ipv4/af_inet.c                                                       |   10 
 net/ipv4/esp4.c                                                          |    9 
 net/ipv4/inet_connection_sock.c                                          |    7 
 net/ipv4/ipmr.c                                                          |  100 +-
 net/ipv4/raw.c                                                           |   15 
 net/ipv4/syncookies.c                                                    |    3 
 net/ipv4/tcp.c                                                           |   46 -
 net/ipv4/tcp_ao.c                                                        |   14 
 net/ipv4/tcp_cong.c                                                      |    6 
 net/ipv4/tcp_input.c                                                     |   69 +
 net/ipv4/tcp_ipv4.c                                                      |    9 
 net/ipv4/tcp_metrics.c                                                   |    8 
 net/ipv4/tcp_minisocks.c                                                 |   14 
 net/ipv4/tcp_offload.c                                                   |   10 
 net/ipv4/tcp_output.c                                                    |    6 
 net/ipv4/udp_offload.c                                                   |    5 
 net/ipv6/esp6.c                                                          |    9 
 net/ipv6/exthdrs_core.c                                                  |    7 
 net/ipv6/ip6_fib.c                                                       |    3 
 net/ipv6/ip6_input.c                                                     |    5 
 net/ipv6/ip6_offload.c                                                   |   41 -
 net/ipv6/ip6_output.c                                                    |   22 
 net/ipv6/ip6_tunnel.c                                                    |    4 
 net/ipv6/ip6mr.c                                                         |   74 +-
 net/ipv6/raw.c                                                           |   15 
 net/ipv6/route.c                                                         |   23 
 net/ipv6/syncookies.c                                                    |    3 
 net/ipv6/sysctl_net_ipv6.c                                               |   49 +
 net/ipv6/tcp_ipv6.c                                                      |    4 
 net/ipv6/tcpv6_offload.c                                                 |   11 
 net/kcm/kcmsock.c                                                        |   16 
 net/key/af_key.c                                                         |    9 
 net/l2tp/l2tp_netlink.c                                                  |   10 
 net/mac802154/main.c                                                     |    2 
 net/mac802154/scan.c                                                     |    6 
 net/mptcp/options.c                                                      |   19 
 net/mptcp/protocol.c                                                     |   26 
 net/mptcp/protocol.h                                                     |    6 
 net/mptcp/subflow.c                                                      |   30 
 net/ncsi/ncsi-manage.c                                                   |    4 
 net/ncsi/ncsi-rsp.c                                                      |   12 
 net/netfilter/ipvs/ip_vs_conn.c                                          |  120 +--
 net/netfilter/ipvs/ip_vs_sync.c                                          |    2 
 net/netfilter/nf_conntrack_core.c                                        |    1 
 net/netfilter/nf_conntrack_extend.c                                      |   31 
 net/netfilter/nf_conntrack_standalone.c                                  |    3 
 net/netfilter/nf_synproxy_core.c                                         |   39 +
 net/netfilter/nf_tables_api.c                                            |    2 
 net/netfilter/nft_set_rbtree.c                                           |    3 
 net/netfilter/nft_synproxy.c                                             |    8 
 net/netfilter/xt_IDLETIMER.c                                             |    7 
 net/netlink/af_netlink.c                                                 |    6 
 net/netlink/genetlink.c                                                  |    5 
 net/netrom/af_netrom.c                                                   |   39 +
 net/openvswitch/actions.c                                                |   80 +-
 net/packet/af_packet.c                                                   |   27 
 net/phonet/af_phonet.c                                                   |    4 
 net/rose/af_rose.c                                                       |   42 +
 net/rose/rose_link.c                                                     |   32 
 net/rose/rose_route.c                                                    |   62 +
 net/rose/rose_subr.c                                                     |    9 
 net/sched/act_csum.c                                                     |   10 
 net/sched/sch_fq_pie.c                                                   |    2 
 net/sched/sch_teql.c                                                     |   30 
 net/sctp/socket.c                                                        |    5 
 net/tipc/crypto.c                                                        |    5 
 net/tipc/link.c                                                          |   13 
 net/tipc/netlink.c                                                       |    3 
 net/tipc/socket.c                                                        |   12 
 net/tls/tls_main.c                                                       |    3 
 net/tls/tls_sw.c                                                         |   90 +-
 net/unix/garbage.c                                                       |   10 
 net/vmw_vsock/vsock_bpf.c                                                |   45 -
 net/x25/af_x25.c                                                         |    1 
 net/xdp/xdp_umem.c                                                       |   22 
 net/xdp/xsk.c                                                            |   20 
 net/xfrm/xfrm_compat.c                                                   |   18 
 net/xfrm/xfrm_interface_bpf.c                                            |   19 
 net/xfrm/xfrm_interface_core.c                                           |   22 
 net/xfrm/xfrm_output.c                                                   |    5 
 net/xfrm/xfrm_policy.c                                                   |   57 +
 net/xfrm/xfrm_replay.c                                                   |   14 
 net/xfrm/xfrm_state.c                                                    |    3 
 net/xfrm/xfrm_user.c                                                     |    5 
 security/keys/trusted-keys/trusted_tee.c                                 |   86 +-
 security/landlock/errata/abi-4.h                                         |   21 
 security/landlock/ruleset.h                                              |   13 
 security/security.c                                                      |   14 
 security/selinux/hooks.c                                                 |    2 
 security/selinux/xfrm.c                                                  |    3 
 sound/core/oss/pcm_oss.c                                                 |    3 
 sound/core/timer.c                                                       |   50 +
 sound/pci/hda/patch_realtek.c                                            |   21 
 sound/soc/amd/acp/acp-legacy-common.c                                    |    6 
 sound/soc/amd/ps/pci-ps.c                                                |   16 
 sound/soc/amd/yc/acp6x-mach.c                                            |    7 
 sound/soc/codecs/aw88399.c                                               |    2 
 sound/soc/codecs/nau8822.c                                               |    2 
 sound/soc/codecs/tas2770.c                                               |    9 
 sound/soc/codecs/tas2770.h                                               |   10 
 sound/soc/fsl/fsl_asrc_dma.c                                             |    7 
 sound/soc/qcom/qdsp6/audioreach.c                                        |   10 
 sound/soc/qcom/x1e80100.c                                                |   21 
 sound/soc/rockchip/Kconfig                                               |   26 
 sound/usb/endpoint.c                                                     |    4 
 tools/bootconfig/main.c                                                  |   24 
 tools/lib/bpf/libbpf.c                                                   |   17 
 tools/testing/radix-tree/maple.c                                         |   25 
 tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c |   28 
 tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c      |   15 
 tools/testing/shared/maple-shared.h                                      |   44 +
 tools/testing/shared/maple-shim.c                                        |    6 
 tools/testing/vma/vma_internal.h                                         |    4 
 tools/virtio/virtio-trace/trace-agent.c                                  |    2 
 tools/virtio/virtio_test.c                                               |    2 
 virt/kvm/kvm_main.c                                                      |   55 +
 virt/kvm/kvm_mm.h                                                        |    2 
 virt/kvm/pfncache.c                                                      |   12 
 561 files changed, 7089 insertions(+), 3526 deletions(-)

0xkato (1):
      ntfs3: fix OOB write in attr_wof_frame_info()

Abhiraj Dutta (2):
      ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2xxx
      ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx

Aibing Chen (1):
      net/mlx5: fix a stack over-read in the QP debugfs

Aldo Ariel Panzardo (1):
      usb: gadget: composite: pass the validated interface index

Aleksandr Loktionov (1):
      i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Alexander Duyck (1):
      fbnic: Suspend phylink after taking the datapath down in ndo_stop

Alexei Lazar (1):
      net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Alexei Starovoitov (19):
      bpf: Don't let bpf_arena_free_pages() see a half-set user range
      bpf: Set a dst for test runs of lwt_in progs
      bpf: Don't let lwt_in progs call into IPv6 when it is disabled
      bpf: Don't move a MAP_FIXED address in arena_get_unmapped_area()
      bpf: Check that an extension fits the hook of its target
      bpf: Take the attach type of the target for tail calls of an extension
      bpf: Compare what a hook tells next to its prototype at tail calls
      bpf: Reserve cookie and ip in the trampoline for tail calls
      bpf: Check that a program and a struct_ops map are for the same struct
      bpf: Do not trust the neighbour of tp_btf/neigh_create
      bpf: Leave nothing behind in the frame of bpf_throw()
      bpf: Check the attach type when a cgroup link gets another program
      bpf: Limit reads of variables of the kernel
      bpf: Require CAP_PERFMON to read pinned maps with special fields
      bpf: Require CAP_PERFMON for the dump of all storages of sockets
      bpf, arm64: Restore the shadow call stack pointer after an exception
      bpf: Fix slices behind the end of an XDP packet
      bpf, sockmap: Keep the parser and sk_data_ready in sync
      libbpf: Fix struct_ops members 59-61 and optional struct_ops maps

Alice Mikityanska (9):
      net/ipv6: Drop HBH for BIG TCP on TX side
      net/ipv6: Drop HBH for BIG TCP on RX side
      net/ipv6: Remove jumbo_remove step from TX path
      net/mlx5e: Remove jumbo_remove step from TX path
      net/mlx4: Remove jumbo_remove step from TX path
      ice: Remove jumbo_remove step from TX path
      bnxt_en: Remove jumbo_remove step from TX path
      gve: Remove jumbo_remove step from TX path
      net/ipv6: Remove HBH helpers

Alice Ryhl (1):
      workqueue: fix cancel_work_sync() on ordered workqueues

Amaan Cheval (1):
      gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

Amir Tzin (1):
      net/mlx5: Fix left shift overflow calculating sf_bar_length

Amit Machhiwal (1):
      ring-buffer: Do not check si_mem_available() before deferred init completes

Andrea Parri (2):
      io_uring: close poll activation race when enabling rings
      io_uring/cancel: arm local work wakeups only for submitter

Andrew Morton (1):
      ocfs2: unregister the JBD2 shrinker before journal shutdown

Andrew Stellman (4):
      nvme-auth: validate DH value length when reusing a group
      nvme-fc: initialize result on transport failure
      tipc: free the tunnel packets when failover tunnelling stops early
      nvme-hwmon: clamp threshold input before Kelvin conversion

Andrey Misiurov (2):
      pfcp: drop packets until the device is initialised
      Input: elan_i2c - release firmware on the too-small error path

Andrii Tereshchenko (1):
      xfrm/compat: pass on the translated length of a socket policy

Aneesh Kumar K.V (Arm) (1):
      dma-pool: fix page leak in atomic_pool_expand() cleanup

Angel J (1):
      ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone

Anil Kaushik (1):
      genetlink: Reject joining multicast groups no family owns

Anton Protopopov (3):
      bpf: Add a __btf_get_by_fd helper
      bpf: Refactor check_pseudo_btf_id
      bpf: Fix a potential use-after-free of BTF object

Antonio Vázquez Blanco (1):
      mei: me: add ice lake point LP iTouch DID

Ard Biesheuvel (2):
      x86/efi: Disregard the INITRD and MEMATTR config tables after kexec
      efi/tpm: Allocate the event log from EFI loader data again

Arina Kharlamova (1):
      selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Artemii Mashanov (1):
      net: mlx4_en: report the actual RX classification rule count

Arun Iyengar (1):
      net: stmmac: drop the rest of the frame when napi_build_skb() fails

Aryan Arora (1):
      mac802154: Cancel scan work synchronously during hardware teardown

Avi Weiss (1):
      bpf: Prevent reopening BPF token inodes

Axel Mierczuk (1):
      ipvs: skip cport 0 connections in ip_vs_conn_out_get()

Baek Kyu, Kim (1):
      gpio: avoid undersized array bitmap in get fastpath

Baochen Qiang (1):
      wifi: ath12k: don't advertise EHT-MCS15 to firmware unless we support it

Barret Rhoden (1):
      9p: treat read return values of 0 as EOF

Bartosz Golaszewski (3):
      gpio: generic: add new generic GPIO chip API
      gpio: sifive: use new generic GPIO chip API
      gpiolib: synchronize updates of descriptor labels

Beata Michalska (1):
      arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Benjamin Coddington (3):
      fs: Introduce FOP_ASYNC_LOCK
      gfs2/ocfs2: set FOP_ASYNC_LOCK
      NLM/NFSD: Fix lock notifications for async-capable filesystems

Bernard Pidoux (6):
      rose: answer a packet on a logical channel we do not know
      rose: test the length before the next byte in the facility loops
      rose: count the length byte when checking the facilities length
      ax25: let the application read data that arrived before DISC
      netrom: let the application read data that arrived before DISC
      rose: let the application read data that arrived before CLEAR

Bin Luo (1):
      nvmet-fc: put queue ref after FCP IOD cleanup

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

Breno Leitao (1):
      fgraph: Do not mark index 0 in every shadow stack frame

Carlos Maiolino (1):
      xfs: force all shared extent swap to use rmap shared path

Catalin Marinas (1):
      arm64: cputype: Add C1-Pro definitions

Cen Zhang (7):
      xfrm: keep old state references until migration deletion completes
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC
      Bluetooth: SMP: Protect link keys during LTK derivation
      Bluetooth: SMP: Protect LTK encryption with RCU
      Bluetooth: hci_sync: Fix remaining advertising instance UAFs
      Bluetooth: hci_sync: Use controller handles for periodic advertising

Cen Zhang (Microsoft Security FORGE Labs) (1):
      xfrm: hold net_device reference under RCU in bundle creation

Chen, Junjia (1):
      drm/xe: Unwrap sync fences before adding them as job dependencies

Cheng Yongkang (1):
      usbip: clear actual_length after a failed receive

Chengfeng Ye (1):
      netfilter: conntrack: wait for RCU readers before freeing the hash

Chris Down (1):
      cgroup: Fix divide error on long fractions in cgroup_parse_float()

Chris Mason (20):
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
      lib/buildid: Check FMODE_READ before __kernel_read()
      lib/buildid: Check the offset before __kernel_read()
      lib/buildid: Check the file type before __kernel_read()
      lib/buildid: Limit the number of ELF notes per parse
      mptcp: clear inet_opt in the child of an IPv6 listener
      mptcp: drain the queues of a listen() that fails
      mptcp: initialize drop_req in subflow_init_req()

Christian Brauner (3):
      user: don't let a chrooted task join a user namespace
      ext4: don't use the kiocb after a direct read was queued
      libfs: end offset readdir at positions past DIR_OFFSET_EOD

Christian Schmidbauer (1):
      net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets

Chuck Lever (1):
      tls: Consume empty data records in tls_sw_splice_read()

ChunYuZhiQiang (1):
      can: dev: can_tdc_fill_info(): don't read automatic TDCV if interface is down

Cosmin Ratiu (6):
      xfrm: replay: Fix late packet handling with ESN crypto offload
      net/mlx5e: Release IPsec root table reference on RX setup failure
      net/mlx5e: Serialize ipsec encap reservations with eswitch operations
      net/mlx5e: Fix ipsec core device access during profile changes
      net/mlx5e: Block E-Switch mode changes during IPsec policy creation
      net/mlx5e: Block E-Switch mode changes during IPsec state creation

Daejun Park (1):
      erofs: apply the stacked fs check to extra file-backed devices

Daniel Borkmann (1):
      ipv6: Implement limits on extension header parsing

Daniel Charles (1):
      drm/xe/pm: Apply tile workarounds after PCODE initialization

Daniel Machon (2):
      net: lan966x: use a dedicated device for DMA operations
      net: lan966x: return an error for XDP frames that are not queued

Daniel Wade (1):
      net: af_key: fix use-after-free in dump_sp() on policy migrate

Daniele Palmas (1):
      USB: cdc-acm: add control line state quirk for Telit QCX216 modems

Dave Young (1):
      x86/efi: skip memattr table on kexec boot

Davey Hughes (1):
      drm/amd/display: Keep FreeSync flip timing across plane resets

David Carlier (1):
      tracing/filters: Fix glob matching on zero size string fields

David Cemin (1):
      firmware: arm_ffa: Compare notify_id when looking up notifier callbacks

David Francis (1):
      drm/amdkfd: Acquire buffers in CRIU queue restore (again)

David Hildenbrand (Arm) (6):
      mm/memfd: handle GUP pins more reliably when write-sealing
      hugetlbfs: fix integer overflow in fallocate()
      mm/hugetlb: fix mremap() racing with page migration
      mm/mmu_gather: delay rmap removal on UP as well
      mm: flush stale TLB entries before installing a CoW'ed folio
      net: skbuff: limit folio refcount when splicing pages into skbs

David Sterba (4):
      btrfs: use BTRFS_PATH_AUTO_FREE in btrfs_lookup_bio_sums()
      btrfs: change return type of btrfs_lookup_bio_sums() to int
      btrfs: change return type of btrfs_bio_csum() to int
      btrfs: rename ret to status in btrfs_submit_chunk()

David Thompson (1):
      gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

David Yang (2):
      watchdog: sp805: re-enable the clock in the restart handler
      dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding

Debarghya Kundu (1):
      gve: Fix backward stats when interface goes down or configuration is adjusted

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dmitry Torokhov (2):
      gpiolib: fix GPIO descriptor leak in gpiod_get_array()
      gpiolib: fix fast-path cancellation in gpiod_get_array()

Dnyaneshwar Bhadane (1):
      drm/xe/pat: Return error from xe_pat_init_early() on unknown platform

Dominik Maier (1):
      inet: release newly acquired port on inet_csk_listen_start() hash error

Donggeun Yoo (1):
      userfaultfd: clear the inherited uffd bit in move_swap_pte()

Easwar Hariharan (1):
      nvme: convert timeouts to secs_to_jiffies()

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

Elkin Cruz (1):
      phonet: fix use-after-free in can_respond()

Eric Dumazet (5):
      ipv6: gro: limit the number of extension headers
      net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
      tcp: annotate data-races around tp->rx_opt.user_mss
      ipmr, ip6mr: queue netlink route queries out of band
      tcp: rate limit receive queue collapsing

FUJITA Tomonori (1):
      net: tn40xx: terminate the PHY software node property array

Fabrice Gasnier (2):
      usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
      usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary

Fan Wu (1):
      kernfs: recheck of->released after acquiring the active reference

Fang Xieyan (1):
      usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check

Fei Yu (1):
      drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

Feng Yang (1):
      bpf: Streamline allowed helpers between tracing and base sets

Fengnan Chang (1):
      iomap: disable I/O polling when direct I/O must wait

Fernand Sieber (1):
      sched/core: Rank DL server picks as deadline in the core-wide pick

Fernando Fernandez Mancera (1):
      netfilter: synproxy: prevent unbounded recursion in transmit path

Filip Balluch (1):
      i40e: fix freeing of TX rings on RX allocation failure

Filipe Manana (7):
      btrfs: fix barrier usage in btrfs_record_root_in_trans()
      btrfs: tracepoints: fix wrong order when printing extent map type
      btrfs: fix return value to report partial success for direct IO writes
      btrfs: zstd: prevent leak of workspace below maximum level
      btrfs: avoid unnecessary bio dereference at run_one_async_done()
      btrfs: zstd: fix UAF due to race between putting workspace and reclaim
      btrfs: fix double release of space when cloning compressed inline extent

Florian Fainelli (1):
      net: dsa: b53: clear stale state when creating an ARL entry

Florian Westphal (1):
      netfilter: synproxy: fix double tsoff application in server ACK TSecr

Fredric Cover (2):
      smb: client: fix double conversion of DFS path in setup_dfs_ref()
      smb: client: convert path_consumed to mount charset units

Furong Xu (4):
      net: stmmac: Unexport stmmac_rx_offset() from stmmac.h
      net: stmmac: Switch to zero-copy in non-XDP RX path
      net: stmmac: Apply new page pool parameters when SPH is enabled
      net: stmmac: Set page_pool_params.max_len to a precise size

Geliang Tang (2):
      tcp: add tcp_sock_set_maxseg
      mptcp: fix dummy mapping of overlapping segments

Greg Kroah-Hartman (2):
      Revert "USB: cdc-acm: refuse writes after disconnect"
      Linux 6.12.122

Gu Bin (2):
      tools/virtio/virtio-trace: fix swapped read/write label in path error
      tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Guangshuo Li (2):
      RDMA/irdma: avoid use-after-free in icrdma_remove
      usb-storage: onetouch: Fix potential use-after-free on input failure

Guenter Roeck (1):
      hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126

Guixin Liu (1):
      nvmet-fc: clear the DMA address of the fod that failed mapping

Guobin Zhang (1):
      riscv: signal: protect regs->status RMW from concurrent preemption

Guoshuai Yang (1):
      xfrm: esp: reset outer TCP GSO metadata on espintcp input

Günther Noack (2):
      landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER
      HID: logitech-hidpp: Check bounds when deleting force-feedback effects

Hans de Goede (1):
      power: supply: Use power_supply_external_power_changed() in __power_supply_changed_work()

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Haoxiang Li (1):
      drm/mediatek: dp: Unregister child devices on probe failure

Heiko Carstens (3):
      s390/cert_store: Fix return code handling in invalidate_keyring_keys()
      s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()
      s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()

Hengyu Liang (1):
      ALSA: pcm: oss: Refine slave hw_params after setting format

Henry Martin (1):
      net: zero the tail of ha->addr when allocating address list entries

Hongyu Xie (2):
      usb-storage: add usb_stor_bulk_transfer_buf_timeout()
      usb-storage: ene_ub6250: don't let the card-type probe hang forever

Hou Tao (1):
      nvme-pci: handle the missed doorbell write due to passthrough req

Hugo Sales (2):
      drm/amd/display: Hold the VRR vblank reference only on active CRTCs
      cpufreq: intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online

Hui Peng (1):
      can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Hungyu Lin (2):
      net/tcp-ao: fix reset key lookup for IPv4 segments on IPv6 listeners
      fuse: clear the old EOF tail before writeback-cache writes

Hyunjung Ko (1):
      l2tp: reject short IPv6 address attributes

Ian Rogers (6):
      net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
      watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Ivan Vecera (1):
      dpll: send the device delete notification on the last unregistration

Ivy Lopez (1):
      net: starfire: fix ioaddr sign-extension causing ioremap() failure

Jaeyeong Lee (1):
      netfilter: conntrack: prevent helper extension relocation

Jagmeet Randhawa (1):
      drm/xe/guc: Do not attribute a TDR disable to a pending suspend

Jakub Kicinski (3):
      ice: don't unintentionally switch to symmetric RSS hash
      iavf: don't unintentionally switch to symmetric RSS hash
      tls: Break the connection after a burst of empty data records

Jamal Hadi Salim (2):
      net: xfrm: interface: restore dst_orig on every xfrm interface
      net/sched: sch_teql: unshare the header before writing and fix retry strip

James Calligeros (1):
      ASoC: tas2770: Configure transmit clock edge when setting DAI format

James Hilliard (2):
      ptp: vclock: preserve missing hardware timestamps
      net: stmmac: take ownership of saved RX state at poll entry

Jan Schär (1):
      gpiolib: fix inverted trace values in gpiod_get_array_value()

Jarkko Sakkinen (2):
      KEYS: trusted: TEE: Synchronize session lifetime
      s390/cert_store: Hold keyring->sem while reading the keyring

Jeff Layton (7):
      nfsd: fix FL_SLEEP being set unconditionally for all LOCK types
      NFS: don't let delegated c/mtime stamps go backward
      NFS: stamp after the server's ctime when truncating under delegated times
      nfsd: prepare nfsd4_cb_sequence_done() for error handling rework
      nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence_done()
      nfsd: only check RPC_SIGNALLED() when restarting rpc_task
      nfsd: move cb_need_restart flag into cb_flags

Jens Axboe (3):
      io_uring/tctx: add separate lock for list of tctx's in ctx
      io_uring: make ctx->timeout_lock a raw spinlock
      io_uring/timeout: flush timeouts outside of the timeout lock

Jerome Mohm (2):
      vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
      vsock/bpf: release sock lock while waiting for data in recvmsg

Jesse Zhang (1):
      drm/amdgpu: release the IMU firmware with the other GFX microcode

Jia Jia (3):
      vhost-scsi: do not count PI bytes in the data length
      vduse: avoid infinite loop when no affinity CPU is online
      vhost-scsi: reject feature changes after endpoint

Jiaming Fan (1):
      drm/amdgpu: unwind module init on failure

Jianan Huang (1):
      blk-mq: reset queue state on scheduler teardown

Jianbo Liu (1):
      xfrm: Give GC list nodes their own storage

Jiayi Zhang (1):
      tap: do not take consumer_lock in tap_sock_destruct()

Jiayuan Chen (7):
      tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()
      tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
      tcp: fix spurious RST when SYN_RECV race is lost
      tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
      bpf: Fix stale skb->csum in bpf_redirect_neigh()
      net: raw: fix ICMP unreachable sent when receive queue is full
      tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Jin Qi (1):
      net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Jingxuan Xie (1):
      af_packet: avoid waiting for TPACKET_V3 copies at retirement

Jiri Slaby (SUSE) (2):
      gpio: Switch to irq_domain_create_*()
      gpio: Use dev_fwnode() where applicable across drivers

Jiwoo Kim (3):
      futex: Don't check lock_ptr of an unqueued requeue-PI waiter
      xen-netback: serialise multicast filter list updates across queues
      xen-netback: reset the hash configuration when the control ring goes away

Joe Finzel (1):
      drm/nouveau/gsp: only handle GSP interrupts routed to the host

Johannes Thumshirn (2):
      btrfs: zoned: don't release active zone reservations for conventional zones
      btrfs: zoned: fix possible UAF in wait_eb_writebacks()

Jonas Gorski (1):
      net: dsa: b53: b53_arl_read{,25}(): use the entry for comparision

Josef Bacik (14):
      hugetlbfs: fix unmapping folios from private VMAs
      usbip: vudc: free the unlink item if the send fails
      mptcp: pm: don't let listeners pin their netns
      nvme-loop: delete the controller if a reset fails
      nvmet-auth: keep the old keys if the new ones fail
      usb: gadget: f_fs: let the request keep its fence
      usb: dwc2: wait for the TT clear in endpoint_disable
      usb: gadget: bdc: the resume callback is optional
      usb: gadget: snps_udc_plat: lock out the interrupt
      usb: host: ehci-orion: fix the probe without DT
      usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
      usb: isp1760: wait for the TT clear in endpoint_disable
      usb: renesas_usbhs: link URBs with interrupts disabled
      usb: typec: anx7411: zero on-stack alt mode descriptors

Jouni Högander (3):
      drm/i915/display: Flush the fbdev frontbuffer
      drm/i915/psr: Re-arm PSR after flush
      drm/i915/psr: Clear CFF state on flip flush

Juan Agustin Niccolini (1):
      tls: set the copy cursor before cloning plaintext

Juan Parrado (1):
      Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30

Juan Raul Rodriguez Gil (1):
      ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Jude Gyimah (4):
      ASoC: rockchip_i2s: select REGMAP_MMIO
      ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
      ASoC: rockchip_pdm: select REGMAP_MMIO
      ASoC: rockchip_spdif: select REGMAP_MMIO

Juergen Gross (3):
      xen/events: take xenbus device reference for events
      xen/blkback: avoid freeing xenbus-device before end of use
      xen/pciback: fix config space access validation

Julian Anastasov (1):
      ipvs: fix problems during connection deletion

Julian Braha (1):
      irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Jun Yang (1):
      net/sched: act_csum: reject over-long packets before adding the offset

Junyoung Jang (1):
      tcp: do not BUG on an unreadable urgent byte

Jure Rebernik (1):
      r8169: clear RxOverflow before unmasking interrupts

Jérémy Jean (1):
      xfrm: fix IPv6 first-fragment protocol decode

Kang Chen (1):
      sched_ext: make DSQ iterator stay drained after NULL

Karl Mehltretter (1):
      media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Kuen-Han Tsai (2):
      usb: gadget: u_ether: Fix NULL pointer deref in debug logging
      usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Kuninori Morimoto (2):
      ASoC: rockchip: Standardize ASoC menu
      arm64: cputype: Add Cortex-A720AE definitions

Kuniyuki Iwashima (3):
      ipv6: Flush rt->from in rt6_uncached_list_flush_dev().
      af_unix: Convert unsigned long to u64 for GC.
      tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().

Kyle Zeng (4):
      LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
      KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
      net: openvswitch: make transport checksums writable
      xfrm: serialize SA activation with state deletion

Kyuwon Cho (8):
      ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
      tipc: compute the rekeying delay without wrapping
      tipc: require a NUL-terminated media name
      sctp: keep the port of a bound socket when adding an address fails
      tipc: initialize the whole connect retry delay
      xsk: keep the charged page count when pinning a umem fails
      ipv6: skip walkers of other tables when a route leaves the tree
      vlan: drop the promisc/allmulti references on the real device on delete

Lad Prabhakar (1):
      net: stmmac: Advertise TX checksum offload only when supported

Lang Yu (1):
      drm/amdkfd: Remove an unused parameter in queue creation

Lee Jones (3):
      tracing/histograms: Reject non-string fields for synthetic string fields
      watchdog: npcm: Enable clock before checking running state in probe
      watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback

Lee Keon-Hyeong (2):
      mac802154: free a replaced child
      mac802154: look up children by extended address

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Liam R. Howlett (1):
      testing/radix-tree/maple: Hack around kfree_rcu not existing

Liam R. Howlett (Google) (1):
      maple_tree: update internal warning and bug_on code

Lin Tzu Yang (2):
      nvmet: use scnprintf() in the passthru device_path show
      gpio: virtuser: refuse the atomic attributes for lines that can sleep

Long Zhao (1):
      gpio: regmap: free the irqchip if adding the irq domain fails

Lorenzo Bianconi (5):
      net: stmmac: drop multi-buffer frames in XDP mode
      net: stmmac: fix VLAN tag stripping on short and non-linear RX frames
      net: stmmac: fix XDP RX buffer DMA sync length
      net: stmmac: set XDP metadata length on the page_pool RX path
      net: stmmac: clear stale buf->page after recycling on skb build failure

Louis Chauvet (1):
      drm/managed: Add DRM-managed alloc_ordered_workqueue

Louis Thiery (1):
      io_uring/net: don't charge the folio offset to truesize for managed frags

Luca Leonardo Scorcia (1):
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Luiz Augusto von Dentz (2):
      Bluetooth: L2CAP: Hold incoming data until encryption key size is known
      Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags

Luxiao Xu (1):
      netfilter: bridge: detach conntrack template on invalid IP frames

Ma Xinmeng (1):
      netfilter: nf_tables: only disable tables on a dormant transition

Maciej Fijalkowski (4):
      i40e: xsk: fix xsk_buff_add_frag() error handling in Rx
      ice: xsk: fix leaking Rx buffers in multi-buffer path
      ice: xsk: do not free in-flight frags on XDP_TX completion
      ice: xsk: free stashed Rx frame when cleaning the ring

Magnus Karlsson (1):
      xsk: parse Tx batches in packet units for all shared-UMEM pools

Mahe Tardy (1):
      selftests/bpf: add cgroup skb direct packet access test

Mani Tofigh (1):
      btrfs: fix bio counter and bioc leak when async checksumming fails

Marc Herrero (1):
      ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Marc Zyngier (3):
      KVM: arm64: vgic-its: Stop the VM when handling MOVALL
      irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
      KVM: arm64: vgic: Linearise AP list pruning process

Marco Elver (2):
      bpf: Remove bpf_probe_write_user() warning message
      bpf: Refactor bpf_tracing_func_proto() and remove bpf_get_probe_write_proto()

Marco Giunta (1):
      ASoC: aw88399: fix register used to disable I2S TX

Marek Szyprowski (3):
      dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE
      dma-pool: release CMA pages on atomic_pool_expand() error path
      riscv: mm: reserve the DTB before scanning reserved memory

Mario Limonciello (1):
      ACPI: utils: Ignore leading root scope prefix in string _UID match

Mark Korenberg (1):
      btrfs: zoned: don't treat a negative zone reservation as free zones

Mark Syms (1):
      xen-netfront: unregister the XDP rxq before destroying its page_pool

Martin Blumenstingl (1):
      pinctrl: meson: meson8: fix I2S pin group names

Masami Hiramatsu (Google) (8):
      tracing/filters: Fix false success return in process_system_preds()
      bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
      bootconfig: Fix xbc_node_compose_key_after() for value nodes
      bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
      bootconfig: Free the initrd memory used by bootconfig
      kprobes: Fix double free and NULL deref in unregister_kretprobes()
      tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags
      tracing: Hold file reference in splice buffer_ref

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Matt Turner (1):
      parisc: Let RCU watch interrupts taken from idle

Matthew Brost (1):
      drm: Simplify drmm_alloc_ordered_workqueue return

Matthieu Baerts (NGI0) (6):
      net: add __sk_net_refcnt_upgrade() with a GFP mask
      mptcp: do not use a raised snd_wnd for the send window
      mptcp: don't leak an orphan when the PM closes its last subflow
      mptcp: don't send a FIN before the pending data on fallback
      mptcp: use sk instead of casting msk in check_fully_established()
      mptcp: push queued data on passive TFO subflows becoming established

Maíra Canal (6):
      drm/vc4: Use DMA Resv to implement VC4 wait BO IOCTL
      drm/vc4: Remove BOs seqnos
      drm/vc4: Drop BO usecnt before releasing the old FB
      drm/vc4: Complete async page flips from an ordered workqueue
      drm/vc4: Rebuild the V3D interrupt mask on every power transition
      drm/vc4: Look up the async page flip fence before committing the flip

Michael S. Tsirkin (1):
      vhost: reject used ring batches larger than the ring

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Mike Christie (2):
      vhost-scsi: Allocate T10 PI structs only when enabled
      vhost-scsi: Stop duplicating se_cmd fields

Mike Rapoport (Microsoft) (2):
      mm/vma: undo userfaultfd unmap preparation when unmapping fails
      userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Myeonghun Pak (1):
      usb: dwc3-am62: shut down refclk on remove

Nguyen Ngoc Thang (3):
      netfilter: nft_synproxy: only handle pure SYN and ACK packets
      Bluetooth: L2CAP: return LE credits from recvmsg under the conn lock
      Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

Nguyen Thanh Nhat (1):
      ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Nicholas E. Andrade (1):
      ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume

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

Oleg Nesterov (2):
      io_uring_poll: kill the no longer necessary barrier after poll_wait()
      signal: fix lockup in complete_signal() racing with mt exec

Omokefe Emmanuel Onanaroghene (1):
      9p: fix kernel-doc warning for enum p9_session_flags

Orgad Shaneh (1):
      net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

Parmjot Singh (1):
      ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx

Pascal Kneuper (1):
      net: stmmac: restore NET_IP_ALIGN in the RX DMA offset

Paulo Alcantara (2):
      smb: client: optimize referral walk on failed link targets
      smb: client: don't trust DFSREF_STORAGE_SERVER bit

Pengcheng Yang (1):
      tcp: only release congestion control if it has been initialized

Pin-yen Lin (1):
      gve: Fix link flap after ethtool ops

Puranjay Mohan (1):
      bpf: Drop percpu_counter from the htab element count

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Qiliang Yuan (1):
      ipv6: reject released nexthop object routes in ip6_dst_check()

Qiqi Liu (1):
      mm/page_alloc: apply per-task GFP context in bulk allocator

Qu Wenruo (3):
      btrfs: fix anon_dev leak when snapshot creation races with a root read
      btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
      btrfs: fix the fsverity callback where unexpected range is verified

Quanye Yang (1):
      mptcp: push pending data after a sendmsg copy fault

Raag Jadav (1):
      drm/xe: Unplug the drm device on probe failure

Rafael Alejandro Diaz Cruz (1):
      USB: gadget: Fix UAF in gadgetfs_fill_super()

Rafael J. Wysocki (4):
      cpufreq: Consolidate some code in cpufreq_online()
      cpufreq: Split cpufreq_online()
      cpufreq: Add and use cpufreq policy locking guards
      cpufreq: Force passing target frequency to driver during resume

Raghavendra Rao Ananta (2):
      KVM: arm64: vgic-its: Bound PINTID during ITE table restore
      KVM: arm64: vgic-its: Add signal checks in scan_its_table()

Ralf Lici (1):
      ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Rishikesh Jethwani (1):
      kcm: reject TLS on attached TCP sockets

Rodrigo Vivi (1):
      drm/xe/hwmon: Unregister hwmon before the device is unplugged

Rongen Wang (1):
      ALSA: timer: Protect the slave instance flags with the timer lock

Rosen Penev (1):
      drm/mediatek: Simplify mtk_crtc allocation

Ryan Prinz (1):
      ieee802154: 6lowpan: validate fragment offset against datagram size

Sanjay Yadav (1):
      drm/xe/query: Use ordered clock reads for engine cycles cpu_delta

Sasha Levin (3):
      Revert "mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()"
      Revert "ACPI: PM: Avoid initializing power management for absent devices"
      Revert "ACPI: scan: Stop calling acpi_bus_init_power() early"

Satyanarayana K V P (2):
      drm/xe: Prevent VF memory IRQ from accessing a torn-down engine
      drm/xe/guc: Protect timeout handling from device unplug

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

Sebastian Andrzej Siewior (1):
      bpf: Use RCU in all users of __module_text_address().

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Sergei Kuznetsov (1):
      Input: xpad - add GameSir G7 Pro support

SeungJong Ha (1):
      net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Sewook Seo (1):
      xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Shance Luo (1):
      x86/CPU: Fix FPDSS on Hygon

Shao Mingyin (4):
      nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
      nvmet: fix the CSTS state iteration in debugfs
      nvmet: validate the LBA format count of a passthrough namespace
      nvmet: zero the entire Get Log Page transfer buffer

Shashank Mohan Jain (1):
      ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Shay Drory (1):
      net/mlx5e: TC, use the owner eswitch for encap neigh updates

Shivam Madlani (1):
      ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

Shivank Garg (1):
      mm: use folio_expected_ref_count() helper for reference counting

Shuai Liu (1):
      mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Shubhang Kaushik (Ampere) (1):
      sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs

Siddharth Chintamaneni (2):
      smb: client: fix busy dentry and inode on unmount from late oplock break
      smb: client: fix busy dentry on unmount from persistent handle reopen

Sihyeon Park (1):
      net/ncsi: bound channel walks by a valid Channel Count

Simon Mikuda (6):
      Bluetooth: hci_event: Don't report a cancelled PA sync as failed
      Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size
      Bluetooth: hci_event: Don't keep the handle of a failed PA sync
      Bluetooth: hci_event: Terminate a PA sync nobody accepts

Sreeraj S Kurup (1):
      nvmet: synchronize DH-CHAP secret removal

Stanley Jhu (2):
      scsi: ufs: sysfs: Propagate runtime PM resume errors
      scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors

Stefan Ghetu (1):
      ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Steven Rostedt (2):
      fgraph: Give ret_stack its own kmem cache
      tracing: Fix crash on lseek of recursed_functions file in WRONLY mode

Stjepan Poljak (1):
      virtio_ring: reject a split ring size that is not a power of two again

Sudeep Holla (1):
      firmware: arm_scmi: Free mailbox state on mapping failure

Suyuan Wang (5):
      smb: client: fail SMB2 responses with a bad signature
      tipc: restore write readiness when a socket's group goes away
      net/x25: inherit the listening socket's security label on accept
      net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
      smb: client: don't use read data that failed signature verification

Takashi Iwai (1):
      ALSA: usb-audio: Don't queue playback URBs after stop

Takashi Sakamoto (1):
      firewire: core: fix use-after-free in build_tree() error path

Tanuj Sharma (1):
      net: rose: fix OOB read in CCITT facility parsing

Tao Cui (1):
      sched_ext: Reject DSQ iterator kfuncs in tracing programs

Tariq Toukan (3):
      net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
      net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure
      net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Tejun Heo (1):
      sched_ext: Fix this_rq() assumptions in dispatch kfuncs

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: clear the entire mapping when partially unmapping

Thaison Phan (1):
      tcp: initialize ir_rmt_addr and ir_loc_addr in cookie_v6_check()

Thinh Nguyen (1):
      usb: gadget: f_tcm: Track BOT command kref

Thomas Zimmermann (1):
      drm/i915/display: fbdev: Move custom restore code to new callback

Tian Xuechen (5):
      gpio: mxc: Register syscore callbacks after the platform driver
      gpio: loongson: Fix potential use-after-free on unbind
      gpio: sifive: Unregister the GPIO chip on unbind
      gpio: xlp: Unregister the GPIO chip on unbind
      gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

Tianyi Gao (1):
      xsk: reject TX checksum requests that overflow skb->csum_start

Timur Stukan (1):
      bonding: fix missing down path on speed/duplex failure after FAIL->UP

Tony Luck (1):
      x86/resctrl: Add SNC support for Granite Rapids "D" CPU

Tuo Li (1):
      drm/panthor: Fix NULL pointer dereference in sync signal cleanup

Tvrtko Ursulin (1):
      drm/sched: Ensure stopped entity cannot be re-added to the run-queue

Tyler Baker (1):
      ASoC: qcom: x1e80100: recreate the headset jack on card rebind

Umang Pokhriyal (1):
      userfaultfd: validate the whole range before changing write protection

Umesh Nerlige Ramappa (1):
      drm/xe/guc: Reject a duplicate deregister-done G2H

Vasileios Almpanis (1):
      usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Vijendar Mukunda (1):
      ASoC: amd: ps: guard adata->sdw dereferences with NULL check in IRQ handler

Vinay Belgaumkar (1):
      drm/xe: Access GT MMIO after pcode init

Vineet Gupta (1):
      fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Vishwaroop A (1):
      spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Vlastimil Babka (1):
      tools/testing: include maple-shim.c in maple.c

Waiman Long (1):
      cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()

Weiming Shi (1):
      nvmet-tcp: reserve connect header digest and align PDUs

Wentao Liang (1):
      drm/vc4: Fix firmware reference leak in vc4_hvs_bind()

Willem de Bruijn (2):
      net: gso: cow head on tcp fraglist fallback to skb_segment
      net: gso: fall back to skb_segment when fraglist cannot satisfy checksum

William A. Kennington III (1):
      USB: cdc-acm: refuse writes after disconnect

Xiangwu Lai (1):
      scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator

Xingyuan Mo (1):
      netfilter: nft_set_rbtree: check catchall_sync return before queue_done

Xu Yang (1):
      usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data

Yao Yiqi (1):
      fbcon: Avoid cancel_delayed_work_sync() in atomic context

Yao Zi (1):
      pmdomain: rockchip: Only put clocks that have been successfully obtained

Yaohan Li (1):
      virtio_console: defer HVC polling out of the virtqueue callback

Yasuaki Torimaru (1):
      xfrm: account XFRMA_MARK in xfrm_sa_len()

Yige Jiang (1):
      virtio: Release the OF node when unregistering the device

Yingjie Wang (1):
      nvme: avoid wrapping admin_timeout and io_timeout

Yiran Qiu (1):
      netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

YuanZhe Liu (2):
      usb: storage: shuttle_usbat: set the ATA sector size at device init
      usb-storage: reject too small values in max_sectors_store()

Yunye Zhao (1):
      virtio_blk: freeze the virtqueue layout at probe time

Zack Rusin (2):
      drm/vmwgfx: validate backup buffer size in command buffer processing
      drm/vmwgfx: reserve cursor MOBs before unpinning them

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

Zhiling Zou (1):
      netfilter: xt_IDLETIMER: restrict to init_net

Zhongqiu Han (1):
      cpufreq: Skip inactive policies in cpufreq_driver_target()

Zhu Jun (2):
      tools/bootconfig: Reject short reads of configuration data
      tools/bootconfig: Report initrd append failures

Zi Yan (1):
      mm/huge_memory: prevent losing PG_waiters in __split_folio_to_order()

Zi-Hao Huang (1):
      drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Zihan Xi (1):
      ipvs: avoid stack overflow from recursive connection expiration

Zijie Zhao (1):
      ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

ozgun kultekin (1):
      smb: client: do not let the server grow a write subrequest

yong liu (1):
      scsi: target: core: Disable protection processing for zero-block transfers

zoan37 (3):
      drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys
      drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
      drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable

