Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143630;
	b=WD3k3cSUt0rRZ/CmUaDOvhQFZAPETuc9QNiG2/zjRwgvvSqMn9kvGfHl/FHRAtXmi+qQ
	 u2Rf7Tk6J/UEVzEAeEI+6RqoVBi5ftG5Ru125yPSYJx5P29kdJ+10pzpQ2XBvveSR4UT+
	 9Eu1mLCbRrnw0cB41XKFQHkXYnhylsojYTQQ/hVlfHzTBZlemA70SaxIY3aVPXYfjGqS2
	 xmLVySKkoB0M9U6sHt6150yMAJYBlYkeQpy+J9O6J6sLe5Fx/kCjbB4Js6t1Am5EjCqV1
	 hYLa1m9FhLuF4jEx0FGUF9O6qpx+Ji0DbAudYmZi/kLtzV1hX2RESXDHBuxKk+J9bKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143630;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Debian-User;
	bh=7N3dCmS80rrlgLxHv4gauKKz0gppUJ5t1Q9SmnbFm+w=;
	b=BOqmtoIzjz8/mjFGkEjQP/9De8mVq24xTgKL7U3sg1zL9U8tyvTrIu+z7awBKw/iZz5n
	 zKPKYOrL5FA2FrPhAJOkaKkPJ0TRY4WT1h7ytZoTYOzM+8iTxiNLfTRYR++XXItlCYdtQ
	 FpD/HdXQq5/6JCB6A/rPuDBwF6oDorIe97L7uFmsjwCxjQA0uzd9bGtotPdDokPPf6jh2
	 1wi4GpnKCtQE4nbmkylbcQqkRjhzUR/Nuj8UsfvfnyBALm24sHqkoYFwV2zpjFQ008GEN
	 HfyZfFecjff0NF3pkkJFA/em5UCYHf4NBNs9fZdrPnDWlSXbJVeRlmK0xgtq0Ct9Yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Bmkv0svA;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88CD606A31D;
	Sun, 13 Dec 2026 06:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Bmkv0svA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-ID:Content-Description;
	bh=7N3dCmS80rrlgLxHv4gauKKz0gppUJ5t1Q9SmnbFm+w=; b=Bmkv0svAftxhsDYyJZJMGSgtQV
	3KZMnnUrx5/gniwtGtYIVrKX+XmpQ/vZVVDwkut+tKkiVsIoNX4gstSls67qykqFhbYLUzDJemHNz
	PVh+43BaIKkq64JByWXotayWlawGuLELw24dWBRS9ytZYbM4J0Ksm6iGHMNCm5vTBXEuVS0P/cbkN
	5zIHPFH23AUw+yEtEpBdE4838xHPNyc+4JK5wT9RX1voiD9IfnUpTfnhxowDZRbyHurPvar/NKcDD
	g84szHAaVdV49EQulkGAVBtysyH+CXa8U2De9ozpzr+icwfg6t/5IahXpXcUY8xfjbjcPl3J0xybg
	mep1k91Q==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <carnil@debian.org>)
	id 1xcd9S-002gZf-3A;
	Sun, 13 Dec 2026 06:33:43 +0000
Received: by eldamar.lan (Postfix, from userid 1000)
	id 2C9CADC044A; Sun, 13 Dec 2026 07:33:42 +0100 (CET)
Date: Sun, 13 Dec 2026 07:33:42 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: Vivek Goutam <vivekgoutam2003@gmail.com>, 1155086@bugs.debian.org,
	Yangtao Li <frank.li@vivo.com>, Chao Yu <chao@kernel.org>,
	Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Julian Lorentz <zsiamion@hotmail.com>, regressions@lists.linux.dev,
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Subject: [regression 6.1.y] Linux kernel Oops in  f2fs_issue_flush() when
 booting kernel 6.1.191 and later
Message-ID: <179714354022.395102.7075582235184726101@eldamar.lan>
References: <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <axVpbm27YlkFOcTe@eldamar.lan>
 <DNDWBNBD52G9.29MG8F2FH2S47@gmail.com>
 <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <DNIRINFSVVLK.3V8UCUN1SNYNV@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <DNIRINFSVVLK.3V8UCUN1SNYNV@gmail.com>
X-Debian-User: carnil

Control: forwarded -1 https://lore.kernel.org/regressions/179714354022.3951=
02.7075582235184726101@eldamar.lan

Hi,

In Debian Vivek Goutam, Julian Lorentz and Simon Zh reported a
regression in f2fs with 6.1.192-1 (this was the first version for us
relleased after upstream, v6.1.191, which seems to introduce it)  and
later.

https://bugs.debian.org/1156535
https://bugs.debian.org/1155086

The report from Vivek contains a foll trace:

<1>[   23.225667] BUG: kernel NULL pointer dereference, address: 0000000000=
000024
<1>[   23.225760] #PF: supervisor write access in kernel mode
<1>[   23.225812] #PF: error_code(0x0002) - not-present page
<6>[   23.225865] PGD 0 P4D 0
<4>[   23.227640] Oops: 0002 [#1] PREEMPT SMP PTI
<4>[   23.229412] CPU: 4 PID: 1694 Comm: dbus-uuidgen Not tainted 6.1.0-57-=
amd64 #1  Debian 6.1.192-3
<4>[   23.231055] Hardware name: LENOVO 20KECTO1WW/20KECTO1WW, BIOS N20ET64=
W (1.49 ) 11/21/2022
<4>[   23.232849] RIP: 0010:f2fs_issue_flush+0x125/0x190 [f2fs]
<4>[   23.234582] Code: ba 01 00 00 00 be 03 00 00 00 e8 56 ab 8d db 48 83 =
3b 00 74 1e 4c 89 ef e8 98 84 22 dc f0 ff 4b 24 8b 44 24 2c e9 62 ff ff ff =
<f0> ff 43 24 e9 46 ff ff ff 45 31 ff 4c 87 7b 28 4d 85 ff 74 d6 44
<4>[   23.237720] RSP: 0018:ffffcbf143debb18 EFLAGS: 00010246
<4>[   23.239347] RAX: 0000000000000000 RBX: 0000000000000000 RCX: 00000000=
00000000
<4>[   23.241207] RDX: 00000000100000bc RSI: 0000000000049a65 RDI: ffffcbf1=
43debb48
<4>[   23.243199] RBP: ffff88bdc1bfe000 R08: ffff88bdca184f00 R09: ffff88bd=
c1bfe2b0
<4>[   23.244738] R10: 0000000000000000 R11: 0000000000000000 R12: 00000000=
00049a65
<4>[   23.246134] R13: ffffcbf143debb18 R14: 0000000000000024 R15: 00000000=
00000000
<4>[   23.247664] FS:  00007f6039518740(0000) GS:ffff88c112700000(0000) knl=
GS:0000000000000000
<4>[   23.249076] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
<4>[   23.250773] CR2: 0000000000000024 CR3: 0000000140f20004 CR4: 00000000=
003706e0
<4>[   23.252684] Call Trace:
<4>[   23.254447]  <TASK>
<4>[   23.255908]  f2fs_do_sync_file+0x62d/0x900 [f2fs]
<4>[   23.258077]  ? f2fs_inode_dirtied+0x64/0xf0 [f2fs]
<4>[   23.260138]  __x64_sys_fsync+0x37/0x60
<4>[   23.261985]  do_syscall_64+0x5d/0xb0
<4>[   23.263972]  ? f2fs_buffered_write_iter+0x76/0xa0 [f2fs]
<4>[   23.266082]  ? f2fs_file_write_iter+0x343/0x950 [f2fs]
<4>[   23.268202]  ? vfs_write+0x2ad/0x3f0
<4>[   23.270233]  ? vfs_write+0x2ad/0x3f0
<4>[   23.272180]  ? __rseq_handle_notify_resume+0xa9/0x480
<4>[   23.272207]  ? exit_to_user_mode_prepare+0x172/0x240
<4>[   23.272224]  ? syscall_exit_to_user_mode+0x1e/0x40
<4>[   23.277662]  ? do_syscall_64+0x69/0xb0
<4>[   23.277682]  ? exit_to_user_mode_prepare+0x172/0x240
<4>[   23.277695]  ? syscall_exit_to_user_mode+0x1e/0x40
<4>[   23.277706]  ? do_syscall_64+0x69/0xb0
<4>[   23.277715]  entry_SYSCALL_64_after_hwframe+0x6e/0xd8
<4>[   23.277726] RIP: 0033:0x7f6039619c20
<4>[   23.277735] Code: 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 =
00 00 00 00 0f 1f 44 00 00 80 3d c1 c9 0d 00 00 74 17 b8 4a 00 00 00 0f 05 =
<48> 3d 00 f0 ff ff 77 48 c3 0f 1f 80 00 00 00 00 48 83 ec 18 89 7c
<4>[   23.277744] RSP: 002b:00007ffc765aa938 EFLAGS: 00000202 ORIG_RAX: 000=
000000000004a
<4>[   23.277755] RAX: ffffffffffffffda RBX: 00007ffc765aa9b0 RCX: 00007f60=
39619c20
<4>[   23.277761] RDX: 0000000000000021 RSI: 00005562b09d2410 RDI: 00000000=
00000003
<4>[   23.277766] RBP: 00007ffc765aab50 R08: 000000000000003e R09: 00000000=
ffffff85
<4>[   23.277772] R10: 00000000000001a4 R11: 0000000000000202 R12: 00007ffc=
765aa950
<4>[   23.277777] R13: 0000000000000021 R14: 0000000000000003 R15: 00000000=
00000021
<4>[   23.277790]  </TASK>
<4>[   23.277794] Modules linked in: nls_ascii nls_cp437 vfat fat pkcs8_key=
_parser btusb btrtl btbcm btintel btmtk bluetooth sha3_generic jitterentrop=
y_rng uvcvideo videobuf2_vmalloc videobuf2_memops videobuf2_v4l2 drbg video=
buf2_common ansi_cprng snd_ctl_led videodev snd_hda_codec_realtek ecdh_gene=
ric snd_sof_pci_intel_skl ecc mc crc16 snd_hda_codec_generic snd_sof_intel_=
hda_common x86_pkg_temp_thermal intel_powerclamp soundwire_intel coretemp s=
oundwire_generic_allocation soundwire_cadence snd_sof_intel_hda snd_hda_cod=
ec_hdmi snd_sof_pci snd_sof_xtensa_dsp kvm_intel snd_sof joydev kvm snd_sof=
_utils soundwire_bus irqbypass snd_soc_skl iwlmvm i915 ghash_clmulni_intel =
snd_soc_hdac_hda sha512_ssse3 snd_hda_ext_core sha512_generic snd_soc_sst_i=
pc snd_soc_sst_dsp sha256_ssse3 snd_soc_acpi_intel_match sha1_ssse3 snd_soc=
_acpi mac80211 snd_soc_core snd_compress snd_hda_intel snd_intel_dspcfg snd=
_intel_sdw_acpi snd_hda_codec libarc4 mei_hdcp snd_hda_core drm_buddy intel=
_rapl_msr aesni_intel drm_display_helper iwlwifi snd_hwdep cec crypto_simd =
thinkpad_acpi rc_core cryptd snd_pcm processor_thermal_device_pci_legacy tt=
m processor_thermal_device rapl nvram evdev platform_profile intel_cstate p=
rocessor_thermal_rfim snd_timer ledtrig_audio processor_thermal_mbox intel_=
uncore drm_kms_helper cfg80211 processor_thermal_rapl think_lmi serio_raw p=
cspkr efi_pstore iTCO_wdt snd firmware_attributes_class rmi_smbus intel_rap=
l_common intel_pmc_bxt mei_me i2c_algo_bit soundcore drm wmi_bmof ucsi_acpi=
 iTCO_vendor_support intel_wmi_thunderbolt rmi_core typec_ucsi mei rfkill i=
ntel_soc_dts_iosf watchdog intel_xhci_usb_role_switch intel_pch_thermal typ=
ec roles int3403_thermal ac int340x_thermal_zone int3400_thermal intel_pmc_=
core acpi_thermal_rel acpi_pad button efivarfs f2fs crc32_generic lz4hc_com=
press lz4_compress zstd_compress sg sd_mod uas usb_storage scsi_mod scsi_co=
mmon nvme nvme_core xhci_pci t10_pi xhci_hcd crc64_rocksoft crc64 crc_t10di=
f crct10dif_generic i2c_i801 crct10dif_pclmul e1000e usbcore thunderbolt cr=
c32_pclmul psmouse crc32c_intel i2c_smbus crct10dif_common usb_common video=
 battery wmi
<4>[   23.278168] CR2: 0000000000000024
<4>[   23.278174] ---[ end trace 0000000000000000 ]---

Vilek later debugged it further:

On Sat, Dec 12, 2026 at 06:15:04PM +0530, Vivek Goutam wrote:
> Hi Salvatore,
>=20
> On Mon Dec 7, 2026 at 12:57 AM IST, Vivek Goutam wrote:
> >
> > On Sun Dec 6, 2026 at 7:25 PM IST, Salvatore Bonaccorso wrote:
> >>
> >> On Tue, Nov 24, 2026 at 12:49:00AM +0100, Julian Lorentz wrote:
> >>> I am experiencing a kernel crash when booting with Linux kernel 6.1.0=
-56.
> >>>=20
> >>> The kernel reports an Oops in the F2FS filesystem module, specificall=
y in the
> >>> f2fs_issue_flush() function.
> >>>=20
> >>> Expected behavior:
> >>> The system should boot normally without triggering a kernel Oops.
> >>>=20
> >>> Actual behavior
> >>> The kernel encounters an Oops in f2fs_issue_flush(), apparently during
> >>> filesystem write or flush operations.
> >>>=20
> >>> 6.1.0-55 won't boot either, 6.1.0-54 works fine, booted into it right=
 now.
> >>
> >> As you all three are affected by this f2fs regression, can you please
> >> bisect the change to isolate the breaking commit? Idealy please as
> >> well test upstream 6.1.194 to confirm it fixes the issue.
> >
> > I'm yet to test upstream 6.1.194 but curiously, replacing ro with rw in
> > the kernel cmdline seems to have fixed the issue.
> >
> > linux-image: linux-image-6.1.0-57-amd64 (6.1.192-3)=20
> > fstab: UUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5c6  /  f2fs  defaults  =
0  1
> > findmnt: /dev/nvme0n1p3 f2fs   rw,relatime,lazytime,background_gc=3Don,=
discard,no_heap,user_xattr,inline_xattr,acl,inline_data,inline_dentry,flush=
_merge,extent_cache,mode=3Dadaptive,active_logs=3D6,alloc_mode=3Ddefault,ch=
eckpoint_merge,fsync_mode=3Dposix,compress_algorithm=3Dlz4,compress_log_siz=
e=3D2,compress_mode=3Dfs,discard_unit=3Dblock,memory=3Dnormal
> > /proc/cmdline(before): root=3DUUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5=
c6 ro quiet rootdelay=3D8 rootwait
> > /proc/cmdline (after): root=3DUUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5=
c6 rw quiet rootdelay=3D8 rootwait
>=20
> The issue is still present in linux-image-6.1.0-58-amd64. I reverted the =
two
> commits below and the system seems to boot fine now even with ro in the c=
mdline.
> I used the 6.1.194 longterm tarball from kernel.org with config-6.1.0-58-=
amd64
> from linux-image-6.1.0-58-amd64 as the config
>=20
> - 67bbc929bb058aed0b895883e5baf7628c4d6fe7 ("f2fs: fix to set flush_merge=
 opt and show noflush_merge", upstream 967eaad1fed5)
> - f6464b3c31344af4964443dbbcb4596ac9b46519 ("f2fs: don't reset unchangabl=
e mount option in f2fs_remount()", upstream 458c15dfbce6)
>=20
> findmnt: /dev/nvme0n1p3 f2fs   rw,relatime,lazytime,background_gc=3Don,di=
scard,no_heap,user_xattr,inline_xattr,acl,inline_data,inline_dentry,flush_m=
erge,extent_cache,mode=3Dadaptive,active_logs=3D6,alloc_mode=3Ddefault,chec=
kpoint_merge,fsync_mode=3Dposix,compress_algorithm=3Dlz4,compress_log_size=
=3D2,compress_mode=3Dfs,discard_unit=3Dblock,memory=3Dnormal
> cmdline: root=3DUUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5c6 ro quiet root=
delay=3D8 rootwait

So reverting both 67bbc929bb058aed0b895883e5baf7628c4d6fe7 and
f6464b3c31344af4964443dbbcb4596ac9b46519 did fix the issue fo Vivek.

Vivek, it might be helpful for upstream additionally to confirm if the
problem existrs as well in the latest upstream mainline or at least in
the latest upstream stable version if you can test that additionally.

Could you have a look?=20

Regards,
Salvatore
