Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020590;
	b=x5CIJGfXEm/GyUIzW5KMGQPK0m3yXW2I1rChJB7mkIYy2hmshrFRtTEZNin3WRFIhjXu
	 JjU2pRTikh7sHrcPilhva8YCteA2ngc9IhpPEpYdTjbF+sHvb+1qUZfNW+HmGEfFYY73u
	 0nxi2ovscBIx98c0GtbpLR4qO3ZEm29V6ZLsI1+3jKY7Dx3Sw+FtGZh8YKN+xk4lrJqta
	 FlSAZ1mif66W6poNNY46VeRkt0ZjWAR4wv3ZA8C2SMTjMTH67U4jhV/GpFhanknO7BGhD
	 29Y272Le7hrmx3nxgi/Dz5tk4S6k3im9eaj5b9g3CxH+r7448cmhuQxALQT4iKYKBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X7Zj7Yhw/uAy2vCfdPgM6khkfWGYNcrSpmTAdl70FtU=;
	b=lMHdrJMNJ/wOI59vSut0TEUyGlLvTS0R9w6EhZS2pr71Q+V8Ropm7eqIedEJvUZ4/8DB
	 EqZKUqVnVgmEB93G8hlBu/Nl+TFPGsBVeJSsxuyHOTinwc/wct/eobcN1DURh+El6ThKW
	 XkrkNRhwwEeZR5WXjMNMCJTabPIbtwYHXUsgZehp2U57h/d/PND7yr7NZWNe4Ev40Le+S
	 oqgqZ90GS4BbU/fSIUcwr8wg9wPKswLvCPx1wC3NsNz9WIQ9N0ykK5CLYLnJxqUzqF3dn
	 xk88b76ax394eQhqCGB0pSkAhbU5NGQDI0ZKATuTJAiXChNq0pPR+pBKPoXhiVVJHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WwuIYMFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CBC606A31A;
	Wed, 23 Dec 2026 10:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WwuIYMFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01AD91F000D9;
	Wed, 23 Dec 2026 10:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798020589;
	bh=X7Zj7Yhw/uAy2vCfdPgM6khkfWGYNcrSpmTAdl70FtU=;
	h=From:To:Cc:Subject:Date;
	b=WwuIYMFU1SMGd5YEYqSP8dWpNeLpIMZWynTdIK28VtU4glNcunFKnuHPoiKs2gWrN
	 8RfqxSmUnbMZ/9Boesefox2mYv51+Zt8bjAEeFXy3LK7swj6gRY3wdk4nbPiWFiXU/
	 yULsO5nkN4hNC8+V9N4ayj49+narXjClNBPR1+u8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.18.71
Date: Wed, 23 Dec 2026 11:10:23 +0100
Message-ID: <2026122324-submarine-pluck-9fa6@gregkh>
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

I'm announcing the release of the 6.18.71 kernel.

All users of the 6.18 kernel series must upgrade.

The updated 6.18.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.18.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/networking/bridge.rst                            |    5 
 Makefile                                                       |    5 
 arch/arm/include/asm/fixmap.h                                  |   10 
 arch/arm/mm/pv-fixup-asm.S                                     |   10 
 arch/arm/nwfpe/fpa11.h                                         |    7 
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi                 |    3 
 arch/arm64/include/asm/kvm_host.h                              |    1 
 arch/arm64/include/asm/kvm_mmu.h                               |    1 
 arch/arm64/kvm/arm.c                                           |    4 
 arch/arm64/kvm/at.c                                            |   63 +
 arch/arm64/kvm/emulate-nested.c                                |    2 
 arch/arm64/kvm/guest.c                                         |    2 
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h                     |   37 
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c                             |   12 
 arch/arm64/kvm/mmu.c                                           |    8 
 arch/arm64/kvm/nested.c                                        |    9 
 arch/arm64/kvm/sys_regs.c                                      |    6 
 arch/loongarch/include/asm/hw_breakpoint.h                     |    4 
 arch/loongarch/kernel/cacheinfo.c                              |    8 
 arch/loongarch/kernel/ftrace.c                                 |    2 
 arch/loongarch/kernel/hw_breakpoint.c                          |   18 
 arch/loongarch/kernel/kgdb.c                                   |    7 
 arch/loongarch/kernel/lbt.S                                    |    4 
 arch/loongarch/kernel/module.c                                 |   29 
 arch/loongarch/kernel/ptrace.c                                 |    7 
 arch/loongarch/kernel/signal.c                                 |   52 
 arch/loongarch/kernel/traps.c                                  |   30 
 arch/loongarch/kernel/unaligned.c                              |    4 
 arch/loongarch/kernel/unwind_orc.c                             |    2 
 arch/loongarch/mm/fault.c                                      |    2 
 arch/loongarch/mm/tlb.c                                        |   22 
 arch/loongarch/net/bpf_jit.c                                   |   16 
 arch/loongarch/net/bpf_jit.h                                   |    6 
 arch/s390/include/asm/dis.h                                    |    2 
 arch/s390/include/asm/kprobes.h                                |    7 
 arch/s390/include/uapi/asm/uvdevice.h                          |    2 
 arch/s390/kernel/kprobes.c                                     |    3 
 arch/s390/lib/probes.c                                         |   35 
 arch/s390/pci/pci_irq.c                                        |   68 -
 arch/x86/events/intel/uncore.c                                 |    2 
 arch/x86/hyperv/irqdomain.c                                    |    1 
 arch/x86/kvm/cpuid.c                                           |    8 
 arch/x86/kvm/lapic.c                                           |   80 +
 arch/x86/kvm/lapic.h                                           |    1 
 arch/x86/kvm/mmu/mmu.c                                         |   24 
 arch/x86/kvm/mmu/page_track.c                                  |    4 
 block/bdev.c                                                   |    2 
 drivers/accel/qaic/qaic_data.c                                 |    4 
 drivers/amba/bus.c                                             |    6 
 drivers/char/tpm/tpm_tis_core.c                                |   28 
 drivers/char/tpm/tpm_tis_core.h                                |    3 
 drivers/clk/imx/clk-imx8mp-audiomix.c                          |   39 
 drivers/crypto/intel/iaa/iaa_crypto.h                          |    3 
 drivers/crypto/intel/iaa/iaa_crypto_main.c                     |   16 
 drivers/crypto/nx/nx-common-powernv.c                          |    5 
 drivers/edac/versalnet_edac.c                                  |   66 -
 drivers/firewire/ohci.c                                        |    1 
 drivers/gpio/gpio-davinci.c                                    |    6 
 drivers/gpio/gpio-grgpio.c                                     |   21 
 drivers/gpio/gpio-mpsse.c                                      |   12 
 drivers/gpio/gpio-mvebu.c                                      |    1 
 drivers/gpio/gpio-nomadik.c                                    |    2 
 drivers/gpio/gpio-pcie-idio-24.c                               |   12 
 drivers/gpio/gpio-rockchip.c                                   |   12 
 drivers/gpio/gpio-uniphier.c                                   |    9 
 drivers/gpio/gpiolib-acpi-core.c                               |   15 
 drivers/gpio/gpiolib.c                                         |   74 -
 drivers/gpio/gpiolib.h                                         |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c                     |   15 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h                     |    6 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c               |   19 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c                        |   12 
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c                     |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c                       |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c                       |    1 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c                        |    2 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                         |    4 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c                         |    2 
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c                          |  109 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device.c                        |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                          |    6 
 drivers/gpu/drm/amd/amdkfd/kfd_process.c                       |   14 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c      |    9 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c      |    6 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    |   52 
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c |   26 
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                             |   31 
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c                |   56 +
 drivers/gpu/drm/bridge/ite-it66121.c                           |    2 
 drivers/gpu/drm/drm_edid.c                                     |    2 
 drivers/gpu/drm/exynos/exynos_drm_dpi.c                        |    7 
 drivers/gpu/drm/exynos/exynos_drm_fimd.c                       |   10 
 drivers/gpu/drm/exynos/exynos_drm_plane.c                      |    7 
 drivers/gpu/drm/exynos/exynos_drm_scaler.c                     |    4 
 drivers/gpu/drm/exynos/exynos_hdmi.c                           |    4 
 drivers/gpu/drm/i915/display/skl_scaler.c                      |    2 
 drivers/gpu/drm/i915/i915_perf.c                               |   24 
 drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h |    9 
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h              |    2 
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c              |   16 
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild                 |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c                |   64 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h                 |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c          |   12 
 drivers/gpu/drm/vkms/vkms_formats.c                            |   11 
 drivers/gpu/drm/xe/xe_late_bind_fw.c                           |   12 
 drivers/hv/hv_kvp.c                                            |    5 
 drivers/hv/hv_snapshot.c                                       |    5 
 drivers/hv/vmbus_drv.c                                         |   52 
 drivers/hwmon/adm1029.c                                        |    6 
 drivers/hwmon/adt7462.c                                        |   14 
 drivers/hwmon/aspeed-pwm-tacho.c                               |    6 
 drivers/hwmon/lm93.c                                           |    3 
 drivers/hwmon/max6639.c                                        |    2 
 drivers/hwmon/npcm750-pwm-fan.c                                |   26 
 drivers/i2c/busses/i2c-cadence.c                               |    3 
 drivers/i2c/busses/i2c-imx.c                                   |   43 
 drivers/i2c/busses/i2c-mlxbf.c                                 |   11 
 drivers/i2c/busses/i2c-mt65xx.c                                |   36 
 drivers/i2c/busses/i2c-mxs.c                                   |    9 
 drivers/i2c/busses/i2c-rk3x.c                                  |    2 
 drivers/i2c/busses/i2c-virtio.c                                |   15 
 drivers/i2c/muxes/i2c-mux-pca954x.c                            |   12 
 drivers/input/joystick/stinger.c                               |    2 
 drivers/input/touchscreen/goodix_fwupload.c                    |   36 
 drivers/input/touchscreen/ili210x.c                            |   15 
 drivers/input/touchscreen/stmfts.c                             |   19 
 drivers/misc/fastrpc.c                                         |  246 +++-
 drivers/misc/lkdtm/bugs.c                                      |    4 
 drivers/misc/lkdtm/usercopy.c                                  |   28 
 drivers/mmc/host/bcm2835.c                                     |   50 
 drivers/net/ethernet/broadcom/bgmac.c                          |   13 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                      |   47 
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                     |    3 
 drivers/net/ethernet/intel/idpf/idpf_lib.c                     |    3 
 drivers/net/ethernet/intel/idpf/idpf_txrx.c                    |    5 
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c                |   16 
 drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c            |    4 
 drivers/net/ethernet/intel/igb/igb_xsk.c                       |    3 
 drivers/net/ethernet/intel/igc/igc_main.c                      |    3 
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c                   |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en.h                   |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en/xsk/pool.c          |    4 
 drivers/net/ethernet/mellanox/mlx5/core/en/xsk/tx.c            |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c           |   10 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c              |   96 +
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c               |   15 
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c                |    6 
 drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c              |    2 
 drivers/net/macsec.c                                           |    3 
 drivers/net/macvlan.c                                          |    2 
 drivers/net/ppp/pppoe.c                                        |   81 -
 drivers/net/ppp/pppox.c                                        |   51 
 drivers/net/tap.c                                              |    4 
 drivers/net/tun.c                                              |   18 
 drivers/net/tun_vnet.h                                         |    3 
 drivers/net/veth.c                                             |   30 
 drivers/nvdimm/virtio_pmem.c                                   |    1 
 drivers/nvmem/core.c                                           |   15 
 drivers/pci/controller/dwc/pcie-designware.c                   |    3 
 drivers/pci/controller/pci-hyperv.c                            |   11 
 drivers/pinctrl/pinctrl-ingenic.c                              |    2 
 drivers/pinctrl/qcom/pinctrl-sm8750.c                          |    1 
 drivers/platform/loongarch/loongson-laptop.c                   |   25 
 drivers/pmdomain/actions/owl-sps.c                             |   14 
 drivers/pmdomain/arm/scpi_pm_domain.c                          |   41 
 drivers/pmdomain/imx/gpc.c                                     |   28 
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c                         |   29 
 drivers/pmdomain/mediatek/mtk-pm-domains.c                     |   12 
 drivers/pmdomain/rockchip/pm-domains.c                         |   33 
 drivers/pmdomain/samsung/exynos-pm-domains.c                   |   17 
 drivers/pmdomain/starfive/jh71xx-pmu.c                         |   13 
 drivers/pmdomain/sunxi/sun20i-ppu.c                            |   20 
 drivers/pmdomain/sunxi/sun55i-pck600.c                         |   21 
 drivers/pmdomain/ti/ti_sci_pm_domains.c                        |   22 
 drivers/regulator/s2mps11.c                                    |    5 
 drivers/reset/core.c                                           |    5 
 drivers/s390/char/tape_core.c                                  |    1 
 drivers/s390/char/uvdevice.c                                   |    2 
 drivers/s390/cio/vfio_ccw_ops.c                                |    8 
 drivers/s390/crypto/ap_bus.c                                   |   40 
 drivers/s390/crypto/ap_bus.h                                   |    2 
 drivers/s390/crypto/vfio_ap_ops.c                              |   14 
 drivers/s390/crypto/zcrypt_api.c                               |   57 -
 drivers/spi/spi-omap2-mcspi.c                                  |    3 
 drivers/usb/host/pci-quirks.c                                  |   13 
 drivers/vdpa/mlx5/core/mlx5_vdpa.h                             |    2 
 drivers/vdpa/mlx5/core/mr.c                                    |   23 
 drivers/vdpa/mlx5/net/mlx5_vnet.c                              |   18 
 drivers/vdpa/vdpa_user/iova_domain.c                           |    2 
 drivers/vhost/vdpa.c                                           |    5 
 drivers/watchdog/booke_wdt.c                                   |   33 
 drivers/watchdog/dw_wdt.c                                      |   50 
 drivers/watchdog/imx2_wdt.c                                    |   30 
 drivers/watchdog/octeon-wdt-main.c                             |   59 -
 drivers/watchdog/orion_wdt.c                                   |   61 -
 drivers/watchdog/qcom-wdt.c                                    |    9 
 drivers/watchdog/realtek_otto_wdt.c                            |    2 
 fs/autofs/autofs_i.h                                           |    4 
 fs/autofs/expire.c                                             |   13 
 fs/autofs/inode.c                                              |    1 
 fs/fs-writeback.c                                              |    7 
 fs/fuse/inode.c                                                |    9 
 fs/fuse/virtio_fs.c                                            |   37 
 fs/internal.h                                                  |    1 
 fs/iomap/direct-io.c                                           |   43 
 fs/kernfs/dir.c                                                |   29 
 fs/kernfs/file.c                                               |   13 
 fs/locks.c                                                     |    3 
 fs/mnt_idmapping.c                                             |   37 
 fs/namei.c                                                     |   11 
 fs/open.c                                                      |    6 
 fs/overlayfs/inode.c                                           |   12 
 fs/overlayfs/namei.c                                           |    3 
 fs/overlayfs/super.c                                           |    6 
 fs/overlayfs/xattrs.c                                          |    8 
 fs/read_write.c                                                |    1 
 fs/smb/client/cifssmb.c                                        |    6 
 fs/smb/client/dfs.c                                            |   22 
 fs/smb/client/dfs_cache.c                                      |   31 
 fs/smb/client/dfs_cache.h                                      |   20 
 fs/smb/client/dir.c                                            |   31 
 fs/smb/client/smb2pdu.c                                        |    8 
 fs/smb/client/smbdirect.c                                      |   58 -
 fs/smb/common/smbdirect/smbdirect_socket.h                     |   25 
 fs/smb/server/smb2pdu.c                                        |   19 
 fs/smb/server/transport_rdma.c                                 |   17 
 fs/splice.c                                                    |   22 
 include/linux/hyperv.h                                         |    1 
 include/linux/if_pppox.h                                       |   10 
 include/linux/mm.h                                             |    5 
 include/linux/mnt_idmapping.h                                  |    1 
 include/linux/nospec.h                                         |    8 
 include/net/bluetooth/l2cap.h                                  |   15 
 include/net/libeth/tx.h                                        |    8 
 include/net/libeth/xdp.h                                       |    9 
 include/net/libeth/xsk.h                                       |    6 
 include/net/pkt_cls.h                                          |   10 
 include/net/xsk_buff_pool.h                                    |    3 
 include/uapi/linux/if_pppox.h                                  |   10 
 init/do_mounts_initrd.c                                        |    3 
 io_uring/futex.c                                               |    6 
 io_uring/io_uring.c                                            |   37 
 io_uring/waitid.c                                              |    4 
 kernel/events/core.c                                           |   13 
 kernel/events/uprobes.c                                        |   23 
 kernel/fork.c                                                  |    2 
 kernel/sched/ext.c                                             |    7 
 kernel/trace/trace_events.c                                    |    5 
 kernel/tsacct.c                                                |    6 
 lib/bootconfig.c                                               |    7 
 mm/damon/core.c                                                |    5 
 mm/huge_memory.c                                               |    6 
 net/8021q/vlan_dev.c                                           |   36 
 net/bluetooth/6lowpan.c                                        |   27 
 net/bluetooth/hci_conn.c                                       |    9 
 net/bluetooth/l2cap_core.c                                     |   60 +
 net/bluetooth/l2cap_sock.c                                     |   87 -
 net/bridge/br_netfilter_hooks.c                                |   33 
 net/can/gw.c                                                   |    4 
 net/can/j1939/bus.c                                            |    4 
 net/core/Makefile                                              |    2 
 net/core/dev.c                                                 |    1 
 net/core/gso.c                                                 |    4 
 net/core/request_sock.c                                        |  103 -
 net/core/skbuff.c                                              |   42 
 net/core/xdp.c                                                 |   40 
 net/ipv4/igmp.c                                                |    3 
 net/ipv4/inet_connection_sock.c                                |    3 
 net/ipv4/inet_hashtables.c                                     |   12 
 net/ipv4/ipmr.c                                                |    5 
 net/ipv4/route.c                                               |    3 
 net/ipv4/tcp.c                                                 |    8 
 net/ipv4/tcp_fastopen.c                                        |   86 +
 net/ipv4/tcp_ipv4.c                                            |   34 
 net/ipv4/tcp_metrics.c                                         |   49 
 net/ipv4/tcp_minisocks.c                                       |    4 
 net/ipv4/tcp_offload.c                                         |    3 
 net/ipv4/tcp_output.c                                          |   25 
 net/ipv4/udp.c                                                 |   15 
 net/ipv4/udp_offload.c                                         |    3 
 net/ipv6/ioam6_iptunnel.c                                      |    8 
 net/ipv6/mcast.c                                               |    3 
 net/ipv6/tcpv6_offload.c                                       |    3 
 net/ipv6/udp_offload.c                                         |    3 
 net/mptcp/mib.h                                                |    2 
 net/mptcp/options.c                                            |   19 
 net/mptcp/protocol.c                                           |  116 +-
 net/mptcp/protocol.h                                           |   13 
 net/mptcp/subflow.c                                            |   24 
 net/packet/af_packet.c                                         |    3 
 net/sched/cls_flower.c                                         |   12 
 net/sched/sch_api.c                                            |    8 
 net/sched/sch_taprio.c                                         |    8 
 net/tipc/name_distr.c                                          |    1 
 net/tipc/node.c                                                |    7 
 net/tls/tls_device_fallback.c                                  |    2 
 net/x25/af_x25.c                                               |    1 
 net/x25/x25_route.c                                            |    6 
 net/xdp/xsk.c                                                  |   27 
 net/xdp/xsk_buff_pool.c                                        |    2 
 scripts/Makefile.extrawarn                                     |    1 
 scripts/bash-completion/make                                   |    1 
 sound/hda/codecs/realtek/alc269.c                              |    1 
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c                  |    6 
 sound/soc/amd/yc/acp6x-mach.c                                  |   14 
 sound/soc/fsl/fsl_sai.c                                        |    5 
 sound/soc/soc-ops.c                                            |    9 
 tools/bootconfig/main.c                                        |    9 
 tools/bootconfig/test-bootconfig.sh                            |   52 
 tools/hv/hv_kvp_daemon.c                                       |   15 
 tools/perf/tests/shell/inject_aslr.sh                          |  538 ----------
 312 files changed, 3631 insertions(+), 2082 deletions(-)

Aashish Sharma (1):
      KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()

Aibing Chen (1):
      Input: ili210x - widen the firmware address types

Alastair D'Silva (1):
      pmdomain: sunxi: pck600: Initialize pd->pck in probe

Alice Guo (1):
      watchdog: imx2_wdt: Allow deferred probe

Amir Goldstein (2):
      ovl: do not report atomic write limits in statx
      ovl: compare lower idmaps by their mappings

Anandu Krishnan E (2):
      misc: fastrpc: remove dead context drain in fastrpc_user_free()
      misc: fastrpc: fix context leak and hang on signal-interrupted invoke

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Andrew Morton (1):
      kernfs: fix a race on the count of mmapped files

Andrey Misiurov (1):
      Drivers: hv: util: Fix transport teardown on util_probe() failure

Anh Nguyen Hoang (1):
      vlan: Inherit rx_uses_md_dst in the MACsec offload ops

Anup Vishwakarma (1):
      watchdog: qcom: do not modify the platform resource in probe

Artem Novak (1):
      mmc: bcm2835: restore scatterlist after DMA setup failure

Artem Shimko (1):
      watchdog: dw_wdt: manage reset line during system suspend/resume

Arun Iyengar (1):
      pmdomain: rockchip: remove subdomain links before the domains on error

Arun R Murthy (1):
      drm/i915/scaler: Prune YUV420 modes against the max source width

Asad Kamal (1):
      drm/amd/pm: fix hwmon power1_input above 2147 W

Austin Schuh (1):
      io_uring/futex: return a wait's data to the cache when it fails to arm

Avi Weiss (1):
      drm/exynos: hdmi: free EDID on connector update failure

Avishek Sen (1):
      ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx

Ayush Kumar (2):
      hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
      hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()

Baiting Jiang (1):
      regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()

Bart Van Assche (1):
      hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names

Bartosz Golaszewski (2):
      gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
      gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction

Ben Avison (1):
      KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1

Björn Töpel (7):
      xsk: Annotate the lockless accesses of cached_need_wakeup
      libeth: xsk: Count each XDP_TX buffer on its own
      xdp: Size zero-copy skbs from the data, not the frame size
      intel: Copy the exact length of XSk packets to skbs
      bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
      bnxt_en: Restart queues without unused AGG rings
      bnxt_en: Return XDP_TX fragments when freeing a TX ring

Bob Song (1):
      ASoC: amd: yc: Add DMI quirk for MSI Bravo 15 C7VE

Chris Mason (11):
      ovl: check ownership before changing system.* xattrs
      ovl: reject file handles with len below the header size
      mptcp: arm the rtx timer if a push leaves data behind
      mptcp: close a subflow reset for a bad mapping
      mptcp: do not fallback while old data is in flight
      mptcp: stop resending data to a peer that fell back
      fork: make init_task the parent of idle tasks
      tsacct: don't read the leader of a reaped thread
      tls: fix length underflow in tls_enc_record()
      tcp: fall back to a copy at the folio refcount limit
      mptcp: drop non-MP_JOIN cookie ACKs on PM listeners

Christoph Berliner (2):
      drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs
      drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

ChunYuZhiQiang (1):
      gpio: bound the gpiochip ID allocation

Dan Carpenter (3):
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Reset MMIO state when committing a nested exception
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1

David Hildenbrand (Arm) (1):
      net: skbuff: limit folio refcount when rearranging skb frags

David Howells (1):
      cifs: Scripted clean up fs/smb/client/dfs_cache.h

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Dickson Wu (1):
      net/sched: protect indev name lookup with RCU

Dimitri Daskalakis (1):
      net/mlx5e: Hold netdev instance lock for XDP features on profile change

Dmitry Torokhov (1):
      Input: goodix - switch to using cleanup functions in firmware code

Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Emil Tantilov (1):
      idpf: release PTP before freeing vports on the init task error path

Enzo Matsumiya (1):
      smb: client: fix -EACCES when creating read-only file without O_EXCL

Eric Dumazet (2):
      tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
      net: get rid of net/core/request_sock.c

Eric Hagberg (2):
      ipv4: igmp: do not send empty MODE_IS_INCLUDE records
      ipv6: mcast: do not send empty MODE_IS_INCLUDE records

Eric Huang (1):
      drm/amdkfd: fix kernel crash on releasing NULL sysfs entry

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Fei Yu (1):
      crypto: iaa - Only set cache control when the device supports it

Fengnan Chang (1):
      iomap: only poll direct I/O that is a single bio

Florian Westphal (1):
      netfilter: disable br_netfilter in user namespaces

Frank Min (2):
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading

Fredric Cover (1):
      smb: client: convert DFS prefix from cache charset on reconnect

Fuad Tabba (1):
      KVM: arm64: Fix THP block mapping when the PMD level is folded

Gabriele Monaco (1):
      kbuild: fix bash-completion for make on newer versions

Gal Pressman (1):
      net/mlx5e: Fix XSK pool corruption when switching channels

George Guo (2):
      LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
      LoongArch: Fix PCALA64 relocations across a page in modules

Gianfranco Mariotti (2):
      i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
      i2c: mxs: terminate and unmap DMA before releasing bounce buffer

Gleb Chesnokov (1):
      block: drop the claim on a rejected write open by path

Greg Kroah-Hartman (1):
      Linux 6.18.71

Guanxin Li (1):
      perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

Guenter Roeck (1):
      hwmon: (corsair-psu) Rely on subsystem locking

Guo Zihao (2):
      gpio: grgpio: compare the irqmap size with the number of entries used
      gpio: grgpio: reject irqmap values outside the uirqs array

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group

Hamza Mahfooz (1):
      PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0

Hanlu Li (1):
      LoongArch: Handle faults when saving and restoring FTOP

Haoran Wang (1):
      accel/qaic: hold dma_resv lock when mapping imported buffers

Haoyu Sun (3):
      LoongArch: Avoid livelock when saving sctx_info in signal frame
      LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
      LoongArch: Probe ftop instead of eflags for LBT sigcontext access

Harald Freudenberger (1):
      s390/ap: Rename mutex ap_perms_mutex to ap_attr_mutex

Heiko Carstens (1):
      s390/probes: Add missing fixup for bctgr and bic

Hui Peng (4):
      io_uring: only post the dummy skip CQE on CQE_MIXED rings
      io_uring: fix free entry check for 32b CQEs on CQE32 rings
      io_uring: zero big_cqe for aux CQEs on CQE32 rings
      io_uring: check for room before posting the dummy skip CQE

Hungyu Lin (2):
      can: gw: reject frame format changes in UID updates
      splice: also clear FMODE_NOWAIT for io_uring splice and sendfile

Ian Rogers (2):
      perf/core: Fix stuck rotate_disable on fork() inheritance error
      i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()

Ido Schimmel (1):
      ipmr: Fix use-after-free when resolving queued packets

Ja Mozart (1):
      PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability()

Jaeyeong Lee (1):
      net: x25: serialize route updates with device teardown

James Burton (1):
      tun: disallow CAIF and InfiniBand link types in TUNSETLINK

James Hilliard (1):
      nvmem: retain the provider node until device release

Janis Edvarts Lacis (1):
      tun: reject iterators that are not user backed in NAPI frags mode

Jeremy Dean Clifton (1):
      Bluetooth: hci_conn: Refuse new connections once HCI_UP is cleared

Jernej Skrabec (1):
      drm/edid: Fix sync polarity of DMT 1920x1080@60Hz

Jesper Dangaard Brouer (1):
      veth: order rx_notify_masked store in the veth_poll() re-arm path

Jesse Zhang (1):
      drm/amdkfd: Report the full SDMA firmware version

Jiale Yao (3):
      Drivers: hv: vmbus: copy dynamic IDs before dropping the lock
      Drivers: hv: vmbus: prevent duplicate dynamic IDs
      drm/exynos: fimd: handle runtime resume failure for DP clock

Jianping Li (1):
      misc: fastrpc: avoid duplicate DMA mappings in fastrpc_create_maps()

Jiawen Liu (1):
      pmdomain: imx: gpc: Abort power-on on reset clock failure

Jim Broadus (2):
      tpm: tpm_tis: store entire did_vid
      tpm: tpm_tis: Add settle time for some TPMs

Jingyi Sun (1):
      perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()

John Garry (1):
      mmc: bcm2835: DMA mapping improvements

Josef Bacik (4):
      KVM: x86: Cancel the hypervisor timer before the local APIC's hrtimer
      kernfs: deactivate a new node before publishing its id
      kernfs: don't take a failed id allocation for a wrap
      hwmon: (npcm750-pwm-fan) serialize PWM register updates

Juan Agustin Niccolini (4):
      ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
      tcp_metrics: use SipHash to fix remote infoleak of client addresses
      macsec: drop the conntrack entry of delivered clones to fix a double free
      macvlan: drop the conntrack entry of source-mode clones to fix a double free

Julius Bairaktaris (3):
      net: gro: set the inner transport header of encapsulated fraglist packets
      net: gso: count the inner UDP header of encapsulated UDP GSO packets
      net: gso: count the SCTP header of encapsulated SCTP GSO packets

Junyoung Jang (3):
      net: tun_vnet: validate hdr_len after skipping header padding
      tap: clamp zero-copy copylen to remaining payload length
      tun: clamp zero-copy copylen to remaining payload length

Kajetan Puchalski (1):
      KVM: arm64: Mark HACR_EL2 as non-VNCR

Karthik Poosa (1):
      drm/xe/xe_late_bind_fw: Correct fan count parsing

Kazuki Shimizu (1):
      watchdog: realtek_otto: do not sleep in the restart handler

Krystian Kaniewski (1):
      net/sched: taprio: fix race between taprio_change() and advance_sched()

Kuba Piecuch (1):
      sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling

Kuniyuki Iwashima (4):
      tcp: Don't queue skb to listener's backlog.
      tcp: Don't allow changing l3mdev between bind() and listen().
      tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and __inet_inherit_port().
      tcp: Fix MTU probe with zerocopy or devmem skb.

Kyuwon Cho (5):
      splice: clamp an over-reported sendmsg result in splice_to_socket()
      macvlan: reset conntrack on broadcast delivery
      autofs: use a generation counter for expiry waiters
      tracing: Fix double free of event probe data on registration failure
      net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()

Lee Jones (11):
      gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      gpiolib: Avoid undersized array bitmap in set fastpath
      firewire: ohci: Cancel isochronous work before freeing context
      Input: stinger - zero-initialise driver state in stinger_connect()
      Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
      watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock
      watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume

Linus Torvalds (1):
      nospec: hide the resulting array index mask from the compiler too

Luca Ceresoli (1):
      drm/bridge: ite-it66121: fix silent probe regression due to reset timing

Luca Leonardo Scorcia (1):
      Input: goodix - sync the irq controller while starting firmware

Luo Qiu (1):
      platform/loongarch: laptop: Fix backlight device lifetime on unload

Maciej Strozek (1):
      ASoC: ops: Fix volume limit for SX controls

Marc Zyngier (2):
      KVM: arm64: Fix fault reporting when the walk configuration is invalid
      KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size

Marek Kroemeke (1):
      veth: order rx_notify_masked store before __napi_schedule()

Marek Szyprowski (2):
      ARM: 9530/1: amba: Fix race condition during DMA configure at IOMMU probe time
      ARM: 9534/1: mm: update fixmap PMD in LPAE physical address switch code

Mario Limonciello (1):
      Revert "usb: pci-quirks: always assert xHCI OS ownership"

Mark Brown (1):
      KVM: arm64: Handle trapped reads of SCTLR2_EL2

Markus Klotzbuecher (1):
      spi: omap2-mcspi: align the K3 DMA transfer limit

Masami Hiramatsu (Google) (2):
      bootconfig: Reject unexpected data after null character
      tools/bootconfig: Add tests for unclosed brace position and mixed-kv limits

Matthieu Baerts (NGI0) (6):
      mptcp: return EOF after a DATA_FIN, as TCP does
      mptcp: reset the subflow on abort after fallback
      mptcp: send the infinite map in a single segment
      mptcp: start close timeout on initial sf shutdown
      mptcp: don't resend data acked without MPTCP opts
      mptcp: remove MPC && MPJ check

Mehmet Fide (3):
      i2c: imx: do not carry the interrupt status over to the next transfer
      i2c: imx: wait for a DMA transfer in one helper
      i2c: imx: unmap the DMA buffer when a transfer is terminated

Michael Greenberg (1):
      namei: don't count symlinks twice when a lookup restarts

Miklos Szeredi (1):
      virtiofs: fix DAX range leak on unmount

Minase Ray (1):
      hwmon: (max6639) Fix NULL pointer dereference in suspend/resume

Mohamed Ahmed (2):
      drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
      drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

Naman Jain (1):
      x86/hyperv: Set irq_retrigger for root partition PCI/MSI irqchip

Nathan Chancellor (3):
      lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()
      lkdtm/bugs: Remove volatile from element_count
      kbuild: Move clang's -Wunsequenced-volatile to W=2

Nickolai Zeldovich (1):
      io_uring/waitid: return -EAGAIN for a non-blocking pidfd

Nicolas Dichtel (1):
      pppox: drop queued packets on channel handoff

Nikolai Dokutovich (2):
      uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
      uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()

Nils Büchner (1):
      pmdomain: mediatek: Don't power off default-off domains in probe cleanup

Oarora Etimis (1):
      drm/vkms: widen the packed pixel offset to size_t

Pablo Mazzini (1):
      arm64: dts: allwinner: a523: drop the PA GPIO interrupt

Patrick Lister (1):
      ARM: 9527/1: nwfpe: use task_pt_regs() to find user registers

Paul Moses (2):
      tcp: clear inherited congestion-control state for a cloned child
      tcp: reset congestion-control state when the route selects a new CA

Pauli Virtanen (4):
      Bluetooth: L2CAP: add l2cap_chan_close_unlocked() and locking helpers
      Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()
      Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()
      Bluetooth: L2CAP: hold conn->lock for __l2cap_ecred_conn_rsp_defer

Pavee Zheng (1):
      writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Peng Fan (1):
      clk: imx: imx8mp-audiomix: use devm_auxiliary_device_create() to simple code

Petr Hodina (1):
      Input: stmfts - use sysfs_emit() instead of sprintf()

Philip Yang (1):
      drm/amdkfd: Dequeue user queues when process mm released

Pierre-Eric Pelloux-Prayer (2):
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset

Prasanna Kumar T S M (1):
      EDAC/versalnet: Fix device_register() error handling in init_one_mc()

Priya Hosur (2):
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Qihang (1):
      virtiofs: fix lost wakeup on a full virtqueue

Qingfang Deng (1):
      pppoe: remove kernel-mode relay support

Rosen Penev (7):
      watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
      watchdog: booke_wdt: wait for the other CPUs to update the watchdog
      watchdog: orion: apply a new pretimeout immediately
      gpio: mvebu: report the PWM polarity in .get_state()
      net: bgmac: rate limit RX error messages
      net: bgmac: fix RX frame length check
      watchdog: orion: clear pending timer events when stopping on Armada

SJ Park (1):
      mm/damon/core: do not update stat for core filter rejecting region

Sanman Pradhan (3):
      i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()
      i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain
      nvmem: core: reject reads and writes beyond the device size

Sasha Levin (6):
      ipv6: ioam6: skip inline insertion when the payload would not fit
      Revert "perf test: Skip failing 'perf test aslr' test case"
      Revert "perf test: Add inject ASLR test"
      smb: client: count NT transaction offsets from the SMB header again
      tun/tap: clear the socket file pointer under sk_callback_lock
      nvmem: core: put the child node when the cell name allocation fails

Sean Christopherson (8):
      KVM: x86: Don't fall back to hrtimer when switching from hrtimer to hv timer
      KVM: x86: Compute the LVTT mask on-demand
      KVM: x86: Force one-shot if the guest puts the local APIC timer into a reserved mode
      KVM: x86: Explicitly cancel the hypervisor timer on writes to MSR_IA32_TSC_DEADLINE
      KVM: x86: Preserve expired_tscdeadline if the vCPU has a queued timer IRQ
      KVM: x86: Fully reset APIC timer when disarming/postponing deadline/expiration
      KVM: x86: Cancel the HV timer when updating the divide count
      KVM: x86/mmu: Allocate shadow paging metadata under slots_lock, not slots_arch_lock

Sebastian Reichel (1):
      i2c: rk3x: Do not sleep in atomic polling transfers

Shakeel Butt (1):
      kernfs: check the active count only before a node's first activation

ShanShanZhang (1):
      gpio: uniphier: Use raw spinlock for register updates

Shengjiu Wang (1):
      ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Shirong Qu (1):
      LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()

Shirong Zhao (1):
      drm/exynos: reject zero-sized plane destination

Shradha Gupta (1):
      tools: hv: Zero unused bytes in KVP pool records

Shubhrajyoti Datta (1):
      EDAC/versalnet: Fix use-after-free in remove_one_mc()

Song Yan (1):
      ovl: do not revalidate disconnected real dentries

Stefan Ghetu (2):
      watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver data
      watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup

Stefan Metzmacher (4):
      smb: smbdirect: give back the send credit if waiting for a recv credit fails
      smb: smbdirect: don't warn about a status changed by a concurrent teardown
      smb: smbdirect: don't expose DMA addresses as iova of our MRs
      smb: smbdirect: use separate cqes for MR registration and invalidation

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Sven Schnelle (4):
      s390/dis: Mark insn_length() __always_inline
      s390/probes: Blacklist functions to avoid recursion
      s390/kprobes: Ignore exceptions from user space
      s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey

Swark Yang (1):
      i2c: cadence: Preserve control register settings when clearing slave FIFO

Syed Saba Kareem (1):
      ASoC: amd: yc: Add DMI entry for HP 255R G10 laptop

Syh-Xiong (1):
      hwmon: (adt7462) Handle TOCTOU in fan_show()

Tao Cui (3):
      LoongArch: Fix return address offset in function graph tracing
      LoongArch: Use larch_insn_read() for the step target instruction
      LoongArch: Use pmdp_get() in spurious_fault()

Tariq Toukan (5):
      net/mlx5e: XSK, Fix unintended ICOSQ change
      net/mlx5e: Pass old channels as argument to mlx5e_switch_priv_channels
      net/mlx5e: Defer channels closure to reduce interface down time
      net/mlx5e: Update XDP features in switch channels
      net/mlx5e: Do not update BQL of old txqs during channel reconfiguration

Tetsuo Handa (1):
      can: j1939: fix "struct j1939_ecu" refcount leak

Thaumy Cheng (1):
      perf/core: Preserve the hardware index field for missing branch stacks

Thomas Weißschuh (1):
      kbuild: inhibit all Python bytecode writing

Thorsten Blum (1):
      init: fix early boot crash with bare initrd/initrdmem params

Tian Xuechen (6):
      pmdomain: samsung: Fix potential stale domain on probe failure
      pmdomain: starfive: Fix potential stale domains on probe failure
      pmdomain: sunxi: Unregister D1 PPU domains on driver removal
      pmdomain: ti: Unregister TI SCI power domains on removal
      pmdomain: actions: Fix potential stale domains on probe failure
      pmdomain: arm: Unregister SCPI domains on removal

Tian Xun Ng (2):
      idpf: ignore link events once removal has started
      idpf: ignore Tx timestamp replies once removal has started

Tianyi Gao (1):
      veth: wait for in-flight XDP before unregistering rxq with GRO on

Tiezhu Yang (4):
      LoongArch: Call fixup_exception() for unaligned accesses
      LoongArch: Fix breakpoint slot reusing between single-step and hbp
      LoongArch: Fix preemptible warnings from smp_processor_id()
      LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()

Timo Keller (2):
      s390/uvdevice: Fix UVC bit for retrieve secret ioctl
      s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition

Tobias Schumacher (1):
      s390/pci: Fix use-after-free race in zpci floating interrupt cleanup

Tom Chung (5):
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()
      drm/amd/display: Give an unallocated MST payload no old time slots
      drm/amd/display: Offset the DSC fairness vars by link in the MST loops
      drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn

Tristan Madani (1):
      s390/tape: Cancel delayed work on device removal

Tung Nguyen (2):
      tipc: fix incorrect initialization of replicast node counter
      tipc: fix memory leak in tipc_node_xmit()

Tvrtko Ursulin (1):
      drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()

Umesh Nerlige Ramappa (2):
      drm/i915/perf: Enable the stream before installing its fd
      drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure

Valery Teslenko (1):
      ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9

Vinayak Katoch (1):
      misc: fastrpc: make put_work scheduling lock-free

Vitor Soares (1):
      pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Weiming Shi (1):
      net/sched: fix rate estimator use-after-free when clearing NOLOCK

Wentao Liang (1):
      drm/exynos: dpi: fix panel node reference leak

Xiangwu Lai (1):
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit

Xuanlin Chen (1):
      LoongArch: Fix off-by-one in bt_address() exception vector check

Yang Siyuan (1):
      reset: core: honour optional resets when the GPIO fallback returns -ENOENT

Yige Jiang (1):
      s390/zcrypt: Put the opened zcdn device in zcrypt_release()

Yinjie Yao (1):
      drm/amdgpu: clear ring backup pointer on init failure

Yuanfu Xie (1):
      hwmon: (aspeed-pwm-tacho) init cooling device before publishing

Yuanshen Cao (1):
      pmdomain: sunxi: support power domain flags for pck600

Yuho Choi (4):
      Revert "i2c: virtio: Avoid hang by using interruptible completion wait"
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
      idpf: Fix vport IRQ name leak on request failure
      vfio/ccw: Flush notoper_work before returning from reset

Zhendong Liu (1):
      pinctrl: qcom: sm8750: add the I2C strong pull-up bit

Zhenwen Liang (2):
      fs: order the i_readcount increment before the break_lease() check
      mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load

Ziheng Wei (1):
      gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()

Zijie Zhao (1):
      crypto: nx - Fix double of_node_put() in find_nx_device_tree()

Zizhi Wo (1):
      io_uring: validate user-controlled cq.head in io_cqe_cache_refill()

bui duc phuc (1):
      watchdog: orion_wdt: Propagate errors from optional IRQ lookup

chenglong ma (1):
      vduse: don't set VM_IO on the domain file mapping

koraynilay (1):
      ksmbd: fix timestamp corruption on special values

mahuixin (1):
      tools/bootconfig: Return parse errors for standalone configs

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap

