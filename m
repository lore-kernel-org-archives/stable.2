Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189426;
	b=j4Lrd4GwWdgK8sZOdz3u/T2uQ4YPgm4jp/anmHdeSl4E1yKtZ59il2RrEUwaAgWn3D+n
	 59RqIWpP/5N41FjK4iatXYTGkzY0ok+077rwOs0fDf7jfHHJY6pDAjXYdRvxLMOnaCowb
	 ivIek/9d+ZuZe4RxWSPfBv/RlmgNVETFmyLru0v7ERhs5a3BLyOyVs5vuvL4PYqbz7Fm1
	 D+GoKlYWC3fx+vYFw9HmYfklNt5NRa2M8FOhboIU9c6czQkfbhUXTMUkhzhHDs+FAWd2Q
	 Z6vXY8xoHHNwQA6+qo0Qe0PwuiKRjh7NEilOhsdhGOM9n1CoEqarDKkOyzAX76d1MFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189426;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=aqqiPGQws6OD+Qso9ZExLCAYTn/8etmjYaUq2fISYCY=;
	b=G/zLfMnJX30uJR2LphMO0zIxEpMcGJxS0y139vU93tapzs+wgpbbJjMXHYKsNvx/jXL9
	 Rvgzqh+Dj1l3R1HIC8KQurQ/3DhUu++bE4/DSKdmeHU0Hy+UP/55bIyBhj1jkXYYAYy/9
	 oOt/kfFb4Ds1Q8D2XQk/4nMdhOJ04qZErz4V/dJfjCluPTi7WSexGeoyPReJbkKvZRrtD
	 Xi7U9qgXgRN+ycparnyH3fBJzoRryHLxjSjFi2LSc0IU79QKv8/EE+5BdxOnmdCISuPQt
	 9sfSrFs+VUIwFARVliJCvHJn6ma98ODazBPiuaEE6UyuIyu6mu+KtmAlpFvcwm7OcuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xCZj6WOg;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC69606A32F;
	Sun, 13 Dec 2026 19:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC69606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xCZj6WOg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=aqqiPGQws6OD+Qso9ZExLCAYTn/8etmjYaUq2fISYCY=; b=xCZj6WOg1ZnsjolL17FphcvjLg
	8L6vsLE2MNzP6i/fFuzf9VoWC4XbnZC1YoTr2lWdCd9DqUcY5dpIrVKkHri7YsSBBHqw2ukxRrl+1
	c3zvrpfJftvCfnyTUC0ZPhBbycxRWnj52ZYpbsyMCRCt3gcKUHKqbSoMdEEEBSMKyQxmkJoabEo5u
	DzaWWu5QUFlZe5CkSVJqr0q43pZHo5/szyA+nr8t/TxpUqGfdeX8e6mzpav/VUO9Xm3rKBhzJ1ylP
	i5bynbu+YcC24LyR+PGOfeZqQ2JnaeChbrByw9I8U2FAN0F9oZZTWHAouoT1aTif2xaIfi5gZUU22
	GXQAXZtA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>,
 Tobias Schramm <t.schramm@manjaro.org>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Sally Haj <sallysocial-int@yahoo.com>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject:
 Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to power off
 completely since v7.3.6
Date: Sun, 13 Dec 2026 20:16:53 +0100
Message-ID: <vswgpzWQQp2Np1GOOOJRIw@sntech.de>
In-Reply-To: <274d0526b487c479ee2d88d9bba76d7f201b3b8b.camel@yahoo.com>
References:
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <KCIqOeZDQniCrShAAuf3Ag@sntech.de>
 <274d0526b487c479ee2d88d9bba76d7f201b3b8b.camel@yahoo.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi Sally,

Am Sonntag, 13. Dezember 2026, 06:58:27 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Sally Haj:
> I built Linux 7.3.6 with only that 1-line change in
> drivers/mfd/rk8xx-core.c (SYS_OFF_PRIO_HIGH ->
> SYS_OFF_PRIO_FIRMWARE + 2, based on Debian's 7.3.6 config trimmed via
> localmodconfig) and tested it on the Pinebook Pro.
>=20
> Confirming the handler order via /proc/kcore before shutdown:
>=20
> =3D=3D=3D power_off_handler_list =3D=3D=3D
> prio=3D226 cb=3Drk808_power_off
> prio=3D225 cb=3Defi_power_off
> =3D=3D=3D power_off_prep_handler_list =3D=3D=3D
> (empty)
>=20
> Result of dmesg -n 7 && poweroff over the serial console:
>=20
> [  417.863261] kvm: exiting hardware virtualization
> [  417.864899] reboot: Power down
>=20
> It powered off completely and cleanly =E2=80=94 completely silent (no coil
> noise,
> tested both on AC and on battery), and a normal power-button press
> boots it
> right back up. No warnings or errors appeared after reboot: Power down
> (note: Debian's kernel config does not enable CONFIG_LOCKDEP or
> CONFIG_DEBUG_ATOMIC_SLEEP, so the disable_irq() sleep warning in
> i2c-rk3x [b] didn't trigger here).
>=20
> So putting rk808_power_off ahead of efi_power_off with
> SYS_OFF_PRIO_FIRMWARE + 2 fixes the power-off regression on Pinebook
> Pro.

Nice :-) . I've sent a patch doing the above in the RK8xx driver now.


> Happy to test any follow-up patch (including with [b] applied if you'd
> like).

While it seems relevant in general - and has affected Diederik fo
example, it does not directly seem to affect you where the EFI stuff is
the culprit, but more testing more better :-)


Heiko

> On Sat, 2026-12-12 at 15:26 +0100, Heiko St=C3=BCbner wrote:
> > Hi Sally,
> >=20
> > Am Samstag, 12. Dezember 2026, 04:16:58 Mitteleurop=C3=A4ische Normalze=
it
> > schrieb Sally Haj:
> > > Hi Heiko,
> > >=20
> > > Thanks for looking into this! I connected a serial console and
> > > checked
> > > the registered power-off handlers, and it turns out your
> > > SYS_OFF_PRIO
> > > suspicion was spot on =E2=80=94 specifically, efi_power_off is preemp=
ting
> > > rk808_power_off.
> >=20
> > Thanks a lot for diving that deep into this.
> >=20
> > Just for kicks, can you check what happens when you give the rk808
> > poweroff a SYS_OFF_PRIO_FIRMWARE + 2 ?
> >=20
> >=20
> > Like right now, psci_sys_poweroff  is running as SYS_OFF_PRIO_DEFAULT
> > priority (via the legacy handling) and efi_power_off is trying to get
> > in
> > front of acpi as you found out - and we sort of need to be more
> > important
> > than all of them .
> >=20
> > So it would be interesting to see what happens if we try to get in
> > front
> > of efi here ;-) .
> >=20
> >=20
> > Because while a revert might be the easy choice, this gets us back to
> > where this then fails for someone else again, so we get another
> > commit
> > in the (short) future.
> >=20
> > In the end a revert might still be the short term "solution" I guess.
> >=20
> >=20
> > And for a bit more like 2 years we have [a] doing some of the same,
> > and
> > only just stopped because of the missing spi atomic transfer (which I
> > implemented last month).
> >=20
> > Especially because of the "kill off the board power and the kernel
> > does
> > some extra steps after the prepare handler" in that patch message.
> >=20
> >=20
> > Also there is [b] to content with - some sleep issue in the i2c
> > transfer
> > that would actually send the power-off command to the pmic.
> >=20
> >=20
> > Heiko
> >=20
> >=20
> > [a]
> > https://lore.kernel.org/all/20240730180903.81688-1-sebastian.reichel@co=
llabora.com/
> > [b]
> > https://lore.kernel.org/linux-i2c/20261127-rk3x-atomic-transfer-fix-v1-=
1-076c94c07241@collabora.com/
> >=20
> >=20
> > > Firmware / boot environment:
> > >=20
> > > =E2=80=A2 Bootloader: U-Boot 2026.04 (Apr 11 2026) -> UEFI + GRUB
> > > =E2=80=A2 Relevant boot dmesg lines on 7.3.6:
> > > efi: EFI v2.11 by Das U-Boot
> > > efi: RTPROP=3D0xf3ea7040 SMBIOS 3.0=3D0xf4f32000 MOKvar=3D0xf3e60000
> > > INITRD=3D0xf3e3c040 RNG=3D0xf3e3b040 MEMRESERVE=3D0xf3e3a040
> > > psci: probing for conduit method from DT.
> > > psci: PSCIv1.1 detected in firmware.
> > > psci: Using standard PSCI v0.2 function IDs
> > > psci: MIGRATE_INFO_TYPE not supported.
> > > psci: SMC Calling Convention v1.5
> > > Remapping and enabling EFI services.
> > > rk808-rtc rk808-rtc.2.auto: registered as rtc0
> > >=20
> > > Serial console shutdown comparison:
> > >=20
> > > =E2=80=A2 On 7.3.5 (works, cuts power cleanly):
> > > Serial output stops immediately after systemd reaches
> > > poweroff.target =E2=80=94
> > > reboot: Power down is never printed, because rk808_power_off() cuts
> > > power during do_kernel_power_off_prepare().
> > > =E2=80=A2 On 7.3.6 with loglevel=3D7 (fails to cut power, board remai=
ns
> > > partially
> > > powered with audible coil noise):
> > > [  193.983334] systemd-shutdown[1]: Powering off.
> > > [  194.211215] xhci-hcd xhci-hcd.5.auto: remove, state 4
> > > ...
> > > [  194.226940] kvm: exiting hardware virtualization
> > > [  194.228469] reboot: Power down
> > > No error or warning is printed after reboot: Power down (nothing
> > > from
> > > rk808_power_off() or i2c-rk3x).
> > >=20
> > > Inspecting power_off_handler_list, power_off_prep_handler_list, and
> > > pm_power_off via /proc/kcore on 7.3.5 shows:
> > >=20
> > > pm_power_off =3D psci_sys_poweroff
> > > power_off_handler_list (SYS_OFF_MODE_POWER_OFF):
> > > prio=3D225  cb=3Defi_power_off        (SYS_OFF_PRIO_FIRMWARE + 1)
> > > power_off_prep_handler_list (SYS_OFF_MODE_POWER_OFF_PREPARE):
> > > prio=3D192  cb=3Drk808_power_off      (SYS_OFF_PRIO_HIGH)
> > >=20
> > > So on this UEFI-booted Pinebook Pro:
> > >=20
> > > =E2=80=A2 efi_shutdown_init() (drivers/firmware/efi/reboot.c) registe=
rs
> > > efi_power_off in SYS_OFF_MODE_POWER_OFF at priority
> > > SYS_OFF_PRIO_FIRMWARE + 1 (225), because arm64's
> > > efi_poweroff_required()
> > > returns true whenever EFI_RUNTIME_SERVICES is enabled and U-Boot
> > > advertises EFI_RT_SUPPORTED_RESET_SYSTEM.
> > > =E2=80=A2 Commit 128115b520c6 ("mfd: rk8xx: Register poweroff handler=
 in
> > > atomic
> > > phase") moved rk808_power_off from SYS_OFF_MODE_POWER_OFF_PREPARE
> > > into
> > > SYS_OFF_MODE_POWER_OFF at SYS_OFF_PRIO_HIGH (192).
> > > =E2=80=A2 Because 225 > 192, efi_power_off now runs before rk808_powe=
r_off.
> > > U-Boot's efi_reset_system(EFI_RESET_SHUTDOWN) calls
> > > PSCI_0_2_FN_SYSTEM_OFF and spins forever (while (1);). On RK3399,
> > > TF-A's rockchip_soc_system_off() only toggles a gpio-poweroff pin
> > > (which Pinebook Pro doesn't have; it powers off via RK808 I2C), so
> > > it
> > > never powers off and never returns to Linux =E2=80=94 rk808_power_off=
 is
> > > never
> > > reached.
> > >=20
> > > Before 128115b520c6, this was masked because rk808_power_off ran in
> > > SYS_OFF_MODE_POWER_OFF_PREPARE ahead of all SYS_OFF_MODE_POWER_OFF
> > > handlers.
> > >=20
> > > Full dmesg from 7.3.6 is attached, and I'm happy to test any patch.
> > > Thanks,
> > > Sally
> > >=20
> > >=20
> > > On Fri, 2026-12-11 at 13:05 +0100, Heiko St=C3=BCbner wrote:
> > > > Hi,
> > > >=20
> > > > Am Freitag, 11. Dezember 2026, 07:21:28 Mitteleurop=C3=A4ische
> > > > Normalzeit
> > > > schrieb Sally A.haj:
> > > > > After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook
> > > > > Pro
> > > > > (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware
> > > > > off
> > > > > completely.
> > > >=20
> > > > This is more of a gathering of infos, where I stepped through the
> > > > code to
> > > > see what happens where:
> > > >=20
> > > > - The pinebook pro was added back in 2020 [0] with the
> > > >   system-power-controller property already in place
> > > > - I assume power-off worked at that point
> > > >=20
> > > > - Back then the mfd/rk808.c was still using the pm_power_off
> > > > function
> > > >   pointer, it was "only" converted to the sys_off_handler in 2023
> > > > [1]
> > > > - the pm_power_off callback converts to sys_off_handler in the
> > > >   SYS_OFF_MODE_POWER_OFF + SYS_OFF_PRIO_DEFAULT stages [2]
> > > >=20
> > > > So the only difference is the SYS_OFF_PRIO-level right now,
> > > > between
> > > > working in the beginning and not-working now it seems.
> > > >=20
> > > > Sadly I don't have a Pinebook Pro myself to see what's up, so
> > > > kernel
> > > > logs would definitly be appreciated.
> > > >=20
> > > > Ideally also the ones from shutdown itself, but I don't know if
> > > > you
> > > > have a serial console on your device.
> > > >=20
> > > >=20
> > > > Heiko
> > > >=20
> > > >=20
> > > > [0]
> > > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/=
commit/?id=3D5a65505a6988443b211d3bf3f5bb5b79907c33b9
> > > > [1]
> > > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/=
commit/?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb
> > > > [2]
> > > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/=
tree/kernel/reboot.c?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb#n650
> > > >=20
> > > > > Symptoms:
> > > > > - Userspace shutdown (systemd) completes cleanly in ~4 seconds
> > > > > and
> > > > > the
> > > > >   display turns off.
> > > > > - However, the board remains partially powered: faint
> > > > > electrical/coil
> > > > >   noise is audible from the underside of the laptop, and
> > > > > leaving
> > > > > the
> > > > >   laptop powered off for 2-3 days drains the battery to 0%
> > > > > (observed
> > > > >   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> > > > > - Booting back into 7.3.5 and running `poweroff` powers the
> > > > > laptop
> > > > > off
> > > > >   completely (completely silent).
> > > > >=20
> > > > > Hardware & environment:
> > > > > - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> > > > > - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-
> > > > > power-
> > > > > controller)
> > > > > - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> > > > > - Boot: UEFI + GRUB (Debian forky/sid arm64)
> > > > > - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64
> > > > > 7.3.5-1)
> > > > > - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64
> > > > > 7.3.6-1)
> > > > >=20
> > > > > Suspected commit:
> > > > > Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff
> > > > > change
> > > > > is:
> > > > >   128115b520c6 ("mfd: rk8xx: Register poweroff handler in
> > > > > atomic
> > > > > phase")
> > > > >   (backported to 7.3.6 as 725b4ba6e592)
> > > > >=20
> > > > > In 7.3.5, rk808_power_off() was registered in
> > > > > SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
> > > > > local_irq_disable()), and cut power cleanly on this
> > > > > RK3399/RK808
> > > > > board.
> > > > > In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic
> > > > > phase,
> > > > > using
> > > > > i2c-rk3x polling after syscore_shutdown() /
> > > > > local_irq_disable())
> > > > > fails
> > > > > to power off the RK808 rails on Pinebook Pro.
> > > > >=20
> > > > > #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
> > > > >=20
> > > > > Happy to test patches or collect additional debug output (e.g.
> > > > > console
> > > > > logs with `quiet` removed) if helpful.
> > > > >=20
> > > > > Thanks,
> > > > > Sally
> > > > >=20
> > > >=20
> > > >=20
> > > >=20
> > >=20
> >=20
> >=20
> >=20
>=20




