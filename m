Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994983;
	b=0hrjKbYZneTMQcztcXTCnNOMJfsYn/cUoARN3nSl66vAWzzyTW71u0wyrKbYONVU1WmK
	 wwrZDrTj+gu2eTgg8KXB0jBqmTJ8FsMJNZMxnLtyDUsG1RZYXwgFrEjmo3mumLKpBlhta
	 sEgsUwII+9EoiprrDBCYZHGEzp6qAeh6t75eUELxJkUlRpMi0Hgtli/YEF4+V9bJHzrHu
	 NNjT61Mn+OzZ1cs/MCaiDUaaGkm/IspnaNP30YT61XIHS5btFVx4wI6647hOAUl9Wh07a
	 cNJMPdXssEl6vdQ+fFRPT4ioj/hJKZhEAvJucIBobj1yGrzf3bHV4gYHmX06Zp2wt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994983;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=t/GrU9puP/9a5sF07WkP5ZVTJViyogwQ5JawxSAhmWU=;
	b=F1x+/dToVs2Kg33J3o4qljrAlhdJ6JjUAem0ZzijYmdh9MZV6/BpWO8/id8iUSmzCw1c
	 b1um5Zkl7X3p1O5ka8f7hVJlmaGiiK1ywn+Kvi/4EfaW3kT7PoHrp+JkV+/ZYabL8d4wv
	 dgBgmVFvwqtcpExD16LXgH9wAmeO9JwAbl3mHCgbm+QkUT4EL8eZ16fZgx57AfG/6Qtk2
	 OiJh/f/IrL56OqimfCB9H37KtPwIWgVzVljetn4SeWPw0A1d6ze12Q/dTHQO1hPYkEPB3
	 npuz4jtRj5CHYhH7KfRo9leb0+oWvUTzkQkqJhoIXKpiTzrRHXzxD50tGlu6nq3eFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=CRRER59T;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FAE606A325;
	Fri, 11 Dec 2026 13:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FAE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=CRRER59T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=t/GrU9puP/9a5sF07WkP5ZVTJViyogwQ5JawxSAhmWU=; b=CRRER59T5onTraG1P19CHBLBSp
	eqYUH80zHNniyCJxsIfNAYcMGj4Pe+OVmWUIY2XHuAHtHdQCu2480vj4MBNRdvTDriGm0oVp0pqe3
	IXwPoBCg0+C/zzC6X0QGosEzkbUBVx9DDtowq0FeMj6V/CRYY7aTGUTP2rtcSU5EmXuRW84QkEInO
	BEjw0umrwf7tl9AgYdPmhZN9QA4YjihfEIpqivpxhklEmz0DyYxDYhA9anNM85bnxS6BbXlOSgoGP
	cBBy3XX8JCBLCJDoMDaTO6HjkD03gyh/pBetLHnP30/i5KDkiUwJIYTRO+OOElnQW+DREgCxmCJbV
	Cb8H0dLA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: "Sally A.haj" <sallysocial-int@yahoo.com>,
 Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org, Pavel Skripkin <paskripkin@gmail.com>
Subject:
 Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to power off
 completely since v7.3.6
Date: Fri, 11 Dec 2026 14:16:08 +0100
Message-ID: <iZCzGkjaSiudy7SiA4MsyQ@sntech.de>
In-Reply-To: <3f537a73-0167-4343-a000-24eeb77c2890@leemhuis.info>
References:
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
 <3f537a73-0167-4343-a000-24eeb77c2890@leemhuis.info>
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

Hey Torsten,

Am Freitag, 11. Dezember 2026, 13:21:24 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Thorsten Leemhuis:
> On 12/11/26 07:21, Sally A.haj wrote:
> >=20
> > After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
> > (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
> > completely.
> >=20
> > Symptoms:
> > - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
> >   display turns off.
> > - However, the board remains partially powered: faint electrical/coil
> >   noise is audible from the underside of the laptop, and leaving the
> >   laptop powered off for 2-3 days drains the battery to 0% (observed
> >   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> > - Booting back into 7.3.5 and running `poweroff` powers the laptop off
> >   completely (completely silent).
> >=20
> > Hardware & environment:
> > - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> > - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
> > controller)
> > - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> > - Boot: UEFI + GRUB (Debian forky/sid arm64)
> > - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
> > - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
> >=20
> > Suspected commit:
> > Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
> >   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
> > phase")
> >   (backported to 7.3.6 as 725b4ba6e592)
>=20
> Not my area of expertise, but FWIW: Pavel (now CCed) submitted a fix for
> 128115b520c6, but that was not applied yet anywhere afaics -- and I'm
> wondering if it might be related.
>=20
> [PATCH] mfd/rk8xx: fix sleep during RCU read side critical section
> https://lore.kernel.org/all/20261029192223.462367-1-paskripkin@gmail.com/

the whole rk8xx poweroff thing is a neverending saga ;-) .

And we're sort-off going between bad1 and bad2 .
Either SPI hollering about  the sleep, devices not powering off in the
prepare-stage - and seemingly now devices causing issues in the correct
shutdown stage :-S .

After waiting for 2 years for someone to turn up, I bit the bullet and
did fix the underlying SPI issue in time for 7.5 [0] though at least.


So at least the whole sleep topic should go away.
But it seems we have another issue now.

Heiko

[0] https://lore.kernel.org/all/20261119135808.2377849-1-heiko@sntech.de/


