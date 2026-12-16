Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797445834;
	b=BhEGwPD7hcoRyDUXjPvEscx/quUEnrI5QDMzLi0bEi25b8B5lXZkUdgK3iFvQ1sgaCzO
	 XBEDj0ub4kqDJ84oXLZdym+nMrL8HUDNsIvbaJ1nfKeRfELmkw8PAOoMhjTpA7s7/4Ttj
	 BE4YGRuCHuAqwcmLPSTucmJPl+ebGyhGwbnJ23bJ5r0yvfSsijYYUnPwskwXFk+8OeOAx
	 xFV9CDjuI6BJVzxJfXhXXV4XuJhjaBvUXvY1DK0Ii658LKY17OK4AXhcLqH06YpBDTgFL
	 Xr8awAvqjbZitSP1ugaMtBt7iPi1hLuJbjX91arKxXu6KRUskLtzkaPqe2moROnQPjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445834;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=Bp/i3sk5XtT0QLmjNgDPRZK3ezKuWT2KhxTAqFF+H9k=;
	b=RRjH22NWzyvYHMm2l4SEf7WOwQvT5T2YxmhjGcdASLC37ZeAbe7L2BNCgpOYNidr2kMv
	 EsClFths+lAe7+Ib/oeuRsqc+qDvtSh6wni6LaDcojAQtSZDl0COcjIIFICSFn7nXiiyS
	 X+mLVikagOTIq/E23TeUw+oyoqMlq/G4MsuUW1iSJOAur2dhZAP1JPeI1iRVC/PFiux9X
	 THrH5vgKrc83JC58Mmg39ugFOLb80YzIwefff9KiYsiXNgvLtq4HgKPI/FBRt6Jwt8WUz
	 Sp5RT4YQuA/Ghcyzyxj+6Ik8J+kuBvkSyViMBXfqeNfw5fDmtOFhStqJ1MY33CiqXAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Gkxhn1B9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860E9606A321;
	Wed, 16 Dec 2026 18:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860E9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Gkxhn1B9
ARC-Seal: i=1; a=rsa-sha256; t=1797445821; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=oI7VXim3EQCWrO+P9g9vtcVttTf6E3dhCEtKhAhF7xRAH2WUWHtxD5TciZdu9bj/5mBVBNK28BW5FYm0QbdG7kY5oGuTkK04LZKLUoPsgAMyrhDfE/aJBf1Ccrj59Ferny8V/QOTTrhg2sHsLVfvBqoi22+BY+e5SVYV107gaCQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797445821; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Bp/i3sk5XtT0QLmjNgDPRZK3ezKuWT2KhxTAqFF+H9k=; 
	b=VQMHYVlkXYj5fH2xpLMw5dz95EiYHOYkvJHNO+mQK/M6eWW8z0cliE7vDxxv5oaE3BUM0v9DH7AiSlWpHqGTilldwBP/D8U2bVkrHFisv3InzUVe+zBqBWtcIG7r7lbn/UihQxDKhQJlViWTzKTUP4OOHBWD++++CVKimI6mC7k=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Gkxhn1B9Nos2DBeXbXlbPolqsMydETBTl3DLOVsatZSSpCuNq/n+eT4+3BNABY0zLk9DGUl3vnsUDoVv6vBGb1or/bSfoGvetbC6S4SLpdtBuyMi+Y7Kh6HIxl0t7aKX7i8TC/FCgc0MnNCB+wqBWFuBa5KpI9TT0V8U9BVfjrVQrV/MguJStu3QcVnOZq67bZwl4+thmkGhwmVQpOGh+cqNCSm0U8Ip8bS6oJUCvJN5qQ+PaX4BDU4NR56R3txxT/ymsDSbUj28PYA89Hwrwdh1Fr9H1XPUXv0tS0qqY58fMDfEQ6RTq3923KjkYokJ0bdnLKPvuOBvi41zEDcjxQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Bp/i3sk5XtT0QLmjNgDPRZK3ezKuWT2KhxTAqFF+H9k=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797445818595695.6885857086143;
	Wed, 16 Dec 2026 10:30:18 -0800 (PST)
Message-ID: <fafcf9089ec8a313daa5adabb815279f05b80924.camel@rong.moe>
Subject: Re: [PATCH v2 0/6] platform/x86: ideapad-laptop: Report battery
 temperature and manufacture date
From: Rong Zhang <i@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson
 <mpearson-lenovo@squebb.ca>,  "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Hans de Goede <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
References: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 02:25:13 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi All,

On Thu, 2026-12-17 at 01:53 +0800, Rong Zhang wrote:
> The GSBI ACPI method on some IdeaPads reports battery details which the
> ACPI battery driver does not show. This series exposes the temperature
> and the manufacture date through a power supply extension.
>=20
> The leading patches build the battery power supply extension per battery
> from pre-defined feature descriptors and merge property lists only for
> supported features.
>=20
> With them, call GSBI with the battery number parsed from the ACPI
> battery object name "BATx" to probe and expose temperature and
> manufacture date per battery.

Sashiko found several issues in the series.

https://sashiko.dev/#/patchset/20261217-ideapad-battery-temp-v2-0-c7378a8f3=
574%40rong.moe

The first one is trivial but deserves a fix.

The second one should be a false positive as -fms-extensions is now
always enabled. That being said, I will adopt DECLARE_FLEX_ARRAY() in the
next revision as suggested, as it seems to be preferred in such a use
case.

Given the timing, I plan to refresh the series tomorrow. I'd like to
defer to Sourajyoti's feedback before that.

Thanks,
Rong

>=20
> Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
> Signed-off-by: Rong Zhang <i@rong.moe>
> ---
> Changes in v2:
> - Take over the patch.
> - Add new patches to build per-battery power supply extensions
>   dynamically from feature descriptors and track registered extensions
>   per battery.
> - Parse battery indexes and pass them to GSBI.
> - Probe GSBI per battery, instead of only extending BAT0.
> - Reject zero GSBI words as stubbed.
> - Probe and expose GSBI temperature and manufacture date independently.
> - Validate dates with rtc_valid_tm() instead of open-coded checks.
> - Reject years before 2016.
> - Link to v1: https://patch.msgid.link/20261213-ideapad-battery-temp-v1-0=
-af629d1e50ba@protonmail.com
>=20
> ---
> Rong Zhang (4):
>       platform/x86: ideapad-laptop: Register battery hook after checking =
features
>       platform/x86: ideapad-laptop: Initialize ACPI method arguments duri=
ng declaration
>       platform/x86: ideapad-laptop: Use switch statements for battery ext=
ension properties
>       platform/x86: ideapad-laptop: Allow choosing battery extension prop=
erties
>=20
> Sourajyoti Basak (2):
>       platform/x86: ideapad-laptop: Report battery temperature
>       platform/x86: ideapad-laptop: Report battery manufacture date
>=20
>  drivers/platform/x86/lenovo/ideapad-laptop.c | 393 +++++++++++++++++++++=
+-----
>  1 file changed, 331 insertions(+), 62 deletions(-)
> ---
> base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
> change-id: 9fdba958-ideapad-battery-temp-0a524e75acc1
>=20
> Thanks,
> Rong
