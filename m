Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085678;
	b=PLlpZiaN3EFgPBxRLz9CiiUA4iFxl+szZmZ5Yd8/s+BUm1K+dx/rSNuUtEkjRJac+qGv
	 W9qbzrZNUOLxKasARMgO7c4k7iEofbREKv0/0Q20Io9IE5pw/DRO3vMzCOjg4OQMmBJXM
	 B450nr5W+8ppVqncSFbib3ogy727qw+q9ymFVLd75cEBWfnU9p6rSwY0XUYwfRF9rz+u2
	 Hjg1+2VXAW3ALeEjb97j8DQLqH1hUXp3VUZ4BKmLDtUF8TLAUt2v2M5y/o3ZGvTtOGq8Q
	 rfHYeNM4cKktPcFBUGHPJfRw3zEJUx55N54KVyTHnTg5IfIyQZNNqSD3DcB91gOAKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085678;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=RGj810eWP7DC0bC/eJUt5OwaoIQo+SHRCJuPEOVjy5I=;
	b=hzr371KgzIF5G9la3YFtM1PE+SJ+GK14R1pHW5hWu1c4KRDuMblVM97qEDiSNrchK53c
	 o0ru8+hvFrFV6TABvLENe0sDHpdDzpltktW6qcXwJIoVgbpQv3s8kWr+eWByZWjXQ8vKG
	 icKhPX0Fogb9n/+x8KwbQ9yCoSMV9LPHV9IFVzakTqwkhpqMH2NDsnE4XZOPBgbEKI54q
	 4NIW5PrwsgwftBz18J1t/Y7p5izE+tw5AgwPhCq5LBS7d/zoYJqi1xS4QteSp0D/cGe60
	 yHA0DkVbdbDRZy5EtvHG0Y46t5rQzv6DDZf2u0VrMglBSkZG5064un4l88F92EBpkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=VuOgT3sJ;
	arc=none smtp.remote-ip=95.215.58.40
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614C4606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=VuOgT3sJ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FvExjAh/OEdOnHt0/dwJT2K9luwXGRbqX0ZiPSu0GrY=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797085675; v=1; x=1797690475;
 b=VuOgT3sJVfcE51GqsTStrrzV0M183O2h+a2Dol2zkiP6DWIRpmVjvJ6fkagJm2rcLG6EU0DA
 bCLwwxmSExecKZWazUK2nCApO8sf/aWnCo3/L/DRBpqiYpuenh3tMc3PK9cKZUx/O0FQh2zEJ2K
 Mg3XLii5nJBGSqjstqIyOCyC+iBgV3TvdYGFngyHpGh5k/CUEe5Yq+U8XJBZYPKlquNG+AuVqwo
 TAuxvjZrlHvF0w7Q2znV/sYppz6Av/pIa9PngOclFZ9mnh427U37uv2prYRBONS0hXg6/5yS41m
 qwSs7MSRZqpfnh+Zrv95J+fFN5KkaX93TGmw+UiOy8F2Q==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 03507c364a4b3dd6;
	Sat, 12 Dec 2026 14:27:54 +0000
X-Mizu-Trace-ID: 03507c364a4b3dd6
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 15:27:53 +0100
Message-Id: <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>
To: "Sally A.haj" <sallysocial-int@yahoo.com>, "Eric Anderson"
 <ejona86@gmail.com>, "Lee Jones" <lee@kernel.org>, "Heiko Stuebner"
 <heiko@sntech.de>
Cc: "Sasha Levin" <sashal@kernel.org>, <linux-rockchip@lists.infradead.org>,
 <stable@vger.kernel.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: "Diederik de Haas" <diederik@cknow-tech.com>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
In-Reply-To: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>

On Fri Dec 11, 2026 at 7:21 AM CET, Sally A.haj wrote:
> Hi,
>
> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
> completely.
>
> Symptoms:
> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>   display turns off.
> - However, the board remains partially powered: faint electrical/coil
>   noise is audible from the underside of the laptop, and leaving the
>   laptop powered off for 2-3 days drains the battery to 0% (observed
>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>   completely (completely silent).
>
> Hardware & environment:
> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
> controller)
> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> - Boot: UEFI + GRUB (Debian forky/sid arm64)
> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
>
> Suspected commit:
> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
> phase")
>   (backported to 7.3.6 as 725b4ba6e592)
>
> In 7.3.5, rk808_power_off() was registered in
> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
> to power off the RK808 rails on Pinebook Pro.
>
> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
>
> Happy to test patches or collect additional debug output (e.g. console
> logs with `quiet` removed) if helpful.

On my NanoPi-R5S (RK3568), poweroff does not actually power off my board
with 7.4-rc1 (it actually uses more power then idle :-O)
On a 7.4-rc1 kernel with 128115b520c6 reverted, poweroff does power off
my board again. So that seems to confirm 128115b520c6 as the 'offending'
commit.

In case it matters: I'm NOT using (U)EFI on this board.

Cheers,
  Diederik
