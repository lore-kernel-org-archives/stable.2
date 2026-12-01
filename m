Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108577;
	b=eTB42Dvc0wTQZmsr/spA3G4r+1VES38RPi4Yvc2XFWf3+TcIep70P3KNtUiNmFAcVFao
	 Vd3N+Hqhf34HvGUSSD1kVXk0rx1tnNBwXS1dhnIx+wDOVwY02ur5zmPxfB20e1+J6QZeJ
	 XpQFIocQOus8xLNUI2wFdBXxusWPDh/C15PmKm3sr6A0qEqxkLPVpARwma2T45MGSicrB
	 ARMMDGVG2xi+jfSMUD8pDLtXU/sveM1OQGZrJcsgj6L6DMxGQmHegvmCZJvi3uYFjiJTN
	 zSC7TRfz30DfGQwxEOcoFyR8U/3FSk0/Rk1A6MhHCbwKbMbJWhar2L3HTqYJWc7+ukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UH5CS5BKE4QhCHqfAIuEakuMlPAxkSogsBbD7HEDDOQ=;
	b=IrHnN3Sc5tbmWZfPlWDe3xfP6e9jIOJlyfvQOaJQjBJyB8jy12zVBZbgUi5ETtlvLM/5
	 aiCJ/VdANcgjAgegrz4FW7fueVvY/3+/8hZdW5gycMdHIDv3t/KXVz4GLV5lph24DoOjc
	 /uFvBOb+hsyAjBgsuhr4KLpW1p/m/c0CPeKIVXe/wCqeKburaBcQakzBsLGM8tZ/7ptM0
	 plExg4yXDJ3jNmnOqBQPfW4ljUwWE2r+7vH/jMW/FTB5yvRfD6Mv8P+8mKAJoKg7RsCea
	 6z2pgRsDpRKIwonl2eGtuovrN3zM+OiK0KgXtJnHeFhknqL0FCkI3ViKvHA4WAU7LKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vjNG93+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5744F606A31A;
	Tue,  1 Dec 2026 07:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vjNG93+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FFE51F00893;
	Tue,  1 Dec 2026 07:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796108576;
	bh=UH5CS5BKE4QhCHqfAIuEakuMlPAxkSogsBbD7HEDDOQ=;
	h=From:To:Cc:Subject:Date;
	b=vjNG93+KBcRmmupQpeTWIEu+cALgjhFoHYQS3oKup4Lb0jhOft3oIVkkYoxX6276W
	 Px14lgJ29isQh8oynkoJrEhaoqWJO80/YFWKm6yzXNfr4dbGDnEXdG2CAsWSEHQm0K
	 nx5Bmuqp3DL4SvoTUJY+KRSGxEHoqpUGzc7FIzBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 5.15.227
Date: Tue,  1 Dec 2026 08:02:51 +0100
Message-ID: <2026120106-voter-shed-269f@gregkh>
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

---------------
Note, this is the LAST 5.15.y kernel release that will happen.  This branch is
now end-of-life and should not be used.  Please move to a newer kernel branch
at this point in time.
---------------

I'm announcing the release of the 5.15.227 kernel.

All users of the 5.15 kernel series must upgrade.

The updated 5.15.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-5.15.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/spi/spi-summary.rst                                            |    8 
 Documentation/trace/kprobes.rst                                              |    2 
 Makefile                                                                     |    2 
 arch/arm/mach-omap2/omap4-common.c                                           |    1 
 arch/arm/mm/flush.c                                                          |    3 
 arch/mips/Kconfig                                                            |    2 
 arch/mips/alchemy/common/prom.c                                              |   23 +
 arch/mips/sibyte/sb1250/irq.c                                                |    3 
 arch/powerpc/kernel/watchdog.c                                               |    3 
 arch/x86/kernel/ldt.c                                                        |   12 
 block/partitions/efi.c                                                       |    1 
 crypto/essiv.c                                                               |    2 
 drivers/acpi/scan.c                                                          |  142 ++++++--
 drivers/ata/libata-scsi.c                                                    |   35 +-
 drivers/base/power/runtime.c                                                 |    8 
 drivers/base/swnode.c                                                        |    7 
 drivers/block/null_blk/zoned.c                                               |   13 
 drivers/bluetooth/btintel.c                                                  |   24 +
 drivers/bluetooth/hci_qca.c                                                  |    5 
 drivers/char/tpm/eventlog/acpi.c                                             |    4 
 drivers/char/tpm/eventlog/tpm1.c                                             |    7 
 drivers/comedi/drivers/addi_apci_1500.c                                      |    2 
 drivers/comedi/drivers/ni_660x.c                                             |    3 
 drivers/comedi/drivers/ni_tio.c                                              |    2 
 drivers/comedi/drivers/vmk80xx.c                                             |   25 -
 drivers/cpufreq/acpi-cpufreq.c                                               |    9 
 drivers/cpufreq/cpufreq.c                                                    |   18 -
 drivers/cpufreq/intel_pstate.c                                               |   14 
 drivers/gpio/gpio-brcmstb.c                                                  |    1 
 drivers/gpio/gpio-mpc8xxx.c                                                  |   99 +++---
 drivers/gpio/gpio-omap.c                                                     |   13 
 drivers/gpio/gpio-rockchip.c                                                 |   15 
 drivers/gpio/gpio-sodaville.c                                                |    9 
 drivers/gpio/gpiolib-of.h                                                    |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c                                       |    3 
 drivers/gpu/drm/amd/pm/swsmu/smu11/smu_v11_0.c                               |   20 +
 drivers/gpu/drm/bridge/sii902x.c                                             |    8 
 drivers/hwmon/aht10.c                                                        |    2 
 drivers/i3c/master.c                                                         |   39 +-
 drivers/iio/accel/kxsd9.c                                                    |    2 
 drivers/iio/afe/iio-rescale.c                                                |    3 
 drivers/iio/chemical/atlas-ezo-sensor.c                                      |    3 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c                       |   14 
 drivers/iio/dac/mcp4725.c                                                    |    2 
 drivers/iio/gyro/bmg160_core.c                                               |    2 
 drivers/iio/humidity/am2315.c                                                |   12 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                                   |    2 
 drivers/iio/imu/kmx61.c                                                      |    2 
 drivers/iio/industrialio-trigger.c                                           |    1 
 drivers/iio/light/tsl2591.c                                                  |   32 +
 drivers/iio/light/vcnl4035.c                                                 |    4 
 drivers/iio/magnetometer/mmc35240.c                                          |    3 
 drivers/input/ff-core.c                                                      |    2 
 drivers/input/input.c                                                        |    2 
 drivers/md/dm-cache-metadata.c                                               |    4 
 drivers/md/dm-cache-target.c                                                 |    1 
 drivers/md/dm-crypt.c                                                        |   12 
 drivers/md/dm-integrity.c                                                    |   30 +
 drivers/md/dm-log-userspace-base.c                                           |    6 
 drivers/md/dm-mpath.c                                                        |    6 
 drivers/md/dm-raid.c                                                         |    3 
 drivers/md/dm-snap.c                                                         |   12 
 drivers/md/dm-sysfs.c                                                        |   17 -
 drivers/md/dm-thin-metadata.c                                                |    5 
 drivers/md/dm-thin.c                                                         |    6 
 drivers/md/dm-zoned-reclaim.c                                                |   18 +
 drivers/md/persistent-data/dm-btree.c                                        |    8 
 drivers/media/usb/uvc/uvc_driver.c                                           |    4 
 drivers/media/usb/uvc/uvc_video.c                                            |    3 
 drivers/media/usb/uvc/uvcvideo.h                                             |    1 
 drivers/misc/bcm-vk/bcm_vk_sg.c                                              |   43 ++
 drivers/misc/ibmvmc.c                                                        |   16 
 drivers/mmc/host/meson-gx-mmc.c                                              |   23 +
 drivers/mmc/host/mmci.c                                                      |    4 
 drivers/net/bonding/bond_main.c                                              |   24 -
 drivers/net/dsa/b53/b53_common.c                                             |   67 ++++
 drivers/net/dsa/b53/b53_priv.h                                               |    1 
 drivers/net/dsa/b53/b53_regs.h                                               |   17 +
 drivers/net/dsa/bcm_sf2.c                                                    |    5 
 drivers/net/ethernet/amazon/ena/ena_netdev.c                                 |   13 
 drivers/net/ethernet/broadcom/bgmac-platform.c                               |    3 
 drivers/net/ethernet/broadcom/bgmac.c                                        |    8 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c                   |   26 -
 drivers/net/ethernet/microsoft/mana/mana_en.c                                |    7 
 drivers/net/ethernet/realtek/8139cp.c                                        |    8 
 drivers/net/ethernet/renesas/ravb_main.c                                     |    8 
 drivers/net/ethernet/sfc/ptp.c                                               |  108 ++++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c                            |    3 
 drivers/net/hyperv/rndis_filter.c                                            |    6 
 drivers/net/team/team.c                                                      |   12 
 drivers/net/tun.c                                                            |    6 
 drivers/net/usb/cdc_ncm.c                                                    |    4 
 drivers/net/wireless/ath/ath9k/htc_drv_main.c                                |    8 
 drivers/nvme/host/core.c                                                     |    4 
 drivers/nvme/host/fc.c                                                       |    4 
 drivers/nvme/host/tcp.c                                                      |   26 +
 drivers/nvme/target/fc.c                                                     |    6 
 drivers/nvme/target/rdma.c                                                   |   57 ++-
 drivers/nvme/target/tcp.c                                                    |    8 
 drivers/nvmem/core.c                                                         |    3 
 drivers/ptp/ptp_clock.c                                                      |    5 
 drivers/ptp/ptp_kvm_x86.c                                                    |    7 
 drivers/ptp/ptp_private.h                                                    |    1 
 drivers/ptp/ptp_sysfs.c                                                      |   14 
 drivers/regulator/Kconfig                                                    |    1 
 drivers/regulator/qcom_spmi-regulator.c                                      |   35 +-
 drivers/s390/block/dasd_eckd.c                                               |    3 
 drivers/s390/block/dasd_ioctl.c                                              |    4 
 drivers/scsi/aha1542.c                                                       |    2 
 drivers/scsi/aic7xxx/aic7xxx_core.c                                          |    2 
 drivers/spi/spi-pic32-sqi.c                                                  |    3 
 drivers/spi/spi.c                                                            |  163 ++++++----
 drivers/staging/media/atomisp/pci/sh_css_param_dvs.c                         |   11 
 drivers/staging/media/atomisp/pci/sh_css_param_shading.c                     |    4 
 drivers/staging/media/atomisp/pci/sh_css_params.c                            |   35 +-
 drivers/target/target_core_pr.c                                              |    9 
 drivers/tty/serial/8250/8250_lpss.c                                          |    3 
 drivers/tty/serial/samsung_tty.c                                             |    8 
 drivers/tty/vt/keyboard.c                                                    |    6 
 drivers/tty/vt/vt.c                                                          |    2 
 drivers/usb/dwc3/gadget.c                                                    |    1 
 drivers/usb/gadget/function/f_mass_storage.c                                 |    8 
 drivers/usb/gadget/function/f_midi.c                                         |    4 
 drivers/usb/gadget/function/f_ncm.c                                          |    7 
 drivers/usb/gadget/function/storage_common.c                                 |    7 
 drivers/usb/gadget/function/storage_common.h                                 |    3 
 drivers/usb/gadget/function/u_serial.c                                       |    3 
 drivers/usb/host/pci-quirks.c                                                |   13 
 drivers/usb/misc/usbtest.c                                                   |    3 
 drivers/usb/serial/garmin_gps.c                                              |   31 -
 drivers/usb/serial/io_edgeport.c                                             |  140 +++-----
 drivers/usb/serial/oti6858.c                                                 |   16 
 drivers/usb/serial/sierra.c                                                  |   18 -
 drivers/usb/storage/uas-detect.h                                             |    8 
 drivers/vfio/fsl-mc/vfio_fsl_mc.c                                            |   10 
 drivers/vfio/platform/vfio_platform_common.c                                 |   10 
 drivers/vhost/scsi.c                                                         |   51 ++-
 drivers/vhost/test.c                                                         |    4 
 drivers/vhost/vhost.c                                                        |    3 
 drivers/w1/masters/ds2482.c                                                  |   36 +-
 drivers/w1/slaves/w1_ds2805.c                                                |    8 
 drivers/w1/slaves/w1_ds28e04.c                                               |   18 -
 drivers/w1/slaves/w1_therm.c                                                 |   37 +-
 drivers/w1/w1.c                                                              |   21 -
 drivers/w1/w1_int.c                                                          |    8 
 drivers/w1/w1_netlink.c                                                      |    8 
 drivers/xen/gntdev.c                                                         |    8 
 drivers/xen/grant-table.c                                                    |   37 ++
 drivers/xen/pvcalls-back.c                                                   |   26 -
 fs/9p/v9fs_vfs.h                                                             |    7 
 fs/9p/vfs_dir.c                                                              |   10 
 fs/9p/vfs_inode.c                                                            |   26 -
 fs/9p/vfs_inode_dotl.c                                                       |    6 
 fs/9p/vfs_super.c                                                            |   29 -
 fs/adfs/dir_fplus.c                                                          |    2 
 fs/aio.c                                                                     |    7 
 fs/btrfs/scrub.c                                                             |    8 
 fs/btrfs/verity.c                                                            |    2 
 fs/ext4/extents.c                                                            |    8 
 fs/inode.c                                                                   |    3 
 fs/ksmbd/smb2pdu.c                                                           |   30 +
 fs/nfs/pnfs.c                                                                |    2 
 fs/proc/proc_sysctl.c                                                        |    5 
 fs/read_write.c                                                              |   14 
 fs/stat.c                                                                    |    3 
 fs/udf/super.c                                                               |   19 +
 include/acpi/acpi_bus.h                                                      |    2 
 include/linux/fs.h                                                           |   10 
 include/linux/i3c/master.h                                                   |    3 
 include/linux/key.h                                                          |    3 
 include/linux/mmzone.h                                                       |    3 
 include/linux/spi/spi.h                                                      |    7 
 include/net/9p/client.h                                                      |    2 
 include/net/arp.h                                                            |    8 
 include/net/bluetooth/hci_core.h                                             |   13 
 include/net/dst_metadata.h                                                   |    2 
 include/net/ndisc.h                                                          |   16 
 include/net/neighbour.h                                                      |   11 
 include/net/netfilter/nf_conntrack_helper.h                                  |    1 
 include/net/sock.h                                                           |   29 -
 kernel/bpf/bpf_lsm.c                                                         |    4 
 kernel/locking/osq_lock.c                                                    |   81 +++-
 kernel/sched/pelt.c                                                          |    2 
 kernel/time/timekeeping.c                                                    |    8 
 kernel/trace/trace_eprobe.c                                                  |   12 
 kernel/trace/trace_kprobe.c                                                  |    3 
 kernel/trace/trace_probe_tmpl.h                                              |   14 
 lib/bootconfig.c                                                             |    7 
 mm/internal.h                                                                |   11 
 mm/khugepaged.c                                                              |    4 
 mm/memory_hotplug.c                                                          |   44 +-
 mm/page_alloc.c                                                              |    4 
 net/9p/protocol.c                                                            |   12 
 net/batman-adv/bat_iv_ogm.c                                                  |    2 
 net/bluetooth/hci_core.c                                                     |   35 +-
 net/bluetooth/l2cap_core.c                                                   |    5 
 net/bridge/br_arp_nd_proxy.c                                                 |    6 
 net/bridge/br_if.c                                                           |    6 
 net/core/filter.c                                                            |   91 ++++-
 net/core/lwt_bpf.c                                                           |   12 
 net/core/skbuff.c                                                            |    2 
 net/core/sock_reuseport.c                                                    |   17 -
 net/ipv4/fib_trie.c                                                          |   14 
 net/ipv4/fou_core.c                                                          |   12 
 net/ipv4/igmp.c                                                              |    2 
 net/ipv4/inet_connection_sock.c                                              |   20 -
 net/ipv4/ip_output.c                                                         |    8 
 net/ipv4/netfilter/arp_tables.c                                              |    5 
 net/ipv4/netfilter/ip_tables.c                                               |    5 
 net/ipv4/route.c                                                             |   25 +
 net/ipv4/tcp_input.c                                                         |    6 
 net/ipv4/tcp_minisocks.c                                                     |    2 
 net/ipv4/udp.c                                                               |    5 
 net/ipv6/calipso.c                                                           |   12 
 net/ipv6/exthdrs.c                                                           |    5 
 net/ipv6/exthdrs_core.c                                                      |    7 
 net/ipv6/icmp.c                                                              |   10 
 net/ipv6/ip6_output.c                                                        |   13 
 net/ipv6/mip6.c                                                              |    9 
 net/ipv6/netfilter/ip6_tables.c                                              |    5 
 net/ipv6/route.c                                                             |   10 
 net/ipv6/seg6_iptunnel.c                                                     |   46 ++
 net/ipv6/seg6_local.c                                                        |   55 +++
 net/ipv6/tcp_ipv6.c                                                          |    6 
 net/ipv6/udp.c                                                               |    5 
 net/iucv/af_iucv.c                                                           |    9 
 net/mac80211/ibss.c                                                          |   21 +
 net/mac80211/ieee80211_i.h                                                   |    3 
 net/mac80211/ocb.c                                                           |   21 +
 net/mac80211/tx.c                                                            |    6 
 net/mctp/af_mctp.c                                                           |    2 
 net/mptcp/options.c                                                          |   12 
 net/mptcp/protocol.c                                                         |   10 
 net/netfilter/ipvs/ip_vs_app.c                                               |    2 
 net/netfilter/ipvs/ip_vs_core.c                                              |   12 
 net/netfilter/nf_conntrack_helper.c                                          |   20 -
 net/netfilter/nf_conntrack_sip.c                                             |    4 
 net/netfilter/nf_nat_masquerade.c                                            |    4 
 net/netfilter/nf_tables_api.c                                                |   21 -
 net/netfilter/nf_tables_offload.c                                            |    3 
 net/netfilter/nft_ct.c                                                       |  126 ++++++-
 net/netfilter/xt_NETMAP.c                                                    |    4 
 net/netfilter/xt_recent.c                                                    |    7 
 net/rds/rdma.c                                                               |    5 
 net/sched/act_ife.c                                                          |    6 
 net/sched/sch_teql.c                                                         |    9 
 net/sctp/sm_make_chunk.c                                                     |   45 +-
 net/sctp/sm_statefuns.c                                                      |   16 
 net/sctp/socket.c                                                            |    2 
 net/sctp/stream.c                                                            |    2 
 net/sctp/stream_interleave.c                                                 |   38 --
 net/socket.c                                                                 |   11 
 net/sunrpc/clnt.c                                                            |    5 
 net/sunrpc/rpc_pipe.c                                                        |    1 
 net/tipc/bearer.c                                                            |   33 ++
 net/tls/tls_sw.c                                                             |   16 
 net/wireless/scan.c                                                          |    3 
 net/xfrm/xfrm_replay.c                                                       |    6 
 security/keys/key.c                                                          |   10 
 security/keys/keyctl.c                                                       |    2 
 security/keys/keyring.c                                                      |   25 +
 security/keys/request_key.c                                                  |   14 
 sound/hda/hdac_controller.c                                                  |   10 
 sound/pci/Kconfig                                                            |    1 
 sound/soc/codecs/max98090.c                                                  |   22 -
 sound/soc/meson/axg-fifo.c                                                   |   28 -
 sound/usb/caiaq/device.c                                                     |   11 
 sound/usb/pcm.c                                                              |    6 
 tools/bootconfig/test-bootconfig.sh                                          |   18 +
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc       |    2 
 tools/testing/selftests/net/packetdrill/tcp_bidir_fast_retransmit_nosack.pkt |   42 ++
 272 files changed, 2660 insertions(+), 1184 deletions(-)

Aaditya Kansal (1):
      ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server

Abdifatah Suruur (2):
      vfio/platform: prevent read-only region mappings from becoming writable
      vfio/fsl-mc: prevent read-only region mappings from becoming writable

Adrian Hunter (1):
      i3c: master: Fix recursive locking during device registration

Alban Bedel (1):
      spi: Fix ACPI SPI resources using relative path

Alex Austin (3):
      sfc: ptp: drop the stale frequency reset in efx_ptp_start()
      sfc: ptp: serialize host and MC synchronization transactions
      sfc: ptp: avoid racing PPS timestamp updates

Alexander Sarmanow (1):
      iio: light: vcnl4035: Fix reversed ALS mode bit

Alexei Starovoitov (4):
      bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
      bpf: Don't look for the SRH again in the End.BPF helpers
      bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
      ipv6: Check the Home Address option again before its address is used

Andrea Amer (1):
      iio: afe: rescale: expose offset if rescaler or source has one

Andrey Misiurov (2):
      xen/gntdev: fix deadlock between map ioctl and mmap
      sctp: fix ASCONF address change on single-homed hosts

Andy Shevchenko (2):
      spi: remove duplicate parameters check in acpi_spi_add_resource()
      nvmem: core: Check input parameter for NULL in nvmem_unregister()

Anfernee Cao (1):
      mmc: mmci: fix DMA channel leak when mmc_add_host() fails

Arnav Kapoor (1):
      iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes

Avi Weiss (8):
      gpio: omap: Propagate runtime PM failures in probe and request
      net: skbuff: reject zero MPLS TTL before decrementing
      NFSv4.1: retain MDS I/O until both thresholds are met
      SUNRPC: wake poll waiters when an empty pipe is unlinked
      SUNRPC: preserve timeout policy when cloning clients
      SUNRPC: Balance switch queue length on transport removal
      SUNRPC: Balance queue accounting when relocating a task
      net: ena: avoid RX copybreak for multi-descriptor packets

Baek Kyu, Kim (1):
      iio: dac: mcp4725: Update the cached DAC value only on success

Bartosz Golaszewski (3):
      gpio: mpc8xxx: use a helper variable to store the address of pdev->dev
      software node: only let the owner release a managed node
      gpio: sodaville: fix use-after-free bug when registering the irqchip

Bas Nieuwenhuizen (1):
      drm/amdgpu: Check cs flags.

Binbin Deng (3):
      Bluetooth: hci_core: Initialize IRK before publication
      Bluetooth: hci_core: Initialize link key before publication
      Bluetooth: hci_core: Initialize LTK before publication

Bjorn Helgaas (1):
      nvme: fix various comment typos

Breno Leitao (1):
      net: ena: Keep the RX buffer mapped if skb allocation fails

Brian Ellis (1):
      usb: gadget: u_serial: fix NULL deref in gs_close() after failed open

Bryam Vargas (1):
      net/iucv: take a private, writable frame before rewriting it in place

Catherine L (1):
      Bluetooth: btintel: fix buffer over-read in fw payload

Cen Zhang (1):
      Bluetooth: hci_core: Keep link-key filtering inside RCU

Cen Zhang (Microsoft) (1):
      netfilter: xt_recent: do not call remove_proc_entry() under recent_lock

Chase Hiltz (1):
      ipv4: route: don't blackhole in-use routes when retiring fnhe routes

Chen Cheng (1):
      dm snapshot: fix discard writing into the next COW chunk

Cheng Yongkang (2):
      net: bridge: disable MRP ports before the FDB flush in del_nbp()
      fs/proc: fix the write length returned by proc_sys_call_handler()

Chengfeng Ye (2):
      ipvs: Defer application parent freeing until after RCU readers
      ipvs: fix protocol data lifetime during namespace teardown

Chris Mason (10):
      mm/khugepaged: preserve dirty bits when collapsing PTE-mapped THPs
      bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6
      bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()
      bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()
      bpf: Move the transport header with the moved headers
      nvmet-rdma: disconnect only established queues
      nvmet-rdma: take a device off the list last
      nvmet-rdma: queue the release work under the mutex
      nvmet-rdma: disconnect a queue on device removal
      vt: serialise the producers of the flip buffer

Christian Brauner (1):
      aio: don't let exit_aio() return before complete() is done

Christian Loehle (2):
      cpufreq: Preserve global boost state on failed updates
      cpufreq: Serialize global boost updates

Colton Pawielski (1):
      net: 8139cp: keep Rx masked while NAPI is scheduled

Cosmin Tanislav (1):
      usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty

Cunhao Lu (1):
      gpio: rockchip: Fix debounce arithmetic for GPIO v2

Damien Le Moal (1):
      ata: libata-scsi: Simplify ata_scsi_mode_select_xlat()

Daniel Wagner (1):
      nvme-tcp: handle number of queue changes

Daniël Trujillo (1):
      ipv4: fib_trie: prevent speculative out-of-bounds child access

Dave Hansen (1):
      x86/mm: Ensure write visibility during LDT installation

David Laight (1):
      locking/osq_lock: Clarify osq_wait_next() calling convention

Davidlohr Bueso (1):
      mctp: accept MSG_CMSG_COMPAT in recvmsg

Deepanshu Kartikey (1):
      batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Dmitry Baryshkov (1):
      regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI

Dmitry Torokhov (2):
      Input: destroy force-feedback device on input unregistration
      gpiolib: of: return -ENOENT from of_gpio_count() stub

Eduardo Mucelli Rezende Oliveira (1):
      bootconfig: Trim unquoted values at end of file

Edward Adam Davis (2):
      ext4: avoid infinite loops caused by residual data
      dm cache: reject kcopyd client destory if it setup failed

Eric Dumazet (7):
      soreuseport: annotate data-races around reuse->socks[] and num_socks
      ipv6/tcp: small drop monitor changes
      tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
      calipso: do not charge request socket options to the listener
      bonding: fix slave_cnt leak on XDP enslave failure
      fou: gue: check IP version of held packets for direct IP encapsulation
      udp: do not use a cross-family sk_rx_dst in early demux

Eric Van Hensbergen (2):
      fs/9p: switch vfsmount to use v9fs_get_new_inode
      fs/9p: rework qid2ino logic

Erni Sri Satya Vennela (1):
      hv_netvsc: Stop PPI parsing on invalid metadata

Feng Ning (1):
      staging: media: atomisp: use array3_size() for overflow-safe allocation

Fernando Fernandez Mancera (1):
      netfilter: x_tables: check target name before accessing verdict

Filipe Manana (1):
      btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing

Florian Fainelli (6):
      net: dsa: b53: Enable IGMP and MLD control packet CPU copies
      net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
      net: dsa: b53: Force flow control for BCM5301X CPU port(s)
      net: dsa: b53: restore the NSP IMP port 2 Gbps mode
      MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
      MIPS: SB1250: Validate and update IRQ affinity

Florian Westphal (2):
      netfilter: nft_ct: expectation timeouts are passed in milliseconds
      netfilter: nat: zero newrange before filling it in

Gichoon Han (1):
      ALSA: usb-audio: Drop capture packets with bogus actual_length

Greg Kroah-Hartman (1):
      Linux 5.15.227

Gregory Price (Meta) (2):
      mm/mmzone: read the zoneref slot once in zonelist_zone()
      mm/page_alloc: detect zonelist rebuilds from memory hot-add

Guanglei Zhu (1):
      tpm: eventlog: check the payload size before reading tag events

Guangshuo Li (4):
      gpio: mpc8xxx: Fix potential use-after-free of IRQ domain
      gpio: brcmstb: fix UAF after IRQ domain setup failure
      misc: bcm-vk: fix DMA allocation memory leak
      iio: accel: kxsd9: Fix potential use-after-free on removal

Guillaume Nault (1):
      tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.

Guixiong Wei (1):
      KEYS: do not let an unmatched key decide the search result

Hamza Mahfooz (1):
      net: mana: report RX checksum offload for IPv6

Haobin Wu (1):
      9p: skip intermediate directory entry name copy in p9dirent_read()

Henry Martin (1):
      sctp: fix skb_over_panic when adding addresses with a pending delete of another family

Hongjian Dai (1):
      spi: pic32-sqi: fail transfer when the BD ring is exhausted

Hui Peng (2):
      udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
      USB: serial: garmin_gps: validate packet data length in nat_receive()

Hui Su (1):
      sched/pelt: Fix u32 truncation of the PELT period count

Hungyu Lin (2):
      vfs: preserve subsecond timestamps at filesystem time limits
      timekeeping: Read getboottime64() offsets under the sequence counter

HyeongJun An (1):
      fs/adfs: bound directory entry name length in adfs_fplus_getnext()

Hyunwoo Kim (1):
      tcp: fix NULL pointer dereference when restarting a Fast Open listener

Igor Velkov (3):
      mmc: meson-gx: report busy from DAT0 alone
      mmc: meson-gx: honour the busy timeout for R1b commands
      mmc: meson-gx: name the limit of the CMD_CFG timeout field

Imre Kaloz (1):
      scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts

Jamal Hadi Salim (2):
      net/sched: sch_teql: reject qdiscs from another network namespace
      net/sched: act_ife: encode configured zero metadata values

James Hilliard (2):
      ptp: drain virtual clock sysfs operations before unregistering children
      ptp: unwind partially completed virtual clock creation

Jan Beulich (1):
      Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()

Jan Kara (1):
      udf: validate VAT inode size for old VAT format

Jan Remes (1):
      iio: light: tsl2591: don't divide by zero

Jarkko Sakkinen (2):
      KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
      KEYS: Verify the key identity in __key_unlink_begin

Jay Vadayath (1):
      dm-raid: bound array_position before indexing failed_devices

Jean-Paul Sergent (1):
      net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Jens Axboe (1):
      net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

Jerome Brunet (1):
      ASoC: meson: axg-fifo: request the irq with the clock enabled

Jia Jia (2):
      scsi: target: Validate REGISTER AND MOVE TransportID length
      vhost-scsi: preserve event ordering

Jiahao Xu (1):
      net: usb: cdc_ncm: don't underflow the NDP room check

Jiale Yao (3):
      misc: ibmvmc: initialize HMC state before device registration
      iio: gyro: bmg160: reject duplicate event disable
      iio: imu: kmx61: reject duplicate event disable

Jiapeng Chong (1):
      ipv6: ICMPV6: Use swap() instead of open coding it

Jiayuan Chen (1):
      mptcp: fix UAF of child socket on listener close

Joas Antonio dos Santos (1):
      netfilter: nf_conntrack_sip: fix OOB read in ct_sip_parse_transport()

Johan Hovold (8):
      USB: serial: garmin_gps: fix deadlock on reset request
      USB: serial: io_edgeport: fix NULL-deref on early status
      USB: serial: io_edgeport: fix potential close() use-after-free
      USB: serial: io_edgeport: fix potential NULL-deref at open
      USB: serial: io_edgeport: fix potential fifo corruption
      USB: serial: io_edgeport: fix potential use-after-free on disconnect
      USB: serial: io_edgeport: move initial termios update to open()
      USB: serial: io_edgeport: serialise MCR accesses

Johannes Weiner (1):
      mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES

Josef Bacik (19):
      nvmet-tcp: limit the connections accepted per work run
      mm/memory_hotplug: resize zones under their seqlock
      comedi: addi_apci_1500: fix clearing of the gate enable
      comedi: ni_660x: don't poll without a DMA channel
      comedi: ni_tio: Fix overflow of the clock period
      comedi: vmk80xx: report failed transfers of the K8061
      iio: hid-sensors: fix a division by zero
      serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
      serial: samsung: don't leak the tty on an RX IRQ
      serial: samsung: put the previous baud clock
      USB: serial: oti6858: fix the teardown order in close
      w1: don't hold list_mutex while a slave is torn down
      w1: ds2482: set the strong pull-up with its byte
      w1: ds2805: use the bus mutex to talk on the bus
      w1: ds28e04: use the bus mutex to talk on the bus
      w1: netlink: drop the slave after the bus is unlocked
      w1: remove the master's files before taking its locks
      w1: use the bus mutex for the "rw" file
      w1: w1_therm: leave the slaves of other families alone

Jude Gyimah (1):
      ALSA: aw2-alsa: select SND_PCM

Jun Yang (1):
      net: bridge: use one headroom snapshot for ND replies

Junyoung Jang (1):
      igmp: use the joined device when leaving a multicast group

Jérémy Jean (1):
      crypto: essiv - fix use-after-free in AEAD path

Kalpesh Solanki (1):
      tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK

Karl Mehltretter (1):
      iio: trigger: Return an error when the trigger has no free irq

Kavitha Daula (1):
      xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()

Kory Maincent (1):
      net: ravb: Fix missing rtnl lock in suspend/resume path

Kuniyuki Iwashima (2):
      ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
      tcp: Pass req->rsk_listener to inet_csk_reqsk_queue_drop() in tcp_check_req().

Kyle Pepper (1):
      Bluetooth: reject invalid LE supervision timeout relationships

Kyle Zeng (6):
      net: protect negative destination advice with RCU
      net: require a full socket in sock_confirm_neigh()
      net/rds: Do not unpin a page after a failed atomic pin
      mptcp: reject DATA_ACKs against a reversed send interval
      ipv4: keep XFRM headers out of corked skb lengths
      sctp: avoid requeueing pending control chunks

Kyrylo Biryuk (2):
      dm zoned: back off when reclaim cannot make progress
      dm zoned: do not reclaim a random zone into another random zone

Li RongQing (2):
      team: fix promisc/allmulti leak in team_port_add error path
      cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

Liang He (1):
      ARM: OMAP2+: omap4-common: Fix refcount leak bug

LiangCheng Wang (1):
      ASoC: max98090: keep the MIC boost across mic input power-up

Lifeng Zheng (1):
      cpufreq: Return -EOPNOTSUPP if no policy supports boost

Linfeng Sun (4):
      vhost: reject invalid IOTLB update permissions
      vhost-scsi: validate event queue descriptor direction
      vhost-scsi: reject delayed virtqueue setup
      vhost: reject backend enable without a kick file

Lorenzo Bianconi (1):
      net: stmmac: copy XDP metadata in AF_XDP zero-copy RX

Luiz Augusto von Dentz (1):
      Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet

Luiz Capitulino (Red Hat) (1):
      powerpc/watchdog: disable watchdog when watchdog_thresh=0

Mani Tofigh (1):
      nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Manuel Ebner (1):
      docs, kprobes: Fix bracket

Mario Limonciello (1):
      drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence

Martyn Welch (1):
      gpio: mpc8xxx: Add wake on GPIO support

Masami Hiramatsu (Google) (1):
      tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()

Matthew Whitehead (1):
      scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Max Kellermann (2):
      include/linux/fs.h: add inode_lock_killable()
      fs/read_write: make default_llseek() killable

Maximilian Czirr (1):
      iio: hid-sensor: Fix scale for magnetic north heading

Mehmet Fide (2):
      wifi: ath9k_htc: start ANI when an AP interface begins to beacon
      wifi: ath9k_htc: do not start ANI before the first channel is set

Michał Kopeć (1):
      ALSA: hda/core: Stop capability walk on empty capability header

Mike Christie (1):
      vhost-scsi: Fix handling of multiple calls to vhost_scsi_set_endpoint

Mikulas Patocka (7):
      dm-sysfs: fix misbehavior if kobject_init_and_add fails
      dm persistent data: don't leak bufio buffer if find_leaf fails
      dm-cache: fix NULL pointer dereference on open failure
      dm-cache: fix ending a cursor that never began
      dm-integrity: don't attempt to commit journal on disabled device
      dm-thin: fix leak if __set_snapshot_details fails
      dm-thin: fix parsing of feature arguments

Nikhil Gautam (1):
      iio: atlas-ezo: Fix humidity channel read support

Niklas Cassel (4):
      null_blk: fix opening closed zones at the active zone limit
      ata: libata-scsi: fix MODE SELECT handling of data after the mode page
      ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
      ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length

Nikola Z. Ivanov (1):
      team: Add matching error label for failed action

Ofri Zangi (1):
      tls: fix async encryption race on weakly ordered architectures

Olivier Kaloudoff (1):
      usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)

Pablo Neira Ayuso (2):
      netfilter: nft_ct: move custom expectation support to helper
      netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload

Pengpeng Hou (1):
      drm/bridge: sii902x: validate I2S data lane values

Peter Zijlstra (2):
      locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
      locking/osq: Fix unlink queue corruption

Prathamesh Deshpande (1):
      net/mlx5e: IPoIB, Fix QPN lookup race

Rafael J. Wysocki (4):
      ACPI: scan: Introduce acpi_fetch_acpi_dev()
      PM: runtime: Update last_busy in rpm_resume() for active devices
      cpufreq: intel_pstate: Clear last written P-state value on suspend
      cpufreq: Cache post-resolution target frequency in __resolve_freq()

Ricardo Ribalda (1):
      media: uvcvideo: Undup use uvc_endpoint_max_bpi() code

Rishabh Jain (1):
      usb: pci-quirks: always assert xHCI OS ownership

Rishikesh Jethwani (1):
      tls: only install push_pending_record for a TX context

Rob Herring (Arm) (1):
      regulator: qcom_spmi: Drop unnecessary of_find_property() call

Rosen Penev (2):
      spi: acpi: only look up the IRQ of confirmed SPI devices
      MIPS: Avoid dead code/data elimination when using recordmcount

Rupesh Majhi (1):
      hwmon: (aht10) Fix update_interval overflow on 64-bit

Sasha Levin (3):
      bpf: Drop inet_conn_established from lsm sleepable hooks
      ACPI: scan: Print the offline failure message in acpi_bus_offline()
      ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()

Sergei Nizovtsev (1):
      ALSA: caiaq: Kill EP1 URB before unregistering the input device

Shashank Mohan Jain (1):
      iio: magnetometer: mmc35240: leave cache-only mode before the cache sync

Shubham Antil (1):
      xfrm: zero-initialise km_event in the replay-notify path

Siddharth Chintamaneni (1):
      fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Sinan Polat (1):
      dm-integrity: don't recalculate with HMAC because of a dirty bitmap

Sonali Pradhan (1):
      usb: gadget: f_midi: fix UAF race during IN request handling

Srinivas Pandruvada (1):
      iio: hid-sensors: fix fractional part for unit exponents -7 and -8

Stefan Binding (2):
      spi: Create helper API to lookup ACPI info for spi device
      spi: Support selection of the index of the ACPI Spi Resource before alloc

Stefan Haberland (2):
      s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
      s390/dasd: Don't trust userspace-supplied result field in format check

Steven Rostedt (1):
      tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc

Su Hui (1):
      fs/stat.c: avoid harmless garbage value problem in vfs_statx_path()

Takashi Iwai (1):
      tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path

Thinh Nguyen (1):
      usb: dwc3: gadget: Clear delayed stop on End Transfer completion

Tim Budding (3):
      sctp: abort unordered partial delivery when its message is skipped
      sctp: fix I-FORWARD-TSN handling of fragments on other streams
      sctp: report the partially delivered MID in PARTIAL_DELIVERY_ABORTED

Timur Stukan (1):
      bonding: 3ad: don't set BOND_LINK_FAIL on a slave that is not up

Tristan Madani (1):
      USB: serial: sierra: validate URB length in instat callback

Tung Nguyen (1):
      tipc: reject attaching bearer of different media to the same occupied device

Umang Pokhriyal (1):
      tun: delete the flow entries of the moved queue on detach

Uwe Kleine-König (2):
      spi: Remove unused function spi_busnum_to_master()
      gpio: mpc8xxx: Convert to platform remove callback returning void

Vidhu Sarwal (1):
      iio: humidity: am2315: fix negative temperature decoding

Wahid Khan (1):
      wifi: cfg80211: don't truncate the merged MBSSID profile length

Weiming Shi (1):
      sctp: reset stored flag for each association

Wenwen Fu (1):
      tracing: skip boot kprobe setup when no events were requested

Xia Yan (1):
      ipv6: fix cached route reuse for control messages

Yajun Deng (1):
      neigh: introduce neigh_confirm() helper function

Yaroslav Dudkov (1):
      ipv6: ignore link state in gateway check

Yehyeong Lee (2):
      xen/pvcalls: unwind pvcalls_new_active_socket() step by step
      xen/pvcalls: destroy the per-socket workqueue on release

Yifan Zhang (2):
      ksmbd: require NUL-terminated EA names
      tracing/probes: bound symstr stores to reserved length

Yingjie Wang (3):
      ipv6: reject routes without an inet6_dev
      dm mpath: cap queue_if_no_path_timeout_secs
      dm thin: avoid wrapping no_space_timeout

Yongqiang Liu (1):
      ARM: 9359/1: flush: check if the folio is reserved for no-mapping addresses

Yu Zhang (1):
      usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF

YuanZhe Liu (2):
      Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
      usb: usbtest: prevent divide by zero in simple_io() with zero length

Yuho Choi (1):
      ptp: kvm: x86: Leak clock_pair page if changing its encryption fails

Yuqiang Sun (1):
      bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom

Zhao Feng (1):
      dm crypt: fix use of uninitialized percpu_counter in ctr error path

Zhao Li (7):
      Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
      wifi: cfg80211: release rejected nontransmitted BSS reference
      wifi: mac80211: recheck injected headers after removing FCS
      wifi: mac80211: recheck the IBSS station limit before insertion
      wifi: mac80211: recheck the OCB station limit before insertion
      wifi: mac80211: bound pending IBSS station allocations
      wifi: mac80211: bound pending OCB station allocations

Zhiqi Zhang (1):
      bootconfig: Allow keys with the maximum supported depth

Zhou Minqiang (1):
      PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove

Zixuan Chai (1):
      seg6: validate state in netfilter continuations

Zizhi Wo (2):
      fs: aio: reject partial mremap to avoid Null-pointer-dereference error
      block: partitions: reject GPT entries with starting_lba > ending_lba

guolingxing (1):
      btrfs: verity: propagate orphan insertion errors when enabling verity

shao.mingyin@zte.com.cn (2):
      dm log userspace: drop the device reference on error
      dm mpath: fix buffer overflow in parse_hw_handler()

