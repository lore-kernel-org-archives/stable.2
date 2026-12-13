Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.135.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141515;
	b=Ko5KJedhHso2OilIfcBqA51uV3jBjOGsbIAR3/FxBGy5Y2A18RB4TU0RVPTlsi+OwXym
	 eZszMXhCeZjRRHzc7ZrNhuEwDi2rBDS8ZcOMgUGIr6rZ1thpz/7WYeOx4IsVKZluKdTK/
	 RYPRjn9/zwAWoR+DxvwmWOh7xspNCasdF5eYR8FXV4boyI9hkjIi8lwq2ok4z2XgNwHVk
	 uaH60KcYZVP4lgq5/vwtVdnB6Ja24CAvDiam/kOsWl0NDIAKjBNga6s005SEiPE2jx8dW
	 uDYY39E3VeEjM87R+jdJBMI3qdOlBb5TZAbspOZE8+MXYBSdak1s/5cWt61QxcGkPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141515;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Mailer;
	bh=5iOj4785dqABQ8Ymkd7GDXHlAvQrFDZcyht9P3+CnZ8=;
	b=euRVy+DVui8hMC7QfDXFlKOKWwo9wLt8s7K5LaJBHkpKsWXr+oCyzjHUvGC06ZxXCrzI
	 m0Ypx/bTQKt/FnT0Hmv8/V1Y/KQ1cX1zehL+CwqvAvGr2p+8MFWqicXgIFrKKyWk8YxVe
	 /kJL1C0F0CBB8eqoXjwMObmwzuAJJuGxzeeFVW/TMAkaj7gfiNjVU6Sw4XOXVwtSkfdPh
	 fQ3jZsv1p3tmFLHNs+cLt59ZOsg5W1jD6GX0t1Tc4ZEy31QTvRqtwLuyXlB6hkHbGNpGZ
	 Vp7SnxsNhSlAfI2r8EYO9bE9bd6dVTX7O8W1TODJZGrB/tuAUqHFFLmYh+21YjkaKhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=axzMASmo;
	arc=none smtp.remote-ip=74.6.135.125
Received: from sonic310-15.consmr.mail.bf2.yahoo.com (sonic310-15.consmr.mail.bf2.yahoo.com [74.6.135.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE674606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 05:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE674606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=axzMASmo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797141513; bh=5iOj4785dqABQ8Ymkd7GDXHlAvQrFDZcyht9P3+CnZ8=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:From:Subject:Reply-To:Content-Type;
 b=axzMASmoFyn2WFL/2xO2z61NuGRC0qDZlznk826An8xqJznzPzuWQ4yyDjdarr5eSjClQwbBxqB
 GGN9Ugt0qE1Wr1Qh+YbWmQn6gycsyMrPu0Zu/ulbcexJpyOY6zXYyvZ4an77czWrxl/sSFh7dlHVm
 DdzsZpGJvCi+TvABREv0VhbwpcYo00mB4CxlMQl7Jd90ari8wShnExKEK5Dg8r3zXco4nrDejU/Ur
 I5BFVw5maaMB1SQ0qjSEgSvn034q4eAhOmM1bov4EpkeEJ4tInTUUeylkNAaok6PUTLUvZP8qVpB5
 b4mRCOuHwOsix7PBa3nZfYh3MPJw5h1wxf1w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797141513; bh=qYUjPIeb4bSImZDWrj387JSNdI5oksNDaEmdTH6VfS0=;
 h=X-Sonic-MF:Subject:From:To:Date:From:Subject; b=V5wOLfx3jJXBHdMzq0gzxWkasvM
 CE+l6pylHRUn9766XmuG7i9gUcOtzfHqgR1/V49CQKaOFuYjisg3vMgazDTUf18eqxCPpPBqX7N67
 wOlmXPVsjlIcXRVaRNdwvND3DvLFH9ok7fomnyIhhNScxYp/bB7732tqOyh1WgtJt8MaY43fHT17n
 QVd5QEEkUdWsdth6GYR6Jv+0EdIeqcq0lpt4gnCgidIOMHq46vC+Mjndyguy0aScDzev4zu4pbKG9
 jnHxtKpuO6GyF3ht63TZ2yPGKpef4jNIva+Psr3DhBhFzIASdSkr7yhgBUG4GlcJQIgezJCMcPWk1
 vVTrpNA==
X-YMail-OSG: BrcL8MQVM1l9iMQgTzs.tarfLR6PSrGg9tDyyt.H7sBEbG8DIdT3ABUWrs7zF5g
 WYkt6pCIFCQPP56z3Za2NRNyA11c1iOb9CwrOfWOkIFTrkAjJlvlzQ1DL_U5TGt85wNJkql0aMy9
 KzIvPtkI.zHbTQzBp8JLuIoXjVFrpr.UE4lcPtKYM7zpan9V8wCTIB2hfGUEKyB1ZTLHqm.nfvZ7
 WlkleA06OYhOOE3_Wn6byiin34GOk3MgyJ.qtpRpJNH1d.9d3FSGK1rYqbiFIxXUzz_pLTqj4caS
 nrnL.Xorov5F_hOc4_DQlDmxhQS6fdO35IikFa50Mc.Sdklbue7f8dDfTaFmFNcxbDMqTYSv.vnY
 DEN60Lx677k5jvHnBkOiMF5tVq3vhWylz5dpfRbgdOgdg.4BFyCNuKo1.WhdEmlDPXEGfSZZpA76
 DMMq55tffq2ZoLecfBs2ApbK_DWfoqEt66vcDBoXbL92XcqMuqUcPrlUtpD0UEL9lg51GRFEiWdu
 U7J8X3spux5oIUtXBtAb7LfKtBEJvnf1eq4AEEivvQ8v_YJCnIva4XqZoDO6qMMbA7QmP3HgZoGv
 wQcGA.5CFM6ajPeBUhb85CZl5MntSodGAWrifZfG1If4Q87nefpq79TN4eKemcoqAKDN_C1SvQsI
 s1vdgbLrTpnA8W0_NVm0904fbbCu6cYE8Y8UcDuavkC32ElX2wtQXhUe06f6Ai2izkakGcsz88oa
 IjAfX45_.dMc0e5PZApPpCbnNWPS5TVUzTTjogvXJplTYmno1_Yp8KNxyBLz_Knxcgvo0ZjN63x8
 aU9ri31PshnBU34JsWOIBoZ5h250ycaSTEGlAfdEnm4TKd.LdzHxYb7UWBwztleVJKdBXsGMDFf4
 urH4Ndmrb3qEh_tOZxbxGvKt24a7f36IZRhWY7jYykpYwYTNw5KZnlUf_EPTE6sKkNntc4K2CXUF
 tmMIn8QNf.4xG7GA66walLH0XjLBn.bkMw6MStrdOa91lAvZJGtlyo3LgVZCWYIU3.5HdCfhfFBL
 Z2rHSO8nTtUaKzX2NlPkqFGu12q86cjQveR5uwMs191zDrT8VYvL5bBw4pjZ5d0iNXa7xwP6a3uk
 yEEdLV5R1c1I5A_NBIEnWrYx8fOI9K1jLWtCj_oJkoy1d7foNsV39bnMbAzZeXN8h8t3uBjux108
 TlxPEE7bRTvKW1HD78zVULEnr6gIOHhTxnkpPngkrnY0k5e5jY_Fq_CXARTrijfY4RxY08gLNOsz
 NJUdv4AIP6pS0eUSj_Q6lN7MEUIwVN0xvXEvo72PYRQmmfyk0yesHWzF82Lp2_aPUZwW1Hj5oi9d
 cV.jiYy6wEYKnN2Qu6sO2UdzHSxiCFCQFYNTafBn7MeOxCAuVoOgJFZ4Y6P0bSbRsppCOqXp01Cc
 olQlVOD0PD.0HCgu8EMC5ixeawJOOPjiRO69cU36oII4af5D6oVNkmUDPOEmEX3c4jE1DZjqCXda
 HoJqcL.i0YXSRRz3X49tBpoB0TgYCOYQ8rsAW0V5RUuHp.RMBV3jWUk1UvnBDoFtc0lzfAq0HCZT
 T8TmPv6dsKyVINucmlg_agLfKfjldQehbAg_JB_whlP7jtUH93UYg7gwb_LYD5cJT_tldQWgg5_p
 m2mPXtrUFuJeHtQr3M8Qehcbostq9LyIzjoh8Y3.YvnfHHshiSp5rDucP2RkPs.GWI3wxxZKjxID
 _U2bc5u_lHWZrYL0q73vv20IouXkyEpk0GBtUAMOmGzh9PxGoMIdg5J1moFKHH76oPRhu7OGosze
 MveKkzqFxoDAKTHXwJFVDmQ70xif4d5cjXQv0C2vdRZXewEHr.vwdcotjV8ByPkcZnfaCNv.jQf6
 KtRLMul1Bo_Wtb.eROylI.cbjmiLDwci9vnWfHRP81FJasnB_fNnw0oGt2f18VVULHVwWmRdMqZS
 OX3iyvnA5mVvLzd6cLZvv87W6FJKnMhSIyuWPxCuQJBv7nZ5bMCvzSZfDh9wVvvFrsNt9BtP96L0
 yaJPeUF9ydd.2n93Ge5AOq.qBUim5Kt21dard2rrnnedHu.UExWtg0tGa2e_KC_tg3y8W.QTNxeM
 MLh9Mo.GLqw9k2K3HJy6wET_Se5PgkAvU7hLgRjtk5TIf7buwFQknL4vl0WCwREXt2.bQTTTXC.o
 IHUTRjubvL_ZH40l1wEIggVPWoUHk7ENSjMDTSmbbrnwQ8Q2SoGh.rPlrQlIk9Y4Gg8xoQfxyXtj
 ghSU4gHQkNtUwW0EQtcftmr83X27LapD4qYf9VQBPgbniWKm.crpOr2HeYoSY5gOsBsZ2
X-Sonic-MF: <sallysocial-int@yahoo.com>
X-Sonic-ID: e49b37fb-8791-45d2-b356-3b86004d6eac
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.bf2.yahoo.com with HTTP; Sun, 13 Dec 2026 05:58:33 +0000
Received: by hermes--production-bf1-8768df57c-xzgtx (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 69ad9555c1ec3e4d0ad06b9393d9d3f0;
          Sun, 13 Dec 2026 05:58:30 +0000 (UTC)
Message-ID: <274d0526b487c479ee2d88d9bba76d7f201b3b8b.camel@yahoo.com>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: Sally Haj <sallysocial-int@yahoo.com>
To: Heiko =?ISO-8859-1?Q?St=FCbner?= <heiko@sntech.de>, Eric Anderson	
 <ejona86@gmail.com>, Lee Jones <lee@kernel.org>, Tobias Schramm	
 <t.schramm@manjaro.org>, Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 00:58:27 -0500
In-Reply-To: <KCIqOeZDQniCrShAAuf3Ag@sntech.de>
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
	 <8HbMsgVVQ-up0D36Q2AbZA@sntech.de>
	 <d4e53c81e2f79ea89d43a1011bc7522af771f967.camel@yahoo.com>
	 <KCIqOeZDQniCrShAAuf3Ag@sntech.de>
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

I built Linux 7.3.6 with only that 1-line change in
drivers/mfd/rk8xx-core.c (SYS_OFF_PRIO_HIGH ->
SYS_OFF_PRIO_FIRMWARE + 2, based on Debian's 7.3.6 config trimmed via
localmodconfig) and tested it on the Pinebook Pro.

Confirming the handler order via /proc/kcore before shutdown:

=3D=3D=3D power_off_handler_list =3D=3D=3D
prio=3D226 cb=3Drk808_power_off
prio=3D225 cb=3Defi_power_off
=3D=3D=3D power_off_prep_handler_list =3D=3D=3D
(empty)

Result of dmesg -n 7 && poweroff over the serial console:

[  417.863261] kvm: exiting hardware virtualization
[  417.864899] reboot: Power down

It powered off completely and cleanly =E2=80=94 completely silent (no coil
noise,
tested both on AC and on battery), and a normal power-button press
boots it
right back up. No warnings or errors appeared after reboot: Power down
(note: Debian's kernel config does not enable CONFIG_LOCKDEP or
CONFIG_DEBUG_ATOMIC_SLEEP, so the disable_irq() sleep warning in
i2c-rk3x [b] didn't trigger here).

So putting rk808_power_off ahead of efi_power_off with
SYS_OFF_PRIO_FIRMWARE + 2 fixes the power-off regression on Pinebook
Pro.
Happy to test any follow-up patch (including with [b] applied if you'd
like).

Thanks,
Sally

On Sat, 2026-12-12 at 15:26 +0100, Heiko St=C3=BCbner wrote:
> Hi Sally,
>=20
> Am Samstag, 12. Dezember 2026, 04:16:58 Mitteleurop=C3=A4ische Normalzeit
> schrieb Sally Haj:
> > Hi Heiko,
> >=20
> > Thanks for looking into this! I connected a serial console and
> > checked
> > the registered power-off handlers, and it turns out your
> > SYS_OFF_PRIO
> > suspicion was spot on =E2=80=94 specifically, efi_power_off is preempti=
ng
> > rk808_power_off.
>=20
> Thanks a lot for diving that deep into this.
>=20
> Just for kicks, can you check what happens when you give the rk808
> poweroff a SYS_OFF_PRIO_FIRMWARE + 2 ?
>=20
>=20
> Like right now, psci_sys_poweroff=C2=A0 is running as SYS_OFF_PRIO_DEFAUL=
T
> priority (via the legacy handling) and efi_power_off is trying to get
> in
> front of acpi as you found out - and we sort of need to be more
> important
> than all of them .
>=20
> So it would be interesting to see what happens if we try to get in
> front
> of efi here ;-) .
>=20
>=20
> Because while a revert might be the easy choice, this gets us back to
> where this then fails for someone else again, so we get another
> commit
> in the (short) future.
>=20
> In the end a revert might still be the short term "solution" I guess.
>=20
>=20
> And for a bit more like 2 years we have [a] doing some of the same,
> and
> only just stopped because of the missing spi atomic transfer (which I
> implemented last month).
>=20
> Especially because of the "kill off the board power and the kernel
> does
> some extra steps after the prepare handler" in that patch message.
>=20
>=20
> Also there is [b] to content with - some sleep issue in the i2c
> transfer
> that would actually send the power-off command to the pmic.
>=20
>=20
> Heiko
>=20
>=20
> [a]
> https://lore.kernel.org/all/20240730180903.81688-1-sebastian.reichel@coll=
abora.com/
> [b]
> https://lore.kernel.org/linux-i2c/20261127-rk3x-atomic-transfer-fix-v1-1-=
076c94c07241@collabora.com/
>=20
>=20
> > Firmware / boot environment:
> >=20
> > =E2=80=A2 Bootloader: U-Boot 2026.04 (Apr 11 2026) -> UEFI + GRUB
> > =E2=80=A2 Relevant boot dmesg lines on 7.3.6:
> > efi: EFI v2.11 by Das U-Boot
> > efi: RTPROP=3D0xf3ea7040 SMBIOS 3.0=3D0xf4f32000 MOKvar=3D0xf3e60000
> > INITRD=3D0xf3e3c040 RNG=3D0xf3e3b040 MEMRESERVE=3D0xf3e3a040
> > psci: probing for conduit method from DT.
> > psci: PSCIv1.1 detected in firmware.
> > psci: Using standard PSCI v0.2 function IDs
> > psci: MIGRATE_INFO_TYPE not supported.
> > psci: SMC Calling Convention v1.5
> > Remapping and enabling EFI services.
> > rk808-rtc rk808-rtc.2.auto: registered as rtc0
> >=20
> > Serial console shutdown comparison:
> >=20
> > =E2=80=A2 On 7.3.5 (works, cuts power cleanly):
> > Serial output stops immediately after systemd reaches
> > poweroff.target =E2=80=94
> > reboot: Power down is never printed, because rk808_power_off() cuts
> > power during do_kernel_power_off_prepare().
> > =E2=80=A2 On 7.3.6 with loglevel=3D7 (fails to cut power, board remains
> > partially
> > powered with audible coil noise):
> > [=C2=A0 193.983334] systemd-shutdown[1]: Powering off.
> > [=C2=A0 194.211215] xhci-hcd xhci-hcd.5.auto: remove, state 4
> > ...
> > [=C2=A0 194.226940] kvm: exiting hardware virtualization
> > [=C2=A0 194.228469] reboot: Power down
> > No error or warning is printed after reboot: Power down (nothing
> > from
> > rk808_power_off() or i2c-rk3x).
> >=20
> > Inspecting power_off_handler_list, power_off_prep_handler_list, and
> > pm_power_off via /proc/kcore on 7.3.5 shows:
> >=20
> > pm_power_off =3D psci_sys_poweroff
> > power_off_handler_list (SYS_OFF_MODE_POWER_OFF):
> > prio=3D225=C2=A0 cb=3Defi_power_off=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 (SYS_OFF_PRIO_FIRMWARE + 1)
> > power_off_prep_handler_list (SYS_OFF_MODE_POWER_OFF_PREPARE):
> > prio=3D192=C2=A0 cb=3Drk808_power_off=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (SY=
S_OFF_PRIO_HIGH)
> >=20
> > So on this UEFI-booted Pinebook Pro:
> >=20
> > =E2=80=A2 efi_shutdown_init() (drivers/firmware/efi/reboot.c) registers
> > efi_power_off in SYS_OFF_MODE_POWER_OFF at priority
> > SYS_OFF_PRIO_FIRMWARE + 1 (225), because arm64's
> > efi_poweroff_required()
> > returns true whenever EFI_RUNTIME_SERVICES is enabled and U-Boot
> > advertises EFI_RT_SUPPORTED_RESET_SYSTEM.
> > =E2=80=A2 Commit 128115b520c6 ("mfd: rk8xx: Register poweroff handler i=
n
> > atomic
> > phase") moved rk808_power_off from SYS_OFF_MODE_POWER_OFF_PREPARE
> > into
> > SYS_OFF_MODE_POWER_OFF at SYS_OFF_PRIO_HIGH (192).
> > =E2=80=A2 Because 225 > 192, efi_power_off now runs before rk808_power_=
off.
> > U-Boot's efi_reset_system(EFI_RESET_SHUTDOWN) calls
> > PSCI_0_2_FN_SYSTEM_OFF and spins forever (while (1);). On RK3399,
> > TF-A's rockchip_soc_system_off() only toggles a gpio-poweroff pin
> > (which Pinebook Pro doesn't have; it powers off via RK808 I2C), so
> > it
> > never powers off and never returns to Linux =E2=80=94 rk808_power_off i=
s
> > never
> > reached.
> >=20
> > Before 128115b520c6, this was masked because rk808_power_off ran in
> > SYS_OFF_MODE_POWER_OFF_PREPARE ahead of all SYS_OFF_MODE_POWER_OFF
> > handlers.
> >=20
> > Full dmesg from 7.3.6 is attached, and I'm happy to test any patch.
> > Thanks,
> > Sally
> >=20
> >=20
> > On Fri, 2026-12-11 at 13:05 +0100, Heiko St=C3=BCbner wrote:
> > > Hi,
> > >=20
> > > Am Freitag, 11. Dezember 2026, 07:21:28 Mitteleurop=C3=A4ische
> > > Normalzeit
> > > schrieb Sally A.haj:
> > > > After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook
> > > > Pro
> > > > (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware
> > > > off
> > > > completely.
> > >=20
> > > This is more of a gathering of infos, where I stepped through the
> > > code to
> > > see what happens where:
> > >=20
> > > - The pinebook pro was added back in 2020 [0] with the
> > > =C2=A0 system-power-controller property already in place
> > > - I assume power-off worked at that point
> > >=20
> > > - Back then the mfd/rk808.c was still using the pm_power_off
> > > function
> > > =C2=A0 pointer, it was "only" converted to the sys_off_handler in 202=
3
> > > [1]
> > > - the pm_power_off callback converts to sys_off_handler in the
> > > =C2=A0 SYS_OFF_MODE_POWER_OFF + SYS_OFF_PRIO_DEFAULT stages [2]
> > >=20
> > > So the only difference is the SYS_OFF_PRIO-level right now,
> > > between
> > > working in the beginning and not-working now it seems.
> > >=20
> > > Sadly I don't have a Pinebook Pro myself to see what's up, so
> > > kernel
> > > logs would definitly be appreciated.
> > >=20
> > > Ideally also the ones from shutdown itself, but I don't know if
> > > you
> > > have a serial console on your device.
> > >=20
> > >=20
> > > Heiko
> > >=20
> > >=20
> > > [0]
> > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/co=
mmit/?id=3D5a65505a6988443b211d3bf3f5bb5b79907c33b9
> > > [1]
> > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/co=
mmit/?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb
> > > [2]
> > > https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tr=
ee/kernel/reboot.c?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb#n650
> > >=20
> > > > Symptoms:
> > > > - Userspace shutdown (systemd) completes cleanly in ~4 seconds
> > > > and
> > > > the
> > > > =C2=A0 display turns off.
> > > > - However, the board remains partially powered: faint
> > > > electrical/coil
> > > > =C2=A0 noise is audible from the underside of the laptop, and
> > > > leaving
> > > > the
> > > > =C2=A0 laptop powered off for 2-3 days drains the battery to 0%
> > > > (observed
> > > > =C2=A0 twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> > > > - Booting back into 7.3.5 and running `poweroff` powers the
> > > > laptop
> > > > off
> > > > =C2=A0 completely (completely silent).
> > > >=20
> > > > Hardware & environment:
> > > > - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> > > > - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-
> > > > power-
> > > > controller)
> > > > - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> > > > - Boot: UEFI + GRUB (Debian forky/sid arm64)
> > > > - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64
> > > > 7.3.5-1)
> > > > - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64
> > > > 7.3.6-1)
> > > >=20
> > > > Suspected commit:
> > > > Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff
> > > > change
> > > > is:
> > > > =C2=A0 128115b520c6 ("mfd: rk8xx: Register poweroff handler in
> > > > atomic
> > > > phase")
> > > > =C2=A0 (backported to 7.3.6 as 725b4ba6e592)
> > > >=20
> > > > In 7.3.5, rk808_power_off() was registered in
> > > > SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
> > > > local_irq_disable()), and cut power cleanly on this
> > > > RK3399/RK808
> > > > board.
> > > > In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic
> > > > phase,
> > > > using
> > > > i2c-rk3x polling after syscore_shutdown() /
> > > > local_irq_disable())
> > > > fails
> > > > to power off the RK808 rails on Pinebook Pro.
> > > >=20
> > > > #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
> > > >=20
> > > > Happy to test patches or collect additional debug output (e.g.
> > > > console
> > > > logs with `quiet` removed) if helpful.
> > > >=20
> > > > Thanks,
> > > > Sally
> > > >=20
> > >=20
> > >=20
> > >=20
> >=20
>=20
>=20
>=20
