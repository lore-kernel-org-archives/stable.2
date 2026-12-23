Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020599;
	b=1eC6oGzXoEKtEMOR0DbTOg3MX9QD/ZR39neQgAskUzBinTNKJU6MDrYrJEZgxiGVkIH/
	 HbC9Zu0ZqsY8gruX2IapK5cEvf4yPvOfJwgzoQrxppgEy2U5mSNd9EsIP8zm+yEdC2J9S
	 OrF/4zXgjplmiTNiRXOsUCPfRG+e4spvYD677NDn1IA9BSKozQm/U6BesdPGhVnOPCZ7E
	 HKPt5kGiA28PzWUo75BdQvXzsqIrPygF/B+qVFMYrI5H5wTTqTUmtMqcGsHzjKpmhoWoJ
	 4E7WowpIO0WWszPuv3mAzC+iGdDCEjgfHO2vRMh0Q29X+wzzOgc8JnYOHtqWepDgAsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GaD2xhEmHLOq22zfpsKFQpcluCwAbMGOzjX+tiwLHqA=;
	b=uxE36yw1/2B5hC5alu8tTcjQZEROXjLi7wSW0hGjWAfZ9zDXuGVw367NLAoXfGqLM1zA
	 zYRyW9u94QyLARhQzjq+LJORPS5IK5cWHH4xAZRs2qVWVzn6AaHzaYCfsNccrbqPzy7Ah
	 Umn7tH2KS5cRPJnnN+B/MEVk1DzS92LveeAvyraQxc2fDs3uhBem+2A3aQuH3GhDxafRd
	 flryqKrRx1uj0UR5vTD7rgcYJCQXYrCSBH6Y8ShxVn5eVJII9y6Vny+EXHh6qV3HSWLJr
	 7PQOhzLDj8ArpQHG2i5wf7mXpbunPJ6BQcbVd0xlaEzfolW1ELLGcYQoOt6lcPfVgZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P+lBXBY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E0B606A31A;
	Wed, 23 Dec 2026 10:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P+lBXBY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5621F000D9;
	Wed, 23 Dec 2026 10:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798020599;
	bh=GaD2xhEmHLOq22zfpsKFQpcluCwAbMGOzjX+tiwLHqA=;
	h=From:To:Cc:Subject:Date;
	b=P+lBXBY+ovjnVWkctDvpne+CriEBj2nkobvb+jn2mpIWujKRXaGqBH8WbnlcEr69a
	 QTPaVJuSsJFEPS0jqjdbIKMroAb587hLFl8cXMvD7Cr1TMA4OY0rBCyI74UQRRlyX5
	 u7UWaPejfnBFrBe1JERs/uMfCgRa4NrtHCaSJDmQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 7.3.11
Date: Wed, 23 Dec 2026 11:10:29 +0100
Message-ID: <2026122330-neatness-manned-1fdd@gregkh>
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

I'm announcing the release of the 7.3.11 kernel.

All users of the 7.3 kernel series must upgrade.

The updated 7.3.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-7.3.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/filesystems/fsverity.rst                         |    8 
 Documentation/networking/bridge.rst                            |    5 
 Makefile                                                       |    5 
 arch/arm/include/asm/fixmap.h                                  |   10 
 arch/arm/mm/pv-fixup-asm.S                                     |   10 
 arch/arm/nwfpe/fpa11.h                                         |    7 
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi                 |    3 
 arch/arm64/include/asm/kvm_host.h                              |    1 
 arch/arm64/include/asm/kvm_mmu.h                               |    1 
 arch/arm64/kvm/arm.c                                           |    5 
 arch/arm64/kvm/at.c                                            |   66 ++
 arch/arm64/kvm/emulate-nested.c                                |    2 
 arch/arm64/kvm/guest.c                                         |    2 
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h                     |   37 -
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c                             |   12 
 arch/arm64/kvm/mmu.c                                           |   10 
 arch/arm64/kvm/nested.c                                        |    9 
 arch/arm64/kvm/sys_regs.c                                      |    6 
 arch/loongarch/include/asm/hw_breakpoint.h                     |    4 
 arch/loongarch/kernel/cacheinfo.c                              |    8 
 arch/loongarch/kernel/ftrace.c                                 |    2 
 arch/loongarch/kernel/hw_breakpoint.c                          |   18 
 arch/loongarch/kernel/kgdb.c                                   |    7 
 arch/loongarch/kernel/lbt.S                                    |    4 
 arch/loongarch/kernel/module.c                                 |   31 +
 arch/loongarch/kernel/ptrace.c                                 |    7 
 arch/loongarch/kernel/signal.c                                 |   52 +
 arch/loongarch/kernel/traps.c                                  |   30 -
 arch/loongarch/kernel/unaligned.c                              |    4 
 arch/loongarch/kernel/unwind_orc.c                             |    2 
 arch/loongarch/mm/fault.c                                      |    2 
 arch/loongarch/mm/tlb.c                                        |   22 
 arch/loongarch/net/bpf_jit.c                                   |   16 
 arch/loongarch/net/bpf_jit.h                                   |    6 
 arch/riscv/kernel/stacktrace.c                                 |    5 
 arch/s390/include/asm/dis.h                                    |    2 
 arch/s390/include/asm/kprobes.h                                |    7 
 arch/s390/include/asm/kvm_host_s390.h                          |    7 
 arch/s390/include/uapi/asm/uvdevice.h                          |    2 
 arch/s390/kernel/kprobes.c                                     |    3 
 arch/s390/kvm/gmap/dat.c                                       |    5 
 arch/s390/kvm/gmap/dat.h                                       |    5 
 arch/s390/kvm/gmap/faultin.c                                   |   27 -
 arch/s390/kvm/gmap/gmap.c                                      |  167 +++++-
 arch/s390/kvm/gmap/gmap.h                                      |    1 
 arch/s390/kvm/gmap/kvm_mmu.c                                   |   10 
 arch/s390/kvm/s390/gaccess.c                                   |    5 
 arch/s390/kvm/s390/interrupt.c                                 |   67 +-
 arch/s390/kvm/s390/priv.c                                      |   32 -
 arch/s390/kvm/s390/s390.c                                      |   28 -
 arch/s390/kvm/s390/vsie.c                                      |    3 
 arch/s390/lib/probes.c                                         |   35 -
 arch/x86/events/intel/uncore.c                                 |    2 
 arch/x86/hyperv/irqdomain.c                                    |    1 
 arch/x86/kvm/cpuid.c                                           |    8 
 arch/x86/kvm/lapic.c                                           |   80 ++-
 arch/x86/kvm/lapic.h                                           |    1 
 arch/x86/kvm/mmu.h                                             |   14 
 arch/x86/kvm/mmu/mmu.c                                         |   32 -
 arch/x86/kvm/mmu/page_track.c                                  |    4 
 arch/x86/kvm/x86.c                                             |    4 
 block/bdev.c                                                   |    2 
 crypto/algif_hash.c                                            |    2 
 drivers/accel/qaic/qaic_data.c                                 |    4 
 drivers/acpi/riscv/cppc.c                                      |   28 -
 drivers/amba/bus.c                                             |    6 
 drivers/crypto/intel/iaa/iaa_crypto.h                          |    3 
 drivers/crypto/intel/iaa/iaa_crypto_main.c                     |   16 
 drivers/crypto/nx/nx-common-powernv.c                          |    5 
 drivers/firewire/ohci.c                                        |    1 
 drivers/firewire/sbp2.c                                        |   34 -
 drivers/gpio/gpio-davinci.c                                    |    6 
 drivers/gpio/gpio-grgpio.c                                     |   21 
 drivers/gpio/gpio-mpsse.c                                      |   12 
 drivers/gpio/gpio-mvebu.c                                      |   85 ++-
 drivers/gpio/gpio-nomadik.c                                    |    2 
 drivers/gpio/gpio-pcie-idio-24.c                               |   12 
 drivers/gpio/gpio-rockchip.c                                   |   12 
 drivers/gpio/gpio-uniphier.c                                   |    9 
 drivers/gpio/gpiolib-acpi-core.c                               |   15 
 drivers/gpio/gpiolib.c                                         |   77 +-
 drivers/gpio/gpiolib.h                                         |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c                     |   15 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h                     |   10 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c               |    8 
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c               |   24 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c                        |   12 
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c                     |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c                       |    4 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c                        |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c                       |    1 
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c                        |    2 
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c                         |   23 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c                         |    2 
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c                         |    2 
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c                         |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                       |   19 
 drivers/gpu/drm/amd/amdkfd/kfd_device.c                        |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c               |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c               |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c               |    7 
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c                |    8 
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c                |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                          |   17 
 drivers/gpu/drm/amd/amdkfd/kfd_process.c                       |    8 
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c         |    2 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c      |    9 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c      |    6 
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    |   64 +-
 drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c |   26 
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                             |   31 -
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c                |   56 ++
 drivers/gpu/drm/bridge/ite-it66121.c                           |    2 
 drivers/gpu/drm/drm_edid.c                                     |    2 
 drivers/gpu/drm/drm_vblank.c                                   |   16 
 drivers/gpu/drm/exynos/exynos_dp.c                             |   41 -
 drivers/gpu/drm/exynos/exynos_drm_dpi.c                        |    7 
 drivers/gpu/drm/exynos/exynos_drm_fimd.c                       |   10 
 drivers/gpu/drm/exynos/exynos_drm_gem.c                        |    2 
 drivers/gpu/drm/exynos/exynos_drm_plane.c                      |    7 
 drivers/gpu/drm/exynos/exynos_drm_scaler.c                     |    4 
 drivers/gpu/drm/exynos/exynos_hdmi.c                           |    4 
 drivers/gpu/drm/hyperv/hyperv_drm_modeset.c                    |   24 
 drivers/gpu/drm/i915/display/skl_scaler.c                      |    2 
 drivers/gpu/drm/i915/i915_perf.c                               |   24 
 drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h |    9 
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h              |    2 
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c              |   16 
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild                 |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c                |   64 ++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h                 |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c          |   12 
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c                  |   16 
 drivers/gpu/drm/vkms/vkms_formats.c                            |   11 
 drivers/gpu/drm/xe/xe_guc_log.c                                |   83 +--
 drivers/gpu/drm/xe/xe_guc_submit.c                             |   12 
 drivers/gpu/drm/xe/xe_late_bind_fw.c                           |   12 
 drivers/hv/hv_kvp.c                                            |    5 
 drivers/hv/hv_snapshot.c                                       |    5 
 drivers/hv/mshv_root_hv_call.c                                 |   28 -
 drivers/hv/mshv_vtl_main.c                                     |    4 
 drivers/hv/vmbus_drv.c                                         |   52 +
 drivers/hwmon/adm1029.c                                        |    6 
 drivers/hwmon/adt7462.c                                        |   14 
 drivers/hwmon/aspeed-pwm-tacho.c                               |    6 
 drivers/hwmon/hwmon.c                                          |    6 
 drivers/hwmon/lm93.c                                           |    3 
 drivers/hwmon/max6639.c                                        |    2 
 drivers/hwmon/npcm750-pwm-fan.c                                |   19 
 drivers/i2c/busses/i2c-cadence.c                               |    3 
 drivers/i2c/busses/i2c-imx.c                                   |   43 -
 drivers/i2c/busses/i2c-mlxbf.c                                 |   11 
 drivers/i2c/busses/i2c-mt65xx.c                                |   36 -
 drivers/i2c/busses/i2c-mxs.c                                   |    9 
 drivers/i2c/busses/i2c-rk3x.c                                  |    2 
 drivers/i2c/busses/i2c-virtio.c                                |   15 
 drivers/i2c/muxes/i2c-mux-pca954x.c                            |   12 
 drivers/misc/fastrpc.c                                         |  264 +++++++---
 drivers/misc/lkdtm/bugs.c                                      |    6 
 drivers/misc/lkdtm/usercopy.c                                  |   28 -
 drivers/net/ethernet/broadcom/bgmac.c                          |   13 
 drivers/net/ethernet/broadcom/bnxt/bnxt.c                      |   47 +
 drivers/net/ethernet/intel/i40e/i40e_xsk.c                     |    3 
 drivers/net/ethernet/intel/idpf/idpf.h                         |   10 
 drivers/net/ethernet/intel/idpf/idpf_lib.c                     |   12 
 drivers/net/ethernet/intel/idpf/idpf_main.c                    |   11 
 drivers/net/ethernet/intel/idpf/idpf_ptp.c                     |   16 
 drivers/net/ethernet/intel/idpf/idpf_txrx.c                    |   71 +-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c                |   49 +
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.h                |    1 
 drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c            |    3 
 drivers/net/ethernet/intel/igb/igb_xsk.c                       |    3 
 drivers/net/ethernet/intel/igc/igc_main.c                      |    3 
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c                   |    3 
 drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c          |    3 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c              |   13 
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c               |   13 
 drivers/net/macsec.c                                           |    3 
 drivers/net/macvlan.c                                          |    2 
 drivers/net/ppp/pppoe.c                                        |    2 
 drivers/net/ppp/pppox.c                                        |   48 +
 drivers/net/tap.c                                              |    2 
 drivers/net/tun.c                                              |   16 
 drivers/net/tun_vnet.h                                         |    3 
 drivers/net/veth.c                                             |   30 -
 drivers/nvdimm/virtio_pmem.c                                   |    1 
 drivers/nvmem/core.c                                           |   11 
 drivers/pci/controller/dwc/pcie-designware.c                   |    3 
 drivers/pci/controller/pci-hyperv.c                            |   11 
 drivers/pinctrl/pinctrl-ingenic.c                              |    2 
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c                       |   58 ++
 drivers/pinctrl/qcom/pinctrl-sm8750.c                          |    1 
 drivers/platform/loongarch/loongson-laptop.c                   |   25 
 drivers/pmdomain/actions/owl-sps.c                             |   14 
 drivers/pmdomain/arm/scpi_pm_domain.c                          |   41 +
 drivers/pmdomain/imx/gpc.c                                     |   28 -
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c                         |   29 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c                   |    5 
 drivers/pmdomain/mediatek/mtk-pm-domains.c                     |   11 
 drivers/pmdomain/rockchip/pm-domains.c                         |   33 +
 drivers/pmdomain/samsung/exynos-pm-domains.c                   |   17 
 drivers/pmdomain/starfive/jh71xx-pmu.c                         |   13 
 drivers/pmdomain/sunxi/sun20i-ppu.c                            |   20 
 drivers/pmdomain/sunxi/sun55i-pck600.c                         |    1 
 drivers/pmdomain/ti/ti_sci_pm_domains.c                        |   22 
 drivers/reset/core.c                                           |    2 
 drivers/s390/char/tape_core.c                                  |    1 
 drivers/s390/char/uvdevice.c                                   |    2 
 drivers/s390/cio/vfio_ccw_ops.c                                |    8 
 drivers/s390/crypto/zcrypt_api.c                               |   17 
 drivers/spi/spi-omap2-mcspi.c                                  |    3 
 drivers/usb/host/pci-quirks.c                                  |   13 
 drivers/vdpa/mlx5/core/mlx5_vdpa.h                             |    2 
 drivers/vdpa/mlx5/core/mr.c                                    |   23 
 drivers/vdpa/mlx5/net/mlx5_vnet.c                              |   18 
 drivers/vdpa/vdpa_user/iova_domain.c                           |    2 
 drivers/vhost/vdpa.c                                           |    5 
 drivers/virtio/virtio_balloon.c                                |   59 +-
 drivers/virtio/virtio_ring.c                                   |  127 ++++
 drivers/watchdog/booke_wdt.c                                   |   33 +
 drivers/watchdog/dw_wdt.c                                      |   50 +
 drivers/watchdog/imx2_wdt.c                                    |   30 -
 drivers/watchdog/octeon-wdt-main.c                             |   59 +-
 drivers/watchdog/orion_wdt.c                                   |  127 +++-
 drivers/watchdog/qcom-wdt.c                                    |    9 
 drivers/watchdog/realtek_otto_wdt.c                            |    2 
 fs/autofs/autofs_i.h                                           |    4 
 fs/autofs/expire.c                                             |   13 
 fs/autofs/inode.c                                              |    1 
 fs/fs-writeback.c                                              |    7 
 fs/fuse/dax.c                                                  |    2 
 fs/fuse/dir.c                                                  |    2 
 fs/fuse/file.c                                                 |   12 
 fs/fuse/fuse_i.h                                               |    4 
 fs/fuse/inode.c                                                |   60 +-
 fs/fuse/iomode.c                                               |    2 
 fs/internal.h                                                  |    1 
 fs/iomap/direct-io.c                                           |   46 -
 fs/kernfs/dir.c                                                |   37 -
 fs/kernfs/file.c                                               |   13 
 fs/locks.c                                                     |    3 
 fs/mnt_idmapping.c                                             |   37 +
 fs/namei.c                                                     |   11 
 fs/ntfs3/dir.c                                                 |    5 
 fs/ntfs3/file.c                                                |    4 
 fs/open.c                                                      |    6 
 fs/overlayfs/inode.c                                           |   12 
 fs/overlayfs/namei.c                                           |    3 
 fs/overlayfs/super.c                                           |    6 
 fs/overlayfs/xattrs.c                                          |    8 
 fs/pidfs.c                                                     |    6 
 fs/read_write.c                                                |    1 
 fs/splice.c                                                    |   22 
 fs/verity/enable.c                                             |   83 +--
 include/linux/fsverity.h                                       |    9 
 include/linux/hyperv.h                                         |    1 
 include/linux/if_pppox.h                                       |    4 
 include/linux/mm.h                                             |    5 
 include/linux/mnt_idmapping.h                                  |    1 
 include/linux/nospec.h                                         |    8 
 include/linux/virtio.h                                         |    2 
 include/net/libeth/tx.h                                        |    8 
 include/net/libeth/xdp.h                                       |    9 
 include/net/libeth/xsk.h                                       |    6 
 include/net/pkt_cls.h                                          |   10 
 include/net/xsk_buff_pool.h                                    |    3 
 include/uapi/linux/vduse.h                                     |    6 
 init/do_mounts_initrd.c                                        |    3 
 io_uring/futex.c                                               |    6 
 io_uring/io_uring.c                                            |    3 
 io_uring/rsrc.c                                                |   42 +
 io_uring/waitid.c                                              |    4 
 kernel/events/core.c                                           |   14 
 kernel/events/uprobes.c                                        |   24 
 kernel/fork.c                                                  |    2 
 kernel/kprobes.c                                               |  211 +++++--
 kernel/sched/ext/ext.c                                         |   96 ++-
 kernel/sched/ext/sub.c                                         |   27 -
 kernel/sched/sched.h                                           |    3 
 kernel/trace/trace_events.c                                    |    5 
 kernel/trace/trace_syscalls.c                                  |    6 
 kernel/tsacct.c                                                |    6 
 lib/bootconfig.c                                               |    7 
 mm/huge_memory.c                                               |    6 
 net/8021q/vlan_dev.c                                           |   36 +
 net/bluetooth/hci_conn.c                                       |    9 
 net/bridge/br_netfilter_hooks.c                                |   33 -
 net/can/gw.c                                                   |    4 
 net/can/j1939/bus.c                                            |    4 
 net/core/dev.c                                                 |    1 
 net/core/gso.c                                                 |    4 
 net/core/rtnetlink.c                                           |   32 -
 net/core/skbuff.c                                              |   42 +
 net/core/xdp.c                                                 |   40 +
 net/ipv4/igmp.c                                                |    3 
 net/ipv4/inet_connection_sock.c                                |    3 
 net/ipv4/inet_hashtables.c                                     |   12 
 net/ipv4/ip_input.c                                            |    7 
 net/ipv4/ipmr.c                                                |    5 
 net/ipv4/route.c                                               |    3 
 net/ipv4/tcp.c                                                 |    8 
 net/ipv4/tcp_input.c                                           |    5 
 net/ipv4/tcp_ipv4.c                                            |   28 +
 net/ipv4/tcp_metrics.c                                         |   49 +
 net/ipv4/tcp_minisocks.c                                       |    4 
 net/ipv4/tcp_offload.c                                         |    3 
 net/ipv4/tcp_output.c                                          |   25 
 net/ipv4/udp.c                                                 |   15 
 net/ipv4/udp_offload.c                                         |    3 
 net/ipv6/ioam6_iptunnel.c                                      |    8 
 net/ipv6/ip6_input.c                                           |    5 
 net/ipv6/mcast.c                                               |    3 
 net/ipv6/tcp_ipv6.c                                            |    6 
 net/ipv6/tcpv6_offload.c                                       |    3 
 net/ipv6/udp_offload.c                                         |    3 
 net/mptcp/mib.h                                                |    2 
 net/mptcp/options.c                                            |   19 
 net/mptcp/protocol.c                                           |  130 +++-
 net/mptcp/protocol.h                                           |   13 
 net/mptcp/subflow.c                                            |   25 
 net/packet/af_packet.c                                         |    3 
 net/sched/cls_flower.c                                         |   12 
 net/sched/sch_api.c                                            |    8 
 net/sched/sch_taprio.c                                         |    8 
 net/tipc/name_distr.c                                          |    1 
 net/tipc/node.c                                                |    7 
 net/tls/tls_device_fallback.c                                  |    2 
 net/x25/af_x25.c                                               |    1 
 net/x25/x25_route.c                                            |    6 
 net/xdp/xsk.c                                                  |   27 -
 net/xdp/xsk_buff_pool.c                                        |    2 
 scripts/Makefile.warn                                          |    1 
 scripts/bash-completion/make                                   |    1 
 scripts/kconfig/merge_config.sh                                |    5 
 sound/hda/codecs/realtek/alc269.c                              |    5 
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c                  |    6 
 sound/soc/fsl/fsl_sai.c                                        |    5 
 sound/soc/soc-ops.c                                            |    9 
 tools/bootconfig/main.c                                        |    9 
 tools/bootconfig/test-bootconfig.sh                            |   52 +
 tools/hv/hv_kvp_daemon.c                                       |   15 
 341 files changed, 4230 insertions(+), 1483 deletions(-)

Aashish Sharma (1):
      KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()

Alastair D'Silva (1):
      pmdomain: sunxi: pck600: Initialize pd->pck in probe

Alex Deucher (1):
      drm/amdgpu/gfx11: disable gfx pipe1 support

Alice Guo (1):
      watchdog: imx2_wdt: Allow deferred probe

Amir Goldstein (2):
      ovl: do not report atomic write limits in statx
      ovl: compare lower idmaps by their mappings

Anandu Krishnan E (1):
      misc: fastrpc: fix context leak and hang on signal-interrupted invoke

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Andrea Righi (2):
      sched_ext: Queue the kick_sync wait from set_next_task_scx()
      sched/core: Avoid requeueing a singleton balance callback

Andrew Morton (1):
      kernfs: fix a race on the count of mmapped files

Andrey Derkach (1):
      pinctrl: qcom: lpass-lpi: Don't touch reserved pins

Andrey Misiurov (1):
      Drivers: hv: util: Fix transport teardown on util_probe() failure

Anh Nguyen Hoang (1):
      vlan: Inherit rx_uses_md_dst in the MACsec offload ops

Anmeng Zhang (1):
      riscv: stacktrace: Fix NULL task pointer in ftrace_graph_ret_addr()

Anup Vishwakarma (1):
      watchdog: qcom: do not modify the platform resource in probe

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
      hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
      hwmon: (lm93) fix out-of-bounds read of lm93_interval_map

Ayush Yaduvanshi (1):
      idpf: fix kernel-doc parameter descriptions

Bart Van Assche (1):
      hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names

Bartosz Golaszewski (3):
      Revert "gpiolib: remove redundant callback check"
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

Bradley Morgan (1):
      kprobes: use DEFINE_DEBUGFS_ATTRIBUTE for the enabled knob

Ce Sun (1):
      drm/amdgpu: skip ras error reset in gpu reset only when uniras is enabled

Chen-Yu Tsai (1):
      drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format

Chris Bannister (1):
      rtnetlink: queue the rtnl_getlink() reply before releasing RTNL

Chris Mason (12):
      ovl: check ownership before changing system.* xattrs
      ovl: reject file handles with len below the header size
      mptcp: arm the rtx timer if a push leaves data behind
      mptcp: close a subflow reset for a bad mapping
      mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
      mptcp: do not fallback while old data is in flight
      mptcp: stop resending data to a peer that fell back
      fork: make init_task the parent of idle tasks
      tsacct: don't read the leader of a reaped thread
      iomap: don't report -EINTR from direct I/O to fserror
      tls: fix length underflow in tls_enc_record()
      tcp: fall back to a copy at the folio refcount limit

Christian Aurich Zanettini Martins (1):
      fs/ntfs3: fix double ni_unlock() in ntfs_readdir()

Christian Borntraeger (1):
      KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved

ChunYuZhiQiang (1):
      gpio: bound the gpiochip ID allocation

Claudio Imbrenda (19):
      KVM: s390: Disallow 2G pages for guests up to 2G
      KVM: s390: Fix *_test_and_clear_softdirty() functions
      KVM: s390: Fix _crste_fc1()
      KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
      KVM: s390: Fix dat_split_crste()
      KVM: s390: Fix minor UB issue
      KVM: s390: Fix noinstr for sie64a()
      KVM: s390: Fix potential leak in kvm_s390_get_io_int()
      KVM: s390: Fix race in _do_shadow_crste()
      KVM: s390: Fix race in gmap_clear_young_pte()
      KVM: s390: Fix soft-dirty handling in _gmap_link()
      KVM: s390: Only allocate page table when cmma is enabled
      KVM: s390: Properly adjust page size before calling _gmap_link()
      KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
      KVM: s390: Small miscellaneous CMMA fixes
      KVM: s390: ucontrol: Do not mask -ENOMEM when translating
      KVM: s390: vsie: Fix improper shadowing of non-present host ptes
      KVM: s390: Fix NULL ptr dereferences in case of gisa race
      KVM: s390: Fix race in handle_essa()

Dan Carpenter (4):
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Reset MMIO state when committing a nested exception
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation

Daniel von Mitschke (1):
      firewire: sbp2: use coherent DMA for the management ORB login response

David Carlier (1):
      tracing/syscalls: Fix the user string argument of kexec_file_load

David Hildenbrand (Arm) (1):
      net: skbuff: limit folio refcount when rearranging skb frags

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Dickson Wu (1):
      net/sched: protect indev name lookup with RCU

Dimitri Daskalakis (1):
      net/mlx5e: Hold netdev instance lock for XDP features on profile change

Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Emil Tantilov (2):
      idpf: fix use-after-free in the PTP auxiliary worker
      idpf: release PTP before freeing vports on the init task error path

Eric Biggers (1):
      fsverity: Hold inode lock while building the Merkle tree

Eric Dumazet (1):
      tcp: fix divide by zero in tcp_rcvbuf_grow()

Eric Hagberg (2):
      ipv4: igmp: do not send empty MODE_IS_INCLUDE records
      ipv6: mcast: do not send empty MODE_IS_INCLUDE records

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Fei Yu (1):
      crypto: iaa - Only set cache control when the device supports it

Fengnan Chang (1):
      iomap: only poll direct I/O that is a single bio

Florian Westphal (1):
      netfilter: disable br_netfilter in user namespaces

Frank Min (3):
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading

Fuad Tabba (1):
      KVM: arm64: Fix THP block mapping when the PMD level is folded

Gabriele Monaco (1):
      kbuild: fix bash-completion for make on newer versions

George Guo (2):
      LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
      LoongArch: Fix PCALA64 relocations across a page in modules

Gianfranco Mariotti (2):
      i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
      i2c: mxs: terminate and unmap DMA before releasing bounce buffer

Gleb Chesnokov (1):
      block: drop the claim on a rejected write open by path

Greg Kroah-Hartman (1):
      Linux 7.3.11

Guanxin Li (1):
      perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

Guenter Roeck (1):
      hwmon: (core) Only set show/store callbacks when permissions allow

Guo Zihao (2):
      gpio: grgpio: compare the irqmap size with the number of entries used
      gpio: grgpio: reject irqmap values outside the uirqs array

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group

Hamza Mahfooz (2):
      PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0
      drm/hyperv: wait for flip_done instead of vblanks in commit tail

Hang Zhengyang (1):
      sched_ext: Don't enable a task twice when it migrates during fork

Hanlu Li (1):
      LoongArch: Handle faults when saving and restoring FTOP

Haoran Wang (1):
      accel/qaic: hold dma_resv lock when mapping imported buffers

Haoyu Sun (3):
      LoongArch: Avoid livelock when saving sctx_info in signal frame
      LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
      LoongArch: Probe ftop instead of eflags for LBT sigcontext access

Heiko Carstens (1):
      s390/probes: Add missing fixup for bctgr and bic

Himal Prasad Ghimiray (1):
      drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset

Hui Peng (2):
      io_uring: check for room before posting the dummy skip CQE
      io_uring/rsrc: fix accounting for cloned buffers with huge pages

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

James Fu (1):
      ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a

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

Jesse Zhang (3):
      drm/amdkfd: Fix overlapping MQD update flags
      drm/amdkfd: Report the full SDMA firmware version
      drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Jiale Yao (3):
      Drivers: hv: vmbus: copy dynamic IDs before dropping the lock
      Drivers: hv: vmbus: prevent duplicate dynamic IDs
      drm/exynos: fimd: handle runtime resume failure for DP clock

Jiawen Liu (2):
      pmdomain: imx: gpc: Abort power-on on reset clock failure
      pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors

Josef Bacik (6):
      KVM: x86: Cancel the hypervisor timer before the local APIC's hrtimer
      kernfs: deactivate a new node before publishing its id
      kernfs: RCU free a new node that was already in the idr
      kernfs: don't take a failed id allocation for a wrap
      pidfs: don't report ppid 0 for a task being reaped
      hwmon: (npcm750-pwm-fan) serialize PWM register updates

Juan Agustin Niccolini (5):
      ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
      tcp: fix IPv4/IPv6 type confusion on receive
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

Justin M. Forbes (1):
      crypto: algif_hash - Allow hmac(sha512) for unpriviledged users

Kajetan Puchalski (1):
      KVM: arm64: Mark HACR_EL2 as non-VNCR

Karthik Poosa (1):
      drm/xe/xe_late_bind_fw: Correct fan count parsing

Kazuki Shimizu (1):
      watchdog: realtek_otto: do not sleep in the restart handler

Krystian Kaniewski (1):
      net/sched: taprio: fix race between taprio_change() and advance_sched()

Kuniyuki Iwashima (3):
      tcp: Don't allow changing l3mdev between bind() and listen().
      tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and __inet_inherit_port().
      tcp: Fix MTU probe with zerocopy or devmem skb.

Kyuwon Cho (5):
      splice: clamp an over-reported sendmsg result in splice_to_socket()
      macvlan: reset conntrack on broadcast delivery
      autofs: use a generation counter for expiry waiters
      tracing: Fix double free of event probe data on registration failure
      net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()

Lee Jones (9):
      gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
      gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
      gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      gpiolib: Avoid undersized array bitmap in set fastpath
      watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock
      watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
      firewire: ohci: Cancel isochronous work before freeing context

Linus Torvalds (1):
      nospec: hide the resulting array index mask from the compiler too

Luca Ceresoli (1):
      drm/bridge: ite-it66121: fix silent probe regression due to reset timing

Luo Qiu (1):
      platform/loongarch: laptop: Fix backlight device lifetime on unload

Maciej Strozek (1):
      ASoC: ops: Fix volume limit for SX controls

Marc Zyngier (2):
      KVM: arm64: Fix fault reporting when the walk configuration is invalid
      KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size

Marcin Mennemann (1):
      fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed and dedup files

Marek Kroemeke (1):
      veth: order rx_notify_masked store before __napi_schedule()

Marek Szyprowski (3):
      drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks
      ARM: 9530/1: amba: Fix race condition during DMA configure at IOMMU probe time
      ARM: 9534/1: mm: update fixmap PMD in LPAE physical address switch code

Mario Limonciello (1):
      Revert "usb: pci-quirks: always assert xHCI OS ownership"

Mark Brown (1):
      KVM: arm64: Handle trapped reads of SCTLR2_EL2

Markus Klotzbuecher (1):
      spi: omap2-mcspi: align the K3 DMA transfer limit

Masami Hiramatsu (Google) (4):
      kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
      kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
      bootconfig: Reject unexpected data after null character
      tools/bootconfig: Add tests for unclosed brace position and mixed-kv limits

Matthieu Baerts (NGI0) (5):
      mptcp: return EOF after a DATA_FIN, as TCP does
      mptcp: reset the subflow on abort after fallback
      mptcp: send the infinite map in a single segment
      mptcp: start close timeout on initial sf shutdown
      mptcp: don't resend data acked without MPTCP opts

Mehmet Fide (3):
      i2c: imx: do not carry the interrupt status over to the next transfer
      i2c: imx: wait for a DMA transfer in one helper
      i2c: imx: unmap the DMA buffer when a transfer is terminated

Michael Chen (1):
      drm/amdgpu: send MES limit_single_process change on the scheduler pipe

Michael Greenberg (1):
      namei: don't count symlinks twice when a lookup restarts

Michael S. Tsirkin (2):
      virtio_ring: add virtqueue_enable_cb_delayed_max
      virtio_balloon: submit reported pages as individual buffers

Miklos Szeredi (4):
      fuse: use "vdax" naming for virtiofs DAX
      virtiofs: fix DAX range leak on unmount
      fuse: don't take a lookup count on the root inode
      virtiofs: fix forget leak on submount unmount

Minase Ray (1):
      hwmon: (max6639) Fix NULL pointer dereference in suspend/resume

Mohamed Ahmed (3):
      drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
      drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
      drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM

Naman Jain (2):
      x86/hyperv: Set irq_retrigger for root partition PCI/MSI irqchip
      mshv_vtl: Recheck pending work with interrupts disabled

Nathan Chancellor (3):
      lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()
      lkdtm/bugs: Remove volatile from element_count
      kbuild: Move clang's -Wunsequenced-volatile to W=2

Nickolai Zeldovich (1):
      io_uring/waitid: return -EAGAIN for a non-blocking pidfd

Nicolas Dichtel (1):
      pppox: drop queued packets on channel handoff

Nikolai Dokutovich (3):
      uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
      uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
      vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc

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

Pavee Zheng (1):
      writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Petr Pavlu (1):
      watchdog: Replace __MODULE_STRING() with __stringify()

Pierre-Eric Pelloux-Prayer (3):
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
      drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc

Prike Liang (1):
      drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

Priya Hosur (2):
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Qing Wang (1):
      perf/core: Fix missing namespace and cgroup sideband records

Quanye Yang (1):
      mptcp: annotate lockless access to sk->sk_err

Ratheesh Kannoth (1):
      octeontx2-af: cn20k: fix X2 rule in X4 slot matching all traffic

Rosen Penev (9):
      watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
      watchdog: booke_wdt: wait for the other CPUs to update the watchdog
      watchdog: orion: clear pending timer events when stopping on Armada
      watchdog: orion: apply a new pretimeout immediately
      gpio: mvebu: report the PWM polarity in .get_state()
      gpio: mvebu: restore line configuration in the noirq phase
      net: bgmac: rate limit RX error messages
      net: bgmac: fix RX frame length check
      watchdog: orion: arm the pretimeout timer only when a pretimeout is set

Ryan Neph (2):
      drm/xe/guc: Fix chunk boundary overrun in crash dump check
      drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB

Sanman Pradhan (3):
      nvmem: core: reject reads and writes beyond the device size
      i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()
      i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain

Sasha Levin (1):
      ipv6: ioam6: skip inline insertion when the payload would not fit

Sean Christopherson (9):
      KVM: x86/mmu: Allocate shadow paging metadata only from core KVM_RUN loop
      KVM: x86/mmu: Allocate shadow paging metadata under slots_lock, not slots_arch_lock
      KVM: x86: Don't fall back to hrtimer when switching from hrtimer to hv timer
      KVM: x86: Compute the LVTT mask on-demand
      KVM: x86: Force one-shot if the guest puts the local APIC timer into a reserved mode
      KVM: x86: Explicitly cancel the hypervisor timer on writes to MSR_IA32_TSC_DEADLINE
      KVM: x86: Preserve expired_tscdeadline if the vCPU has a queued timer IRQ
      KVM: x86: Fully reset APIC timer when disarming/postponing deadline/expiration
      KVM: x86: Cancel the HV timer when updating the divide count

Sebastian Reichel (1):
      i2c: rk3x: Do not sleep in atomic polling transfers

Seth Langer (1):
      kconfig: merge_config.sh: preserve mismatch warnings with -r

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

Song Yan (1):
      ovl: do not revalidate disconnected real dentries

Stefan Ghetu (2):
      watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver data
      watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Sven Schnelle (4):
      s390/dis: Mark insn_length() __always_inline
      s390/probes: Blacklist functions to avoid recursion
      s390/kprobes: Ignore exceptions from user space
      s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey

Swark Yang (1):
      i2c: cadence: Preserve control register settings when clearing slave FIFO

Syh-Xiong (1):
      hwmon: (adt7462) Handle TOCTOU in fan_show()

Tao Cui (3):
      LoongArch: Fix return address offset in function graph tracing
      LoongArch: Use larch_insn_read() for the step target instruction
      LoongArch: Use pmdp_get() in spurious_fault()

Tejun Heo (1):
      sched_ext: Fix the stall watchdog testing and blaming the wrong sched under bypass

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

Tian Xun Ng (3):
      idpf: ignore Tx timestamp replies once removal has started
      idpf: ignore link events once removal has started
      idpf: keep the mailbox up while tearing down vports on shutdown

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

Tom Chung (6):
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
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

Vinayak Katoch (2):
      misc: fastrpc: fix init ordering race in rpmsg probe
      misc: fastrpc: make put_work scheduling lock-free

Vitor Soares (1):
      pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Wang Yechao (1):
      ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads

Weiming Shi (1):
      net/sched: fix rate estimator use-after-free when clearing NOLOCK

Wentao Liang (1):
      drm/exynos: dpi: fix panel node reference leak

William Palacek (1):
      drm/amdkfd: fix eviction of a secondary context used after execve()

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

Yongqiang Sun (1):
      drm/amdkfd: reject KFD fd inherited across execve

Yuanfu Xie (1):
      hwmon: (aspeed-pwm-tacho) init cooling device before publishing

Yuho Choi (5):
      mshv: Don't free overlay pages after a failed unmap
      Revert "i2c: virtio: Avoid hang by using interruptible completion wait"
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
      idpf: Fix vport IRQ name leak on request failure
      vfio/ccw: Flush notoper_work before returning from reset

Zhendong Liu (1):
      pinctrl: qcom: sm8750: add the I2C strong pull-up bit

Zhenwen Liang (2):
      mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load
      fs: order the i_readcount increment before the break_lease() check

Ziheng Wei (1):
      gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()

Zijie Zhao (1):
      crypto: nx - Fix double of_node_put() in find_nx_device_tree()

Zizhen Liu (1):
      iomap: don't read iocb->ki_pos after queueing a simple direct read

chenglong ma (1):
      vduse: don't set VM_IO on the domain file mapping

mahuixin (1):
      tools/bootconfig: Return parse errors for standalone configs

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap

