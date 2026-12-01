Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108514;
	b=CHCxM7CfyduDBU698wpR/wylSRlnvYPq5KvPjPggfPqvd9LXhIlHi+t/vlLuxJo0QLVO
	 UuPjzxA2WmGcjiae5yd1/dHN2TiHxrE0PSWY0vXklRPnKIZNAGd1FDN+C4bw31Sm7f7I+
	 59fuBZTXtfGWN3JRhgL6RbiG/n1qT8sKCR0WeEuNkTe3lbO6HICQC7j79u5nx75jOhz9x
	 q801BkKwOY8fP+oSapHdAtOMWH3n3V3260dWCAYQ8/qW0+wc+3KKiA4IfJ6m8Vh0rUZPa
	 VJYT8BPasWJ+EZXzuLoy8qnhok52pKpkvc3I3W2rX09uLULT3TN+KAHUg8/+vZLX/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MVXAR0KOJ/jfnG9rZbTJj7y5/qYfuqHjbmcTFZCpzrI=;
	b=mNg3XdbygxSZedZXxtP7Chngwia/BGp6ClQiRfdBDsK9d/nhE6nMPGFGmFMC3jAJ50Kv
	 KEorafMV9rNWfTOCH068GENAKmSRL8HU5Ufb1fWel7pAv2u9x9H2KtbsoFSbltP/L/5KA
	 9J9QRDQ3sP9lr13l6+CCE1mYDDuvwvw1nDd8GBIWsUwtH4bA4jB0L0PDY4voZIvp1qJi5
	 L9MYMzM1+CykBrj6HCvqGJIrcvmI7h00rP2D7lYrx4lUu+d5Oh4TwRdlAqQBRlhu67wI1
	 LonDpV4/DenQ6hYt9t/y+Qmbd41cHXV4e4Yo/T+lj8/H2/HqPvB9ug7RQCB6Pheyt7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gAA0fH5R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122AD606A31A;
	Tue,  1 Dec 2026 07:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gAA0fH5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93D01F000C1;
	Tue,  1 Dec 2026 07:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796108513;
	bh=MVXAR0KOJ/jfnG9rZbTJj7y5/qYfuqHjbmcTFZCpzrI=;
	h=From:To:Cc:Subject:Date;
	b=gAA0fH5RnAcusS3NT+aT/GBZyFw6C/Bkab5hEKG4lN911L75MTBrow3S4EV2U2PKh
	 A2cq/sT5lGW2LiRNbcEDP4wktqW4I/jVYvipf4alCrcXqrFZtThEpGhu0CeddUnLXu
	 +hhg4ipftI/Iq4lUdLRNHPiAVmnOXUzsX3JxQODU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 5.10.276
Date: Tue,  1 Dec 2026 08:01:47 +0100
Message-ID: <2026120143-straw-chef-ed1e@gregkh>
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

------------------
Note, this is the LAST 5.10.y kernel release.  The 5.10.y kernel tree is now
end-of-life.  Please move to a newer kernel tree at this point in time.
------------------

I'm announcing the release of the 5.10.276 kernel.

All users of the 5.10 kernel series must upgrade.

The updated 5.10.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-5.10.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Documentation/trace/kprobes.rst                                              |    2 
 Makefile                                                                     |    2 
 arch/arm/mach-omap2/omap4-common.c                                           |    1 
 arch/mips/Kconfig                                                            |    2 
 arch/mips/alchemy/common/prom.c                                              |   23 
 arch/mips/sibyte/sb1250/irq.c                                                |    3 
 arch/powerpc/kernel/watchdog.c                                               |    3 
 arch/x86/kernel/ldt.c                                                        |   12 
 block/partitions/efi.c                                                       |    1 
 crypto/essiv.c                                                               |    2 
 drivers/acpi/scan.c                                                          |    4 
 drivers/ata/libata-scsi.c                                                    |   35 -
 drivers/base/power/runtime.c                                                 |    8 
 drivers/base/regmap/internal.h                                               |    4 
 drivers/base/regmap/regmap.c                                                 |   35 -
 drivers/block/null_blk/null_blk.h                                            |   29 
 drivers/block/null_blk/zoned.c                                               |  311 +++++-----
 drivers/block/virtio_blk.c                                                   |    4 
 drivers/bluetooth/btintel.c                                                  |   24 
 drivers/bluetooth/hci_qca.c                                                  |    5 
 drivers/char/tpm/eventlog/acpi.c                                             |    4 
 drivers/char/tpm/eventlog/tpm1.c                                             |    7 
 drivers/cpufreq/acpi-cpufreq.c                                               |   13 
 drivers/cpufreq/cpufreq.c                                                    |   20 
 drivers/cpufreq/cpufreq_ondemand.c                                           |    4 
 drivers/cpufreq/intel_pstate.c                                               |    4 
 drivers/cpufreq/powernow-k8.c                                                |    6 
 drivers/cpufreq/powernv-cpufreq.c                                            |    4 
 drivers/gpio/gpio-brcmstb.c                                                  |    1 
 drivers/gpio/gpio-omap.c                                                     |   13 
 drivers/gpio/gpio-sodaville.c                                                |    9 
 drivers/gpio/gpiolib-of.h                                                    |    2 
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c                                       |    3 
 drivers/gpu/drm/bridge/sii902x.c                                             |    8 
 drivers/i3c/master.c                                                         |   39 -
 drivers/iio/accel/kxsd9.c                                                    |    2 
 drivers/iio/chemical/atlas-ezo-sensor.c                                      |    3 
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c                       |   14 
 drivers/iio/dac/mcp4725.c                                                    |    2 
 drivers/iio/gyro/bmg160_core.c                                               |    2 
 drivers/iio/humidity/am2315.c                                                |   12 
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c                                   |    2 
 drivers/iio/imu/kmx61.c                                                      |    2 
 drivers/iio/industrialio-trigger.c                                           |    1 
 drivers/iio/light/vcnl4035.c                                                 |    4 
 drivers/iio/magnetometer/mmc35240.c                                          |    3 
 drivers/input/ff-core.c                                                      |    2 
 drivers/input/input.c                                                        |    2 
 drivers/md/dm-cache-metadata.c                                               |    4 
 drivers/md/dm-cache-target.c                                                 |    1 
 drivers/md/dm-crypt.c                                                        |   12 
 drivers/md/dm-integrity.c                                                    |    6 
 drivers/md/dm-log-userspace-base.c                                           |    6 
 drivers/md/dm-mpath.c                                                        |    6 
 drivers/md/dm-raid.c                                                         |    3 
 drivers/md/dm-snap.c                                                         |   12 
 drivers/md/dm-sysfs.c                                                        |   17 
 drivers/md/dm-thin-metadata.c                                                |    5 
 drivers/md/dm-thin.c                                                         |    6 
 drivers/md/dm-zoned-reclaim.c                                                |   18 
 drivers/md/persistent-data/dm-btree.c                                        |    8 
 drivers/media/usb/uvc/uvc_driver.c                                           |    4 
 drivers/media/usb/uvc/uvc_video.c                                            |    3 
 drivers/media/usb/uvc/uvcvideo.h                                             |    1 
 drivers/misc/ibmvmc.c                                                        |   16 
 drivers/mmc/host/meson-gx-mmc.c                                              |   23 
 drivers/mmc/host/mmci.c                                                      |    4 
 drivers/net/bonding/bond_main.c                                              |   15 
 drivers/net/dsa/b53/b53_common.c                                             |   67 ++
 drivers/net/dsa/b53/b53_priv.h                                               |    1 
 drivers/net/dsa/b53/b53_regs.h                                               |   17 
 drivers/net/dsa/bcm_sf2.c                                                    |    5 
 drivers/net/ethernet/broadcom/bgmac-platform.c                               |    3 
 drivers/net/ethernet/broadcom/bgmac.c                                        |    8 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h                        |    2 
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c                   |   26 
 drivers/net/ethernet/realtek/8139cp.c                                        |    8 
 drivers/net/ethernet/renesas/ravb_main.c                                     |    8 
 drivers/net/ethernet/sfc/ptp.c                                               |  108 ++-
 drivers/net/team/team.c                                                      |   12 
 drivers/net/tun.c                                                            |    6 
 drivers/net/usb/cdc_ncm.c                                                    |    4 
 drivers/net/wireless/ath/ath9k/htc_drv_main.c                                |    8 
 drivers/net/wireless/mediatek/mt76/mt7615/mcu.c                              |    4 
 drivers/nvme/host/core.c                                                     |    4 
 drivers/nvme/host/fc.c                                                       |    4 
 drivers/nvme/host/tcp.c                                                      |   26 
 drivers/nvme/target/fc.c                                                     |    6 
 drivers/nvme/target/rdma.c                                                   |   42 -
 drivers/regulator/Kconfig                                                    |    1 
 drivers/regulator/qcom_spmi-regulator.c                                      |   35 -
 drivers/remoteproc/imx_rproc.c                                               |    5 
 drivers/s390/block/dasd_eckd.c                                               |    3 
 drivers/s390/block/dasd_ioctl.c                                              |    4 
 drivers/scsi/aic7xxx/aic7xxx_core.c                                          |    2 
 drivers/spi/spi-pic32-sqi.c                                                  |    3 
 drivers/staging/media/atomisp/pci/sh_css_param_dvs.c                         |   11 
 drivers/staging/media/atomisp/pci/sh_css_param_shading.c                     |    4 
 drivers/staging/media/atomisp/pci/sh_css_params.c                            |   35 -
 drivers/target/target_core_pr.c                                              |    9 
 drivers/tty/serial/8250/8250_lpss.c                                          |    3 
 drivers/tty/serial/samsung_tty.c                                             |    3 
 drivers/usb/gadget/function/f_mass_storage.c                                 |    8 
 drivers/usb/gadget/function/f_midi.c                                         |    4 
 drivers/usb/gadget/function/storage_common.c                                 |    7 
 drivers/usb/gadget/function/storage_common.h                                 |    3 
 drivers/usb/gadget/function/u_serial.c                                       |    3 
 drivers/usb/host/pci-quirks.c                                                |   13 
 drivers/usb/misc/usbtest.c                                                   |    3 
 drivers/usb/serial/garmin_gps.c                                              |   31 
 drivers/usb/serial/io_edgeport.c                                             |  140 +---
 drivers/usb/serial/oti6858.c                                                 |   16 
 drivers/usb/serial/sierra.c                                                  |   18 
 drivers/usb/storage/uas-detect.h                                             |    8 
 drivers/vfio/fsl-mc/vfio_fsl_mc.c                                            |   10 
 drivers/vfio/platform/vfio_platform_common.c                                 |   10 
 drivers/vhost/iotlb.c                                                        |   35 -
 drivers/vhost/scsi.c                                                         |   51 +
 drivers/vhost/test.c                                                         |    4 
 drivers/vhost/vdpa.c                                                         |   70 +-
 drivers/vhost/vhost.c                                                        |    6 
 drivers/w1/masters/ds2482.c                                                  |   36 -
 drivers/w1/slaves/w1_ds2805.c                                                |    8 
 drivers/w1/slaves/w1_ds28e04.c                                               |   18 
 drivers/w1/slaves/w1_therm.c                                                 |   37 -
 drivers/w1/w1.c                                                              |   21 
 drivers/w1/w1_int.c                                                          |    8 
 drivers/w1/w1_netlink.c                                                      |    8 
 drivers/xen/gntdev.c                                                         |    8 
 drivers/xen/grant-table.c                                                    |   37 +
 drivers/xen/pvcalls-back.c                                                   |    1 
 fs/adfs/dir_fplus.c                                                          |    2 
 fs/aio.c                                                                     |    7 
 fs/btrfs/scrub.c                                                             |    8 
 fs/ext4/extents.c                                                            |    8 
 fs/inode.c                                                                   |    3 
 fs/nfs/pnfs.c                                                                |    2 
 fs/proc/proc_sysctl.c                                                        |    5 
 fs/read_write.c                                                              |   14 
 fs/stat.c                                                                    |    3 
 fs/udf/super.c                                                               |   19 
 include/linux/fs.h                                                           |   10 
 include/linux/i3c/master.h                                                   |    3 
 include/linux/key.h                                                          |    3 
 include/linux/mmzone.h                                                       |    3 
 include/linux/regmap.h                                                       |    2 
 include/linux/vhost_iotlb.h                                                  |    3 
 include/net/arp.h                                                            |    8 
 include/net/bluetooth/hci_core.h                                             |   13 
 include/net/dst_metadata.h                                                   |    2 
 include/net/ndisc.h                                                          |   16 
 include/net/neighbour.h                                                      |   11 
 include/net/netfilter/nf_conntrack_helper.h                                  |    1 
 include/net/sock.h                                                           |   29 
 kernel/locking/osq_lock.c                                                    |   81 +-
 kernel/module.c                                                              |    4 
 kernel/sched/pelt.c                                                          |    2 
 kernel/time/timekeeping.c                                                    |    8 
 kernel/trace/trace_kprobe.c                                                  |    3 
 lib/bootconfig.c                                                             |    7 
 mm/khugepaged.c                                                              |    4 
 mm/page_alloc.c                                                              |    4 
 net/batman-adv/bat_iv_ogm.c                                                  |    2 
 net/bluetooth/hci_core.c                                                     |   35 -
 net/bluetooth/l2cap_core.c                                                   |    5 
 net/bridge/br_arp_nd_proxy.c                                                 |    6 
 net/core/filter.c                                                            |   79 ++
 net/core/lwt_bpf.c                                                           |   12 
 net/core/skbuff.c                                                            |    2 
 net/ipv4/fib_trie.c                                                          |   14 
 net/ipv4/fou_core.c                                                          |   12 
 net/ipv4/igmp.c                                                              |    2 
 net/ipv4/inet_connection_sock.c                                              |   20 
 net/ipv4/ip_output.c                                                         |    8 
 net/ipv4/netfilter/arp_tables.c                                              |    5 
 net/ipv4/netfilter/ip_tables.c                                               |    5 
 net/ipv4/route.c                                                             |   25 
 net/ipv4/tcp_input.c                                                         |    6 
 net/ipv6/calipso.c                                                           |   12 
 net/ipv6/exthdrs.c                                                           |    5 
 net/ipv6/exthdrs_core.c                                                      |    7 
 net/ipv6/icmp.c                                                              |   10 
 net/ipv6/ip6_output.c                                                        |   13 
 net/ipv6/mip6.c                                                              |    9 
 net/ipv6/netfilter/ip6_tables.c                                              |    5 
 net/ipv6/route.c                                                             |   10 
 net/iucv/af_iucv.c                                                           |    9 
 net/mac80211/ibss.c                                                          |   21 
 net/mac80211/ieee80211_i.h                                                   |    3 
 net/mac80211/ocb.c                                                           |   21 
 net/mac80211/tx.c                                                            |    6 
 net/netfilter/ipvs/ip_vs_app.c                                               |    2 
 net/netfilter/ipvs/ip_vs_core.c                                              |   12 
 net/netfilter/nf_conntrack_helper.c                                          |   20 
 net/netfilter/nf_conntrack_sip.c                                             |    4 
 net/netfilter/nf_nat_masquerade.c                                            |    4 
 net/netfilter/nft_ct.c                                                       |  126 +++-
 net/netfilter/xt_NETMAP.c                                                    |    4 
 net/netfilter/xt_recent.c                                                    |    7 
 net/rds/rdma.c                                                               |    5 
 net/sched/act_ife.c                                                          |    6 
 net/sched/sch_teql.c                                                         |    9 
 net/sctp/sm_make_chunk.c                                                     |   45 -
 net/sctp/sm_statefuns.c                                                      |   16 
 net/sctp/socket.c                                                            |    2 
 net/sctp/stream.c                                                            |    2 
 net/sctp/stream_interleave.c                                                 |   38 -
 net/socket.c                                                                 |   11 
 net/sunrpc/clnt.c                                                            |    2 
 net/sunrpc/rpc_pipe.c                                                        |    1 
 net/tipc/bearer.c                                                            |   33 +
 net/tls/tls_sw.c                                                             |   16 
 net/wireless/scan.c                                                          |    3 
 net/xfrm/xfrm_replay.c                                                       |    6 
 security/keys/key.c                                                          |   10 
 security/keys/keyctl.c                                                       |    2 
 security/keys/keyring.c                                                      |   25 
 security/keys/request_key.c                                                  |   14 
 sound/hda/hdac_controller.c                                                  |   10 
 sound/pci/Kconfig                                                            |    1 
 sound/soc/codecs/max98090.c                                                  |   22 
 sound/soc/codecs/mt6359.c                                                    |    1 
 sound/soc/codecs/rt700.c                                                     |    2 
 sound/soc/codecs/rt711.c                                                     |    2 
 sound/usb/caiaq/device.c                                                     |   11 
 sound/usb/pcm.c                                                              |    6 
 tools/bootconfig/test-bootconfig.sh                                          |   18 
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc       |    2 
 tools/testing/selftests/net/packetdrill/tcp_bidir_fast_retransmit_nosack.pkt |   42 +
 229 files changed, 2212 insertions(+), 964 deletions(-)

Abdifatah Suruur (2):
      vfio/platform: prevent read-only region mappings from becoming writable
      vfio/fsl-mc: prevent read-only region mappings from becoming writable

Adrian Hunter (1):
      i3c: master: Fix recursive locking during device registration

Alex Austin (3):
      sfc: ptp: drop the stale frequency reset in efx_ptp_start()
      sfc: ptp: serialize host and MC synchronization transactions
      sfc: ptp: avoid racing PPS timestamp updates

Alexander Sarmanow (1):
      iio: light: vcnl4035: Fix reversed ALS mode bit

Alexei Starovoitov (3):
      bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
      bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
      ipv6: Check the Home Address option again before its address is used

Alexey Dobriyan (1):
      module: fix [e_shstrndx].sh_size=0 OOB access

Andrey Misiurov (2):
      xen/gntdev: fix deadlock between map ioctl and mmap
      sctp: fix ASCONF address change on single-homed hosts

Anfernee Cao (1):
      mmc: mmci: fix DMA channel leak when mmc_add_host() fails

Anirudh Rayabharam (2):
      vhost: fix hung thread due to erroneous iotlb entries
      vhost: handle error while adding split ranges to iotlb

Arnav Kapoor (1):
      iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes

Avi Weiss (5):
      gpio: omap: Propagate runtime PM failures in probe and request
      net: skbuff: reject zero MPLS TTL before decrementing
      NFSv4.1: retain MDS I/O until both thresholds are met
      SUNRPC: wake poll waiters when an empty pipe is unlinked
      SUNRPC: preserve timeout policy when cloning clients

Baek Kyu, Kim (1):
      iio: dac: mcp4725: Update the cached DAC value only on success

Bartosz Golaszewski (1):
      gpio: sodaville: fix use-after-free bug when registering the irqchip

Bas Nieuwenhuizen (1):
      drm/amdgpu: Check cs flags.

Binbin Deng (3):
      Bluetooth: hci_core: Initialize IRK before publication
      Bluetooth: hci_core: Initialize link key before publication
      Bluetooth: hci_core: Initialize LTK before publication

Bjorn Helgaas (1):
      nvme: fix various comment typos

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

Cheng Yongkang (1):
      fs/proc: fix the write length returned by proc_sys_call_handler()

Chengfeng Ye (2):
      ipvs: Defer application parent freeing until after RCU readers
      ipvs: fix protocol data lifetime during namespace teardown

Chris Mason (8):
      mm/khugepaged: preserve dirty bits when collapsing PTE-mapped THPs
      bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6
      bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()
      bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()
      bpf: Move the transport header with the moved headers
      nvmet-rdma: take a device off the list last
      nvmet-rdma: queue the release work under the mutex
      nvmet-rdma: disconnect a queue on device removal

Christian Brauner (1):
      aio: don't let exit_aio() return before complete() is done

Christian Loehle (2):
      cpufreq: Preserve global boost state on failed updates
      cpufreq: Serialize global boost updates

Colton Pawielski (1):
      net: 8139cp: keep Rx masked while NAPI is scheduled

Damien Le Moal (3):
      null_blk: improve zone locking
      null_blk: Improve implicit zone close
      ata: libata-scsi: Simplify ata_scsi_mode_select_xlat()

Daniel Wagner (1):
      nvme-tcp: handle number of queue changes

Daniël Trujillo (1):
      ipv4: fib_trie: prevent speculative out-of-bounds child access

Dave Hansen (1):
      x86/mm: Ensure write visibility during LDT installation

David Laight (1):
      locking/osq_lock: Clarify osq_wait_next() calling convention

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

Eric Auger (1):
      vhost: Allow null msg.size on VHOST_IOTLB_INVALIDATE

Eric Dumazet (2):
      calipso: do not charge request socket options to the listener
      fou: gue: check IP version of held packets for direct IP encapsulation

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
      Linux 5.10.276

Gregory Price (Meta) (2):
      mm/mmzone: read the zoneref slot once in zonelist_zone()
      mm/page_alloc: detect zonelist rebuilds from memory hot-add

Guanglei Zhu (1):
      tpm: eventlog: check the payload size before reading tag events

Guangshuo Li (2):
      gpio: brcmstb: fix UAF after IRQ domain setup failure
      iio: accel: kxsd9: Fix potential use-after-free on removal

Guillaume Nault (1):
      tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.

Guixiong Wei (1):
      KEYS: do not let an unmatched key decide the search result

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

Jan Beulich (1):
      Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()

Jan Kara (1):
      udf: validate VAT inode size for old VAT format

Jarkko Sakkinen (2):
      KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
      KEYS: Verify the key identity in __key_unlink_begin

Jason Wang (1):
      vhost: allow batching hint without size

Jay Vadayath (1):
      dm-raid: bound array_position before indexing failed_devices

Jean-Paul Sergent (1):
      net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Jens Axboe (1):
      net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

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

Josef Bacik (12):
      iio: hid-sensors: fix a division by zero
      serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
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

Kuniyuki Iwashima (1):
      ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().

Kyle Pepper (1):
      Bluetooth: reject invalid LE supervision timeout relationships

Kyle Zeng (5):
      net: protect negative destination advice with RCU
      net: require a full socket in sock_confirm_neigh()
      net/rds: Do not unpin a page after a failed atomic pin
      ipv4: keep XFRM headers out of corked skb lengths
      sctp: avoid requeueing pending control chunks

Kyrylo Biryuk (2):
      dm zoned: back off when reclaim cannot make progress
      dm zoned: do not reclaim a random zone into another random zone

Li RongQing (2):
      team: fix promisc/allmulti leak in team_port_add error path
      cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

Liang He (2):
      ARM: OMAP2+: omap4-common: Fix refcount leak bug
      ASoC: mt6359: Fix refcount leak bug

LiangCheng Wang (1):
      ASoC: max98090: keep the MIC boost across mic input power-up

Lifeng Zheng (1):
      cpufreq: Return -EOPNOTSUPP if no policy supports boost

Linfeng Sun (4):
      vhost: reject invalid IOTLB update permissions
      vhost-scsi: validate event queue descriptor direction
      vhost-scsi: reject delayed virtqueue setup
      vhost: reject backend enable without a kick file

Luiz Augusto von Dentz (1):
      Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet

Luiz Capitulino (Red Hat) (1):
      powerpc/watchdog: disable watchdog when watchdog_thresh=0

Mani Tofigh (1):
      nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Manuel Ebner (1):
      docs, kprobes: Fix bracket

Max Kellermann (2):
      include/linux/fs.h: add inode_lock_killable()
      fs/read_write: make default_llseek() killable

Maximilian Czirr (1):
      iio: hid-sensor: Fix scale for magnetic north heading

Mehmet Fide (2):
      wifi: ath9k_htc: start ANI when an AP interface begins to beacon
      wifi: ath9k_htc: do not start ANI before the first channel is set

Miaoqian Lin (1):
      remoteproc: imx_rproc: Fix refcount leak in imx_rproc_addr_init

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

Pablo Neira Ayuso (1):
      netfilter: nft_ct: move custom expectation support to helper

Pengpeng Hou (1):
      drm/bridge: sii902x: validate I2S data lane values

Peter Zijlstra (2):
      locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
      locking/osq: Fix unlink queue corruption

Pierre-Louis Bossart (1):
      ASoC: rt7*-sdw: harden jack_detect_handler

Prathamesh Deshpande (1):
      net/mlx5e: IPoIB, Fix QPN lookup race

Rafael J. Wysocki (1):
      PM: runtime: Update last_busy in rpm_resume() for active devices

Ricardo Ribalda (1):
      media: uvcvideo: Undup use uvc_endpoint_max_bpi() code

Rishabh Jain (1):
      usb: pci-quirks: always assert xHCI OS ownership

Rishikesh Jethwani (1):
      tls: only install push_pending_record for a TX context

Rob Herring (Arm) (1):
      regulator: qcom_spmi: Drop unnecessary of_find_property() call

Rosen Penev (1):
      MIPS: Avoid dead code/data elimination when using recordmcount

Sasha Levin (1):
      ACPI: scan: Print the offline failure message in acpi_bus_offline()

Sebastian Andrzej Siewior (1):
      cpufreq: Replace deprecated CPU-hotplug functions

Sergei Nizovtsev (1):
      ALSA: caiaq: Kill EP1 URB before unregistering the input device

Shashank Mohan Jain (1):
      iio: magnetometer: mmc35240: leave cache-only mode before the cache sync

Shubham Antil (1):
      xfrm: zero-initialise km_event in the replay-notify path

Siddharth Chintamaneni (1):
      fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Sonali Pradhan (1):
      usb: gadget: f_midi: fix UAF race during IN request handling

Srinivas Pandruvada (1):
      iio: hid-sensors: fix fractional part for unit exponents -7 and -8

Stefan Haberland (2):
      s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
      s390/dasd: Don't trust userspace-supplied result field in format check

Steven Rostedt (1):
      tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc

Su Hui (1):
      fs/stat.c: avoid harmless garbage value problem in vfs_statx_path()

Takashi Iwai (1):
      tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path

Tal Zussman (1):
      vhost-vdpa: fix pinned page leak in vhost_vdpa_pa_map() error path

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

Vidhu Sarwal (1):
      iio: humidity: am2315: fix negative temperature decoding

Vladimir Oltean (1):
      regmap: teach regmap to use raw spinlocks if requested in the config

Wahid Khan (1):
      wifi: cfg80211: don't truncate the merged MBSSID profile length

Weiming Shi (1):
      sctp: reset stored flag for each association

Wenwen Fu (1):
      tracing: skip boot kprobe setup when no events were requested

Xia Yan (1):
      ipv6: fix cached route reuse for control messages

Xie Yongji (2):
      vdpa: factor out vhost_vdpa_pa_map() and vhost_vdpa_pa_unmap()
      vhost-iotlb: Add an opaque pointer for vhost IOTLB

Yajun Deng (1):
      neigh: introduce neigh_confirm() helper function

Yaroslav Dudkov (1):
      ipv6: ignore link state in gateway check

Yehyeong Lee (1):
      xen/pvcalls: destroy the per-socket workqueue on release

Yingjie Wang (3):
      ipv6: reject routes without an inet6_dev
      dm mpath: cap queue_if_no_path_timeout_secs
      dm thin: avoid wrapping no_space_timeout

Yousef Alhouseen (1):
      vhost/vdpa: reject overflowing PA map page counts on 32-bit

Yu Zhang (1):
      usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF

YuanZhe Liu (2):
      Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
      usb: usbtest: prevent divide by zero in simple_io() with zero length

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

Zilin Guan (1):
      mt76: mt7615: Fix memory leak in mt7615_mcu_wtbl_sta_add()

Zizhi Wo (2):
      fs: aio: reject partial mremap to avoid Null-pointer-dereference error
      block: partitions: reject GPT entries with starting_lba > ending_lba

shao.mingyin@zte.com.cn (2):
      dm log userspace: drop the device reference on error
      dm mpath: fix buffer overflow in parse_hw_handler()

zhenwei pi (1):
      virtio-blk: fix implicit overflow on virtio_max_dma_size

