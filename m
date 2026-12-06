Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560312;
	b=mEN9gdidR6io/Fg4sH3X62QMGvr9XMEe99dRvPgq2p1UbvPe+Vl0OISkLLpL+yWDMnIc
	 ECtF2XtPM/QKaKvnz8bzkizXC+Xgpi54Jhwee7tlkwDbS1zvC/8PfisGl/QRnVclRiuoA
	 LVMIs3ZGMHPjMW26kbAhuSUy6mjeVCEpI3Awad+gHU34c09BWzW/6I9iqP+P3ivOPDonx
	 m21QM9RAYqlnD/VdumALElmezO2ss5An7gUXQzP9jxr2SI55701gtjISkY2+CwQL+/yI+
	 ptNXUBuZW6lqdhN5hfyV8HUOwEAu+AOjNA+AhFJRdpZXsadoXPy9UK2kfjTlOh9qgKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZlTB1azNC4pZoyQHf9adKX6sylCV8Z5SBRLurLoqeWo=;
	b=JzGtnu1NcqlDSJekEXkQZvrQH9abjR3dwtWhXh/O5tT655Ts+zq5XtgT1YDc5DyW+oo7
	 k7rIQbYHovIah3FQwtnjWZqyCdT3JNowVPhpgwiurqs0SqIDlToNW3LK3vhGzUtcJetoY
	 mynpk8gUP8UdV0fwd1jquFwc12irMJhQRi4UDOR7bWwoE9Az8c0lnorgpbrxuP5sPuo0J
	 tRLZnrhxWHty+K31Ym5P5vl4+9nR4b2BL1ZotIfIA6xFjgsqOZ9oQ3U0ENW8YRPbX399r
	 BoRROWyH7Y8HHCiu/xBsBODVPto16MVgXHMD1QYsngCefAOGp8sDB1tHexAbB24fFUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tU2Ci1Dm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7AB606A6AE;
	Sun,  6 Dec 2026 12:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tU2Ci1Dm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 836031F00A10;
	Sun,  6 Dec 2026 12:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796560312;
	bh=ZlTB1azNC4pZoyQHf9adKX6sylCV8Z5SBRLurLoqeWo=;
	h=From:To:Cc:Subject:Date;
	b=tU2Ci1DmiJ3o9aJgPfo8tQ8gIrrBYjvEwhT4E9q7+GgwEbxk/g6jti4v3uBSs/6ul
	 RJxEU+u3smAmjjXHTAhFHGRBIWER7YbHariQr36iC+w2Gdi4tnkme5jcBs1rlpEuAu
	 Guzw7LC5iyJunjFCI4kkMKvY09s60SsUqij3gwPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.12.121
Date: Sun,  6 Dec 2026 21:31:38 +0900
Message-ID: <2026120639-untidy-stroller-7e1a@gregkh>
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

I'm announcing the release of the 6.12.121 kernel.

All users of the 6.12 kernel series must upgrade.

The updated 6.12.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.12.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/trace/boottime-trace.rst                         |    8 
 Makefile                                                       |    2 
 arch/arc/include/asm/io.h                                      |   13 
 arch/arm64/boot/dts/st/stm32mp231.dtsi                         |   16 
 arch/arm64/boot/dts/st/stm32mp233.dtsi                         |    1 
 arch/arm64/boot/dts/st/stm32mp251.dtsi                         |   14 
 arch/arm64/boot/dts/st/stm32mp253.dtsi                         |    1 
 arch/arm64/include/asm/kexec.h                                 |    2 
 arch/arm64/kernel/machine_kexec.c                              |    7 
 arch/arm64/kernel/relocate_kernel.S                            |   11 
 arch/arm64/kernel/suspend.c                                    |   23 
 arch/arm64/kernel/vmlinux.lds.S                                |    5 
 arch/parisc/kernel/entry.S                                     |    4 
 arch/parisc/kernel/ftrace.c                                    |    2 
 arch/parisc/kernel/irq.c                                       |    4 
 arch/powerpc/include/asm/hw_irq.h                              |    2 
 arch/powerpc/kernel/eeh.c                                      |    6 
 arch/powerpc/kernel/module_32.c                                |    3 
 arch/powerpc/kvm/book3s_64_mmu_hv.c                            |   33 
 arch/powerpc/kvm/book3s_hv.c                                   |    4 
 arch/powerpc/kvm/book3s_hv_nested.c                            |   34 
 arch/powerpc/kvm/book3s_xive.c                                 |    5 
 arch/powerpc/xmon/xmon.c                                       |    3 
 arch/riscv/kernel/efi.c                                        |    2 
 arch/riscv/kernel/entry.S                                      |    6 
 arch/s390/appldata/appldata_base.c                             |   12 
 arch/s390/kernel/cert_store.c                                  |  108 +
 arch/x86/kernel/apic/msi.c                                     |    2 
 arch/x86/kernel/cpu/mce/core.c                                 |   18 
 block/blk-iocost.c                                             |    3 
 block/blk-settings.c                                           |    2 
 block/blk-sysfs.c                                              |   19 
 block/ioctl.c                                                  |   13 
 drivers/acpi/device_pm.c                                       |   15 
 drivers/acpi/glue.c                                            |    8 
 drivers/ata/libata-scsi.c                                      |    2 
 drivers/base/devres.c                                          |   34 
 drivers/bluetooth/btusb.c                                      |   10 
 drivers/bluetooth/hci_qca.c                                    |    1 
 drivers/char/tpm/tpm-dev-common.c                              |   12 
 drivers/comedi/drivers/comedi_bond.c                           |   24 
 drivers/cpufreq/cppc_cpufreq.c                                 |   14 
 drivers/cpufreq/cpufreq.c                                      |  147 +-
 drivers/cpufreq/freq_table.c                                   |    4 
 drivers/cpufreq/intel_pstate.c                                 |   26 
 drivers/crypto/nx/nx.c                                         |    2 
 drivers/dma/idxd/cdev.c                                        |    1 
 drivers/dma/sh/rcar-dmac.c                                     |    4 
 drivers/dma/stm32/stm32-mdma.c                                 |    1 
 drivers/edac/i5000_edac.c                                      |    4 
 drivers/firmware/arm_scmi/notify.c                             |    4 
 drivers/firmware/arm_scmi/transports/Kconfig                   |    2 
 drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c            |   16 
 drivers/gpio/gpio-davinci.c                                    |   12 
 drivers/gpio/gpio-ljca.c                                       |   11 
 drivers/gpio/gpio-mvebu.c                                      |   24 
 drivers/gpio/gpio-virtio.c                                     |   13 
 drivers/gpio/gpiolib.c                                         |   53 
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c               |   13 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c                        |   33 
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c                          |    7 
 drivers/gpu/drm/amd/amdgpu/soc21.c                             |    3 
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c                       |    2 
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c                       |   20 
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                          |    5 
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c         |   32 
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c                         |    4 
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c                           |   65 -
 drivers/gpu/drm/amd/display/dc/core/dc.c                       |    2 
 drivers/gpu/drm/amd/display/modules/freesync/freesync.c        |   12 
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c            |   14 
 drivers/gpu/drm/ast/ast_mode.c                                 |   11 
 drivers/gpu/drm/gud/gud_drv.c                                  |   13 
 drivers/gpu/drm/i915/display/intel_ddi.c                       |    4 
 drivers/gpu/drm/i915/i915_vma.c                                |    2 
 drivers/gpu/drm/i915/i915_vma_types.h                          |    3 
 drivers/gpu/drm/imagination/pvr_queue.c                        |    3 
 drivers/gpu/drm/meson/meson_encoder_dsi.c                      |    2 
 drivers/gpu/drm/msm/msm_drv.c                                  |    3 
 drivers/gpu/drm/nouveau/nouveau_display.c                      |   11 
 drivers/gpu/drm/nouveau/nouveau_sched.c                        |    6 
 drivers/gpu/drm/radeon/radeon_atombios.c                       |   22 
 drivers/gpu/drm/radeon/radeon_atpx_handler.c                   |   13 
 drivers/gpu/drm/vc4/vc4_bo.c                                   |   43 
 drivers/gpu/drm/vc4/vc4_drv.h                                  |   15 
 drivers/gpu/drm/vc4/vc4_gem.c                                  |   20 
 drivers/gpu/drm/vc4/vc4_v3d.c                                  |    7 
 drivers/gpu/drm/vc4/vc4_validate.c                             |   15 
 drivers/gpu/drm/vc4/vc4_validate_shaders.c                     |    7 
 drivers/gpu/drm/virtio/virtgpu_drv.c                           |    9 
 drivers/gpu/drm/vmwgfx/vmwgfx_bo.c                             |    3 
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c                        |  200 +++
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                            |   11 
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c                  |   55 -
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                            |    5 
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                            |   21 
 drivers/gpu/drm/vmwgfx/vmwgfx_resource.c                       |    1 
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c                        |   22 
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h                     |   13 
 drivers/hid/hid-letsketch.c                                    |   21 
 drivers/hid/hid-magicmouse.c                                   |    2 
 drivers/hid/hid-nintendo.c                                     |    2 
 drivers/hid/hid-sensor-custom.c                                |  119 +-
 drivers/hid/hid-sensor-hub.c                                   |   27 
 drivers/hid/hid-vivaldi-common.c                               |   87 -
 drivers/hwmon/ads7871.c                                        |    4 
 drivers/hwmon/dell-smm-hwmon.c                                 |    9 
 drivers/hwmon/nct6775-core.c                                   |   16 
 drivers/hwmon/sht3x.c                                          |    4 
 drivers/hwmon/w83791d.c                                        |    4 
 drivers/hwmon/w83792d.c                                        |    4 
 drivers/iio/adc/ad7923.c                                       |    1 
 drivers/iio/common/cros_ec_sensors/cros_ec_sensors.c           |    2 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c         |    2 
 drivers/iio/common/inv_sensors/inv_sensors_timestamp.c         |  136 +-
 drivers/iio/common/ms_sensors/ms_sensors_i2c.c                 |    2 
 drivers/iio/common/scmi_sensors/scmi_iio.c                     |   27 
 drivers/iio/humidity/hid-sensor-humidity.c                     |   14 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                     |   80 +
 drivers/iio/light/apds9306.c                                   |   19 
 drivers/iio/proximity/hx9023s.c                                |   16 
 drivers/iio/proximity/sx9360.c                                 |   29 
 drivers/iio/proximity/sx9500.c                                 |    6 
 drivers/iio/temperature/hid-sensor-temperature.c               |   14 
 drivers/infiniband/hw/mlx5/devx.c                              |    6 
 drivers/infiniband/hw/mlx5/main.c                              |    3 
 drivers/infiniband/sw/siw/siw.h                                |    1 
 drivers/infiniband/sw/siw/siw_mem.c                            |    2 
 drivers/infiniband/ulp/rtrs/rtrs-clt.c                         |    8 
 drivers/infiniband/ulp/srpt/ib_srpt.c                          |   21 
 drivers/infiniband/ulp/srpt/ib_srpt.h                          |    4 
 drivers/input/joystick/xpad.c                                  |    1 
 drivers/input/misc/da7280.c                                    |    1 
 drivers/input/mouse/cyapa.c                                    |    4 
 drivers/input/mouse/trackpoint.c                               |    2 
 drivers/input/mouse/trackpoint.h                               |    1 
 drivers/input/touchscreen/goodix_fwupload.c                    |    4 
 drivers/irqchip/irq-gic-v4.c                                   |   39 
 drivers/md/dm-cache-target.c                                   |   14 
 drivers/md/dm-ioctl.c                                          |    2 
 drivers/md/dm-table.c                                          |  142 +-
 drivers/md/dm-zone.c                                           |    2 
 drivers/md/dm.c                                                |    6 
 drivers/md/dm.h                                                |   18 
 drivers/memory/tegra/tegra186.c                                |    1 
 drivers/memory/tegra/tegra210-emc-core.c                       |   16 
 drivers/mmc/host/jz4740_mmc.c                                  |    5 
 drivers/mmc/host/omap.c                                        |    4 
 drivers/mmc/host/sunxi-mmc.c                                   |   36 
 drivers/mtd/mtdcore.c                                          |    1 
 drivers/net/dsa/b53/b53_common.c                               |  205 +++
 drivers/net/dsa/b53/b53_priv.h                                 |    4 
 drivers/net/dsa/b53/b53_regs.h                                 |    1 
 drivers/net/dsa/b53/b53_srab.c                                 |    2 
 drivers/net/dsa/bcm_sf2.c                                      |    4 
 drivers/net/dsa/ocelot/felix.c                                 |   13 
 drivers/net/ethernet/broadcom/asp2/bcmasp.c                    |    2 
 drivers/net/ethernet/broadcom/bcm4908_enet.c                   |  143 +-
 drivers/net/ethernet/broadcom/bcmsysport.c                     |   20 
 drivers/net/ethernet/broadcom/genet/bcmgenet.c                 |   21 
 drivers/net/ethernet/broadcom/tg3.c                            |   43 
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c             |    4 
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c               |   28 
 drivers/net/ethernet/freescale/gianfar.c                       |    1 
 drivers/net/ethernet/google/gve/gve.h                          |    5 
 drivers/net/ethernet/google/gve/gve_adminq.c                   |    4 
 drivers/net/ethernet/google/gve/gve_main.c                     |   22 
 drivers/net/ethernet/intel/e1000/e1000_main.c                  |    3 
 drivers/net/ethernet/intel/iavf/iavf_adminq.c                  |    1 
 drivers/net/ethernet/intel/ice/devlink/devlink.c               |    2 
 drivers/net/ethernet/intel/ice/ice_tc_lib.c                    |    3 
 drivers/net/ethernet/marvell/prestera/prestera_main.c          |   17 
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c      |    2 
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c              |    5 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c              |    3 
 drivers/net/ethernet/mellanox/mlx5/core/steering/dr_icm_pool.c |   32 
 drivers/net/ethernet/microchip/encx24j600.c                    |    3 
 drivers/net/ethernet/qualcomm/qca_spi.c                        |    4 
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c            |    6 
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c                 |    8 
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c              |   14 
 drivers/net/hamradio/mkiss.c                                   |    8 
 drivers/net/tun.c                                              |   70 +
 drivers/net/usb/smsc75xx.c                                     |    8 
 drivers/net/wireless/ath/ath10k/core.c                         |    1 
 drivers/net/wireless/ath/ath10k/thermal.c                      |    9 
 drivers/net/wireless/ath/ath10k/thermal.h                      |    2 
 drivers/net/wireless/realtek/rtw89/core.c                      |   12 
 drivers/net/wireless/virtual/mac80211_hwsim.c                  |    2 
 drivers/nvme/common/auth.c                                     |    6 
 drivers/nvme/host/core.c                                       |    9 
 drivers/nvme/host/multipath.c                                  |    7 
 drivers/nvme/host/sysfs.c                                      |    3 
 drivers/nvme/host/tcp.c                                        |  172 ++-
 drivers/nvme/target/fc.c                                       |   13 
 drivers/nvme/target/io-cmd-file.c                              |   47 
 drivers/nvme/target/loop.c                                     |    1 
 drivers/nvme/target/tcp.c                                      |   42 
 drivers/nvme/target/zns.c                                      |    3 
 drivers/phy/ingenic/phy-ingenic-usb.c                          |    1 
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c                 |    9 
 drivers/phy/ti/phy-ti-pipe3.c                                  |   63 -
 drivers/reset/reset-scmi.c                                     |    1 
 drivers/s390/block/dasd.c                                      |    5 
 drivers/s390/block/dasd_alias.c                                |    2 
 drivers/s390/block/dasd_eckd.c                                 |   66 -
 drivers/s390/block/dasd_int.h                                  |   17 
 drivers/s390/block/dcssblk.c                                   |    3 
 drivers/scsi/ch.c                                              |    6 
 drivers/scsi/device_handler/scsi_dh_rdac.c                     |    6 
 drivers/scsi/lpfc/lpfc_els.c                                   |   29 
 drivers/scsi/lpfc/lpfc_hbadisc.c                               |   11 
 drivers/scsi/mpi3mr/mpi3mr.h                                   |    1 
 drivers/scsi/mpi3mr/mpi3mr_fw.c                                |   18 
 drivers/scsi/pm8001/pm8001_defs.h                              |    1 
 drivers/scsi/pm8001/pm8001_init.c                              |   15 
 drivers/scsi/pm8001/pm80xx_hwi.c                               |   13 
 drivers/scsi/sd_zbc.c                                          |    9 
 drivers/soundwire/qcom.c                                       |    2 
 drivers/spi/spi-tegra210-quad.c                                |   31 
 drivers/spi/spi.c                                              |    4 
 drivers/target/iscsi/iscsi_target.c                            |   22 
 drivers/target/iscsi/iscsi_target_nego.c                       |    6 
 drivers/target/target_core_alua.c                              |    7 
 drivers/target/target_core_configfs.c                          |   16 
 drivers/tty/serial/serial_core.c                               |   25 
 drivers/tty/serial/serial_port.c                               |    4 
 drivers/ufs/core/ufs_bsg.c                                     |    4 
 drivers/ufs/core/ufshcd-priv.h                                 |    5 
 drivers/ufs/core/ufshcd.c                                      |    7 
 drivers/ufs/host/ufs-mediatek.c                                |   10 
 drivers/usb/cdns3/cdns3-gadget.c                               |    6 
 drivers/usb/dwc3/dwc3-xilinx.c                                 |  164 ++-
 drivers/usb/gadget/function/f_hid.c                            |   41 
 drivers/usb/gadget/function/f_uac1_legacy.c                    |    8 
 drivers/usb/gadget/function/u_uac1_legacy.c                    |   17 
 drivers/usb/typec/ucsi/ucsi.h                                  |    1 
 drivers/usb/typec/ucsi/ucsi_acpi.c                             |   34 
 drivers/vhost/net.c                                            |    2 
 drivers/video/console/vgacon.c                                 |    2 
 drivers/video/fbdev/aty/radeon_base.c                          |    3 
 drivers/video/fbdev/fm2fb.c                                    |    2 
 drivers/video/fbdev/macmodes.c                                 |    2 
 drivers/video/fbdev/smscufx.c                                  |   26 
 drivers/video/fbdev/sstfb.c                                    |    3 
 drivers/video/fbdev/valkyriefb.c                               |    3 
 drivers/video/fbdev/vfb.c                                      |   18 
 drivers/virtio/virtio.c                                        |   41 
 drivers/virtio/virtio_balloon.c                                |   34 
 drivers/w1/slaves/w1_therm.c                                   |    8 
 drivers/watchdog/npcm_wdt.c                                    |   35 
 drivers/watchdog/rzg2l_wdt.c                                   |    4 
 drivers/watchdog/rzv2h_wdt.c                                   |    4 
 fs/btrfs/btrfs_inode.h                                         |    6 
 fs/btrfs/delayed-inode.c                                       |   28 
 fs/btrfs/direct-io.c                                           |   22 
 fs/btrfs/fiemap.c                                              |    2 
 fs/btrfs/file.c                                                |    7 
 fs/btrfs/reflink.c                                             |   91 +
 fs/btrfs/send.c                                                |   98 +
 fs/btrfs/volumes.c                                             |    9 
 fs/crypto/keysetup.c                                           |   14 
 fs/direct-io.c                                                 |   15 
 fs/ext4/inline.c                                               |    6 
 fs/ext4/xattr.c                                                |   12 
 fs/fuse/dev.c                                                  |    5 
 fs/fuse/readdir.c                                              |   22 
 fs/fuse/virtio_fs.c                                            |    9 
 fs/fuse/xattr.c                                                |    2 
 fs/jbd2/journal.c                                              |    3 
 fs/nfs/flexfilelayout/flexfilelayout.c                         |   11 
 fs/nfs/flexfilelayout/flexfilelayout.h                         |    1 
 fs/ocfs2/alloc.c                                               |    2 
 fs/ocfs2/dlmfs/userdlm.c                                       |   12 
 fs/ocfs2/dlmglue.c                                             |   19 
 fs/ocfs2/inode.c                                               |   17 
 fs/ocfs2/journal.c                                             |   30 
 fs/ocfs2/journal.h                                             |   17 
 fs/ocfs2/mmap.c                                                |   12 
 fs/ocfs2/ocfs2.h                                               |    1 
 fs/ocfs2/super.c                                               |    1 
 fs/overlayfs/copy_up.c                                         |    2 
 fs/overlayfs/dir.c                                             |   22 
 fs/overlayfs/file.c                                            |   14 
 fs/overlayfs/inode.c                                           |   20 
 fs/overlayfs/namei.c                                           |  386 +++----
 fs/overlayfs/overlayfs.h                                       |    1 
 fs/overlayfs/readdir.c                                         |    8 
 fs/overlayfs/util.c                                            |    9 
 fs/overlayfs/xattrs.c                                          |    9 
 fs/pidfs.c                                                     |    8 
 fs/smb/client/cifsacl.c                                        |   12 
 fs/smb/client/cifsacl.h                                        |   14 
 fs/smb/client/cifsglob.h                                       |    2 
 fs/smb/client/file.c                                           |   54 
 fs/smb/client/netmisc.c                                        |    3 
 fs/smb/client/readdir.c                                        |    3 
 fs/smb/client/smb2pdu.c                                        |   28 
 fs/smb/server/smb2pdu.c                                        |   84 +
 fs/smb/server/smb_common.c                                     |   34 
 fs/smb/server/smb_common.h                                     |    5 
 fs/smb/server/smbacl.c                                         |    9 
 fs/smb/server/vfs.c                                            |    4 
 fs/smb/server/vfs_cache.h                                      |    2 
 fs/xfs/xfs_bmap_util.c                                         |   11 
 fs/xfs/xfs_rtalloc.c                                           |    6 
 fs/zonefs/file.c                                               |    9 
 include/asm-generic/tlb.h                                      |    6 
 include/linux/arm-smccc.h                                      |    7 
 include/linux/blkdev.h                                         |    2 
 include/linux/bpf.h                                            |   31 
 include/linux/cpufreq.h                                        |    9 
 include/linux/device.h                                         |   22 
 include/linux/device/devres.h                                  |   41 
 include/linux/filter.h                                         |   14 
 include/linux/firmware/imx/sm.h                                |    6 
 include/linux/iio/common/inv_sensors_timestamp.h               |   43 
 include/linux/jump_label.h                                     |    3 
 include/linux/key.h                                            |    4 
 include/linux/mm.h                                             |   89 +
 include/linux/net.h                                            |    2 
 include/linux/netfilter.h                                      |   11 
 include/linux/nsc_gpio.h                                       |    2 
 include/linux/pagemap.h                                        |   66 -
 include/linux/perf_event.h                                     |    1 
 include/linux/sched.h                                          |    1 
 include/linux/skbuff.h                                         |    2 
 include/linux/tcp.h                                            |    9 
 include/linux/virtio.h                                         |    4 
 include/net/ax25.h                                             |    1 
 include/net/bluetooth/hci_core.h                               |   10 
 include/net/bluetooth/l2cap.h                                  |    1 
 include/net/codel.h                                            |    5 
 include/net/codel_impl.h                                       |   16 
 include/net/dropreason-core.h                                  |    6 
 include/net/dst.h                                              |    3 
 include/net/gro.h                                              |   10 
 include/net/inet_hashtables.h                                  |    2 
 include/net/ip_vs.h                                            |    2 
 include/net/net_debug.h                                        |    4 
 include/net/net_namespace.h                                    |    1 
 include/net/netfilter/nf_queue.h                               |    1 
 include/net/netrom.h                                           |    1 
 include/net/request_sock.h                                     |   12 
 include/net/rose.h                                             |    1 
 include/net/tls.h                                              |    2 
 include/scsi/scsi_proto.h                                      |    3 
 kernel/bpf/btf.c                                               |   26 
 kernel/bpf/cgroup.c                                            |    4 
 kernel/bpf/core.c                                              |   12 
 kernel/bpf/helpers.c                                           |   41 
 kernel/bpf/inode.c                                             |    5 
 kernel/bpf/syscall.c                                           |   33 
 kernel/bpf/verifier.c                                          |   28 
 kernel/cgroup/cpuset.c                                         |   19 
 kernel/dma/coherent.c                                          |   11 
 kernel/dma/swiotlb.c                                           |   20 
 kernel/events/core.c                                           |   46 
 kernel/kprobes.c                                               |  541 ++++------
 kernel/rcu/tree_nocb.h                                         |    6 
 kernel/sched/core.c                                            |    9 
 kernel/sched/core_sched.c                                      |    3 
 kernel/sched/ext.c                                             |  135 +-
 kernel/sched/sched.h                                           |   26 
 kernel/trace/bpf_trace.c                                       |    4 
 kernel/trace/trace.c                                           |    8 
 kernel/trace/trace.h                                           |    2 
 kernel/trace/trace_events_filter.c                             |   81 +
 kernel/trace/trace_events_hist.c                               |   25 
 kernel/trace/trace_events_trigger.c                            |    2 
 kernel/trace/trace_events_user.c                               |   12 
 kernel/trace/trace_osnoise.c                                   |    8 
 kernel/trace/trace_probe.c                                     |   69 -
 kernel/trace/trace_recursion_record.c                          |   17 
 kernel/trace/trace_uprobe.c                                    |   56 -
 kernel/workqueue.c                                             |    9 
 lib/errseq.c                                                   |   42 
 lib/maple_tree.c                                               |  120 +-
 lib/test_xarray.c                                              |   70 +
 lib/xarray.c                                                   |    8 
 mm/damon/core.c                                                |    5 
 mm/damon/tests/sysfs-kunit.h                                   |    9 
 mm/filemap.c                                                   |   36 
 mm/gup.c                                                       |   32 
 mm/huge_memory.c                                               |   10 
 mm/hugetlb.c                                                   |   13 
 mm/hugetlb_vmemmap.c                                           |  230 ++--
 mm/internal.h                                                  |   23 
 mm/khugepaged.c                                                |    6 
 mm/memory.c                                                    |   39 
 mm/migrate.c                                                   |   15 
 mm/mmu_gather.c                                                |   10 
 mm/mmzone.c                                                    |    9 
 mm/page_alloc.c                                                |  212 +++
 mm/shmem.c                                                     |    7 
 mm/userfaultfd.c                                               |    4 
 mm/util.c                                                      |   26 
 net/ax25/af_ax25.c                                             |    9 
 net/ax25/ax25_std_timer.c                                      |   11 
 net/ax25/ax25_subr.c                                           |   27 
 net/bluetooth/hci_conn.c                                       |  129 ++
 net/bluetooth/hci_core.c                                       |   94 +
 net/bluetooth/hci_event.c                                      |   82 -
 net/bluetooth/hci_sync.c                                       |   31 
 net/bluetooth/l2cap_core.c                                     |   95 -
 net/bluetooth/mgmt.c                                           |  329 ++++--
 net/bluetooth/mgmt_config.c                                    |   10 
 net/bluetooth/mgmt_util.c                                      |   23 
 net/bluetooth/msft.c                                           |  118 +-
 net/bluetooth/smp.c                                            |   37 
 net/bridge/br_input.c                                          |   18 
 net/core/dev.c                                                 |   42 
 net/core/filter.c                                              |   23 
 net/core/gro.c                                                 |   20 
 net/core/skbuff.c                                              |   34 
 net/core/skmsg.c                                               |    4 
 net/core/sock.c                                                |    4 
 net/core/sock_reuseport.c                                      |   16 
 net/ieee802154/socket.c                                        |    4 
 net/ipv4/af_inet.c                                             |    5 
 net/ipv4/esp4_offload.c                                        |    1 
 net/ipv4/inet_connection_sock.c                                |   31 
 net/ipv4/ip_fragment.c                                         |    2 
 net/ipv4/ip_input.c                                            |    6 
 net/ipv4/netfilter/ip_tables.c                                 |    2 
 net/ipv4/netfilter/nf_dup_ipv4.c                               |    6 
 net/ipv4/tcp.c                                                 |    1 
 net/ipv4/tcp_fastopen.c                                        |    1 
 net/ipv4/tcp_input.c                                           |    6 
 net/ipv4/tcp_ipv4.c                                            |    2 
 net/ipv4/udp_offload.c                                         |    1 
 net/ipv6/af_inet6.c                                            |    8 
 net/ipv6/calipso.c                                             |    5 
 net/ipv6/esp6_offload.c                                        |    1 
 net/ipv6/ip6_fib.c                                             |   16 
 net/ipv6/ip6_input.c                                           |    4 
 net/ipv6/ip6mr.c                                               |    2 
 net/ipv6/ipv6_sockglue.c                                       |   95 -
 net/ipv6/mcast.c                                               |   10 
 net/ipv6/mcast_snoop.c                                         |    3 
 net/ipv6/netfilter/ip6_tables.c                                |    2 
 net/ipv6/netfilter/nf_dup_ipv6.c                               |    6 
 net/ipv6/route.c                                               |   56 -
 net/ipv6/udp.c                                                 |    7 
 net/mac80211/mlme.c                                            |   25 
 net/mac802154/llsec.c                                          |    2 
 net/mptcp/protocol.c                                           |    3 
 net/netfilter/core.c                                           |    3 
 net/netfilter/ipvs/ip_vs_conn.c                                |    4 
 net/netfilter/ipvs/ip_vs_ctl.c                                 |   30 
 net/netfilter/ipvs/ip_vs_ftp.c                                 |   20 
 net/netfilter/ipvs/ip_vs_lblc.c                                |    8 
 net/netfilter/ipvs/ip_vs_lblcr.c                               |   13 
 net/netfilter/ipvs/ip_vs_sync.c                                |   42 
 net/netfilter/nf_queue.c                                       |    1 
 net/netfilter/nfnetlink_queue.c                                |   17 
 net/netrom/af_netrom.c                                         |    7 
 net/netrom/nr_in.c                                             |  107 +
 net/netrom/nr_out.c                                            |   10 
 net/netrom/nr_timer.c                                          |    9 
 net/openvswitch/flow.c                                         |    3 
 net/qrtr/ns.c                                                  |   21 
 net/rose/af_rose.c                                             |    5 
 net/rose/rose_in.c                                             |   16 
 net/rose/rose_out.c                                            |   21 
 net/rose/rose_timer.c                                          |   10 
 net/sctp/ipv6.c                                                |    5 
 net/sctp/socket.c                                              |   12 
 net/smc/af_smc.c                                               |   11 
 net/smc/smc_core.c                                             |   78 +
 net/smc/smc_core.h                                             |    6 
 net/socket.c                                                   |    6 
 net/sunrpc/xprtrdma/frwr_ops.c                                 |   89 +
 net/sunrpc/xprtrdma/transport.c                                |    2 
 net/sunrpc/xprtrdma/verbs.c                                    |   16 
 net/sunrpc/xprtrdma/xprt_rdma.h                                |   10 
 net/tls/tls_device.c                                           |   10 
 net/vmw_vsock/af_vsock.c                                       |    1 
 net/xdp/xsk.c                                                  |   15 
 net/xfrm/xfrm_interface_core.c                                 |    8 
 net/xfrm/xfrm_output.c                                         |   20 
 security/keys/big_key.c                                        |   16 
 security/keys/key.c                                            |    4 
 security/keys/keyctl_pkey.c                                    |  124 +-
 security/keys/trusted-keys/trusted_core.c                      |   15 
 security/selinux/hooks.c                                       |    5 
 sound/core/oss/pcm_oss.c                                       |    4 
 sound/core/pcm_native.c                                        |   63 -
 sound/core/sound_oss.c                                         |   35 
 sound/firewire/fcp.c                                           |    5 
 sound/firewire/fireworks/fireworks_transaction.c               |    4 
 sound/pci/hda/hda_intel.c                                      |    5 
 sound/pci/hda/hda_sysfs.c                                      |    5 
 sound/pci/hda/patch_realtek.c                                  |    1 
 sound/soc/codecs/wm8962.c                                      |    2 
 sound/soc/fsl/fsl_asrc.c                                       |   22 
 sound/soc/fsl/fsl_easrc.c                                      |   10 
 sound/soc/qcom/qdsp6/q6apm-dai.c                               |    3 
 sound/soc/qcom/qdsp6/q6asm-dai.c                               |    3 
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c                      |   14 
 sound/soc/qcom/qdsp6/topology.c                                |    4 
 sound/soc/sof/control.c                                        |    5 
 sound/soc/sof/intel/lnl.c                                      |   17 
 tools/bootconfig/main.c                                        |   29 
 tools/bootconfig/samples/exp-good-mixed-kv1.bconf              |    7 
 tools/bootconfig/samples/good-mixed-kv1.bconf                  |    5 
 tools/bootconfig/scripts/bconf2ftrace.sh                       |   21 
 tools/bootconfig/scripts/ftrace2bconf.sh                       |    5 
 tools/bootconfig/test-bootconfig.sh                            |    6 
 tools/gpio/gpio-event-mon.c                                    |    4 
 tools/gpio/gpio-hammer.c                                       |    4 
 tools/gpio/lsgpio.c                                            |    3 
 tools/objtool/check.c                                          |    4 
 tools/perf/builtin-record.c                                    |    4 
 tools/testing/selftests/cgroup/test_cpuset_prs.sh              |    7 
 tools/testing/selftests/drivers/s390x/uvdevice/Makefile        |   19 
 tools/testing/selftests/landlock/fs_test.c                     |   54 
 tools/testing/selftests/net/reuseport_bpf_numa.c               |    1 
 518 files changed, 7742 insertions(+), 3267 deletions(-)

Ada Couprie Diaz (1):
      arm64: suspend: rely on daif helpers to handle PMR

Adrian Ambrozewicz (2):
      gpiolib: wait for pending label frees before cleaning up desc_srcu
      gpiolib: free the label of lines released after their chip was removed

Adrian Schlegel (1):
      x86/mce: Do not treat cache hierarchy errors as memory errors

Aldo Ariel Panzardo (3):
      drm/vmwgfx: do not hand the embedded sg_table to the PRIME core
      drm/vmwgfx: return an error when a shared GB surface has no backup buffer
      drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

Alex Kazinsky (1):
      blk-iocost: Fix overflow in donation weight calculation

Alexandre Becholey (1):
      gpio: ljca: Validate the pin index of interrupt events

Alexei Starovoitov (17):
      bpf: Let the bpf_fastcall boundary cover the longest pattern
      bpf: Save irq flags on the stack when freeing a list head or rb root
      bpf: Do not allow bpf_d_path() by an id of another BTF
      bpf: Keep the names in front of a number in delegate options
      bpf: Add the symbol of a prog before its id
      bpf: Do not fill jited line info for a hidden subprog
      bpf: Fix NULL dereference in XDP redirect from async callbacks
      bpf: Fix reads past an enum in prints of BTF data
      bpf: Give syscall programs without CAP_PERFMON the base helpers only
      bpf: Require CAP_PERFMON for dumps of xlated insns
      bpf: Zero bpf_list_head in copies of map values
      bpf: Clear the data that bpf_msg_push_data() adds
      bpf: Fail loads from a network header that was not set
      bpf: Clear family and port of a short address for cgroup sockaddr hooks
      bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
      bpf: Keep the MAC header in bpf_skb_change_tail()
      bpf, sockmap: Hold the psock of the work in sk_psock_backlog()

Altgelt, Max (Nextron) (1):
      bpf: don't skip other information if xlated_prog_insns is skipped

Amir Goldstein (2):
      ovl: do not read the flags of a put upper dentry in lookup
      ovl: fix leak of lowerdata redirect on ovl_get_inode() failure

Amit Machhiwal (1):
      KVM: PPC: Book3S HV: Disable preemption around host-side HPT lock users

Anastasia Eskova (2):
      s390/cert_store: Allocate keyring with link restriction
      s390/cert_store: Only allow the kernel to create cert_store_key keys

Andrea Parri (1):
      ftrace: Fix lost recursion records in ftrace_record_recursion()

Andrea Righi (1):
      sched_ext: Enable tick for finite slices on nohz_full

Andrei Krautsou (1):
      drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Andrew Davison (1):
      ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set

Andrey Misiurov (1):
      drm/radeon: Bound GPIO I2C table entry count from VBIOS

Andy Shevchenko (2):
      devres: Move devm_*_action*() APIs to devres.h
      devres: Add devm_is_action_added() helper

Anfernee Cao (1):
      mmc: sunxi: fix clock and runtime PM leaks on probe failure

Anthony Pighin (1):
      net: gianfar: clear the pending Rx skb when freeing the Rx ring

Anton Lundin (1):
      hwmon: (nct6775) Handle dual use registers

Antonio Quartulli (2):
      tun: complete the zerocopy buffer of packets consumed by XDP
      tun: bound the NAPI receive queue

Apurv Mishra (1):
      drm/amdkfd: Don't reuse a VRAM page that is still referenced

Aristeu Rozanski (1):
      EDAC/i5000: Fix slot number passed to determine_mtr()

Aristo Chen (1):
      net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Arnav Kapoor (5):
      iio: common: scmi_sensors: fix truncating 64-bit divisions
      iio: proximity: sx9500: ignore event config writes that don't change state
      iio: imu: inv_mpu6050: fix swapped accel and gyro startup times
      iio: proximity: sx9360: fix sampling frequency write and available range
      ASoC: SOF: control: reject out-of-range enum values

Artemii Mashanov (1):
      cxgb4: allocate the full ethtool filter location array

Aveline Noir (1):
      mm/damon/core: reset watermark wait state on each iteration

Axel Mierczuk (1):
      ipvs: validate cport in received sync records

Bart Van Assche (2):
      drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()
      block: Remove queue freezing from several sysfs store callbacks

Bartosz Golaszewski (4):
      gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()
      gpio: davinci: use generic device properties
      gpiolib: don't overwrite the entire flags field in gpiod_get_direction()
      gpiolib: don't overwrite the entire flags field in gpiod_free_commit()

Ben Cressey (1):
      arm64: kexec: use a typed entry to fix kCFI oops

Bernard Pidoux (7):
      netrom: clear the choke flag on frames sent again
      netrom: bound the resequencing queue while we are busy
      netrom: leave the busy state when the application reads
      mkiss: leave the escaped state on any byte after FESC
      ax25: leave the busy state when the application reads
      rose: acknowledge delivered data before resetting a call
      rose: say when we are busy, and leave the busy state on read

Binbin Deng (1):
      btrfs: wait for a grace period before freeing a new device

Binbin Zhou (1):
      mmc: sunxi: Use devm_mmc_alloc_host() helper

Boris Burkov (2):
      btrfs: pre-flush reflink source before taking inode locks
      btrfs: downgrade the reflink source inode lock for tree walking

Boyan Liu (1):
      scsi: sd_zbc: Cap zone report count by buffer size

Bradley Morgan (1):
      powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller

Brajesh Gupta (1):
      drm/imagination: Set scheduler timeout period higher than Firmware timeout

Breno Leitao (1):
      net/mlx5e: Fix queue stats access to queues without stats

Carlos Bilbao (1):
      scsi: target: iscsi: reject invalid size Extended CDB AHS

Cen Zhang (3):
      ocfs2/dlmfs: keep the superblock alive during lock work
      ocfs2: advance locking_state through the live cursor
      ocfs2: serialize inode journal access with shutdown

Changyul Lee (1):
      scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Chaosheng Qu (1):
      tracing/osnoise: Don't start a kthread in timerlat user-space mode

Chen Linxuan (1):
      pidfd: restrict task access ioctls to the caller's pid namespace

Chen Ni (1):
      watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare

Chen Yuxi (1):
      ASoC: wm8962: Fix broken headset button caused by wrong guard constant

Cheng Yongkang (1):
      btrfs: remove devid kobject when deleting a missing device

Chris J Arges (1):
      net: prevent receive header offset overflow during decapsulation

Christian Brauner (1):
      ovl: refactor ovl_lookup()

Christian Göttsche (1):
      jbd2: set JBD2_LOADED under j_state_lock

Christian Schmidbauer (2):
      net: stmmac: dwmac1000: don't discard frames with only a checksum error
      net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path

Christoph Hellwig (1):
      direct-io: remove IOCB_NOWAIT support

Christopher Hoover (2):
      iio: temperature: hid-sensor-temperature: Use per-instance callbacks
      iio: humidity: hid-sensor-humidity: Use per-instance callbacks

Ciro Iriarte (1):
      scsi: target: core: Parse APTPL res_type and res_scope as hex

Colton Lewis (1):
      irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs

Cooper Morgan (1):
      drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets

Cosmin Ratiu (1):
      xfrm: Don't clobber inner headers when already set

Daejun Park (4):
      dm: fail a REQ_PREFLUSH bio with data when its preflush fails
      ovl: bump the impure dir version when linking a file with origin
      xfs: break layouts before swapping extents
      xfs: wait for direct I/O before swapping extents

Dan Carpenter (1):
      smb/client: Prevent error pointer dereference

Daniel Wade (1):
      net: bridge: fix skb leak of reinjected link-local frames

Danilo Krummrich (1):
      devres: add devm_remove_action_nowarn()

Dave Airlie (2):
      drm/nouveau/disp: Set drm_mode_config_funcs.atomic_(check|commit) (attempt 2)
      i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period

David Carlier (3):
      tracing/user_events: Don't free an event that a dynamic event still references
      tracing: Drop the synthetic event ref when clearing hist triggers
      tracing: Ignore .function on the function trace event

David Francis (1):
      drm/amdkfd: Acquire cwsr buffer during CRIU resume

David Hildenbrand (Arm) (5):
      mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE
      mm: limit pagecache folio refcount when mapping pages
      mm: limit pagecache folio refcount when splicing into pipes
      mm/mmu_gather: flush pending references early before the folio limit
      mm/gup: limit pagecache folio refcount when grabbing references

David Rosca (1):
      drm/amdgpu: Fix VCE buffer size check for DPB and input surface

David Sterba (4):
      btrfs: pass struct btrfs_inode to btrfs_double_mmap_lock()
      btrfs: pass struct btrfs_inode to btrfs_double_mmap_unlock()
      btrfs: use struct btrfs_inode inside btrfs_remap_file_range()
      btrfs: use struct btrfs_inode inside btrfs_remap_file_range_prep()

Deep Shah (1):
      RDMA/siw: Fix use-after-free in siw_mem_id2obj()

Denis V. Lunev (3):
      virtio: add virtio_device_shutdown() helper
      virtio_balloon: factor out virtballoon_quiesce()
      virtio_balloon: quiesce balloon work before device shutdown

Dezhen Lu (1):
      RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G

Ding Feng (1):
      zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()

Eduardo Mucelli Rezende Oliveira (2):
      tools/bootconfig: Close only opened braces in compact output
      tools/bootconfig: Use the registered global tracing parameter names

Eren Çakar (1):
      HID: letsketch: skip string descriptors the firmware does not implement

Eric Biggers (1):
      fscrypt: Initialize ->ci_master_key before publication

Eric Dumazet (11):
      net: gro: invalidate frag0 after a pull
      net: wait for in-flight device unregistrations before netns dismantle
      tcp: move __reqsk_free() out of line
      vsock: do not leave dangling sk pointer in vsock_create()
      net: clear skb->mac_len in skb_unset_mac_header()
      tun: flush uc and mc addresses in TUNSETLINK
      ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()
      ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
      sctp: use skb_set_transport_header_careful() in sctp_v6_err()
      udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()
      net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()

Felix Gu (1):
      phy: ingenic: fix unbalanced regulator disable in exit

Filipe Manana (7):
      btrfs: send: fix missing hole punching during incremental send
      btrfs: send: fix invalid access to inline extents in clone_range()
      btrfs: fix race between concurrent sync direct IO writes
      btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()
      btrfs: abort transaction on failure to update inode after hole punching
      btrfs: unfold transaction abort at __btrfs_update_delayed_inode()
      btrfs: fix delayed inode count leak after failure to delete inode ref

Florian Fainelli (5):
      net: dsa: b53: initialize the jumbo frame size register offset
      net: dsa: b53: fix the SRAB grant timeout check
      net: dsa: b53: use the correct override register 2 Gbps bit
      net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365
      net: dsa: b53: fix mirror destination and source state tracking

Frank van der Linden (1):
      mm/page_alloc: don't increase highatomic reserve after pcp alloc

Fuad Tabba (2):
      irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
      irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure

Gal Pressman (1):
      net/mlx5e: Release FIB event work flows before dropping RTNL

Gautam Menghani (5):
      KVM: PPC: Book3S HV: Avoid spurious interrupts caused by LPCR_MER bit
      KVM: PPC: Book3S HV: Ensure that calls to idr_alloc are synchronized
      KVM: PPC: Book3S HV: Take SRCU read lock around kvmppc_h_page_init() call
      KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
      KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work

Geert Uytterhoeven (1):
      firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

Gerald Schaefer (1):
      s390/appldata: Fix error handling in appldata_generic_handler()

Greg Kroah-Hartman (1):
      Linux 6.12.121

Gregory Price (1):
      page_alloc: allow migration of smaller hugepages during contig_alloc

Gregory Price (Meta) (6):
      mm/page_alloc: snapshot the preferred zone against shrink rebuilds
      mm/mmzone: read each zoneref slot once when filtering by nodemask
      mm/page_alloc: retry allocations that raced with a zonelist rebuild
      mm/hugetlb: retry the pool walk when the zonelist is rebuilt
      mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt
      mm/page_alloc: don't undo another isolation in alloc_contig_range

Guenter Roeck (2):
      hwmon: (nct6775) Fix swapped temperature tolerance register writes
      hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE

Guicai Ma (2):
      KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()
      KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()

Günther Noack (1):
      selftests/landlock: Test that layering does not break refer

Haishuang Yan (1):
      net: do not run out of frags in alloc_skb_with_frags()

Han Gao (1):
      riscv: efi: Map runtime MMIO with device attributes

Heiko Carstens (11):
      s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
      s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
      s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
      s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
      s390/cert_store: Fix error handling of get_user_session_keyring()
      s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
      s390/cert_store: Do not search the process keyrings for the cert_store keyring
      s390/cert_store: Validate hash length in check_certificate_valid()
      s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
      s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()
      s390/cert_store: Initialize ism array in query_diag320_subcodes()

Henry Martin (2):
      ip6mr: prevent info-leak in ip6mr_cache_report()
      KEYS: Fix crash on big_key read

Hongling Zeng (4):
      phy: ti-pipe3: Fix ignored clock enable return value in init
      phy: ti: pipe3: Fix clock resource leak on probe errors
      phy: ti-pipe3: Fix EPROBE_DEFER handling for clock resources
      phy: ti-pipe3: Fix clock leaks in init/exit error paths

Hyunjung Ko (1):
      tpm: flush timeout work outside buffer_mutex to avoid deadlock

Hyunwoo Kim (2):
      tcp: do not coalesce segments after FIN
      tcp: fix request_sock use-after-free during Fast Open accept()

Ian Abbott (1):
      comedi: comedi_bond: Fix leak of opened device references

Ian Bridges (1):
      ksmbd: skip metadata-only opens in sharing checks

Ignat Korchagin (1):
      net: warn, if pf->create does not clear sock->sk on error

Igor Opaniuk (1):
      net: qrtr: ns: keep notifying local servers after a failed send

Ihor Urazov (1):
      usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14

Imre Deak (1):
      drm/i915/pps: Reset PPS state after TypeC port init on resume

Imre Kaloz (1):
      net: marvell: prestera: disable port before changing its MAC mode

Ivan Verbovoy (1):
      Input: da7280 - do not advertise FF_GAIN

JP Kobryn (1):
      mm/page_alloc: use existing highatomic reserves on the buddy fastpath

Jackie Liu (1):
      drm/amd/display: Fix logger leak on perf trace allocation failure

Jaewon Jung (1):
      tracing: Avoid undefined shifts for zero histogram map size

Jaeyeong Lee (3):
      drm/vmwgfx: Erase the detached resource entry on resource release
      net/tls: serialize context removal in tls_device_down()
      RDMA/rtrs: Register client event handler after capability check

Jamal Hadi Salim (1):
      net/sched: codel: bound the dropping loop per dequeue call

Jarkko Sakkinen (3):
      KEYS: Expand key->{datalen,quotalen} to unsigned int
      KEYS: Fix asym key overflow in keyctl_pkey_verify()
      KEYS: trusted: Update static calls before init

Jean-Baptiste Maneyrol (6):
      iio: inv_sensors: convert to kernel types
      iio: inv_sensors: better timestamp alignment when using watermark
      iio: inv_sensors: improve period measurement by using a longer delay
      iio: inv_sensors: prevent timestamps going back in time in transitions
      iio: inv_sensors: fix estimated value larger than interrupt timestamp
      iio: inv_sensors: do not compute period estimation when updating odr

Jeff Johnson (1):
      Revert "wifi: ath10k: Stop unanswered temperature reads"

Jeremy Harris (1):
      tcp: fastopen: note that a child socket was created

Jesse Zhang (1):
      drm/amdkfd: keep the DMA addresses of a range intact if splitting fails

Jiale Yao (3):
      usb: cdns3: report endpoint reset timeout
      powerpc/eeh: NUL-terminate force recovery input
      s390/dcssblk: Initialize device semaphore before sysfs registration

Jiaming Fan (2):
      drm/radeon: only unregister the ATPX handler if we registered it
      drm/amdgpu: only unregister the ATPX handler if we registered it

Jianqiang Zou (1):
      fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()

Jiayuan Chen (2):
      ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check
      ipv4: fix conntrack defrag forwarding after ip_frag_reinit()

Jiwoo Kim (1):
      ksmbd: pin parent dentries in SMB2 CREATE ACL path

Joas Antonio dos Santos (3):
      Bluetooth: hci_qca: clear qca_memdump when discarding dump packets
      mac802154: llsec: reject secured frames with security level 0
      net: usb: smsc75xx: reject frames without a full header and FCS

Jocelyn Falempe (1):
      drm/ast: Handle framebuffer from dma-buf

Johannes Berg (1):
      wifi: mac80211: fix use-after-free on TTLM disconnect

Jose Fernandez (Anthropic) (1):
      mm/filemap: stop fault-around when the walk steps back

Josef Bacik (3):
      iio: adc: ad7923: add the AD7927 to the SPI ID table
      serial: core: respect runtime PM when sending x_char
      w1: w1_therm: lock the list of slaves for the bulk read

Joseph Qi (1):
      smb: client: hold server ref while queueing reconnect work

Joshua Horne (1):
      drm/amd/pm: send smu8 sclk level indices, not the level mask

Juan Agustin Niccolini (1):
      tcp: Fix the SO_REUSEPORT bind cache admitting a conflicting socket

Juan Parrado (1):
      Input: xpad - add support to Hori Real Arcade Pro 4

Julian Anastasov (2):
      ipvs: read flags and seqs in master atomically
      ipvs: honor the overload state and do not enter it forever

Julian Braha (1):
      firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n

Julius Bairaktaris (2):
      ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer
      ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer

Junyoung Jang (1):
      fuse: skip dcache instantiation for readdirplus names with embedded NUL

Kai Vehmanen (1):
      ALSA: hda: intel: Release i915 power also when delayed probe fails

Kaitao Cheng (1):
      bpf: clear list node owner and unlink before drop

Karan Sanghavi (1):
      iio: invensense: Prevent possible integer overflow while multiplication

Karl Mehltretter (3):
      mtd: core: avoid double-free of OTP NVMEM device
      parisc: Fix register corruption in 32-bit dynamic ftrace
      parisc: irq: Trace hardirq state in do_cpu_irq_mask()

Kirtikumar Anandrao Ramchandani (1):
      dm cache: validate the discard block size before narrowing

Koichiro Den (1):
      dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Kordian Chmielewski (7):
      net: bcm4908_enet: fix the TX ring wrap
      net: bcm4908_enet: drop a TX frame whose DMA mapping failed
      net: bcm4908_enet: release the TX ring on stop
      net: bcm4908_enet: unmap the buffer of a dropped RX frame
      net: bcm4908_enet: unmap RX buffers on stop with their mapped size
      net: bcm4908_enet: publish the buffer address before OWN
      net: bcm4908_enet: order the TX ring index accesses

Krystian Kaniewski (1):
      xarray: fix index jumping backwards in xas_find()

Kunihiko Hayashi (1):
      reset: scmi: Set the device for the reset controller

Kuniyuki Iwashima (6):
      ipv6: Remove IPV6_ADDRFORM.
      socket: Print pf->create() when it does not clear sock->sk on failure.
      tcp: Don't clear saddr before ->put_port().
      ipv6: Prevent rt6_insert_exception() for dying fib6_info.
      ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.
      ipv6: Flush exception route while replacing nexthop.

Kyle Mahlkuch (1):
      scsi: lpfc: Fix race conditions in ELS retry handling

Kyle Zeng (1):
      tracing/filters: Treat zero-length dynamic strings as empty

Lad Prabhakar (1):
      watchdog: rzv2h: Use pm_runtime_put_sync()

Leon Hwang (2):
      bpf: Disallow interpreter fallback for arena-related insns
      bpf: Disallow interpreter fallback for BPF_ADDR_PERCPU insn

Liam R. Howlett (Google) (1):
      maple_tree: fix rcu reader NULL dereference after the tree is emptied

Lianjie Wang (2):
      gpio: virtio: bound the line names block by its configured size
      gpio: virtio: compute the line names size in a size_t

Linus Torvalds (1):
      net: dpaa2-eth: fix objtool warning and logic bug

Liu Chao (1):
      Input: goodix - reject a bak_ref length that cannot hold the checksum

Luiz Augusto von Dentz (18):
      Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet
      Bluetooth: mgmt: Fix read_index_list() buffer overflow
      Bluetooth: hci_core: Take req_sync lock in hci_power_on()
      Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()
      Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_sync()
      Bluetooth: hci_event: Fix not using key encryption size when its known
      Bluetooth: SMP: Serialize link key updates from smp_notify_keys()
      Bluetooth: SMP: Check smp_data before using SMP_DEV()
      Bluetooth: SMP: Don't create the BR/EDR channel while unregistered
      Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
      Bluetooth: mgmt: Reject zero multi advertising rotation duration
      Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp()
      Bluetooth: mgmt: Fix mesh transmission locking and lifetime
      Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
      Bluetooth: MSFT: Protect the event prefix with hdev->lock
      Bluetooth: hci_core: Hold hdev->lock when removing advertisement monitors
      Bluetooth: MSFT: Free the response of the monitor commands
      Bluetooth: hci_core: Don't fail removing a monitor unknown to the controller

Mahanta Jambigi (1):
      net/smc: fix link group ownership in handshake abort

Marc Herrero (1):
      ASoC: qcom: audioreach: only disconnect the route a mixer control owns

Marek Szyprowski (3):
      dma-coherent: serialize reserved memory pool initialization
      dma: swiotlb: Properly tear down the default pool on exit
      dma: swiotlb: Serialize restricted DMA pool initialization

Mark Bundschuh (1):
      dm: fix infinite loop in dm_blk_do_report_zones()

Martin Belanger (3):
      nvme-tcp: use an aligned buffer for the TLS record type
      nvme-tcp: move the TLS record read loop into a helper
      nvme-tcp: consume TLS records without application data

Masami Hiramatsu (Google) (12):
      kprobes: Adopt guard() and scoped_guard()
      tracing/probes: Enable newly appended probe when target event is enabled
      tracing/probes: Fix missing BTF kind checks in char pointer/array helpers
      tracing/probes: Fix BTF bitfield parsing and out-of-bounds buffer write
      kprobes: Fix error return and slot leak in __register_kprobe()
      kprobes: Validate re-registration earlier in register_kretprobe()
      jump_label: Define guard() for jump_label_lock
      kprobes: Use guard() for external locks
      kprobes: Switch ftrace ops when adding probe with post_handler
      tracing/filters: Check for missing operand after operator in parse_pred()
      tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings
      tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison

Matt Turner (1):
      vgacon: Fall back to the dummy console if mapping VGA memory fails

Matthew Wilcox (Oracle) (1):
      filemap: Add folio_next_pos()

Max Kellermann (1):
      mm: constify pagemap related test/getter functions

Maíra Canal (5):
      drm/vc4: Hold a runtime PM reference while allocating the binner BO
      drm/vc4: Check for a validated shader before reading its thread mode
      drm/vc4: Clear the slice caches before resetting a stalled GPU
      drm/vc4: Fix off-by-one in the shader record BO handle check
      drm/vc4: Start shader code at varying offsets in its BO

Michael S. Tsirkin (1):
      virtgpu: don't reset on shutdown

Michail Andreas Michalopoulos (1):
      ksmbd: sign the last response of a compound that ends early

Michal Swiatkowski (1):
      ice: use global queue index in TC to-queue offload

Miguel Ojeda (1):
      objtool/rust: add more `noreturn` Rust functions for Rust 1.101.0

Mikhail Gavrilov (1):
      Bluetooth: l2cap: defer conn param update to avoid conn->lock/hdev->lock inversion

Miklos Szeredi (4):
      ovl: make redirect/metacopy rejection consistent
      fuse: fix possible UAF in fuse_direntplus_link()
      fuse: limit name size in listxattr
      virtiofs: fix use-after-free of fs->tag on device removal

Milan P. Gandhi (1):
      scsi: mpi3mr: Validate reply frame size bounds

Ming-Hung Tsai (1):
      dm: fix use-after-free when dm_get_device() widens the open mode

Mohamed Ahmed (1):
      drm/nouveau: do not return early from a synchronous VM_BIND

Mohammed EL Kadiri (1):
      keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP

Moksh Panicker (1):
      iio: light: apds9306: fix PM reference leak in apds9306_read_data()

Moshe Shemesh (1):
      RDMA/mlx5: Skip vport context query on FW without ib_virt support

Myeonghun Pak (3):
      iio: proximity: hx9023s: Allocate trigger before requesting IRQ
      memory: tegra: Shut down Tegra210 EMC timers before teardown
      HID: magicmouse: disable the multitouch work on removal

Nathan Chancellor (5):
      mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
      qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
      powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()
      net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
      rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()

Nicolai Buchwitz (5):
      net: bcmgenet: keep DIM from getting stuck after close or suspend
      net: bcmgenet: accumulate the DIM packet and byte counters
      net: bcmgenet: reset the Rx discard count with the ring
      net: systemport: restart DIM from the default profile on start
      net: systemport: accumulate the DIM packet and byte counters

Niklas Cassel (1):
      ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT

Oleg Keri (1):
      soundwire: qcom: disable the interrupt before gating the clock

Olivier Louvignes (1):
      mmc: jz4740: Remove the host before resetting the controller

Patrick Delaunay (3):
      arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
      arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains
      arm64: dts: st: mark STM32MP23 timer as stopping in suspend

Paul Moses (1):
      perf record: Reject CPU indices equal to the mask size

Paulo Alcantara (2):
      smb: client: don't write back through O_DIRECT handles
      smb: client: don't fail writeback preparation if the task is dying

Pavan Chebbi (2):
      tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported
      tg3: Skip management FW version when APE firmware is not ready

Perry Yuan (1):
      drm/amdkfd: check CRIU SVM priv data bounds before allocating

Peter Ujfalusi (1):
      ASoC: SOF: Intel: lnl: Enable offload for UAOL link

Peter Zijlstra (2):
      perf: Fix sigtrap for software events
      perf: Fix sigtrap vs fast-switch

Petr Oros (1):
      ice: allow reading the last byte of the NVM and Shadow RAM regions

Pin-yen Lin (2):
      gve: Fix race between stats query and queue reconfig
      gve: Block invalid ring sizes when device options are 0

Po-Hao Huang (1):
      wifi: rtw89: modify active scan rule for 6GHz band

Praneeth Balasubramanian (1):
      scsi: target: iscsi: Check for existing sessions only after authentication

Qiang Han (1):
      drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions

Radhey Shyam Pandey (2):
      usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths
      usb: dwc3: xilinx: unwind ZynqMP platform init on probe failure and remove

Rafael J. Wysocki (5):
      cpufreq: Improve suspend-resume synchronization
      watchdog: rz: Discard pm_runtime_put() return values
      cpufreq: Fix updates of cached resolved frequency and index
      ACPI: PM: Avoid initializing power management for absent devices
      cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()

Randy Dunlap (1):
      chardev: GPIO common access methods: repair non-kernel-doc comment

Ridong Chen (1):
      mm/migrate: move NR_FILE_THPS on cross-node migration

Rik van Riel (1):
      xfs: keep successful near rt allocations

Rongzheng Wang (1):
      xsk: defer software checksum until the skb is complete

Rosen Penev (4):
      gpio: mvebu: name regmaps to fix debugfs collisions
      gpio: mvebu: validate ngpios before use
      hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take
      hwmon: (dell-smm) Reject out-of-range pwm values

Ruben Wauters (1):
      drm/gud: fix potential divide error due to optimisation

Runyu Xiao (1):
      mmc: omap: synchronize clock timer before disabling fclk

Sahaj Chaudhari (1):
      gpio: davinci: use controller-specific MMIO for BINTEN

Sam James (1):
      crypto: nx - fix nx_crypto_ctx_exit argument

Sang-Hoon Choi (1):
      HID: nintendo: release the player ID when LED setup fails

Sasha Levin (4):
      Revert "mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback"
      selftests: net: reuseport_bpf_numa: include stdbool.h
      selftests: drivers/s390x: Select uvdevice tests using the target architecture
      Revert "mm/hugetlb: refactor code around vmemmap_walk"

Saurabh Sengar (1):
      workqueue: Skip redundant unbound updates during CPU bringup

Sean Anderson (1):
      usb: dwc3: Always deassert xilinx resets

Sebastian Andrzej Siewior (1):
      netfilter: nf_dup{4, 6}: Move duplication check to task_struct

Sebastian Reichel (1):
      spi: Fix runtime PM imbalance on pump transfer message error

Sechang Lim (1):
      bpf, sockmap: Clear the redirect target after the stream parser runs

Seiji Nishikawa (1):
      sched/core: Do not touch SMT siblings that have not joined the core yet

Selby Mashiki (1):
      memory: tegra: fix device_node leak in tegra186_mc_probe_device()

SeungUk Nam (1):
      dmaengine: idxd: Free the minor number when cdev setup fails

Shao Mingyin (12):
      scsi: rdac: Keep the error status when controller lookup fails
      nvme-auth: use the parsed offset for the DH-CHAP key
      nvme-loop: release the target request when SG setup fails
      nvme-tcp: require the R2T offset to match the data sent
      nvme: reject invalid reconnect_delay sysfs values
      nvmet-fc: reject duplicate queue IDs on Create Connection
      nvmet-tcp: only wait for in-capsule data for inline SGLs
      nvmet: handle short reads and writes in the file backend
      nvmet: use overflow-safe range checks in the file backend
      nvmet: zns: return the namespace lookup error for Identify
      scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
      scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()

Shashank Mohan Jain (1):
      errseq: don't let errseq_check_and_advance() hide later errors

Shashikirana H K (1):
      HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()

Shawn Lin (1):
      phy: rockchip: snps-pcie3: Raise the SRAM init timeout

Shi Hao (1):
      iio: common: fix spelling mistakes in comments

Shigeaki Asai (1):
      drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled

Shihuang Liu (1):
      net: sock_reuseport: Check program type on the migration path

Shravya KN (1):
      tg3: Fix heap overflow in unbuffered NVRAM write path

Shrikanth Hegde (1):
      PPC32: Fix hard_irq_disable to follow tracing and lockdep state

Shuai Liu (1):
      xfrm: interface: drop non-IP packets before pskb_inet_may_pull()

Shunbo Shi (3):
      usb: gadget: f_hid: fix report_list entries leak
      usb: gadget: f_hid: fix race between userspace report update and GET_REPORT response
      usb: gadget: f_hid: fix get_req leak when usb_gstrings_attach() fails

Sinan Turunc (1):
      KEYS: serialise key instantiation against keyctl_chown_key()

Srinivas Pandruvada (7):
      HID: sensor-hub: Synchronize callback removal with raw events
      HID: sensor: custom: Set owner for misc device
      HID: sensor: custom: Disable sensor before hub close on removal
      HID: sensor: custom: Fix state lifetime during removal
      HID: sensor: custom: Serialize misc device reads
      HID: sensor: custom: Register enable attribute after misc device
      HID: sensor-hub: Remove clients before stopping hardware

Stanley Jhu (2):
      scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
      scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper

Stefan Ghetu (2):
      ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
      ASoC: fsl_easrc: fix context ownership on repeated hw_params

Stefan Haberland (2):
      s390/dasd: Fix typo 'immediatly' -> 'immediately'
      s390/dasd: Re-initialize RCD buffer with "V1.0" before every start

Steffen A. Mork (1):
      fbdev: fm2fb: Fix iomem access

Stephen Smalley (1):
      selinux: check MAP_SHARED_VALIDATE mappings as shared

Steven Rostedt (1):
      tracing: Do not allow user events to add a system name

Sudeep Holla (2):
      firmware: arm_scmi: imx: Validate MISC control response size
      firmware: arm_scmi: Unregister notifier on enable failure

Sumit Gupta (1):
      cpufreq: CPPC: Set CPPC Enable register in cpu_init()

Sung Byeongchan (1):
      ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR

Suyuan Wang (2):
      ALSA: firewire-lib: Abort the FCP transaction on a bus reset
      ALSA: fireworks: Abort the transaction on a bus reset

Svyatoslav Nikolenko (1):
      net: e1000: fix warning in iounmap on probe failure

Takashi Iwai (3):
      Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
      ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()
      ALSA: oss: Fix deadlock at unregistering (again)

Tejun Heo (1):
      sched_ext: Fix ops.enqueue/dispatch() calls before ops.cpu_online()

Tengda Wu (1):
      perf: Prevent duplicate sigtrap task work enqueue

Terrence Adams (1):
      scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Theodor Arsenij Larionov Trichkine (1):
      ipvs: ftp: skip conntrack templates in ip_vs_ftp_out

Thomas Weißschuh (1):
      kprobes: Reduce preempt disable scope in check_kprobe_access_safe()

Thomas de Gruijter (2):
      Bluetooth: MSFT: Record the filter state on Command Disallowed
      Bluetooth: MSFT: Only enable the advertisement filter with monitors

Tiezhu Yang (2):
      bpf: Introduce jit_required flag and remove bpf_prog_has_kfunc_call()
      bpf: Reject programs with inlined helpers if JIT is not available

Tim Douglas (2):
      fbdev: macmodes: compare the pixel clock of each candidate mode
      fbdev: valkyriefb: keep the framebuffer mapping size fixed

Tim Menninger (2):
      xprtrdma: serialize unmap_sync with xprt_disconnect
      pNFS: avoid repeatedly cancelling I/O for the same lseg

Uladzislau Zhauniarovich (1):
      arm64: suspend: Only track cpuidle context for idle tasks

Uri Dar (1):
      net/mlx5: E-Switch, skip vport change work for disabled vports

Vasileios Almpanis (1):
      usb: gadget: f_uac1_legacy: fix double close of the ALSA devices

Vincent Donnefort (1):
      tracing: Take trace_access_lock() in tracing_buffers_ioctl()

Vineet Gupta (1):
      ARC: io: work around GCC PR127718 in __raw_write{w,l}()

Vinicius Costa Gomes (1):
      ovl: use wrapper ovl_revert_creds()

Viresh Kumar (2):
      cpufreq: Introduce policy->boost_supported flag
      cpufreq: Avoid redundant target() calls for unchanged limits

Vishwaroop A (1):
      spi: tegra210-quad: Track DMA mapping state

Vladimir Popov (1):
      drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()

Vlastimil Babka (SUSE) (1):
      mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()

Vítor Hugo Silva (1):
      hwmon: (ads7871) Add error handle from spi_setup()

Wahid Khan (1):
      ksmbd: refuse to read a handle that is not open for reading

Waiman Long (1):
      cgroup/cpuset: Correctly set isolated_cpus when switching partition state

Wang Haoran (1):
      net: bcmasp: avoid refcount drain on probe

Wang Jiang (1):
      drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Wang Xiaolei (1):
      mm/damon/tests/sysfs-kunit: fix leaked pid reference in add_targets test

Wayne Ho (1):
      hwmon: (sht3x) Fix overflow when writing alert limits

Weiming Shi (1):
      fbdev: vfb: Validate framebuffer geometry and memory size

WeitaoWang-oc (1):
      x86/apic/msi: Fix MSI interrupt affinity configuration

Wentao Liang (2):
      gpio: keep the chip reference when deferred setup fails
      Input: cyapa - fix runtime PM leak in cyapa_update_rt_suspend_scanrate()

Xiangwu Lai (2):
      dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
      scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails

Xu Rao (2):
      Bluetooth: MGMT: Fix runtime config status opcode
      vhost/net: Fix receive queue test in busy poll

Xuanqiang Luo (1):
      iavf: fix ASQ command buffer leak on init failure

Xue Haolin (1):
      fbdev: sstfb: Error out if pixclock equals zero

Yaohan Li (1):
      nvme: stop asynchronous event work before ANA teardown

Ye Weihua (1):
      ALSA: pcm: oss: Restore params flag after failed reconfiguration

Yehyeong Lee (3):
      RDMA/srpt: bound the indirect descriptor table to the IU
      RDMA/srpt: reject zero-length buffer descriptors
      RDMA/srpt: widen the indirect RDMA context counters

Yevgeny Kliteynik (1):
      net/mlx5: DR, Fix out-of-bounds write when sync to HW fails

Yingjie Wang (1):
      tcp: free saved_syn after an RCU grace period

Yuan Yao (1):
      Input: trackpoint - add new TP JYT_NDT device variant id 7

YuanZhe Liu (5):
      Bluetooth: btusb: fix use-after-free in force_poll_sync
      drm/gud: avoid divide error in gud_stats_debugfs
      fbdev: smscufx: allocate the size advertised in smem_len
      fbdev: smscufx: don't free registered framebuffer on probe error
      fbdev: smscufx: keep the usb_device alive while ufx_data is in use

Yuansheng Yang (1):
      KEYS: Protect pkey method checks against type removal

Yunhui Cui (1):
      riscv: Fix SR_SUM leakage across context switches

Yuya Kusakabe (1):
      net: ipv6: keep room for the mac header in dst_dev_overhead()

Yves Bieri (1):
      sctp: do not free a new asoc peeled off while sendmsg slept

Zack Rusin (6):
      drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
      drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
      drm/vmwgfx: log missing primary planes only once
      drm/vmwgfx: log MOB limits outside the manager spinlock
      drm/vmwgfx: reserve dumb buffers while detaching their surfaces
      drm/vmwgfx: validate command body sizes before parsing

Zak Kemble (1):
      net: bcmgenet: use napi_complete_done return value

Zhang Shurong (1):
      dmaengine: rcar-dmac: Fix PM usage counter imbalance

Zhao Feng (2):
      watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
      watchdog: npcm: fix sleeping clock call in restart handler

Zhao Gongyi (1):
      ext4: fix OOB memmove in ext4_xattr_set_entry

Zhao Li (2):
      wifi: mac80211_hwsim: ignore non-generic netlink releases
      Bluetooth: L2CAP: Only accept LE responses to outstanding requests

Zhengping Jiang (1):
      HID: vivaldi: avoid redundant feature report reads per usage

Zhiyuan Zhang (1):
      ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails

Zhu Jun (3):
      tools: gpio-hammer: Accept the maximum number of line offsets
      tools: gpio: Preserve device listing errors in lsgpio
      tools: gpio: Return success after monitoring requested events

Zihan Xi (2):
      netfilter: nf_dup: preserve guard across NFQUEUE reinjection
      ipvs: reject FTP control ports as data ports

Ziheng Wei (3):
      hwmon: (nct6775) Fix incorrect struct cast in beep callbacks
      hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
      hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()

Zijun Hu (1):
      errseq: eliminate special limitation for macro MAX_ERRNO

Zizhi Wo (1):
      block: fix BLKSECDISCARD zero-length range causing page cache invalidation

Zxyan Zhu (1):
      net: stmmac: re-enable on-chip parity checkers for XGMAC ASP 0x2

koraynilay (2):
      smb: client: fix negative timestamps being read from smb
      smb: client: fix times assignments in cifs_posix_to_fattr()

liuyong (1):
      smb: client: validate descriptor headers before query result allocation

yzddMr6 (1):
      ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks

