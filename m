Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990744;
	b=a/OFyG2D/b3FWnu/sXjtgOuvvuLgl2sFqlXQwhukxXwHFVZT+NqlKz1+qXJmxF65Lrj6
	 LMBxlL/bJKzNhL1kDzc5ZsNMqEflx4N0nO12yjjwQOd5pSnU2dK2RZvKI2549QEyQDzY6
	 RnJx33DkUVEockvguvXw/LLLcXRbAqSjQzJn6QLRG73swFyTEIBQpvQ8gCo7i4uG6rPzO
	 GCzb5jXwfcGtXEQWFAs6OqwfXWb8BVzr4lXMpgmaBtHYaqGIgU2DmPED3cTi1OX6e90if
	 BS6f8MeGXFvJvdXFQAZS5XNfkHS7HHeKqIWXt638HuAUWq423KH6PJWjQNOO+g45rvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990744;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=QRCf78ZqHrRx+RmW8fP6Ur8dHJF7mgpQnGcBunM3ZoA=;
	b=DDJX/XZnEALACKYmNh/bIVALCAkBB2CtsXTnGWQleTrURqiDoESGrLEqba9tXCAy1M3m
	 Hz7Hp1waAnbPTMIdgTYIe+sf9kse/e8G8c4WDONt6PnTR4xlc+riyq40UVO/BPcYWG4EN
	 wlUziJAVE1tyXdGcfe47oYTUB7XKLFoZZUqG+O93cXKLosg18mbW6rcVyNABWHO2zghLt
	 UawFNa5ByPmsi1WDVnVUbbhvX6Bc+jXRTsBMZe69qUj/OK6PgbqwbLppCeA3pOMFmiO+2
	 gI0vIDKCXA6lhEtfOJXy+k2HOu7ME9LL4p6VovtSzty65WmlJRp+r241Bq8qfeeUvnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=MdrtHhLU;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42FF606A31D;
	Fri, 11 Dec 2026 12:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=MdrtHhLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=QRCf78ZqHrRx+RmW8fP6Ur8dHJF7mgpQnGcBunM3ZoA=; b=MdrtHhLUbMvEQSsZj12C0Gum+F
	IPD24ueZ2BdHRe1nt7wWGKixXH23wNXPwJM3Ul3dg3ASnoEgxJU/bj8Am/ONOTIld4M0D/2gn+TfG
	+8UhOaFifpl+k8SawdmUT7E/VtSzPTdhnQy7A+CT2uG9fCafrcksJFRsOvB0tg/IhaCo0h0yP5dID
	0dZs9zUG08Qtt59ly+gcWU+DGH5g1KCHb6gI7BYBv/EDleObD27gDRh4/mJgWJvMc0VJKyC9I9fdc
	3JPkPR2goOHfVd5MxypHMYyAHx+4D1nHC2tQ9d1/fiB91Lj5SOvZh4hzuWdlPHvP0ECwi3NPvrgx7
	fMG1gC7g==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>,
 "Sally A.haj" <sallysocial-int@yahoo.com>,
 Tobias Schramm <t.schramm@manjaro.org>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject:
 Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to power off
 completely since v7.3.6
Date: Fri, 11 Dec 2026 13:05:34 +0100
Message-ID: <8HbMsgVVQ-up0D36Q2AbZA@sntech.de>
In-Reply-To: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
References:
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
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

Hi,

Am Freitag, 11. Dezember 2026, 07:21:28 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Sally A.haj:
> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
> completely.

This is more of a gathering of infos, where I stepped through the code to
see what happens where:

=2D The pinebook pro was added back in 2020 [0] with the
  system-power-controller property already in place
=2D I assume power-off worked at that point

=2D Back then the mfd/rk808.c was still using the pm_power_off function
  pointer, it was "only" converted to the sys_off_handler in 2023 [1]
=2D the pm_power_off callback converts to sys_off_handler in the
  SYS_OFF_MODE_POWER_OFF + SYS_OFF_PRIO_DEFAULT stages [2]

So the only difference is the SYS_OFF_PRIO-level right now, between
working in the beginning and not-working now it seems.

Sadly I don't have a Pinebook Pro myself to see what's up, so kernel
logs would definitly be appreciated.

Ideally also the ones from shutdown itself, but I don't know if you
have a serial console on your device.


Heiko


[0] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/comm=
it/?id=3D5a65505a6988443b211d3bf3f5bb5b79907c33b9
[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/comm=
it/?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb
[2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree=
/kernel/reboot.c?id=3D4fec8a5a85c495851007084e632b7f3f87cb7bdb#n650

> Symptoms:
> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>   display turns off.
> - However, the board remains partially powered: faint electrical/coil
>   noise is audible from the underside of the laptop, and leaving the
>   laptop powered off for 2-3 days drains the battery to 0% (observed
>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>   completely (completely silent).
>=20
> Hardware & environment:
> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
> controller)
> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> - Boot: UEFI + GRUB (Debian forky/sid arm64)
> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
>=20
> Suspected commit:
> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
> phase")
>   (backported to 7.3.6 as 725b4ba6e592)
>=20
> In 7.3.5, rk808_power_off() was registered in
> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
> to power off the RK808 rails on Pinebook Pro.
>=20
> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
>=20
> Happy to test patches or collect additional debug output (e.g. console
> logs with `quiet` removed) if helpful.
>=20
> Thanks,
> Sally
>=20




