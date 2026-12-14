Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264469;
	b=KK0yR9z5Nyc5a7PnRmdyhMRDEFo42qB3WhmJJAN7DSv5aTYltZRdRzwiBy2oGq5MLJYg
	 21WqdoADHPGIS0te/NmFG9MXt4xcovautOS//tjfNupOpfJIqw0IKGSr/t9OBmDGGL7FJ
	 ZrlZMaoirnRI1skSLOqFWiJW3+1g4Ct2YY6Quer/PBq7EUrNlxdfM/qyUXRfc8gjYacn6
	 XAL9vDcQipSn6BR7oczX+8nY7N7sohcTHk8ezkKv6pnEU6NGnIZmnh6x95KpGfRNg/bB6
	 QVZfShySrlAiqt/77SXNyAuFbrUaoyHaJwltUChLxcO51dNLjMaxapA4qlZ5d8dYvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z3apLXWHSg/DZ0/JWyLDrB95C5l1PnEpPqVHJIg+YZQ=;
	b=hVZ3xpmZXAcJeLgRcaJYEqe3OXxRKp5oisp2nukBBc9UrRRk2nzDKHH75anTORbyOUlx
	 RK/ScG+/pn1PaZ5+3FVbcdDOU6xtJHBuDjRBW8c0j9n3iXvXm/lRGCrdDVtV3PTAsqpBy
	 HegficvbTWCRf05UgB7YkGCTjFyfnWFoPC3/MdN5OzYoVwPEK9oaOEuU1I1mmPJHiYTRK
	 i9kdxKgtseImTA5b8EpdEf2e2o2kpS2/tMDCop/cvLqxfJjoiLakMcMcyYdMOXFdAhgOO
	 KI2wMd2Aw71WYqH4JwphdWELeGH8DQTVTjmdnTjmT2boMkyQn3BH8z9fe5jILon7eaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueD9eIcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E6B606A685;
	Mon, 14 Dec 2026 16:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueD9eIcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0436C1F01566;
	Mon, 14 Dec 2026 16:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797264468;
	bh=z3apLXWHSg/DZ0/JWyLDrB95C5l1PnEpPqVHJIg+YZQ=;
	h=From:To:Cc:Subject:Date;
	b=ueD9eIcZVUvdKnTmwQtJTfPPhEjKB5KuaQfwofsbLSQfqPAnwoUQvnNk0ciWO2yHf
	 e/T9n7AZucfpOI6Za6u8I6PzoFLeQ2PnBxb8WgheWf4Ot2Ud/lhK9IPAGy2MubIcp8
	 3po258/Jvi/gmHZzhX1hxQVegRamRq93USI+vUTE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.6.165
Date: Mon, 14 Dec 2026 16:47:05 +0100
Message-ID: <2026121406-deceiving-preppy-bd64@gregkh>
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

I'm announcing the release of the 6.6.165 kernel.

All users of the 6.6 kernel series must upgrade.

The updated 6.6.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.6.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/arch/arm64/silicon-errata.rst                            |    8 
 Documentation/devicetree/bindings/watchdog/arm,sp805.yaml              |    1 
 Documentation/filesystems/9p.rst                                       |    2 
 Documentation/networking/kcm.rst                                       |    3 
 Makefile                                                               |    2 
 arch/arm64/Kconfig                                                     |   12 
 arch/arm64/include/asm/cputype.h                                       |    4 
 arch/arm64/kernel/cpu_errata.c                                         |    8 
 arch/arm64/kvm/vgic/vgic-its.c                                         |   19 
 arch/arm64/kvm/vgic/vgic.c                                             |  156 ++--
 arch/parisc/kernel/irq.c                                               |    4 
 arch/riscv/kernel/entry.S                                              |    4 
 arch/riscv/mm/init.c                                                   |   14 
 arch/s390/kernel/cert_store.c                                          |   31 
 arch/x86/kernel/cpu/hygon.c                                            |    3 
 arch/x86/kernel/fpu/core.c                                             |   37 -
 arch/x86/kvm/lapic.c                                                   |   79 +-
 arch/x86/kvm/mmu/mmu.c                                                 |   49 +
 arch/x86/kvm/vmx/vmx.c                                                 |    5 
 arch/x86/kvm/x86.c                                                     |    2 
 arch/x86/kvm/xen.c                                                     |    7 
 arch/x86/platform/efi/efi.c                                            |   34 +
 arch/x86/platform/efi/quirks.c                                         |    1 
 block/blk-mq-sched.c                                                   |    9 
 block/genhd.c                                                          |    2 
 block/ioctl.c                                                          |    4 
 drivers/acpi/device_pm.c                                               |   73 --
 drivers/acpi/glue.c                                                    |    8 
 drivers/acpi/scan.c                                                    |   40 -
 drivers/block/virtio_blk.c                                             |  105 ++-
 drivers/block/xen-blkback/xenbus.c                                     |    9 
 drivers/char/virtio_console.c                                          |    9 
 drivers/cpufreq/cpufreq.c                                              |  146 ++--
 drivers/firmware/arm_scmi/Kconfig                                      |    2 
 drivers/firmware/efi/libstub/tpm.c                                     |    2 
 drivers/gpio/gpio-brcmstb.c                                            |    6 
 drivers/gpio/gpio-davinci.c                                            |    5 
 drivers/gpio/gpio-em.c                                                 |    4 
 drivers/gpio/gpio-grgpio.c                                             |    5 
 drivers/gpio/gpio-loongson.c                                           |    2 
 drivers/gpio/gpio-lpc18xx.c                                            |    8 
 drivers/gpio/gpio-mlxbf2.c                                             |   29 
 drivers/gpio/gpio-mvebu.c                                              |    4 
 drivers/gpio/gpio-mxc.c                                                |    4 
 drivers/gpio/gpio-mxs.c                                                |    4 
 drivers/gpio/gpio-pxa.c                                                |   26 
 drivers/gpio/gpio-regmap.c                                             |    5 
 drivers/gpio/gpio-rockchip.c                                           |    4 
 drivers/gpio/gpio-sa1100.c                                             |    2 
 drivers/gpio/gpio-sodaville.c                                          |    4 
 drivers/gpio/gpio-tb10x.c                                              |    5 
 drivers/gpio/gpio-twl4030.c                                            |    5 
 drivers/gpio/gpio-xlp.c                                                |    2 
 drivers/gpio/gpiolib.c                                                 |   41 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c                                |   11 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                                 |    6 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                                 |    1 
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c                               |   38 -
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                                  |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                                   |   58 +
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c                      |   34 -
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c                             |    3 
 drivers/gpu/drm/drm_syncobj.c                                          |   45 -
 drivers/gpu/drm/i915/display/intel_psr.c                               |   42 -
 drivers/gpu/drm/mediatek/mtk_dp.c                                      |   20 
 drivers/gpu/drm/mediatek/mtk_dsi.c                                     |    9 
 drivers/gpu/drm/mediatek/mtk_hdmi.c                                    |    2 
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h                               |    1 
 drivers/gpu/drm/scheduler/sched_main.c                                 |   10 
 drivers/gpu/drm/vc4/vc4_crtc.c                                         |   98 +-
 drivers/gpu/drm/vc4/vc4_hvs.c                                          |   12 
 drivers/gpu/drm/vc4/vc4_v3d.c                                          |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c                                    |   12 
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c                                |    8 
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c                          |   55 +
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                                    |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c                                 |    2 
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c                           |    2 
 drivers/hid/hid-logitech-hidpp.c                                       |   15 
 drivers/hwmon/dell-smm-hwmon.c                                         |    6 
 drivers/hwmon/nct6775-core.c                                           |    6 
 drivers/infiniband/hw/mlx5/main.c                                      |    3 
 drivers/input/joystick/xpad.c                                          |    4 
 drivers/input/mouse/elan_i2c_core.c                                    |    3 
 drivers/irqchip/Kconfig                                                |    2 
 drivers/irqchip/irq-gic-v3-its.c                                       |    3 
 drivers/md/dm.c                                                        |    6 
 drivers/misc/mei/hw-me-regs.h                                          |    1 
 drivers/misc/mei/pci-me.c                                              |    1 
 drivers/mtd/nand/raw/nand_samsung.c                                    |    6 
 drivers/net/bonding/bond_main.c                                        |   22 
 drivers/net/can/dev/netlink.c                                          |    4 
 drivers/net/dsa/b53/b53_common.c                                       |  186 ++++-
 drivers/net/dsa/b53/b53_priv.h                                         |    4 
 drivers/net/dsa/bcm_sf2.c                                              |    4 
 drivers/net/dsa/mv88e6xxx/chip.c                                       |    2 
 drivers/net/dsa/ocelot/felix.c                                         |   13 
 drivers/net/ethernet/adaptec/starfire.c                                |    6 
 drivers/net/ethernet/broadcom/asp2/bcmasp.c                            |    2 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                              |   21 
 drivers/net/ethernet/chelsio/inline_crypto/chtls/chtls_cm.c            |    6 
 drivers/net/ethernet/chelsio/inline_crypto/chtls/chtls_cm.h            |    2 
 drivers/net/ethernet/google/gve/gve.h                                  |    8 
 drivers/net/ethernet/google/gve/gve_main.c                             |  143 +++-
 drivers/net/ethernet/google/gve/gve_rx.c                               |    8 
 drivers/net/ethernet/google/gve/gve_rx_dqo.c                           |    4 
 drivers/net/ethernet/google/gve/gve_tx_dqo.c                           |    7 
 drivers/net/ethernet/google/gve/gve_utils.c                            |   12 
 drivers/net/ethernet/google/gve/gve_utils.h                            |    2 
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c                         |    9 
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                             |   19 
 drivers/net/ethernet/intel/ice/ice_txrx.c                              |    3 
 drivers/net/ethernet/intel/ice/ice_xsk.c                               |   28 
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c                  |    9 
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c                        |   16 
 drivers/net/ethernet/mellanox/mlx4/en_tx.c                             |   42 -
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c                      |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c                 |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c                    |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c              |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c               |   82 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c            |   42 -
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c                      |    9 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c                      |   20 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h                       |    1 
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c                        |   12 
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c                        |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                        |   75 --
 drivers/net/ethernet/mellanox/mlx5/core/esw/bridge.c                   |   21 
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c                 |   10 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h                      |   14 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c             |   42 -
 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c                   |   17 
 drivers/net/ethernet/microsoft/mana/mana_bpf.c                         |    9 
 drivers/net/ethernet/microsoft/mana/mana_en.c                          |   11 
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h                        |    3 
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c                    |    8 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                      |  183 +++--
 drivers/net/tap.c                                                      |    6 
 drivers/net/tun.c                                                      |   52 +
 drivers/net/wireguard/device.c                                         |   17 
 drivers/net/wireless/ath/ath12k/mac.c                                  |   21 
 drivers/net/xen-netback/common.h                                       |    1 
 drivers/net/xen-netback/hash.c                                         |   10 
 drivers/net/xen-netback/interface.c                                    |    3 
 drivers/net/xen-netback/netback.c                                      |   15 
 drivers/net/xen-netfront.c                                             |    3 
 drivers/nvme/host/auth.c                                               |   13 
 drivers/nvme/host/core.c                                               |    6 
 drivers/nvme/host/fc.c                                                 |    2 
 drivers/nvme/host/hwmon.c                                              |    2 
 drivers/nvme/host/nvme.h                                               |   13 
 drivers/nvme/host/pci.c                                                |    8 
 drivers/nvme/host/tcp.c                                                |   22 
 drivers/nvme/target/admin-cmd.c                                        |   33 
 drivers/nvme/target/auth.c                                             |   79 +-
 drivers/nvme/target/configfs.c                                         |   22 
 drivers/nvme/target/fc.c                                               |   15 
 drivers/nvme/target/loop.c                                             |    5 
 drivers/nvme/target/nvmet.h                                            |    2 
 drivers/nvme/target/passthru.c                                         |    5 
 drivers/nvme/target/tcp.c                                              |   15 
 drivers/pinctrl/core.c                                                 |    2 
 drivers/pinctrl/meson/pinctrl-meson8.c                                 |    6 
 drivers/pmdomain/rockchip/pm-domains.c                                 |    2 
 drivers/ptp/ptp_vclock.c                                               |    2 
 drivers/scsi/lpfc/lpfc_els.c                                           |   29 
 drivers/scsi/lpfc/lpfc_hbadisc.c                                       |   11 
 drivers/scsi/pm8001/pm8001_defs.h                                      |    1 
 drivers/scsi/pm8001/pm8001_init.c                                      |   15 
 drivers/scsi/pm8001/pm80xx_hwi.c                                       |   13 
 drivers/spi/spi-tegra210-quad.c                                        |   13 
 drivers/target/target_core_sbc.c                                       |    6 
 drivers/ufs/core/ufs-debugfs.c                                         |    8 
 drivers/ufs/core/ufs-hwmon.c                                           |   12 
 drivers/ufs/core/ufs-sysfs.c                                           |   35 -
 drivers/ufs/core/ufs_bsg.c                                             |    4 
 drivers/ufs/core/ufshcd-priv.h                                         |    5 
 drivers/ufs/core/ufshcd.c                                              |    7 
 drivers/ufs/host/ufs-mediatek.c                                        |   11 
 drivers/usb/cdns3/cdns3-imx.c                                          |    8 
 drivers/usb/class/cdc-acm.c                                            |   12 
 drivers/usb/dwc2/core.h                                                |    1 
 drivers/usb/dwc2/gadget.c                                              |   17 
 drivers/usb/dwc2/hcd.c                                                 |   15 
 drivers/usb/dwc3/dwc3-am62.c                                           |    4 
 drivers/usb/gadget/function/f_tcm.c                                    |    3 
 drivers/usb/gadget/function/u_ether.c                                  |   84 +-
 drivers/usb/gadget/legacy/inode.c                                      |    1 
 drivers/usb/gadget/udc/bdc/bdc_udc.c                                   |    3 
 drivers/usb/gadget/udc/pch_udc.c                                       |   26 
 drivers/usb/gadget/udc/snps_udc_plat.c                                 |    8 
 drivers/usb/host/oxu210hp-hcd.c                                        |   23 
 drivers/usb/isp1760/isp1760-hcd.c                                      |   11 
 drivers/usb/renesas_usbhs/mod_host.c                                   |    7 
 drivers/usb/storage/ene_ub6250.c                                       |  110 ++-
 drivers/usb/storage/onetouch.c                                         |    8 
 drivers/usb/storage/shuttle_usbat.c                                    |    4 
 drivers/usb/storage/transport.c                                        |   31 
 drivers/usb/storage/transport.h                                        |    5 
 drivers/usb/storage/unusual_ene_ub6250.h                               |    2 
 drivers/usb/typec/anx7411.c                                            |    2 
 drivers/usb/typec/class.c                                              |    2 
 drivers/usb/usbip/vhci_rx.c                                            |    1 
 drivers/usb/usbip/vudc_tx.c                                            |    2 
 drivers/vdpa/mlx5/net/mlx5_vnet.c                                      |    3 
 drivers/vdpa/vdpa_sim/vdpa_sim.c                                       |    3 
 drivers/vdpa/vdpa_user/vduse_dev.c                                     |   16 
 drivers/vhost/scsi.c                                                   |  121 +--
 drivers/vhost/vdpa.c                                                   |   40 -
 drivers/vhost/vhost.c                                                  |    5 
 drivers/video/fbdev/core/fbcon.c                                       |   41 +
 drivers/video/fbdev/core/fbcon.h                                       |    1 
 drivers/virtio/virtio_balloon.c                                        |   49 +
 drivers/virtio/virtio_ring.c                                           |    7 
 drivers/watchdog/arm_smc_wdt.c                                         |    2 
 drivers/watchdog/ebc-c384_wdt.c                                        |    1 
 drivers/watchdog/max77620_wdt.c                                        |    1 
 drivers/watchdog/meson_gxbb_wdt.c                                      |    1 
 drivers/watchdog/npcm_wdt.c                                            |   17 
 drivers/watchdog/sbsa_gwdt.c                                           |   30 
 drivers/watchdog/sp805_wdt.c                                           |   17 
 drivers/xen/events/events_base.c                                       |   11 
 drivers/xen/xen-pciback/conf_space.c                                   |   15 
 fs/9p/v9fs.h                                                           |   26 
 fs/btrfs/bio.c                                                         |    3 
 fs/btrfs/disk-io.c                                                     |   13 
 fs/btrfs/extent_io.c                                                   |   13 
 fs/btrfs/file.c                                                        |   15 
 fs/btrfs/ioctl.c                                                       |    8 
 fs/btrfs/reflink.c                                                     |   15 
 fs/btrfs/send.c                                                        |   73 ++
 fs/btrfs/transaction.c                                                 |    9 
 fs/btrfs/volumes.c                                                     |    8 
 fs/btrfs/zoned.c                                                       |   70 +-
 fs/btrfs/zoned.h                                                       |    6 
 fs/btrfs/zstd.c                                                        |   11 
 fs/ext4/file.c                                                         |    6 
 fs/fuse/file.c                                                         |    4 
 fs/fuse/virtio_fs.c                                                    |   10 
 fs/hugetlbfs/inode.c                                                   |   18 
 fs/iomap/direct-io.c                                                   |    3 
 fs/kernfs/file.c                                                       |   10 
 fs/libfs.c                                                             |    2 
 fs/nfsd/nfs4callback.c                                                 |  157 +++-
 fs/nfsd/nfs4layouts.c                                                  |    7 
 fs/nfsd/nfs4proc.c                                                     |    3 
 fs/nfsd/nfs4state.c                                                    |   20 
 fs/nfsd/state.h                                                        |    7 
 fs/ntfs3/attrib.c                                                      |    8 
 fs/ocfs2/mmap.c                                                        |   12 
 fs/ocfs2/quota_local.c                                                 |   13 
 fs/read_write.c                                                        |   10 
 fs/smb/client/cifsfs.c                                                 |    8 
 fs/smb/client/cifsglob.h                                               |    1 
 fs/smb/client/dfs.c                                                    |  164 +++-
 fs/smb/client/dfs.h                                                    |   44 -
 fs/smb/client/file.c                                                   |   29 
 fs/smb/client/misc.c                                                   |    6 
 fs/smb/client/smb2transport.c                                          |    7 
 fs/smb/client/transport.c                                              |    8 
 fs/userfaultfd.c                                                       |   23 
 include/asm-generic/tlb.h                                              |   12 
 include/linux/bpf.h                                                    |    2 
 include/linux/cpufreq.h                                                |   10 
 include/linux/efi.h                                                    |    3 
 include/linux/gpio/driver.h                                            |    5 
 include/linux/if_vlan.h                                                |    2 
 include/linux/initrd.h                                                 |    2 
 include/linux/io_uring_types.h                                         |   15 
 include/linux/ipv6.h                                                   |    1 
 include/linux/kernfs.h                                                 |    2 
 include/linux/maple_tree.h                                             |   48 -
 include/linux/mm.h                                                     |    2 
 include/linux/mroute_base.h                                            |    2 
 include/linux/ptp_clock_kernel.h                                       |    2 
 include/linux/skbuff.h                                                 |   25 
 include/linux/tcp.h                                                    |    8 
 include/linux/uio.h                                                    |    8 
 include/linux/userfaultfd_k.h                                          |    5 
 include/net/af_unix.h                                                  |    6 
 include/net/bluetooth/hci.h                                            |    2 
 include/net/bluetooth/hci_core.h                                       |    1 
 include/net/bluetooth/hci_sync.h                                       |    1 
 include/net/bluetooth/rfcomm.h                                         |    2 
 include/net/esp.h                                                      |   51 +
 include/net/gro.h                                                      |    6 
 include/net/gso.h                                                      |   33 
 include/net/inet_common.h                                              |    2 
 include/net/inet_connection_sock.h                                     |    5 
 include/net/ip_vs.h                                                    |    1 
 include/net/ipv6.h                                                     |   77 --
 include/net/mana/mana.h                                                |    5 
 include/net/sock.h                                                     |    1 
 include/net/tcp.h                                                      |   17 
 include/net/tls.h                                                      |    1 
 include/net/xfrm.h                                                     |    4 
 include/trace/events/btrfs.h                                           |    2 
 include/uapi/linux/bpf.h                                               |   10 
 init/initramfs.c                                                       |   10 
 init/main.c                                                            |    8 
 io_uring/cancel.c                                                      |    3 
 io_uring/filetable.c                                                   |    3 
 io_uring/io_uring.c                                                    |   52 -
 io_uring/net.c                                                         |   19 
 io_uring/tctx.c                                                        |   13 
 io_uring/timeout.c                                                     |   87 +-
 kernel/bpf/cgroup.c                                                    |   17 
 kernel/bpf/core.c                                                      |    8 
 kernel/bpf/hashtab.c                                                   |   64 -
 kernel/bpf/helpers.c                                                   |   26 
 kernel/bpf/inode.c                                                     |    5 
 kernel/bpf/stackmap.c                                                  |   12 
 kernel/bpf/syscall.c                                                   |   23 
 kernel/bpf/verifier.c                                                  |   47 +
 kernel/cgroup/cgroup.c                                                 |   29 
 kernel/cgroup/cpuset.c                                                 |   11 
 kernel/dma/pool.c                                                      |   11 
 kernel/dma/swiotlb.c                                                   |   15 
 kernel/events/core.c                                                   |   24 
 kernel/fork.c                                                          |   15 
 kernel/futex/requeue.c                                                 |   11 
 kernel/kprobes.c                                                       |    8 
 kernel/sched/deadline.c                                                |    2 
 kernel/trace/bpf_trace.c                                               |   74 ++
 kernel/trace/fgraph.c                                                  |   39 -
 kernel/trace/ring_buffer.c                                             |   11 
 kernel/trace/trace.h                                                   |    2 
 kernel/trace/trace_events_filter.c                                     |   24 
 kernel/trace/trace_events_hist.c                                       |   31 
 kernel/trace/trace_events_trigger.c                                    |    2 
 kernel/trace/trace_recursion_record.c                                  |    2 
 kernel/user_namespace.c                                                |    9 
 kernel/workqueue.c                                                     |   10 
 lib/bootconfig.c                                                       |   17 
 lib/iov_iter.c                                                         |    6 
 lib/maple_tree.c                                                       |   86 +-
 mm/hugetlb.c                                                           |   21 
 mm/khugepaged.c                                                        |   49 -
 mm/memfd.c                                                             |   12 
 mm/memory.c                                                            |    4 
 mm/mmap.c                                                              |   17 
 mm/mmu_gather.c                                                        |   12 
 mm/page_alloc.c                                                        |    9 
 mm/userfaultfd.c                                                       |   21 
 net/8021q/vlan_dev.c                                                   |   10 
 net/batman-adv/tvlv.c                                                  |    5 
 net/bluetooth/hci_debugfs.c                                            |   32 
 net/bluetooth/hci_event.c                                              |   33 
 net/bluetooth/hci_sync.c                                               |  336 +++++++---
 net/bluetooth/l2cap_core.c                                             |   16 
 net/bluetooth/mgmt.c                                                   |   74 +-
 net/bluetooth/mgmt_config.c                                            |    8 
 net/bluetooth/rfcomm/core.c                                            |   23 
 net/bluetooth/rfcomm/sock.c                                            |   41 -
 net/bluetooth/rfcomm/tty.c                                             |   55 -
 net/bluetooth/smp.c                                                    |   56 +
 net/bpf/test_run.c                                                     |    3 
 net/bridge/netfilter/nf_conntrack_bridge.c                             |   16 
 net/can/j1939/socket.c                                                 |    2 
 net/core/bpf_sk_storage.c                                              |    4 
 net/core/dev.c                                                         |   22 
 net/core/dev_addr_lists.c                                              |    3 
 net/core/filter.c                                                      |   30 
 net/core/gro.c                                                         |   23 
 net/core/skbuff.c                                                      |   27 
 net/core/skmsg.c                                                       |   12 
 net/core/sock.c                                                        |    9 
 net/core/sock_map.c                                                    |    4 
 net/core/sock_reuseport.c                                              |   12 
 net/ieee802154/6lowpan/reassembly.c                                    |    3 
 net/ipv4/af_inet.c                                                     |   10 
 net/ipv4/esp4.c                                                        |    9 
 net/ipv4/esp4_offload.c                                                |    1 
 net/ipv4/inet_connection_sock.c                                        |    7 
 net/ipv4/ipmr.c                                                        |  102 +--
 net/ipv4/tcp.c                                                         |   43 -
 net/ipv4/tcp_cong.c                                                    |    6 
 net/ipv4/tcp_input.c                                                   |   65 +
 net/ipv4/tcp_ipv4.c                                                    |    9 
 net/ipv4/tcp_metrics.c                                                 |    8 
 net/ipv4/tcp_minisocks.c                                               |   14 
 net/ipv4/tcp_offload.c                                                 |   10 
 net/ipv4/tcp_output.c                                                  |    6 
 net/ipv4/udp_offload.c                                                 |    6 
 net/ipv6/esp6.c                                                        |    9 
 net/ipv6/esp6_offload.c                                                |    1 
 net/ipv6/ip6_fib.c                                                     |   50 +
 net/ipv6/ip6_offload.c                                                 |   33 
 net/ipv6/ip6_output.c                                                  |   20 
 net/ipv6/ip6mr.c                                                       |   74 +-
 net/ipv6/mcast_snoop.c                                                 |    3 
 net/ipv6/route.c                                                       |   21 
 net/ipv6/tcp_ipv6.c                                                    |    9 
 net/ipv6/tcpv6_offload.c                                               |   11 
 net/ipv6/udp.c                                                         |    7 
 net/kcm/kcmsock.c                                                      |   16 
 net/key/af_key.c                                                       |    9 
 net/l2tp/l2tp_netlink.c                                                |   10 
 net/mac80211/ibss.c                                                    |   10 
 net/mac802154/main.c                                                   |    2 
 net/mptcp/options.c                                                    |   17 
 net/mptcp/protocol.c                                                   |   17 
 net/mptcp/protocol.h                                                   |    6 
 net/mptcp/subflow.c                                                    |   30 
 net/ncsi/ncsi-manage.c                                                 |    4 
 net/ncsi/ncsi-rsp.c                                                    |   12 
 net/netfilter/ipvs/ip_vs_conn.c                                        |  120 +--
 net/netfilter/ipvs/ip_vs_sync.c                                        |    2 
 net/netfilter/nf_conntrack_core.c                                      |    1 
 net/netfilter/nf_conntrack_extend.c                                    |   31 
 net/netfilter/nf_conntrack_standalone.c                                |    3 
 net/netfilter/nf_synproxy_core.c                                       |   20 
 net/netfilter/nft_set_rbtree.c                                         |    3 
 net/netfilter/nft_synproxy.c                                           |    8 
 net/netfilter/xt_IDLETIMER.c                                           |    7 
 net/openvswitch/actions.c                                              |   80 +-
 net/openvswitch/flow.c                                                 |    3 
 net/packet/af_packet.c                                                 |   26 
 net/phonet/af_phonet.c                                                 |    4 
 net/sched/act_csum.c                                                   |   10 
 net/sched/sch_fq_pie.c                                                 |    2 
 net/sched/sch_teql.c                                                   |   30 
 net/sctp/ipv6.c                                                        |    5 
 net/sctp/socket.c                                                      |    5 
 net/tipc/crypto.c                                                      |    5 
 net/tipc/link.c                                                        |   13 
 net/tipc/netlink.c                                                     |    3 
 net/tipc/socket.c                                                      |   12 
 net/tls/tls_main.c                                                     |    3 
 net/tls/tls_sw.c                                                       |   90 +-
 net/unix/garbage.c                                                     |   10 
 net/vmw_vsock/vsock_bpf.c                                              |   45 -
 net/x25/af_x25.c                                                       |    1 
 net/xdp/xdp_umem.c                                                     |   22 
 net/xfrm/xfrm_compat.c                                                 |   18 
 net/xfrm/xfrm_interface_bpf.c                                          |   19 
 net/xfrm/xfrm_interface_core.c                                         |   22 
 net/xfrm/xfrm_output.c                                                 |    5 
 net/xfrm/xfrm_policy.c                                                 |   22 
 net/xfrm/xfrm_replay.c                                                 |   14 
 net/xfrm/xfrm_state.c                                                  |    2 
 net/xfrm/xfrm_user.c                                                   |    5 
 scripts/Makefile.compiler                                              |    8 
 security/keys/trusted-keys/trusted_tee.c                               |   86 +-
 security/selinux/hooks.c                                               |    2 
 security/selinux/xfrm.c                                                |    3 
 sound/core/timer.c                                                     |   20 
 sound/pci/hda/patch_realtek.c                                          |   24 
 sound/soc/amd/yc/acp6x-mach.c                                          |    7 
 sound/soc/codecs/nau8822.c                                             |    2 
 sound/soc/codecs/tas2770.c                                             |    9 
 sound/soc/codecs/tas2770.h                                             |    5 
 sound/soc/fsl/fsl_asrc_dma.c                                           |    7 
 sound/soc/qcom/qdsp6/audioreach.c                                      |   10 
 sound/soc/rockchip/Kconfig                                             |    4 
 sound/usb/endpoint.c                                                   |    4 
 tools/bootconfig/main.c                                                |   24 
 tools/include/uapi/linux/bpf.h                                         |   10 
 tools/lib/perf/include/perf/cpumap.h                                   |    6 
 tools/perf/builtin-record.c                                            |    8 
 tools/testing/radix-tree/maple.c                                       |   47 +
 tools/testing/selftests/bpf/config                                     |    1 
 tools/testing/selftests/bpf/prog_tests/bpf_nf.c                        |    7 
 tools/testing/selftests/bpf/progs/test_bpf_nf.c                        |  108 ---
 tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc |    4 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_syntax_errors.tc   |    2 
 tools/virtio/virtio-trace/trace-agent.c                                |    2 
 tools/virtio/virtio_test.c                                             |    2 
 virt/kvm/kvm_main.c                                                    |   48 +
 virt/kvm/kvm_mm.h                                                      |    2 
 virt/kvm/pfncache.c                                                    |   12 
 472 files changed, 6017 insertions(+), 2952 deletions(-)

0xkato (1):
      ntfs3: fix OOB write in attr_wof_frame_info()

Aibing Chen (1):
      net/mlx5: fix a stack over-read in the QP debugfs

Aleksandr Loktionov (1):
      i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Alexander Duyck (1):
      net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist

Alexei Lazar (1):
      net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Alexei Starovoitov (15):
      bpf: Clamp the trace length before the skip test in stackid_init()
      bpf: Set a dst for test runs of lwt_in progs
      bpf: Don't let lwt_in progs call into IPv6 when it is disabled
      bpf: Save irq flags on the stack when freeing a list head or rb root
      bpf: Check that an extension fits the hook of its target
      bpf: Take the attach type of the target for tail calls of an extension
      bpf: Reserve cookie and ip in the trampoline for tail calls
      bpf: Check the attach type when a cgroup link gets another program
      bpf: Give syscall programs without CAP_PERFMON the base helpers only
      bpf: Limit reads of variables of the kernel
      bpf: Require CAP_PERFMON to read pinned maps with special fields
      bpf: Require CAP_PERFMON for the dump of all storages of sockets
      bpf: Fix slices behind the end of an XDP packet
      bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
      bpf, sockmap: Keep the parser and sk_data_ready in sync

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

Amaan Cheval (1):
      gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

Amir Tzin (1):
      net/mlx5: Fix left shift overflow calculating sf_bar_length

Amit Machhiwal (1):
      ring-buffer: Do not check si_mem_available() before deferred init completes

Andrea Parri (3):
      io_uring: close poll activation race when enabling rings
      io_uring/cancel: arm local work wakeups only for submitter
      iov_iter: take an unsigned long segment count in import_iovec()

Andrew Stellman (4):
      nvme-auth: validate DH value length when reusing a group
      nvme-fc: initialize result on transport failure
      tipc: free the tunnel packets when failover tunnelling stops early
      nvme-hwmon: clamp threshold input before Kelvin conversion

Andrey Misiurov (1):
      Input: elan_i2c - release firmware on the too-small error path

Andrii Tereshchenko (1):
      xfrm/compat: pass on the translated length of a socket policy

Aneesh Kumar K.V (Arm) (1):
      dma-pool: fix page leak in atomic_pool_expand() cleanup

Angel J (1):
      ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone

Antonio Quartulli (2):
      tun: complete the zerocopy buffer of packets consumed by XDP
      tun: bound the NAPI receive queue

Antonio Vázquez Blanco (1):
      mei: me: add ice lake point LP iTouch DID

Apurv Mishra (1):
      drm/amdkfd: Don't reuse a VRAM page that is still referenced

Ard Biesheuvel (2):
      x86/efi: Disregard the INITRD and MEMATTR config tables after kexec
      efi/tpm: Allocate the event log from EFI loader data again

Arina Kharlamova (1):
      selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Aristo Chen (1):
      net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Artemii Mashanov (1):
      net: mlx4_en: report the actual RX classification rule count

Arun Iyengar (1):
      net: stmmac: drop the rest of the frame when napi_build_skb() fails

Aryan Arora (1):
      mac802154: Cancel scan work synchronously during hardware teardown

Avi Weiss (1):
      block: report the correct discard alignment in sysfs

Axel Mierczuk (1):
      ipvs: skip cport 0 connections in ip_vs_conn_out_get()

Baochen Qiang (1):
      wifi: ath12k: don't advertise EHT-MCS15 to firmware unless we support it

Bartosz Golaszewski (1):
      pinctrl: provide new GPIO-to-pinctrl glue helpers

Beata Michalska (1):
      arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Benjamin Segall (1):
      perf: Fix racy update of cpc->hrtimer_interval

Bin Luo (1):
      nvmet-fc: put queue ref after FCP IOD cleanup

Björn Töpel (1):
      bpf: Use the checked TCP header length in the syncookie helpers

Blake Alexander (1):
      net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO

Brendan Jackman (1):
      mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()

Cen Zhang (7):
      xfrm: keep old state references until migration deletion completes
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC
      Bluetooth: hci_sync: Copy the LE accept list under hdev->lock
      Bluetooth: SMP: Protect link keys during LTK derivation
      Bluetooth: SMP: Protect LTK encryption with RCU
      Bluetooth: hci_sync: Fix remaining advertising instance UAFs

Cen Zhang (Microsoft Security FORGE Labs) (1):
      xfrm: hold net_device reference under RCU in bundle creation

Cen Zhang (Microsoft) (1):
      ipv6: fix fib6 walker UAF on NLM_F_REPLACE

Cheng Yongkang (2):
      usbip: clear actual_length after a failed receive
      btrfs: remove devid kobject when deleting a missing device

Chengfeng Ye (1):
      netfilter: conntrack: wait for RCU readers before freeing the hash

Chris Down (1):
      cgroup: Fix divide error on long fractions in cgroup_parse_float()

Chris Mason (12):
      io_uring/net: don't copy msg_name on a recvmsg retry
      io_uring: free the task context after a grace period
      io_uring: free the ring after a grace period
      io_uring/filetable: don't install O_PATH files
      io_uring/cancel: always walk links under timeout_lock
      io_uring/net: restore the cmsg buffer on recvmsg retry
      fork: clear p->mm when copy_process() fails
      bpf: Reject raw tracepoint links on coming modules
      net: skbuff: uncharge trimmed zerocopy frags on error
      mptcp: clear inet_opt in the child of an IPv6 listener
      mptcp: drain the queues of a listen() that fails
      mptcp: initialize drop_req in subflow_init_req()

Christian Brauner (3):
      user: don't let a chrooted task join a user namespace
      ext4: don't use the kiocb after a direct read was queued
      libfs: end offset readdir at positions past DIR_OFFSET_EOD

Christian Schmidbauer (1):
      net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets

Chuck Lever (2):
      tls: Consume empty data records in tls_sw_splice_read()
      NFSD: Retransmit callbacks after client reconnects

ChunYuZhiQiang (1):
      can: dev: can_tdc_fill_info(): don't read automatic TDCV if interface is down

Cosmin Ratiu (6):
      xfrm: replay: Fix late packet handling with ESN crypto offload
      net/mlx5e: Release IPsec root table reference on RX setup failure
      net/mlx5e: Serialize ipsec encap reservations with eswitch operations
      net/mlx5e: Fix ipsec core device access during profile changes
      net/mlx5e: Block E-Switch mode changes during IPsec policy creation
      net/mlx5e: Block E-Switch mode changes during IPsec state creation

Daniel Wade (1):
      net: af_key: fix use-after-free in dump_sp() on policy migrate

Daniele Palmas (1):
      USB: cdc-acm: add control line state quirk for Telit QCX216 modems

Dave Young (1):
      x86/efi: skip memattr table on kexec boot

Davey Hughes (1):
      drm/amd/display: Keep FreeSync flip timing across plane resets

David Carlier (2):
      tracing: Drop the synthetic event ref when clearing hist triggers
      tracing/filters: Fix glob matching on zero size string fields

David Hildenbrand (Arm) (7):
      mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE
      hugetlbfs: fix integer overflow in fallocate()
      mm/hugetlb: fix mremap() racing with page migration
      mm/mmu_gather: delay rmap removal on UP as well
      net: skbuff: limit folio refcount when splicing pages into skbs
      mm/memfd: handle GUP pins more reliably when write-sealing
      mm/mmu_gather: flush pending references early before the folio limit

David Thompson (1):
      gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

David Yang (2):
      watchdog: sp805: re-enable the clock in the restart handler
      dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding

Debarghya Kundu (1):
      gve: Fix backward stats when interface goes down or configuration is adjusted

Denis V. Lunev (1):
      virtio_balloon: factor out virtballoon_quiesce()

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dmitry Torokhov (2):
      gpiolib: fix GPIO descriptor leak in gpiod_get_array()
      gpiolib: fix fast-path cancellation in gpiod_get_array()

Dominik Maier (1):
      inet: release newly acquired port on inet_csk_listen_start() hash error

Easwar Hariharan (1):
      nvme: convert timeouts to secs_to_jiffies()

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

Elkin Cruz (1):
      phonet: fix use-after-free in can_respond()

Emily Deng (1):
      drm/amdkfd: Fix partial migrate issue

Eric Dumazet (12):
      sctp: use skb_set_transport_header_careful() in sctp_v6_err()
      ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
      net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()
      udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()
      net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
      tcp: annotate data-races around tp->rx_opt.user_mss
      ipmr, ip6mr: queue netlink route queries out of band
      tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()
      tcp: rate limit receive queue collapsing
      tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF
      net: gro: invalidate frag0 after a pull
      net: clear skb->mac_len in skb_unset_mac_header()

Fabrice Gasnier (1):
      usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary

Fan Wu (1):
      kernfs: recheck of->released after acquiring the active reference

Fang Xieyan (1):
      usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check

Fei Yu (1):
      drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

Fengnan Chang (1):
      iomap: disable I/O polling when direct I/O must wait

Filip Balluch (1):
      i40e: fix freeing of TX rings on RX allocation failure

Filipe Manana (9):
      btrfs: fix barrier usage in btrfs_record_root_in_trans()
      btrfs: tracepoints: fix wrong order when printing extent map type
      btrfs: fix fiemap merging compressed extents
      btrfs: zstd: prevent leak of workspace below maximum level
      btrfs: send: fix missing hole punching during incremental send
      btrfs: fix race between concurrent sync direct IO writes
      btrfs: zstd: fix UAF due to race between putting workspace and reclaim
      btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()
      btrfs: fix double release of space when cloning compressed inline extent

Florian Fainelli (2):
      net: dsa: b53: clear stale state when creating an ARL entry
      net: dsa: b53: fix mirror destination and source state tracking

Florian Westphal (1):
      netfilter: synproxy: fix double tsoff application in server ACK TSecr

Fredric Cover (2):
      smb: client: fix double conversion of DFS path in setup_dfs_ref()
      smb: client: convert path_consumed to mount charset units

Gal Pressman (1):
      net/mlx5: Bridge, fix bogus MDB offload errors

Geert Uytterhoeven (1):
      firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

Geliang Tang (2):
      tcp: add tcp_sock_set_maxseg
      mptcp: fix dummy mapping of overlapping segments

Greg Kroah-Hartman (2):
      Revert "USB: cdc-acm: refuse writes after disconnect"
      Linux 6.6.165

Gu Bin (2):
      tools/virtio/virtio-trace: fix swapped read/write label in path error
      tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Guangshuo Li (1):
      usb-storage: onetouch: Fix potential use-after-free on input failure

Guenter Roeck (1):
      hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126

Guixin Liu (1):
      nvmet-fc: clear the DMA address of the fod that failed mapping

Guoshuai Yang (1):
      xfrm: esp: reset outer TCP GSO metadata on espintcp input

Günther Noack (1):
      HID: logitech-hidpp: Check bounds when deleting force-feedback effects

Hannes Reinecke (1):
      nvmet: lock config semaphore when accessing DH-HMAC-CHAP key

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Haoxiang Li (1):
      drm/mediatek: dp: Unregister child devices on probe failure

Heiko Carstens (3):
      s390/cert_store: Fix return code handling in invalidate_keyring_keys()
      s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()
      s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()

Henry Martin (1):
      net: zero the tail of ha->addr when allocating address list entries

Hongyu Xie (2):
      usb-storage: add usb_stor_bulk_transfer_buf_timeout()
      usb-storage: ene_ub6250: don't let the card-type probe hang forever

Hou Tao (1):
      nvme-pci: handle the missed doorbell write due to passthrough req

Hugo Sales (1):
      drm/amd/display: Hold the VRR vblank reference only on active CRTCs

Hui Peng (1):
      can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Hungyu Lin (1):
      fuse: clear the old EOF tail before writeback-cache writes

Hyunjung Ko (1):
      l2tp: reject short IPv6 address attributes

Ian Forbes (1):
      drm/vmwgfx: Standardize use of kibibytes when logging

Ian Rogers (6):
      libperf cpumap: Add for_each_cpu() that skips the "any CPU" case
      net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
      watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
      watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Ivy Lopez (1):
      net: starfire: fix ioaddr sign-extension causing ioremap() failure

Jaewon Jung (1):
      selftests/ftrace: Add missing spaces after ! in probe syntax tests

Jaeyeong Lee (1):
      netfilter: conntrack: prevent helper extension relocation

Jakub Kicinski (1):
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
      nfsd: prepare nfsd4_cb_sequence_done() for error handling rework
      nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence_done()
      nfsd: only check RPC_SIGNALLED() when restarting rpc_task
      nfsd: prevent callback tasks running concurrently
      nfsd: move cb_need_restart flag into cb_flags
      nfsd: RCU-protect cl_cb_session to fix use-after-free on session teardown
      nfsd: clear CALLBACK_RUNNING on failed delegation recall queue

Jens Axboe (3):
      io_uring/tctx: add separate lock for list of tctx's in ctx
      io_uring: make ctx->timeout_lock a raw spinlock
      io_uring/timeout: flush timeouts outside of the timeout lock

Jerome Mohm (2):
      vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
      vsock/bpf: release sock lock while waiting for data in recvmsg

Jesse Zhang (2):
      drm/amdgpu: release the IMU firmware with the other GFX microcode
      drm/amdkfd: keep the DMA addresses of a range intact if splitting fails

Jia Jia (3):
      vduse: avoid infinite loop when no affinity CPU is online
      vhost-scsi: do not count PI bytes in the data length
      vhost-scsi: reject feature changes after endpoint

Jiaming Fan (1):
      drm/amdgpu: unwind module init on failure

Jianan Huang (1):
      blk-mq: reset queue state on scheduler teardown

Jiayi Zhang (1):
      tap: do not take consumer_lock in tap_sock_destruct()

Jiayuan Chen (6):
      tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()
      tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
      tcp: fix spurious RST when SYN_RECV race is lost
      tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
      bpf: Fix stale skb->csum in bpf_redirect_neigh()
      tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Jin Qi (1):
      net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Jingxuan Xie (1):
      af_packet: avoid waiting for TPACKET_V3 copies at retirement

Jiri Olsa (1):
      bpf: Add link_info support for uprobe multi link

Jiri Pirko (1):
      net/mlx5: Remove redundant max_sfs check and field from struct mlx5_sf_dev_table

Jiri Slaby (SUSE) (2):
      gpio: Switch to irq_domain_create_*()
      gpio: Use dev_fwnode() where applicable across drivers

Jiwoo Kim (3):
      futex: Don't check lock_ptr of an unqueued requeue-PI waiter
      xen-netback: serialise multicast filter list updates across queues
      xen-netback: reset the hash configuration when the control ring goes away

Johannes Thumshirn (4):
      btrfs: zoned: don't release active zone reservations for conventional zones
      btrfs: zoned: only change active zone counter on successful (de)activation
      btrfs: zoned: fix possible UAF in wait_eb_writebacks()
      btrfs: zoned: don't wait for ordered extents in do_zone_finish()

Jonas Gorski (1):
      net: dsa: b53: b53_arl_read{,25}(): use the entry for comparision

Josef Bacik (12):
      hugetlbfs: fix unmapping folios from private VMAs
      usbip: vudc: free the unlink item if the send fails
      mptcp: pm: don't let listeners pin their netns
      nvme-loop: delete the controller if a reset fails
      nvmet-auth: keep the old keys if the new ones fail
      usb: dwc2: wait for the TT clear in endpoint_disable
      usb: gadget: bdc: the resume callback is optional
      usb: gadget: snps_udc_plat: lock out the interrupt
      usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
      usb: isp1760: wait for the TT clear in endpoint_disable
      usb: renesas_usbhs: link URBs with interrupts disabled
      usb: typec: anx7411: zero on-stack alt mode descriptors

Jouni Högander (2):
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

Kevin Dewald (1):
      Bluetooth: MGMT: Fix discovery stuck after a failed Stop Discovery

Kirtikumar Anandrao Ramchandani (1):
      dm: Reject table setup after queue or disk teardown

Kuen-Han Tsai (2):
      usb: gadget: u_ether: Fix NULL pointer deref in debug logging
      usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Kuniyuki Iwashima (3):
      ipv6: Flush rt->from in rt6_uncached_list_flush_dev().
      af_unix: Convert unsigned long to u64 for GC.
      tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().

Kyle Mahlkuch (1):
      scsi: lpfc: Fix race conditions in ELS retry handling

Kyle Zeng (6):
      KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
      batman-adv: reject unrepresentable multicast TVLV offsets
      net: openvswitch: make transport checksums writable
      xfrm: serialize SA activation with state deletion
      net: skbuff: preserve fclone lifetime when freeing stolen heads
      net: gro: avoid parsing headers from shared fragments

Kyuwon Cho (7):
      ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
      tipc: compute the rekeying delay without wrapping
      tipc: require a NUL-terminated media name
      sctp: keep the port of a bound socket when adding an address fails
      tipc: initialize the whole connect retry delay
      xsk: keep the charged page count when pinning a umem fails
      vlan: drop the promisc/allmulti references on the real device on delete

Lad Prabhakar (1):
      net: stmmac: Advertise TX checksum offload only when supported

Lee Jones (3):
      tracing/histograms: Reject non-string fields for synthetic string fields
      watchdog: npcm: Enable clock before checking running state in probe
      watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Liam R. Howlett (Google) (2):
      maple_tree: fix rcu reader NULL dereference after the tree is emptied
      maple_tree: update internal warning and bug_on code

Linfeng Sun (1):
      vdpa: invalidate DMA mappings before releasing memory

Linus Torvalds (1):
      Make 'cc-option' work correctly for the -Wno-xyzzy pattern

Long Zhao (1):
      gpio: regmap: free the irqchip if adding the irq domain fails

Lorenzo Bianconi (4):
      net: stmmac: drop multi-buffer frames in XDP mode
      net: stmmac: fix VLAN tag stripping on short and non-linear RX frames
      net: stmmac: fix XDP RX buffer DMA sync length
      net: stmmac: set XDP metadata length on the page_pool RX path

Louis Thiery (1):
      io_uring/net: don't charge the folio offset to truesize for managed frags

Luca Leonardo Scorcia (1):
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Luiz Augusto von Dentz (4):
      Bluetooth: L2CAP: Hold incoming data until encryption key size is known
      Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()
      Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
      Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags

Luxiao Xu (1):
      netfilter: bridge: detach conntrack template on invalid IP frames

Maciej Fijalkowski (4):
      i40e: xsk: fix xsk_buff_add_frag() error handling in Rx
      ice: xsk: fix leaking Rx buffers in multi-buffer path
      ice: xsk: do not free in-flight frags on XDP_TX completion
      ice: xsk: free stashed Rx frame when cleaning the ring

Mani Tofigh (1):
      btrfs: fix bio counter and bioc leak when async checksumming fails

Marc Herrero (1):
      ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Marc Zyngier (3):
      KVM: arm64: vgic-its: Stop the VM when handling MOVALL
      irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
      KVM: arm64: vgic: Linearise AP list pruning process

Marek Szyprowski (3):
      dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE
      dma-pool: release CMA pages on atomic_pool_expand() error path
      riscv: mm: reserve the DTB before scanning reserved memory

Mark Korenberg (1):
      btrfs: zoned: don't treat a negative zone reservation as free zones

Mark Syms (1):
      xen-netfront: unregister the XDP rxq before destroying its page_pool

Martin Blumenstingl (1):
      pinctrl: meson: meson8: fix I2S pin group names

Masahiro Yamada (1):
      kbuild: refactor cc-option-yn, cc-disable-warning, rust-option-yn macros

Masami Hiramatsu (Google) (6):
      tracing/filters: Fix false success return in process_system_preds()
      bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
      bootconfig: Fix xbc_node_compose_key_after() for value nodes
      bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
      bootconfig: Free the initrd memory used by bootconfig
      kprobes: Fix double free and NULL deref in unregister_kretprobes()

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Matt Turner (1):
      parisc: Let RCU watch interrupts taken from idle

Matthieu Baerts (NGI0) (4):
      net: add __sk_net_refcnt_upgrade() with a GFP mask
      mptcp: do not use a raised snd_wnd for the send window
      mptcp: don't send a FIN before the pending data on fallback
      mptcp: use sk instead of casting msk in check_fully_established()

Maíra Canal (4):
      drm/vc4: Hold a runtime PM reference while allocating the binner BO
      drm/vc4: Drop BO usecnt before releasing the old FB
      drm/vc4: Rebuild the V3D interrupt mask on every power transition
      drm/vc4: Look up the async page flip fence before committing the flip

Mehmet Fide (1):
      wifi: mac80211: abort chanswitch when leaving an IBSS

Michael S. Tsirkin (1):
      vhost: reject used ring batches larger than the ring

Michal Dzik (1):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable

Mike Christie (2):
      vhost-scsi: Allocate T10 PI structs only when enabled
      vhost-scsi: Stop duplicating se_cmd fields

Mike Rapoport (Microsoft) (2):
      mm/vma: undo userfaultfd unmap preparation when unmapping fails
      userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Miklos Szeredi (1):
      virtiofs: fix use-after-free of fs->tag on device removal

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Moshe Shemesh (1):
      RDMA/mlx5: Skip vport context query on FW without ib_virt support

Myeonghun Pak (1):
      usb: dwc3-am62: shut down refclk on remove

Nguyen Ngoc Thang (1):
      netfilter: nft_synproxy: only handle pure SYN and ACK packets

Nguyen Thanh Nhat (1):
      ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Nickolai Zeldovich (1):
      sched/deadline: Fix this_bw on class change of a dying task

Oleg Nesterov (1):
      io_uring_poll: kill the no longer necessary barrier after poll_wait()

Omokefe Emmanuel Onanaroghene (1):
      9p: fix kernel-doc warning for enum p9_session_flags

Orgad Shaneh (1):
      net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

Paul Moses (1):
      perf record: Reject CPU indices equal to the mask size

Paulo Alcantara (3):
      smb: client: optimize referral walk on failed link targets
      smb: client: don't trust DFSREF_STORAGE_SERVER bit
      smb: client: don't write back through O_DIRECT handles

Pengcheng Yang (1):
      tcp: only release congestion control if it has been initialized

Peter Zijlstra (1):
      perf: Fix sigtrap for software events

Pin-yen Lin (2):
      gve: Fix race between stats query and queue reconfig
      gve: Fix link flap after ethtool ops

Puranjay Mohan (1):
      bpf: Drop percpu_counter from the htab element count

Qiang Han (1):
      drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions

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

Rongen Wang (1):
      ALSA: timer: Protect the slave instance flags with the timer lock

Rosen Penev (1):
      hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take

Ruoyu Wang (1):
      ntfs3: initialize err in attr_wof_frame_info

Ryan Prinz (1):
      ieee802154: 6lowpan: validate fragment offset against datagram size

Sasha Levin (3):
      Revert "drm/vc4: Rebuild the V3D interrupt mask on every power transition"
      Revert "ACPI: PM: Avoid initializing power management for absent devices"
      Revert "ACPI: scan: Stop calling acpi_bus_init_power() early"

Saurabh Sengar (1):
      workqueue: Skip redundant unbound updates during CPU bringup

Sean Christopherson (16):
      KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code
      KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE
      KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
      KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps
      KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC
      KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield
      KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel
      KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
      KVM: WARN if there are dangling MMU invalidations at VM destruction
      KVM: WARN if there are in-flight memslot updates when a VM's process exits
      KVM: Set mn_active_invalidate_count when the VM's mm is released
      KVM: Invalidate all GFN=>PFN caches when VM and/or its process is dying
      x86/fpu: Bail early from guest XFD update if XFD isn't supported
      x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if guest FPU isn't in-use
      x86/fpu: Ensure guest FPU is resident in hardware when updating actual XFD MSR
      KVM: VMX: Ensure pCPU is valid before sending IPI to deliver posted IRQ

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Sergei Kuznetsov (1):
      Input: xpad - add GameSir G7 Pro support

Sergii Ushakov (1):
      virtio-blk: clamp max_segments to virtqueue ring size

SeungJong Ha (1):
      net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Sewook Seo (1):
      xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Shance Luo (1):
      x86/CPU: Fix FPDSS on Hygon

Shao Mingyin (3):
      nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
      nvmet: validate the LBA format count of a passthrough namespace
      nvmet: zero the entire Get Log Page transfer buffer

Shardul Bankar (1):
      wireguard: device: use exit_rtnl callback instead of manual rtnl_lock in pre_exit

Shay Drory (1):
      net/mlx5e: TC, use the owner eswitch for encap neigh updates

Shivam Madlani (1):
      ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

Shuai Liu (1):
      mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Shung-Hsi Yu (1):
      Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"

Siddharth Chintamaneni (3):
      smb: client: fix busy dentry and inode on unmount from late oplock break
      smb: client: fix busy dentry on unmount from persistent handle reopen
      fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Sihyeon Park (1):
      net/ncsi: bound channel walks by a valid Channel Count

Simon Mikuda (3):
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size
      Bluetooth: hci_event: Terminate a PA sync nobody accepts

Stanley Jhu (4):
      scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
      scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
      scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors
      scsi: ufs: sysfs: Propagate runtime PM resume errors

Stefan Ghetu (1):
      ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Steven Rostedt (1):
      tracing: Fix crash on lseek of recursed_functions file in WRONLY mode

Stjepan Poljak (1):
      virtio_ring: reject a split ring size that is not a power of two again

Suyuan Wang (4):
      smb: client: fail SMB2 responses with a bad signature
      tipc: restore write readiness when a socket's group goes away
      net/x25: inherit the listening socket's security label on accept
      net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF

Takashi Iwai (1):
      ALSA: usb-audio: Don't queue playback URBs after stop

Tariq Toukan (3):
      net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
      net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure
      net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Terrence Adams (1):
      scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: clear the entire mapping when partially unmapping

Thinh Nguyen (1):
      usb: gadget: f_tcm: Track BOT command kref

Tian Xuechen (3):
      gpio: loongson: Fix potential use-after-free on unbind
      gpio: xlp: Unregister the GPIO chip on unbind
      gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

Timur Stukan (1):
      bonding: fix missing down path on speed/duplex failure after FAIL->UP

Tvrtko Ursulin (1):
      drm/sched: Ensure stopped entity cannot be re-added to the run-queue

Tyrone Wu (1):
      bpf: Fix unpopulated path_size when uprobe_multi fields unset

Umang Pokhriyal (1):
      userfaultfd: validate the whole range before changing write protection

Vasileios Almpanis (1):
      usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Vineet Gupta (1):
      fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Vishal Moola (Oracle) (1):
      mm/khugepaged: convert collapse_pte_mapped_thp() to use folios

Vishwaroop A (1):
      spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Waiman Long (1):
      cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()

Wang Haoran (1):
      net: bcmasp: avoid refcount drain on probe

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

Yingjie Wang (1):
      nvme: avoid wrapping admin_timeout and io_timeout

Yiran Qiu (1):
      netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

YuanZhe Liu (1):
      usb: storage: shuttle_usbat: set the ATA sector size at device init

Yunhui Cui (1):
      riscv: Fix SR_SUM leakage across context switches

Yunye Zhao (1):
      virtio_blk: freeze the virtqueue layout at probe time

Zack Rusin (3):
      drm/vmwgfx: validate backup buffer size in command buffer processing
      drm/vmwgfx: log MOB limits outside the manager spinlock
      drm/vmwgfx: reserve cursor MOBs before unpinning them

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

Zhiling Zou (1):
      netfilter: xt_IDLETIMER: restrict to init_net

Zhiyuan Zhang (1):
      ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails

Zhongqiu Han (1):
      cpufreq: Skip inactive policies in cpufreq_driver_target()

Zhu Jun (2):
      tools/bootconfig: Reject short reads of configuration data
      tools/bootconfig: Report initrd append failures

Zi-Hao Huang (1):
      drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Zihan Xi (1):
      ipvs: avoid stack overflow from recursive connection expiration

Zijie Zhao (1):
      ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

Zizhi Wo (1):
      block: fix BLKSECDISCARD zero-length range causing page cache invalidation

yong liu (1):
      scsi: target: core: Disable protection processing for zero-block transfers

