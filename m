Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.134.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216479;
	b=xrSUoybAMvSgjB3bEORv/8izOR6LzwKnqbRE3YWGgqvOOnJJEU/5itMPZ6DTX8xS6fB7
	 8sijiOM9WzyUNHRLuReXSm7Ph/roPejz8jeB2xEK6Qe0cuc3fUrK2KAuZRHAJJC5WYpV9
	 WbmOFs3wc8HbgCmHHNNmwx4/Dor1tRZOZY6VNoAOb8rdSxPWc0RPaks4OVnvQzV/3baaL
	 IWA+fjA58n67rgWbtmbePttpultlr3mcPtvt8MvCDqxzH7AfqnTR8P7O6Nu5T7zB0hYjw
	 qJr/EucJzjs+1o97SN9E5m4gzZS/32L9T1HZ8lstuSBobmh2Wr1UpYQyj1y/sFMq9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216479;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Mailer;
	bh=ABPD3MU3FTlKNZYRWVuFHB2uElvJx7XP2TMbKJMui3I=;
	b=XCvcyBhxaWNwi2yeuGkGdO3lWHu7KcD9LcB7L2MxiS6/wC0sN7kJsmYP8k8FoOayd/YL
	 So72Ve+wVdt0xR1aBYwHHF9/q+ilFYnGZMfrgV1rCST4KOCk9q7hM6rhTn/naCVs9t2dV
	 noN56NWPLFVUwqQRoGcngwCKdJbu0O3w+tbQsn39SSn7mP1stuUu15Va/egEnDrZ6UcE7
	 YzTBa9yygf5c2wLM3d4RuvAlSloRuIm/yeW7Noph/ehcrZ2wOfQ4YXhiszKNu2/5d4QWH
	 sqPA73i3Z0ZaO42jPcDLHaWr6D89pTi3DkyQc+fc93ocz3LiMCMN2+CHZTJ1Ymq2+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gSGhSopN;
	arc=none smtp.remote-ip=74.6.134.124
Received: from sonic315-14.consmr.mail.bf2.yahoo.com (sonic315-14.consmr.mail.bf2.yahoo.com [74.6.134.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6B0606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gSGhSopN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797216478; bh=ABPD3MU3FTlKNZYRWVuFHB2uElvJx7XP2TMbKJMui3I=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:From:Subject:Reply-To:Content-Type;
 b=gSGhSopNvm/4b36OWEQswEilWfOcygHfeU4oh+OzuweWdSGj5IuIMZBA8yxnN9xamsfn52zUDRM
 Thu9BFJS0hXKphhIabrTER5gGEhq1iRc9QQ8IIcq/JElc4Tap57LEz5pRNMM3pRS0i/3HmE5nNR81
 kZdusDvzr44LiCw4/I1W2dyo2v98bFYNsFoRnrEuwZ2p0v3CHop1tWn3OYAPJ2upaGkuh8Urbx0NZ
 viJxlSpLx+BiMAX8hgO227s9eNtdwkOljrm5Mza9U3hhg0tdi0SkGv7leFidbWJFY3WCYTxxqyc8k
 Hae7dNvCVnqGgRnfs9k0kZx30e0UqxWh9dOQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797216478; bh=S7OTnIJvdG8ZXNlvQ5+MVcNbMHezV/Nv1rQSAm8Uyvf=;
 h=X-Sonic-MF:Subject:From:To:Date:From:Subject; b=lpmXuI/jM65/DnmrK3BEhmDh9FY
 ayn4w1IYqAynRldjYW2Hpde22s0PZ5ugcyGxBgP6Cff0pG6BdhYmGOs3p4cJLYIekwswsIACt0kHX
 wOMHW1OmliMFuntRTD9Erpy6xmYxuHJCECg9b+DOVxYeV1kStSVUVhNlxNZePMYDD9z9kge/lyTtS
 0n/huonWevYIgpbEivEmEPkFW3YMMfhGS+FzpXa6CsDR3kzYGNhojpmZ0xqS95FRg+m+y830JhrwN
 EZDMC+/9KITxFxA+ce0hTX45YylRog/nFMUaTug54Ytf4ysFYkT2C5WmGDTj102n5JFeKLqxwcIdT
 vJF23Dg==
X-YMail-OSG: hL10rf4VM1mYrFBQFlVAMh6Zz2giFDpEHH9VMdP.17TL9jRIuZDhqhaMvC3FAde
 c5MMZgWU7jLb2Og24Puo6DJzNeZFKzBq.MIqkqtOjn9NCG0r3jiRFKvrSF27IZ1JPZnUWrvDzfuX
 l0mIA3lSkEtZi4Jq7rP5U0h7cS_CWyHLAo7fZ8APsEqKS3qmqxzm1gGr4P50la8C8oq_cwg1us5U
 8l1mXyLYc5PxjeTzbxTwHu9b8Byc_Mw3pRIi1vi_iWkh6DpVrHOWIRujsApFfRCd2lvXC2jgv6x8
 osHJtXGsehcV8YoL6HdIXE31JEAtbkkq9fH4oNjc7WRTIuX76RVl0tTMr7NTGUoltjA74bV95xje
 50VnnfXPsFYKas4fATinkRNNCIgN0t_O51OEhpRjgTqY5R3lCF7Uwadwf.cvTd0LMijsghw0hJBU
 J71W_FwjdJw_YO8XA46AStZiIcoELqtBKWxidTEtuvEej0.mTBnlcbQQG3Aa88.6RScQPy8TwRjt
 lF9Q2mfhiScYWDVNZe6HgYCQ2.1fbqAR.LcQ.2QZXMbZZYJ9sMG463ChgEmEnpZ6eTxjusXwESxA
 jNXcdFhLIIHFrn4QaW64WgYs.dcxiAU1VAVbT4Vg6CWeGhGQpFzggd3UpoX.0qWwVL0.lSfLI7qM
 HJgLVjwABnJ_xG4CPY22PQ9Dw_FluN_wswODp9cycWOJ_9tLEHHHUmmsJv8LMnBbg5eMVScyztKv
 QF8L59wFOl_QAubCP3ozfyQ.05JqoAvJE9mo74sEc1eJes.cex6uvHRwzp2_g5xtKaU.b9KXHwHB
 o9BA8PtIwEVPDgRQXZ3S6sFVjKJvR8C7Swg1rxLJomQajdhE6UPuifCPa20zzMasSxh37934y6zf
 QaMB0f1Lm3xXRduoP17biODiD3sUUvi_VeAvx6UWkTZFEuazhXH.ioHHpSEvzhrBDdpww7iovhRX
 CsfkfhRYkfuyGj4rdf2tdLIJu49APr4nzSu5LV.3nxnJTgJAphDQlRECRiqSUjl4kqHNunwdBPkb
 yNZoVlfw1NEAci7I0ob5rdvs5vSv4Fpjp22tycpqDqiIudzdYomwIuq48y8.trXvsIZVcPgSxINM
 BLU8_opIDZDnjoeGMAFPuWP.wDZEe5Ko.EK1Uuq56jOno7YOeDMdqH12oGDjRA8ZIDNHnLrhJBvh
 Uo4kZHgZ2GgM8PQAxvE0dvNXuVPhC6qK7DHcrNCL2.rq68H9FYeJ_CMkBTxa.4vRYfzO9TIqP7lF
 E8FnLl8uijjjZTtwgDP23oUuNFnBxVhOIWguhKs5Jk_RlV1FDjGu3TL8XdiE7UTTBxLi.pBlFH7c
 G8NH12jCIEGftq.9WN4uvwCKMkSJ5RKHk0V.lxIO3HM.44N9rzBl2RqiFGiSSdygb.XQvv1Pczxg
 qIN0aNOWUAptpWItMcE8LWPsNWC3Ech6q9dq1t8.cbGDLzVayFn9BMh_na_9S.lUWCubtVH5br_Y
 ldf99qi45kXOKD4Mzh.jemcCsmAllXqIMFQXVUpO4fbk.sR9EE9bDXnHQqI7hUeuZasC9p3WG21X
 fwgIGV7WP0vVQdHbmcAhlUIY2JLeYBFKPH9Vsu4UZIx4PuYEF.NalJdBHUBa3FdSsqym.jWa5vxR
 i8Y3wPo9KVlNYfQai.c6EIxQXely689DJFJciMjkPZnMgBEdyWC40vRWL2qbI7evfvR9AJ0v5z3M
 1K0qifbpvQaJrwShLF4WlPKRjg_5T7UtQr6FNv8gljJ0RaDyjzj_9TfAq_gh8L1Iyj2KFVoqiBqW
 dVUVeAwF66eSgoBzN3jvENqY7y_xz_tqgrz49PoxNnpelP8LgL_oddNrj3BrGTwwQ1INNoQbb5LQ
 J6vVUnSOGVT6Dci3H9TOr6RgnEc5JL6.ZeP6OpQSVx8tasCXgypsfCdmiPJoUj4ZBCAjS4G6MBn1
 RqpmHRqAF4fXrf.kEW.wAntMK32nU8LEz3pIAzf1hJ_yiCOTbIu6T86e8HlXnABeoqLbIluFT9Xu
 WsMbZcc31fq60oY6JY5it07OChNK1.AkgE9GXr2rfMREnArWFtBPKOfAw3y5sS8Jemj5T3yYs8RX
 NEzc7slk1H3tG8jy458.GqlScLl9BXosbo9SnwqJ7Y8jDj8WEHhChX7BX_qQ6yYqIa61pkEr1bdK
 8jNtVNsxqVID_MoPzUDqJtaCM1geORurbMtc5xy2ugZsq6CnXu2aYJcMv2mtvhD.x3B04leKRD0N
 hYN7IR9WEO8jIJxSvzZY8KYb2VzyDSOb6un2oeuURCSfJt6R5UKCEiL3EPSCvoNJaH_hOoci7mw-
 -
X-Sonic-MF: <sallysocial-int@yahoo.com>
X-Sonic-ID: cfff9d30-7e91-4e78-9706-2c68e43c447c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic315.consmr.mail.bf2.yahoo.com with HTTP; Mon, 14 Dec 2026 02:47:58 +0000
Received: by hermes--production-bf1-8768df57c-vsf8l (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 1cf90b0821ef77354eb5b46cd5fd88a5;
          Mon, 14 Dec 2026 02:47:57 +0000 (UTC)
Message-ID: <46b7f182569bb759e86fe34bf82f4c08d307babe.camel@yahoo.com>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: Sally Haj <sallysocial-int@yahoo.com>
To: Heiko =?ISO-8859-1?Q?St=FCbner?= <heiko@sntech.de>, Eric Anderson	
 <ejona86@gmail.com>, Lee Jones <lee@kernel.org>, Tobias Schramm	
 <t.schramm@manjaro.org>, Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 21:47:55 -0500
In-Reply-To: <vswgpzWQQp2Np1GOOOJRIw@sntech.de>
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
	 <KCIqOeZDQniCrShAAuf3Ag@sntech.de>
	 <274d0526b487c479ee2d88d9bba76d7f201b3b8b.camel@yahoo.com>
	 <vswgpzWQQp2Np1GOOOJRIw@sntech.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Hi Heiko,

I also tested Sebastian's i2c-rk3x disable_irq_nosync() patch [b] on
top
of your SYS_OFF_PRIO_FIRMWARE + 2 patch on Linux 7.3.6 (Pinebook Pro,
Debian config without lockdep/atomic-sleep debug), and power-off works
cleanly and silently with no regressions.

Thanks,
Sally


On Sun, 2026-12-13 at 20:16 +0100, Heiko St=C3=BCbner wrote:
> Hi Sally,
>=20
> Am Sonntag, 13. Dezember 2026, 06:58:27 Mitteleurop=C3=A4ische Normalzeit
> schrieb Sally Haj:
> > I built Linux 7.3.6 with only that 1-line change in
> > drivers/mfd/rk8xx-core.c (SYS_OFF_PRIO_HIGH ->
> > SYS_OFF_PRIO_FIRMWARE + 2, based on Debian's 7.3.6 config trimmed
> > via
> > localmodconfig) and tested it on the Pinebook Pro.
> >=20
> > Confirming the handler order via /proc/kcore before shutdown:
> >=20
> > =3D=3D=3D power_off_handler_list =3D=3D=3D
> > prio=3D226 cb=3Drk808_power_off
> > prio=3D225 cb=3Defi_power_off
> > =3D=3D=3D power_off_prep_handler_list =3D=3D=3D
> > (empty)
> >=20
> > Result of dmesg -n 7 && poweroff over the serial console:
> >=20
> > [=C2=A0 417.863261] kvm: exiting hardware virtualization
> > [=C2=A0 417.864899] reboot: Power down
> >=20
> > It powered off completely and cleanly =E2=80=94 completely silent (no c=
oil
> > noise,
> > tested both on AC and on battery), and a normal power-button press
> > boots it
> > right back up. No warnings or errors appeared after reboot: Power
> > down
> > (note: Debian's kernel config does not enable CONFIG_LOCKDEP or
> > CONFIG_DEBUG_ATOMIC_SLEEP, so the disable_irq() sleep warning in
> > i2c-rk3x [b] didn't trigger here).
> >=20
> > So putting rk808_power_off ahead of efi_power_off with
> > SYS_OFF_PRIO_FIRMWARE + 2 fixes the power-off regression on
> > Pinebook
> > Pro.
>=20
> Nice :-) . I've sent a patch doing the above in the RK8xx driver now.
>=20
>=20
> > Happy to test any follow-up patch (including with [b] applied if
> > you'd
> > like).
>=20
> While it seems relevant in general - and has affected Diederik fo
> example, it does not directly seem to affect you where the EFI stuff
> is
> the culprit, but more testing more better :-)
>=20
>=20
> Heiko
>=20
> > On Sat, 2026-12-12 at 15:26 +0100, Heiko St=C3=BCbner wrote:
> > > Hi Sally,
> > >=20
> > > Am Samstag, 12. Dezember 2026, 04:16:58 Mitteleurop=C3=A4ische
> > > Normalzeit
> > > schrieb Sally Haj:
> > > > Hi Heiko,
> > > >=20
> > > > Thanks for looking into this! I connected a serial console and
> > > > checked
> > > > the registered power-off handlers, and it turns out your
> > > > SYS_OFF_PRIO
> > > > suspicion was spot on =E2=80=94 specifically, efi_power_off is
> > > > preempting
> > > > rk808_power_off.
> > >=20
> > > Thanks a lot for diving that deep into this.
> > >=20
> > > Just for kicks, can you check what happens when you give the
> > > rk808
> > > poweroff a SYS_OFF_PRIO_FIRMWARE + 2 ?
> > >=20
> > >=20
> > > Like right now, psci_sys_poweroff=C2=A0 is running as
> > > SYS_OFF_PRIO_DEFAULT
> > > priority (via the legacy handling) and efi_power_off is trying to
> > > get
> > > in
> > > front of acpi as you found out - and we sort of need to be more
> > > important
> > > than all of them .
> > >=20
> > > So it would be interesting to see what happens if we try to get
> > > in
> > > front
> > > of efi here ;-) .
> > >=20
> > >=20
> > > Because while a revert might be the easy choice, this gets us
> > > back to
> > > where this then fails for someone else again, so we get another
> > > commit
> > > in the (short) future.
> > >=20
> > > In the end a revert might still be the short term "solution" I
> > > guess.
> > >=20
> > >=20
> > > And for a bit more like 2 years we have [a] doing some of the
> > > same,
> > > and
> > > only just stopped because of the missing spi atomic transfer
> > > (which I
> > > implemented last month).
> > >=20
> > > Especially because of the "kill off the board power and the
> > > kernel
> > > does
> > > some extra steps after the prepare handler" in that patch
> > > message.
> > >=20
> > >=20
> > > Also there is [b] to content with - some sleep issue in the i2c
> > > transfer
> > > that would actually send the power-off command to the pmic.
> > >=20
> > >=20
> > > Heiko
> > >=20
> > >=20
> > > [a]
> > > https://lore.kernel.org/all/20240730180903.81688-1-sebastian.reichel@=
collabora.com/
> > > [b]
> > > https://lore.kernel.org/linux-i2c/20261127-rk3x-atomic-transfer-fix-v=
1-1-076c94c07241@collabora.com/
> > >=20
> > >=20
> > > > Firmware / boot environment:
> > > >=20
> > > > =E2=80=A2 Bootloader: U-Boot 2026.04 (Apr 11 2026) -> UEFI + GRUB
> > > > =E2=80=A2 Relevant boot dmesg lines on 7.3.6:
> > > > efi: EFI v2.11 by Das U-Boot
> > > > efi: RTPROP=3D0xf3ea7040 SMBIOS 3.0=3D0xf4f32000 MOKvar=3D0xf3e6000=
0
> > > > INITRD=3D0xf3e3c040 RNG=3D0xf3e3b040 MEMRESERVE=3D0xf3e3a040
> > > > psci: probing for conduit method from DT.
> > > > psci: PSCIv1.1 detected in firmware.
> > > > psci: Using standard PSCI v0.2 function IDs
> > > > psci: MIGRATE_INFO_TYPE not supported.
> > > > psci: SMC Calling Convention v1.5
> > > > Remapping and enabling EFI services.
> > > > rk808-rtc rk808-rtc.2.auto: registered as rtc0
> > > >=20
> > > > Serial console shutdown comparison:
> > > >=20
> > > > =E2=80=A2 On 7.3.5 (works, cuts power cleanly):
> > > > Serial output stops immediately after systemd reaches
> > > > poweroff.target =E2=80=94
> > > > reboot: Power down is never printed, because rk808_power_off()
> > > > cuts
> > > > power during do_kernel_power_off_prepare().
> > > > =E2=80=A2 On 7.3.6 with loglevel=3D7 (fails to cut power, board rem=
ains
> > > > partially
> > > > powered with audible coil noise):
> > > > [=C2=A0 193.983334] systemd-shutdown[1]: Powering off.
> > > > [=C2=A0 194.211215] xhci-hcd xhci-hcd.5.auto: remove, state 4
> > > > ...
> > > > [=C2=A0 194.226940] kvm: exiting hardware virtualization
> > > > [=C2=A0 194.228469] reboot: Power down
> > > > No error or warning is printed after reboot: Power down
> > > > (nothing
> > > > from
> > > > rk808_power_off() or i2c-rk3x).
> > > >=20
> > > > Inspecting power_off_handler_list, power_off_prep_handler_list,
> > > > and
> > > > pm_power_off via /proc/kcore on 7.3.5 shows:
> > > >=20
> > > > pm_power_off =3D psci_sys_poweroff
> > > > power_off_handler_list (SYS_OFF_MODE_POWER_OFF):
> > > > prio=3D225=C2=A0 cb=3Defi_power_off=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 (SYS_OFF_PRIO_FIRMWARE + 1)
> > > > power_off_prep_handler_list (SYS_OFF_MODE_POWER_OFF_PREPARE):
> > > > prio=3D192=C2=A0 cb=3Drk808_power_off=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 (SYS_OFF_PRIO_HIGH)
> > > >=20
> > > > So on this UEFI-booted Pinebook Pro:
> > > >=20
> > > > =E2=80=A2 efi_shutdown_init() (drivers/firmware/efi/reboot.c) regis=
ters
> > > > efi_power_off in SYS_OFF_MODE_POWER_OFF at priority
> > > > SYS_OFF_PRIO_FIRMWARE + 1 (225), because arm64's
> > > > efi_poweroff_required()
> > > > returns true whenever EFI_RUNTIME_SERVICES is enabled and U-
> > > > Boot
> > > > advertises EFI_RT_SUPPORTED_RESET_SYSTEM.
> > > > =E2=80=A2 Commit 128115b520c6 ("mfd: rk8xx: Register poweroff handl=
er
> > > > in
> > > > atomic
> > > > phase") moved rk808_power_off from
> > > > SYS_OFF_MODE_POWER_OFF_PREPARE
> > > > into
> > > > SYS_OFF_MODE_POWER_OFF at SYS_OFF_PRIO_HIGH (192).
> > > > =E2=80=A2 Because 225 > 192, efi_power_off now runs before
> > > > rk808_power_off.
> > > > U-Boot's efi_reset_system(EFI_RESET_SHUTDOWN) calls
> > > > PSCI_0_2_FN_SYSTEM_OFF and spins forever (while (1);). On
> > > > RK3399,
> > > > TF-A's rockchip_soc_system_off() only toggles a gpio-poweroff
> > > > pin
> > > > (which Pinebook Pro doesn't have; it powers off via RK808 I2C),
> > > > so
> > > > it
> > > > never powers off and never returns to Linux =E2=80=94 rk808_power_o=
ff
> > > > is
> > > > never
> > > > reached.
> > > >=20
> > > > Before 128115b520c6, this was masked because rk808_power_off
> > > > ran in
> > > > SYS_OFF_MODE_POWER_OFF_PREPARE ahead of all
> > > > SYS_OFF_MODE_POWER_OFF
> > > > handlers.
> > > >=20
> > > > Full dmesg from 7.3.6 is attached, and I'm happy to test any
> > > > patch.
> > > > Thanks,
> > > > Sally
> > > >=20
> > > >=20
> > > > On Fri, 2026-12-11 at 13:05 +0100, Heiko St=C3=BCbner wrote:
> > > > > Hi,
> > > > >=20
> > > > > Am Freitag, 11. Dezember 2026, 07:21:28 Mitteleurop=C3=A4ische
> > > > > Normalzeit
> > > > > schrieb Sally A.haj:
> > > > > > After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64
> > > > > > Pinebook
> > > > > > Pro
> > > > > > (RK3399 + RK808 PMIC), `poweroff` no longer powers the
> > > > > > hardware
> > > > > > off
> > > > > > completely.
> > > > >=20
> > > > > This is more of a gathering of infos, where I stepped through
> > > > > the
> > > > > code to
> > > > > see what happens where:
> > > > >=20
> > > > > - The pinebook pro was added back in 2020 [0] with the
> > > > > =C2=A0 system-power-controller property already in place
> > > > > - I assume power-off worked at that point
> > > > >=20
> > > > > - Back then the mfd/rk808.c was still using the pm_power_off
> > > > > function
> > > > > =C2=A0 pointer, it was "only" converted to the sys_off_handler in
> > > > > 2023
> > > > > [1]
> > > > > - the pm_power_off callback converts to sys_off_handler in
> > > > > the
> > > > > =C2=A0 SYS_OFF_MODE_POWER_OFF + SYS_OFF_PRIO_DEFAULT stages [2]
> > > > >=20
> > > > > So the only difference is the SYS_OFF_PRIO-level right now,
> > > > > between
> > > > > working in the beginning and not-working now it seems.
> > > > >=20
> > > > > Sadly I don't have a Pinebook Pro myself to see what's up, so
> > > > > kernel
> > > > > logs would definitly be appreciated.
> > > > >=20
> > > > > Ideally also the ones from shutdown itself, but I don't know
> > > > > if
> > > > > you
> > > > > have a serial console on your device.
> > > > >=20
> > > > >=20
> > > > > Heiko
> > > > >=20
> > > > >=20
> > > > > [0]
> > > > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t/commit/?id=3D5a65505a6988443b211d3bf3f5bb5b79907c33b9
> > > > > [1]
> > > > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t/commit/?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb
> > > > > [2]
> > > > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t/tree/kernel/reboot.c?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb#n650
> > > > >=20
> > > > > > Symptoms:
> > > > > > - Userspace shutdown (systemd) completes cleanly in ~4
> > > > > > seconds
> > > > > > and
> > > > > > the
> > > > > > =C2=A0 display turns off.
> > > > > > - However, the board remains partially powered: faint
> > > > > > electrical/coil
> > > > > > =C2=A0 noise is audible from the underside of the laptop, and
> > > > > > leaving
> > > > > > the
> > > > > > =C2=A0 laptop powered off for 2-3 days drains the battery to 0%
> > > > > > (observed
> > > > > > =C2=A0 twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> > > > > > - Booting back into 7.3.5 and running `poweroff` powers the
> > > > > > laptop
> > > > > > off
> > > > > > =C2=A0 completely (completely silent).
> > > > > >=20
> > > > > > Hardware & environment:
> > > > > > - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> > > > > > - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b,
> > > > > > system-
> > > > > > power-
> > > > > > controller)
> > > > > > - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> > > > > > - Boot: UEFI + GRUB (Debian forky/sid arm64)
> > > > > > - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-
> > > > > > arm64
> > > > > > 7.3.5-1)
> > > > > > - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-
> > > > > > arm64
> > > > > > 7.3.6-1)
> > > > > >=20
> > > > > > Suspected commit:
> > > > > > Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff
> > > > > > change
> > > > > > is:
> > > > > > =C2=A0 128115b520c6 ("mfd: rk8xx: Register poweroff handler in
> > > > > > atomic
> > > > > > phase")
> > > > > > =C2=A0 (backported to 7.3.6 as 725b4ba6e592)
> > > > > >=20
> > > > > > In 7.3.5, rk808_power_off() was registered in
> > > > > > SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown()
> > > > > > and
> > > > > > local_irq_disable()), and cut power cleanly on this
> > > > > > RK3399/RK808
> > > > > > board.
> > > > > > In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic
> > > > > > phase,
> > > > > > using
> > > > > > i2c-rk3x polling after syscore_shutdown() /
> > > > > > local_irq_disable())
> > > > > > fails
> > > > > > to power off the RK808 rails on Pinebook Pro.
> > > > > >=20
> > > > > > #regzbot introduced:
> > > > > > 128115b520c6b61afbffd01809cfc3e8cbb78516
> > > > > >=20
> > > > > > Happy to test patches or collect additional debug output
> > > > > > (e.g.
> > > > > > console
> > > > > > logs with `quiet` removed) if helpful.
> > > > > >=20
> > > > > > Thanks,
> > > > > > Sally
> > > > > >=20
> > > > >=20
> > > > >=20
> > > > >=20
> > > >=20
> > >=20
> > >=20
> > >=20
> >=20
>=20
>=20
>=20
