Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264466;
	b=Z/hB8/3+emHOtTW8llZhyxdRLWV+u250Nh+gNo438KPatvb+pOGa/OU7Fc0jsJkEbi55
	 Y/YsHl8nmbgrExXQJzT9ZiGQFD7yozid9c6LsmEU1g18pcfN5ERWLgAH5gE2p5A8VCF+l
	 UaI7Mo6DruMQv4FIfciNsW9TfeGH25t5vUhUJBRr9x7HU9++/ohQC3f1UBapbwK4p/BUj
	 AHxKr3LQai3yLfcI5gnDaiZhOz+Ey9sLYT4M3i4et1A02im/rPRBTxvul7hHvlE10Ibq6
	 Vp88Jp94iUAEXek3+D4lJC0UuB6j3a/oophbuBy81Gg1zwpyIbEi/3o2+vRngBFiPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gOQC42V5yeD5lm0r1+4hIv5pvEAUCNsk1OwmK3YMjRs=;
	b=MgfRq9E8evVNmP2b4eWgClRUZsAWwuR/slsfYRd9IpFj6AaQxmR8JwiYDTpSWT0eY2Sx
	 O7noaovOrW4AC17EhaRN/gdX5i4UzIIfBdSlvRryn26+8kqUTk8WNPszRKpmervouvb3Q
	 UJjevuwbr5ndEVnMsG3Z5iC8Vge+7LxDdzdbplyyoFiqnUEeJdD+kCVOF4FIHt1BMKFYe
	 WjDCm4onKW9OW8cK67PGmF4s4Px8JbLKEE3WumL22WqTOze9g5p/HmBfSLdPeXoGKDDfK
	 6bUmvnXW2GJQV6pfiOof9oTjqUCWeKYbMpZ1X0wU50IbP2acnmD5+8DxRJ93wV4+MRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jyOE7659;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05092606A685;
	Mon, 14 Dec 2026 16:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jyOE7659
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7491F01566;
	Mon, 14 Dec 2026 16:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797264465;
	bh=gOQC42V5yeD5lm0r1+4hIv5pvEAUCNsk1OwmK3YMjRs=;
	h=From:To:Cc:Subject:Date;
	b=jyOE7659NjkmDIng+dKYob01Ttheebswqk6wbnj1zIedhlsdr10kYNrifJ2OfC6jF
	 vZ0FIl2PVm5yJQRgzYMCSvC7w2bAiZ0z20Ur+68G5U5Y3+Tolip9XzAQAueNjaFYIZ
	 5+SfLmHtqY+BxMXCvxBv+SVcCq0dc9qHf1YOcxew=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.1.195
Date: Mon, 14 Dec 2026 16:46:59 +0100
Message-ID: <2026121400-skinhead-buddy-c6d1@gregkh>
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

I'm announcing the release of the 6.1.195 kernel.

All users of the 6.1 kernel series must upgrade.

The updated 6.1.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.1.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/arm64/silicon-errata.rst                       |   12 
 Documentation/devicetree/bindings/watchdog/arm,sp805.yaml    |    1 
 Documentation/filesystems/9p.rst                             |    2 
 Documentation/networking/kcm.rst                             |    3 
 Makefile                                                     |    2 
 arch/arm64/Kconfig                                           |   44 +
 arch/arm64/include/asm/cputype.h                             |    4 
 arch/arm64/include/asm/kexec.h                               |    2 
 arch/arm64/kernel/cpu_errata.c                               |   28 
 arch/arm64/kernel/cpufeature.c                               |    3 
 arch/arm64/kernel/machine_kexec.c                            |    7 
 arch/arm64/kernel/relocate_kernel.S                          |   11 
 arch/arm64/kernel/topology.c                                 |    3 
 arch/arm64/kernel/vmlinux.lds.S                              |    7 
 arch/arm64/kvm/vgic/vgic-its.c                               |   19 
 arch/arm64/kvm/vgic/vgic.c                                   |  156 ++--
 arch/arm64/tools/cpucaps                                     |    1 
 arch/parisc/kernel/irq.c                                     |    4 
 arch/riscv/kernel/entry.S                                    |    6 
 arch/riscv/mm/init.c                                         |   14 
 arch/x86/kernel/cpu/hygon.c                                  |    3 
 arch/x86/platform/efi/efi.c                                  |   34 +
 arch/x86/platform/efi/quirks.c                               |    1 
 block/blk-mq-sched.c                                         |    9 
 block/genhd.c                                                |    2 
 block/ioctl.c                                                |    2 
 drivers/acpi/device_pm.c                                     |   73 --
 drivers/acpi/glue.c                                          |    8 
 drivers/acpi/scan.c                                          |   40 -
 drivers/ata/libata-eh.c                                      |   14 
 drivers/ata/libata-scsi.c                                    |   79 +-
 drivers/block/ublk_drv.c                                     |   23 
 drivers/block/virtio_blk.c                                   |   81 ++
 drivers/block/xen-blkback/xenbus.c                           |    9 
 drivers/char/virtio_console.c                                |    9 
 drivers/cpufreq/cpufreq.c                                    |  200 +++---
 drivers/firmware/arm_scmi/Kconfig                            |    2 
 drivers/firmware/efi/efi.c                                   |   18 
 drivers/firmware/efi/libstub/tpm.c                           |    2 
 drivers/gpio/gpio-loongson.c                                 |    2 
 drivers/gpio/gpio-mlxbf2.c                                   |   29 
 drivers/gpio/gpio-xlp.c                                      |    2 
 drivers/gpio/gpiolib.c                                       |   45 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c                      |   10 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c                       |    6 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                       |    1 
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c                       |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c                     |   45 -
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                        |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                         |   62 +
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c            |   34 +
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c                   |    3 
 drivers/gpu/drm/drm_syncobj.c                                |   45 -
 drivers/gpu/drm/i915/display/intel_psr.c                     |   36 -
 drivers/gpu/drm/mediatek/mtk_dp.c                            |   64 +-
 drivers/gpu/drm/mediatek/mtk_dsi.c                           |    9 
 drivers/gpu/drm/mediatek/mtk_hdmi.c                          |    2 
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h                     |    1 
 drivers/gpu/drm/vc4/vc4_crtc.c                               |   87 +-
 drivers/gpu/drm/vc4/vc4_v3d.c                                |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c                      |    8 
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c                |   55 +
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                          |    7 
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                          |   62 +
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c                       |    2 
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c                 |    2 
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c                      |   18 
 drivers/hid/hid-logitech-hidpp.c                             |   15 
 drivers/hwmon/dell-smm-hwmon.c                               |    6 
 drivers/hwmon/nct6775-core.c                                 |    6 
 drivers/hwmon/pmbus/mp2975.c                                 |  201 +++---
 drivers/iio/common/inv_sensors/inv_sensors_timestamp.c       |   15 
 drivers/infiniband/hw/mlx5/main.c                            |    3 
 drivers/input/mouse/elan_i2c_core.c                          |    3 
 drivers/irqchip/Kconfig                                      |    2 
 drivers/irqchip/irq-gic-v3-its.c                             |    3 
 drivers/md/dm.c                                              |    6 
 drivers/misc/mei/hw-me-regs.h                                |    1 
 drivers/misc/mei/pci-me.c                                    |    1 
 drivers/mtd/nand/raw/nand_samsung.c                          |    6 
 drivers/net/bonding/bond_main.c                              |   63 +-
 drivers/net/can/dev/netlink.c                                |    4 
 drivers/net/dsa/b53/b53_common.c                             |  175 ++++-
 drivers/net/dsa/b53/b53_priv.h                               |    4 
 drivers/net/dsa/bcm_sf2.c                                    |    4 
 drivers/net/dsa/mv88e6xxx/chip.c                             |    2 
 drivers/net/dsa/ocelot/felix.c                               |   13 
 drivers/net/ethernet/adaptec/starfire.c                      |    6 
 drivers/net/ethernet/chelsio/inline_crypto/chtls/chtls_cm.c  |    6 
 drivers/net/ethernet/chelsio/inline_crypto/chtls/chtls_cm.h  |    2 
 drivers/net/ethernet/google/gve/gve.h                        |    8 
 drivers/net/ethernet/google/gve/gve_main.c                   |  139 +++-
 drivers/net/ethernet/google/gve/gve_rx.c                     |    4 
 drivers/net/ethernet/google/gve/gve_rx_dqo.c                 |    4 
 drivers/net/ethernet/google/gve/gve_utils.c                  |   12 
 drivers/net/ethernet/google/gve/gve_utils.h                  |    2 
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c               |    9 
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c        |    9 
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c              |   16 
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c            |    7 
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h |   21 
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c            |    9 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c            |   15 
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c              |    3 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c   |    7 
 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c         |   17 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c            |  166 +++--
 drivers/net/tap.c                                            |    6 
 drivers/net/tun.c                                            |   60 +
 drivers/net/xen-netback/common.h                             |    1 
 drivers/net/xen-netback/hash.c                               |   10 
 drivers/net/xen-netback/interface.c                          |    3 
 drivers/net/xen-netback/netback.c                            |   15 
 drivers/net/xen-netfront.c                                   |    3 
 drivers/nvme/host/auth.c                                     |   13 
 drivers/nvme/host/core.c                                     |    6 
 drivers/nvme/host/fc.c                                       |    2 
 drivers/nvme/host/hwmon.c                                    |    2 
 drivers/nvme/host/nvme.h                                     |   13 
 drivers/nvme/host/pci.c                                      |    8 
 drivers/nvme/host/tcp.c                                      |   22 
 drivers/nvme/target/admin-cmd.c                              |   33 -
 drivers/nvme/target/auth.c                                   |   79 +-
 drivers/nvme/target/configfs.c                               |   22 
 drivers/nvme/target/fc.c                                     |   15 
 drivers/nvme/target/loop.c                                   |    6 
 drivers/nvme/target/nvmet.h                                  |    2 
 drivers/nvme/target/passthru.c                               |    5 
 drivers/nvme/target/tcp.c                                    |   15 
 drivers/pinctrl/meson/pinctrl-meson8.c                       |    6 
 drivers/ptp/ptp_vclock.c                                     |    2 
 drivers/scsi/ch.c                                            |    6 
 drivers/scsi/lpfc/lpfc_els.c                                 |   29 
 drivers/scsi/lpfc/lpfc_hbadisc.c                             |   11 
 drivers/scsi/pm8001/pm8001_defs.h                            |    1 
 drivers/scsi/pm8001/pm8001_init.c                            |   15 
 drivers/scsi/pm8001/pm80xx_hwi.c                             |   15 
 drivers/spi/spi-tegra210-quad.c                              |    3 
 drivers/target/target_core_sbc.c                             |    6 
 drivers/ufs/core/ufs-debugfs.c                               |    8 
 drivers/ufs/core/ufs-hwmon.c                                 |   12 
 drivers/ufs/core/ufs-sysfs.c                                 |   35 -
 drivers/ufs/core/ufs_bsg.c                                   |    4 
 drivers/ufs/core/ufshcd-priv.h                               |    5 
 drivers/ufs/core/ufshcd.c                                    |    7 
 drivers/ufs/host/ufs-mediatek.c                              |   11 
 drivers/usb/class/cdc-acm.c                                  |   12 
 drivers/usb/dwc2/core.h                                      |    1 
 drivers/usb/dwc2/gadget.c                                    |   17 
 drivers/usb/dwc2/hcd.c                                       |   15 
 drivers/usb/dwc3/dwc3-am62.c                                 |    4 
 drivers/usb/gadget/function/f_tcm.c                          |    3 
 drivers/usb/gadget/function/u_ether.c                        |   23 
 drivers/usb/gadget/legacy/inode.c                            |    1 
 drivers/usb/gadget/udc/bdc/bdc_udc.c                         |    3 
 drivers/usb/gadget/udc/pch_udc.c                             |   26 
 drivers/usb/gadget/udc/snps_udc_plat.c                       |    8 
 drivers/usb/host/oxu210hp-hcd.c                              |   23 
 drivers/usb/host/xhci.c                                      |    4 
 drivers/usb/isp1760/isp1760-hcd.c                            |   11 
 drivers/usb/renesas_usbhs/mod_host.c                         |    7 
 drivers/usb/storage/ene_ub6250.c                             |  110 ++-
 drivers/usb/storage/onetouch.c                               |    8 
 drivers/usb/storage/shuttle_usbat.c                          |    4 
 drivers/usb/storage/transport.c                              |   31 
 drivers/usb/storage/transport.h                              |    5 
 drivers/usb/storage/unusual_ene_ub6250.h                     |    2 
 drivers/usb/usbip/vhci_rx.c                                  |    1 
 drivers/usb/usbip/vudc_tx.c                                  |    2 
 drivers/vdpa/vdpa_sim/vdpa_sim.c                             |    4 
 drivers/vhost/scsi.c                                         |    3 
 drivers/vhost/vdpa.c                                         |   87 ++
 drivers/vhost/vhost.c                                        |    5 
 drivers/video/fbdev/core/fbcon.c                             |   41 +
 drivers/video/fbdev/core/fbcon.h                             |    1 
 drivers/virtio/virtio_balloon.c                              |   49 +
 drivers/virtio/virtio_ring.c                                 |    7 
 drivers/watchdog/arm_smc_wdt.c                               |    2 
 drivers/watchdog/ebc-c384_wdt.c                              |    1 
 drivers/watchdog/max77620_wdt.c                              |    1 
 drivers/watchdog/meson_gxbb_wdt.c                            |    1 
 drivers/watchdog/npcm_wdt.c                                  |   17 
 drivers/watchdog/sbsa_gwdt.c                                 |   30 
 drivers/watchdog/sp805_wdt.c                                 |   17 
 drivers/xen/efi.c                                            |   61 +
 drivers/xen/events/events_base.c                             |   11 
 drivers/xen/xen-pciback/conf_space.c                         |   15 
 fs/9p/v9fs.h                                                 |   22 
 fs/9p/vfs_inode.c                                            |   11 
 fs/9p/vfs_inode_dotl.c                                       |   31 
 fs/btrfs/disk-io.c                                           |   13 
 fs/btrfs/extent_io.c                                         |    5 
 fs/btrfs/file.c                                              |   22 
 fs/btrfs/ioctl.c                                             |    8 
 fs/btrfs/reflink.c                                           |   15 
 fs/btrfs/send.c                                              |   76 ++
 fs/btrfs/transaction.c                                       |    9 
 fs/btrfs/volumes.c                                           |    8 
 fs/btrfs/zoned.c                                             |   16 
 fs/btrfs/zstd.c                                              |   11 
 fs/ext4/file.c                                               |    6 
 fs/fuse/file.c                                               |    4 
 fs/fuse/virtio_fs.c                                          |   10 
 fs/hugetlbfs/inode.c                                         |    8 
 fs/kernfs/file.c                                             |   10 
 fs/nfsd/nfs4callback.c                                       |  157 +++-
 fs/nfsd/nfs4layouts.c                                        |    7 
 fs/nfsd/nfs4proc.c                                           |    3 
 fs/nfsd/nfs4state.c                                          |   20 
 fs/nfsd/state.h                                              |    7 
 fs/ntfs3/attrib.c                                            |    8 
 fs/ocfs2/mmap.c                                              |   12 
 fs/ocfs2/quota_local.c                                       |   13 
 fs/overlayfs/overlayfs.h                                     |    1 
 fs/overlayfs/super.c                                         |   18 
 fs/overlayfs/util.c                                          |   12 
 fs/read_write.c                                              |   10 
 fs/smb/client/cifs_dfs_ref.c                                 |    2 
 fs/smb/client/cifsacl.c                                      |    6 
 fs/smb/client/cifsfs.c                                       |    8 
 fs/smb/client/cifsglob.h                                     |    1 
 fs/smb/client/connect.c                                      |    5 
 fs/smb/client/dfs_cache.c                                    |   22 
 fs/smb/client/dfs_cache.h                                    |    3 
 fs/smb/client/file.c                                         |   96 ++-
 fs/smb/client/misc.c                                         |    6 
 fs/smb/client/smb2transport.c                                |    7 
 fs/smb/client/transport.c                                    |    8 
 fs/userfaultfd.c                                             |    3 
 include/asm-generic/tlb.h                                    |    6 
 include/linux/cpufreq.h                                      |    6 
 include/linux/efi.h                                          |   14 
 include/linux/if_vlan.h                                      |    2 
 include/linux/iio/common/inv_sensors_timestamp.h             |    3 
 include/linux/initrd.h                                       |    2 
 include/linux/io_uring_types.h                               |   15 
 include/linux/kernfs.h                                       |    2 
 include/linux/key.h                                          |    4 
 include/linux/mm.h                                           |    2 
 include/linux/mroute_base.h                                  |    2 
 include/linux/ptp_clock_kernel.h                             |    2 
 include/linux/skbuff.h                                       |    1 
 include/linux/tcp.h                                          |    9 
 include/linux/uio.h                                          |    8 
 include/net/af_unix.h                                        |    6 
 include/net/bluetooth/hci_core.h                             |    9 
 include/net/bluetooth/hci_sync.h                             |    1 
 include/net/bluetooth/l2cap.h                                |    5 
 include/net/bluetooth/rfcomm.h                               |    2 
 include/net/esp.h                                            |   51 +
 include/net/gro.h                                            |    6 
 include/net/inet_common.h                                    |    2 
 include/net/inet_connection_sock.h                           |    5 
 include/net/ip_vs.h                                          |    1 
 include/net/tcp.h                                            |   17 
 include/net/tls.h                                            |    1 
 include/net/xfrm.h                                           |    2 
 include/trace/events/btrfs.h                                 |    2 
 init/initramfs.c                                             |   10 
 init/main.c                                                  |    8 
 io_uring/cancel.c                                            |    3 
 io_uring/filetable.c                                         |    3 
 io_uring/io-wq.c                                             |   36 -
 io_uring/io_uring.c                                          |   37 -
 io_uring/net.c                                               |   12 
 io_uring/tctx.c                                              |   13 
 io_uring/timeout.c                                           |   83 +-
 kernel/bpf/cgroup.c                                          |   48 +
 kernel/bpf/core.c                                            |    8 
 kernel/bpf/helpers.c                                         |    8 
 kernel/bpf/inode.c                                           |    5 
 kernel/bpf/stackmap.c                                        |   12 
 kernel/bpf/syscall.c                                         |   35 +
 kernel/bpf/verifier.c                                        |   47 +
 kernel/cgroup/cgroup.c                                       |   29 
 kernel/cgroup/cpuset.c                                       |   11 
 kernel/dma/pool.c                                            |   13 
 kernel/dma/swiotlb.c                                         |   16 
 kernel/events/core.c                                         |   31 
 kernel/fork.c                                                |   15 
 kernel/futex/requeue.c                                       |   11 
 kernel/kprobes.c                                             |    8 
 kernel/sched/deadline.c                                      |    2 
 kernel/trace/bpf_trace.c                                     |    4 
 kernel/trace/fgraph.c                                        |   39 -
 kernel/trace/ring_buffer.c                                   |   11 
 kernel/trace/trace.h                                         |    2 
 kernel/trace/trace_events_filter.c                           |  152 +++-
 kernel/trace/trace_events_hist.c                             |   31 
 kernel/trace/trace_events_trigger.c                          |    2 
 kernel/trace/trace_events_user.c                             |    7 
 kernel/trace/trace_recursion_record.c                        |    2 
 kernel/user_namespace.c                                      |    9 
 lib/bootconfig.c                                             |   17 
 lib/iov_iter.c                                               |    6 
 mm/khugepaged.c                                              |    6 
 mm/memfd.c                                                   |   12 
 mm/memory.c                                                  |    4 
 mm/migrate.c                                                 |    9 
 mm/mmu_gather.c                                              |   10 
 mm/mmzone.c                                                  |    9 
 mm/page_alloc.c                                              |    8 
 net/8021q/vlan_dev.c                                         |   10 
 net/bluetooth/hci_core.c                                     |   82 ++
 net/bluetooth/hci_debugfs.c                                  |   32 -
 net/bluetooth/hci_event.c                                    |   42 +
 net/bluetooth/hci_sync.c                                     |  346 ++++++++---
 net/bluetooth/l2cap_core.c                                   |   41 -
 net/bluetooth/mgmt.c                                         |   57 +
 net/bluetooth/mgmt_config.c                                  |    8 
 net/bluetooth/rfcomm/core.c                                  |   23 
 net/bluetooth/rfcomm/sock.c                                  |   41 -
 net/bluetooth/rfcomm/tty.c                                   |   55 +
 net/bluetooth/smp.c                                          |   67 +-
 net/bpf/test_run.c                                           |    3 
 net/can/j1939/socket.c                                       |    2 
 net/core/bpf_sk_storage.c                                    |    4 
 net/core/dev.c                                               |   16 
 net/core/dev_addr_lists.c                                    |    3 
 net/core/filter.c                                            |   20 
 net/core/gro.c                                               |   24 
 net/core/skbuff.c                                            |   15 
 net/core/skmsg.c                                             |   12 
 net/core/sock_map.c                                          |    4 
 net/core/sock_reuseport.c                                    |   12 
 net/ieee802154/6lowpan/reassembly.c                          |    3 
 net/ipv4/af_inet.c                                           |   10 
 net/ipv4/esp4.c                                              |    9 
 net/ipv4/esp4_offload.c                                      |    1 
 net/ipv4/inet_connection_sock.c                              |    7 
 net/ipv4/ip_fragment.c                                       |    2 
 net/ipv4/ipmr.c                                              |  102 +--
 net/ipv4/tcp.c                                               |   80 +-
 net/ipv4/tcp_cong.c                                          |    6 
 net/ipv4/tcp_fastopen.c                                      |    2 
 net/ipv4/tcp_input.c                                         |   20 
 net/ipv4/tcp_ipv4.c                                          |   11 
 net/ipv4/tcp_metrics.c                                       |    8 
 net/ipv4/tcp_minisocks.c                                     |   14 
 net/ipv4/tcp_offload.c                                       |    5 
 net/ipv4/tcp_output.c                                        |    6 
 net/ipv4/tcp_timer.c                                         |   46 -
 net/ipv4/udp_offload.c                                       |    1 
 net/ipv6/esp6.c                                              |    9 
 net/ipv6/esp6_offload.c                                      |    1 
 net/ipv6/ip6_fib.c                                           |   50 +
 net/ipv6/ip6mr.c                                             |   74 +-
 net/ipv6/mcast_snoop.c                                       |    2 
 net/ipv6/route.c                                             |   23 
 net/ipv6/tcp_ipv6.c                                          |   11 
 net/ipv6/tcpv6_offload.c                                     |    5 
 net/ipv6/udp.c                                               |    8 
 net/kcm/kcmsock.c                                            |   16 
 net/key/af_key.c                                             |    9 
 net/l2tp/l2tp_netlink.c                                      |   10 
 net/mac80211/ibss.c                                          |   10 
 net/mac80211/link.c                                          |    2 
 net/mptcp/options.c                                          |   11 
 net/mptcp/protocol.c                                         |   11 
 net/mptcp/protocol.h                                         |    6 
 net/mptcp/subflow.c                                          |    3 
 net/ncsi/ncsi-manage.c                                       |    4 
 net/ncsi/ncsi-rsp.c                                          |   12 
 net/netfilter/ipvs/ip_vs_conn.c                              |  111 ++-
 net/netfilter/ipvs/ip_vs_sync.c                              |    2 
 net/netfilter/nf_conntrack_core.c                            |    1 
 net/netfilter/nf_conntrack_extend.c                          |   31 
 net/netfilter/nf_conntrack_standalone.c                      |    3 
 net/netfilter/nf_synproxy_core.c                             |   20 
 net/netfilter/nft_synproxy.c                                 |    8 
 net/netfilter/xt_IDLETIMER.c                                 |    7 
 net/openvswitch/actions.c                                    |   80 +-
 net/openvswitch/flow.c                                       |    4 
 net/packet/af_packet.c                                       |   39 -
 net/phonet/af_phonet.c                                       |    4 
 net/sched/act_csum.c                                         |   10 
 net/sched/sch_fq_pie.c                                       |    2 
 net/sched/sch_teql.c                                         |   30 
 net/sctp/ipv6.c                                              |    6 
 net/sctp/socket.c                                            |    5 
 net/smc/af_smc.c                                             |   21 
 net/smc/smc.h                                                |    1 
 net/smc/smc_close.c                                          |   14 
 net/smc/smc_core.c                                           |   82 +-
 net/smc/smc_core.h                                           |    6 
 net/smc/smc_diag.c                                           |   12 
 net/tipc/crypto.c                                            |    5 
 net/tipc/link.c                                              |   13 
 net/tipc/netlink.c                                           |    3 
 net/tipc/socket.c                                            |   12 
 net/tls/tls_main.c                                           |    3 
 net/tls/tls_sw.c                                             |   90 ++
 net/unix/garbage.c                                           |   10 
 net/wireless/util.c                                          |    2 
 net/x25/af_x25.c                                             |    1 
 net/xdp/xdp_umem.c                                           |   22 
 net/xfrm/xfrm_compat.c                                       |   18 
 net/xfrm/xfrm_policy.c                                       |   22 
 net/xfrm/xfrm_replay.c                                       |   14 
 net/xfrm/xfrm_state.c                                        |    2 
 net/xfrm/xfrm_user.c                                         |    5 
 scripts/Makefile.compiler                                    |    8 
 security/keys/trusted-keys/trusted_tee.c                     |   86 ++
 security/selinux/hooks.c                                     |    4 
 sound/core/timer.c                                           |   28 
 sound/pci/hda/patch_realtek.c                                |   24 
 sound/soc/amd/yc/acp6x-mach.c                                |    7 
 sound/soc/codecs/nau8822.c                                   |    2 
 sound/soc/codecs/tas2770.c                                   |    9 
 sound/soc/codecs/tas2770.h                                   |   10 
 sound/soc/fsl/fsl_asrc_dma.c                                 |   27 
 sound/soc/qcom/qdsp6/audioreach.c                            |   10 
 sound/soc/rockchip/Kconfig                                   |    4 
 sound/soc/soc-core.c                                         |   16 
 sound/usb/endpoint.c                                         |    4 
 tools/bootconfig/main.c                                      |   24 
 tools/lib/perf/include/perf/cpumap.h                         |    6 
 tools/perf/builtin-record.c                                  |    8 
 tools/testing/selftests/bpf/config                           |    1 
 tools/testing/selftests/bpf/prog_tests/bpf_nf.c              |    7 
 tools/testing/selftests/bpf/progs/test_bpf_nf.c              |  108 ---
 tools/virtio/virtio-trace/trace-agent.c                      |    2 
 tools/virtio/virtio_test.c                                   |    2 
 423 files changed, 5705 insertions(+), 2466 deletions(-)

0xkato (1):
      ntfs3: fix OOB write in attr_wof_frame_info()

Aibing Chen (1):
      net/mlx5: fix a stack over-read in the QP debugfs

Akhil Arul (1):
      Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained

Aldo Ariel Panzardo (1):
      drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

Aleksandr Loktionov (1):
      i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Alexander Duyck (1):
      net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist

Alexei Lazar (1):
      net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Alexei Starovoitov (13):
      bpf: Clamp the trace length before the skip test in stackid_init()
      bpf: Set a dst for test runs of lwt_in progs
      bpf: Don't let lwt_in progs call into IPv6 when it is disabled
      bpf: Check that an extension fits the hook of its target
      bpf: Take the attach type of the target for tail calls of an extension
      bpf: Reserve cookie and ip in the trampoline for tail calls
      bpf: Check the attach type when a cgroup link gets another program
      bpf: Give syscall programs without CAP_PERFMON the base helpers only
      bpf: Limit reads of variables of the kernel
      bpf: Require CAP_PERFMON to read pinned maps with special fields
      bpf: Require CAP_PERFMON for the dump of all storages of sockets
      bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
      bpf, sockmap: Keep the parser and sk_data_ready in sync

Amaan Cheval (1):
      gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

Amir Tzin (1):
      net/mlx5: Fix left shift overflow calculating sf_bar_length

Amit Machhiwal (1):
      ring-buffer: Do not check si_mem_available() before deferred init completes

Andrea Parri (1):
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

AngeloGioacchino Del Regno (2):
      drm/mediatek: dp: Use devm variant of drm_bridge_add()
      drm/mediatek: dp: Add .wait_hpd_asserted() for AUX bus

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

Aristo Chen (1):
      net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Artemii Mashanov (1):
      net: mlx4_en: report the actual RX classification rule count

Arun Iyengar (1):
      net: stmmac: drop the rest of the frame when napi_build_skb() fails

Avi Weiss (1):
      block: report the correct discard alignment in sysfs

Axel Mierczuk (1):
      ipvs: skip cport 0 connections in ip_vs_conn_out_get()

Beata Michalska (2):
      arm64: errata: Add Cortex-A715/A720 AMU core counter workaround
      arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Ben Cressey (1):
      arm64: kexec: use a typed entry to fix kCFI oops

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

Changyul Lee (1):
      scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Cheng Yongkang (2):
      usbip: clear actual_length after a failed receive
      btrfs: remove devid kobject when deleting a missing device

Chengfeng Ye (1):
      netfilter: conntrack: wait for RCU readers before freeing the hash

Chris Down (1):
      cgroup: Fix divide error on long fractions in cgroup_parse_float()

Chris Mason (14):
      io_uring/net: don't copy msg_name on a recvmsg retry
      io_uring: free the task context after a grace period
      io_uring: free the ring after a grace period
      io_uring/filetable: don't install O_PATH files
      io_uring/cancel: always walk links under timeout_lock
      io_uring/net: restore the cmsg buffer on recvmsg retry
      fork: clear p->mm when copy_process() fails
      bpf: Reject raw tracepoint links on coming modules
      bpf: Require prog fd or capability for cgroup detach
      bpf, cgroup: Keep the skb network offset signed
      net: skbuff: uncharge trimmed zerocopy frags on error
      tcp: Drop any segments if DEFER_CONNECT is set.
      mptcp: clear inet_opt in the child of an IPv6 listener
      mptcp: initialize drop_req in subflow_init_req()

Christian Brauner (2):
      user: don't let a chrooted task join a user namespace
      ext4: don't use the kiocb after a direct read was queued

Christoph Hellwig (1):
      dma-pool: remove a __maybe_unused label in atomic_pool_expand

Chuck Lever (2):
      tls: Consume empty data records in tls_sw_splice_read()
      NFSD: Retransmit callbacks after client reconnects

ChunYuZhiQiang (1):
      can: dev: can_tdc_fill_info(): don't read automatic TDCV if interface is down

Cosmin Ratiu (1):
      xfrm: replay: Fix late packet handling with ESN crypto offload

Daniel Wade (1):
      net: af_key: fix use-after-free in dump_sp() on policy migrate

Daniele Palmas (1):
      USB: cdc-acm: add control line state quirk for Telit QCX216 modems

Dave Young (1):
      x86/efi: skip memattr table on kexec boot

Davey Hughes (1):
      drm/amd/display: Keep FreeSync flip timing across plane resets

David Carlier (3):
      tracing/user_events: Don't free an event that a dynamic event still references
      tracing: Drop the synthetic event ref when clearing hist triggers
      tracing/filters: Fix glob matching on zero size string fields

David Hildenbrand (Arm) (4):
      mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE
      hugetlbfs: fix integer overflow in fallocate()
      mm/memfd: handle GUP pins more reliably when write-sealing
      mm/mmu_gather: flush pending references early before the folio limit

David Thompson (1):
      gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

David Yang (2):
      watchdog: sp805: re-enable the clock in the restart handler
      dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding

Debarghya Kundu (1):
      gve: Fix backward stats when interface goes down or configuration is adjusted

Demi Marie Obenour (2):
      efi: xen: Implement memory descriptor lookup based on hypercall
      efi: Apply allowlist to EFI configuration tables when running under Xen

Denis V. Lunev (2):
      virtio_balloon: factor out virtballoon_quiesce()
      ovl: release the upperdir/workdir in-use locks before the umount sync

Dmitry Baryshkov (2):
      drm/bridge: lt9611uxc: read the flash back in read mode
      drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dmitry Torokhov (2):
      gpiolib: fix GPIO descriptor leak in gpiod_get_array()
      gpiolib: fix fast-path cancellation in gpiod_get_array()

Dominik Maier (1):
      inet: release newly acquired port on inet_csk_listen_start() hash error

Douglas Anderson (1):
      drm/mediatek: dp: drm_err => dev_err in HPD path to avoid NULL ptr

Elkin Cruz (1):
      phonet: fix use-after-free in can_respond()

Eric Dumazet (13):
      net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
      tcp: set TCP_SYNCNT locklessly
      tcp: set TCP_USER_TIMEOUT locklessly
      tcp: annotate data-races around tp->rx_opt.user_mss
      ipmr, ip6mr: queue netlink route queries out of band
      tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()
      tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF
      net: clear skb->mac_len in skb_unset_mac_header()
      net: gro: invalidate frag0 after a pull
      ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
      sctp: use skb_set_transport_header_careful() in sctp_v6_err()
      udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()
      net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()

Fabrice Gasnier (1):
      usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary

Fan Wu (1):
      kernfs: recheck of->released after acquiring the active reference

Fang Xieyan (1):
      usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check

Fei Yu (1):
      drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

Felix Radensky (1):
      hwmon: (pmbus/mp2975) Get vout fault limits dynamically

Filip Balluch (1):
      i40e: fix freeing of TX rings on RX allocation failure

Filipe Manana (10):
      btrfs: fix barrier usage in btrfs_record_root_in_trans()
      btrfs: tracepoints: fix wrong order when printing extent map type
      btrfs: fix fiemap merging compressed extents
      btrfs: zstd: prevent leak of workspace below maximum level
      btrfs: send: fix missing hole punching during incremental send
      btrfs: fix race between concurrent sync direct IO writes
      btrfs: zstd: fix UAF due to race between putting workspace and reclaim
      btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()
      btrfs: fix double release of space when cloning compressed inline extent
      btrfs: abort transaction on failure to update inode after hole punching

Florian Fainelli (2):
      net: dsa: b53: clear stale state when creating an ARL entry
      net: dsa: b53: fix mirror destination and source state tracking

Florian Westphal (1):
      netfilter: synproxy: fix double tsoff application in server ACK TSecr

Fredric Cover (2):
      smb: client: fix out-of-bounds read in dfs_parse_target_referral()
      smb: client: fix double conversion of DFS path in setup_dfs_ref()

Geert Uytterhoeven (1):
      firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

Geliang Tang (1):
      tcp: add tcp_sock_set_maxseg

Greg Kroah-Hartman (2):
      Revert "USB: cdc-acm: refuse writes after disconnect"
      Linux 6.1.195

Gregory Price (Meta) (1):
      mm/mmzone: read each zoneref slot once when filtering by nodemask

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

Jaeyeong Lee (1):
      netfilter: conntrack: prevent helper extension relocation

Jakub Kicinski (1):
      tls: Break the connection after a burst of empty data records

Jamal Hadi Salim (1):
      net/sched: sch_teql: unshare the header before writing and fix retry strip

James Calligeros (1):
      ASoC: tas2770: Configure transmit clock edge when setting DAI format

James Hilliard (2):
      ptp: vclock: preserve missing hardware timestamps
      net: stmmac: take ownership of saved RX state at poll entry

Jan Glauber (1):
      mm: fix shmem THP counters on migration

Jan Schär (1):
      gpiolib: fix inverted trace values in gpiod_get_array_value()

Jarkko Sakkinen (2):
      KEYS: trusted: TEE: Synchronize session lifetime
      KEYS: Expand key->{datalen,quotalen} to unsigned int

Jean-Baptiste Maneyrol (1):
      iio: inv_sensors: prevent timestamps going back in time in transitions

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

Jesse Zhang (2):
      drm/amdgpu: release the IMU firmware with the other GFX microcode
      drm/amdkfd: keep the DMA addresses of a range intact if splitting fails

Jia Jia (1):
      vhost-scsi: do not count PI bytes in the data length

Jiaming Fan (1):
      drm/amdgpu: unwind module init on failure

Jianan Huang (1):
      blk-mq: reset queue state on scheduler teardown

Jiayi Zhang (1):
      tap: do not take consumer_lock in tap_sock_destruct()

Jiayuan Chen (7):
      tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()
      tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
      tcp: fix spurious RST when SYN_RECV race is lost
      tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
      bpf: Fix stale skb->csum in bpf_redirect_neigh()
      ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
      tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Jin Qi (1):
      net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Jingxuan Xie (1):
      af_packet: avoid waiting for TPACKET_V3 copies at retirement

Jiri Pirko (1):
      net/mlx5: Remove redundant max_sfs check and field from struct mlx5_sf_dev_table

Jiwoo Kim (3):
      futex: Don't check lock_ptr of an unqueued requeue-PI waiter
      xen-netback: serialise multicast filter list updates across queues
      xen-netback: reset the hash configuration when the control ring goes away

Johannes Thumshirn (2):
      btrfs: zoned: fix possible UAF in wait_eb_writebacks()
      btrfs: zoned: don't wait for ordered extents in do_zone_finish()

Jonas Gorski (1):
      net: dsa: b53: move writing ARL entries into their own functions

Josef Bacik (9):
      usbip: vudc: free the unlink item if the send fails
      nvmet-auth: keep the old keys if the new ones fail
      nvme-loop: delete the controller if a reset fails
      usb: dwc2: wait for the TT clear in endpoint_disable
      usb: gadget: bdc: the resume callback is optional
      usb: gadget: snps_udc_plat: lock out the interrupt
      usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
      usb: isp1760: wait for the TT clear in endpoint_disable
      usb: renesas_usbhs: link URBs with interrupts disabled

Jouni Högander (2):
      drm/i915/psr: Re-arm PSR after flush
      drm/i915/psr: Clear CFF state on flip flush

Juan Agustin Niccolini (1):
      tls: set the copy cursor before cloning plaintext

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

Kuen-Han Tsai (1):
      usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Kuniyuki Iwashima (3):
      ipv6: Flush rt->from in rt6_uncached_list_flush_dev().
      af_unix: Convert unsigned long to u64 for GC.
      tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().

Kyle Mahlkuch (1):
      scsi: lpfc: Fix race conditions in ELS retry handling

Kyle Zeng (4):
      tracing/filters: Treat zero-length dynamic strings as empty
      net: openvswitch: make transport checksums writable
      xfrm: serialize SA activation with state deletion
      net: skbuff: preserve fclone lifetime when freeing stolen heads

Kyuwon Cho (6):
      tipc: compute the rekeying delay without wrapping
      tipc: require a NUL-terminated media name
      sctp: keep the port of a bound socket when adding an address fails
      tipc: initialize the whole connect retry delay
      xsk: keep the charged page count when pinning a umem fails
      vlan: drop the promisc/allmulti references on the real device on delete

Lee Jones (3):
      tracing/histograms: Reject non-string fields for synthetic string fields
      watchdog: npcm: Enable clock before checking running state in probe
      watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Linfeng Sun (3):
      vdpa: invalidate DMA mappings before releasing memory
      vhost-vdpa: initialize state before publishing cdev
      vdpa_sim: serialize IOTLB updates with dataplane access

Linus Torvalds (1):
      Make 'cc-option' work correctly for the -Wno-xyzzy pattern

Lorenzo Bianconi (3):
      net: stmmac: drop multi-buffer frames in XDP mode
      net: stmmac: fix VLAN tag stripping on short and non-linear RX frames
      net: stmmac: fix XDP RX buffer DMA sync length

Luca Leonardo Scorcia (1):
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Luiz Augusto von Dentz (4):
      Bluetooth: SMP: Serialize link key updates from smp_notify_keys()
      Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
      Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags
      Bluetooth: L2CAP: Hold incoming data until encryption key size is known

Mahanta Jambigi (2):
      net/smc: fix lgr/lnk lifetime vs diag reader race
      net/smc: fix link group ownership in handshake abort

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
      ublk: publish a new device by its id only once it is set up

Mark Rutland (1):
      arm64: avoid executing padding bytes during kexec / hibernation

Mark Syms (1):
      xen-netfront: unregister the XDP rxq before destroying its page_pool

Martin Blumenstingl (1):
      pinctrl: meson: meson8: fix I2S pin group names

Martin Krastev (1):
      drm/vmwgfx: Fix frame-size warning in vmw_mksstat_add_ioctl

Masahiro Yamada (1):
      kbuild: refactor cc-option-yn, cc-disable-warning, rust-option-yn macros

Masami Hiramatsu (Google) (7):
      tracing/filters: Fix false success return in process_system_preds()
      tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings
      bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()
      bootconfig: Fix xbc_node_compose_key_after() for value nodes
      bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
      bootconfig: Free the initrd memory used by bootconfig
      kprobes: Fix double free and NULL deref in unregister_kretprobes()

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Matt Turner (1):
      parisc: Let RCU watch interrupts taken from idle

Matthieu Baerts (NGI0) (2):
      mptcp: do not use a raised snd_wnd for the send window
      mptcp: don't send a FIN before the pending data on fallback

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

Mike Rapoport (Microsoft) (1):
      userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Mikhail Malyshev (1):
      io_uring/io-wq: apply the current cpuset to new workers

Miklos Szeredi (1):
      virtiofs: fix use-after-free of fs->tag on device removal

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Moshe Shemesh (1):
      RDMA/mlx5: Skip vport context query on FW without ib_virt support

Myeonghun Pak (1):
      usb: dwc3-am62: shut down refclk on remove

Nguyen Ngoc Thang (2):
      netfilter: nft_synproxy: only handle pure SYN and ACK packets
      Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

Nguyen Thanh Nhat (1):
      ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Nickolai Zeldovich (1):
      sched/deadline: Fix this_bw on class change of a dying task

Niklas Cassel (4):
      ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
      ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
      ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages
      ata: libata-scsi: pass the whole mode page to the MODE SELECT handlers

Omokefe Emmanuel Onanaroghene (1):
      9p: fix kernel-doc warning for enum p9_session_flags

Paul Moses (1):
      perf record: Reject CPU indices equal to the mask size

Paulo Alcantara (2):
      smb: client: don't block dying tasks waiting for writeback on fsync
      smb: client: don't write back through O_DIRECT handles

Pengcheng Yang (1):
      tcp: only release congestion control if it has been initialized

Peter Zijlstra (1):
      perf: Fix sigtrap for software events

Pin-yen Lin (2):
      gve: Fix race between stats query and queue reconfig
      gve: Fix link flap after ethtool ops

Qiang Han (1):
      drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Qiliang Yuan (1):
      ipv6: reject released nexthop object routes in ip6_dst_check()

Qingfang Deng (1):
      tcp: initialize send sequence numbers before deferring TFO

Qiqi Liu (1):
      mm/page_alloc: apply per-task GFP context in bulk allocator

Qu Wenruo (2):
      btrfs: fix anon_dev leak when snapshot creation races with a root read
      btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST

Quanye Yang (1):
      mptcp: push pending data after a sendmsg copy fault

Rafael Alejandro Diaz Cruz (1):
      USB: gadget: Fix UAF in gadgetfs_fill_super()

Rafael J. Wysocki (3):
      cpufreq: Consolidate some code in cpufreq_online()
      cpufreq: Split cpufreq_online()
      cpufreq: Add and use cpufreq policy locking guards

Raghavendra Rao Ananta (2):
      KVM: arm64: vgic-its: Bound PINTID during ITE table restore
      KVM: arm64: vgic-its: Add signal checks in scan_its_table()

Ralf Lici (1):
      ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Ridong Chen (1):
      mm/migrate: move NR_FILE_THPS on cross-node migration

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

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Sergii Ushakov (1):
      virtio-blk: clamp max_segments to virtqueue ring size

SeungJong Ha (1):
      net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Shance Luo (1):
      x86/CPU: Fix FPDSS on Hygon

Shao Mingyin (4):
      nvme: reject invalid reconnect_delay sysfs values
      nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
      nvmet: validate the LBA format count of a passthrough namespace
      nvmet: zero the entire Get Log Page transfer buffer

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

Simon Mikuda (2):
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size

Stanley Jhu (4):
      scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
      scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
      scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors
      scsi: ufs: sysfs: Propagate runtime PM resume errors

Stefan Ghetu (1):
      ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Stephen Smalley (1):
      selinux: check MAP_SHARED_VALIDATE mappings as shared

Steven Rostedt (2):
      tracing: Do not allow user events to add a system name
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

Tariq Toukan (2):
      net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
      net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Terrence Adams (1):
      scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: clear the entire mapping when partially unmapping

Thinh Nguyen (1):
      usb: gadget: f_tcm: Track BOT command kref

Tian Xuechen (2):
      gpio: loongson: Fix potential use-after-free on unbind
      gpio: xlp: Unregister the GPIO chip on unbind

Timur Stukan (1):
      bonding: fix missing down path on speed/duplex failure after FAIL->UP

Tyler Baker (1):
      ASoC: soc-core: copy the DAI link names into the card

Valentin Schneider (1):
      tracing/filters: Dynamically allocate filter_pred.regex

Vasileios Almpanis (1):
      usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Vineet Gupta (1):
      fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Vishwaroop A (1):
      spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Waiman Long (1):
      cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()

Weiming Shi (1):
      nvmet-tcp: reserve connect header digest and align PDUs

Willem de Bruijn (1):
      net: gso: cow head on tcp fraglist fallback to skb_segment

William A. Kennington III (1):
      USB: cdc-acm: refuse writes after disconnect

Xiangwu Lai (1):
      scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator

Xu Rao (1):
      usb: xhci: disable the correct slot on alloc_dev failure

Yao Yiqi (1):
      fbcon: Avoid cancel_delayed_work_sync() in atomic context

Yaohan Li (1):
      virtio_console: defer HVC polling out of the virtqueue callback

Yasuaki Torimaru (1):
      xfrm: account XFRMA_MARK in xfrm_sa_len()

Yifan Zhang (2):
      Bluetooth: validate retained LE Create CIS command length
      Bluetooth: validate retained LE Set CIG Parameters command length

Yingjie Wang (1):
      nvme: avoid wrapping admin_timeout and io_timeout

Yiran Qiu (1):
      netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

Yu Zhang (1):
      vhost-vdpa: drop the parent's vq callback before the call fd is released

YuanZhe Liu (1):
      usb: storage: shuttle_usbat: set the ATA sector size at device init

Yuanfu Xie (2):
      9p: fall back to the normal open path for non-regular files
      9p: do not store the create fid on special files

Yunhui Cui (1):
      riscv: Fix SR_SUM leakage across context switches

Yunye Zhao (1):
      virtio_blk: freeze the virtqueue layout at probe time

Zack Rusin (4):
      drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
      drm/vmwgfx: validate backup buffer size in command buffer processing
      drm/vmwgfx: log MOB limits outside the manager spinlock
      drm/vmwgfx: reserve cursor MOBs before unpinning them

Zhao Li (2):
      wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
      wifi: mac80211: fix use-after-free when MLO link setup is rolled back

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

