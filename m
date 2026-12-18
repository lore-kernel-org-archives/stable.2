Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627877;
	b=qmrRfRePrhob6rifcajDWaA4CWjtQ8jceS/Fc7N76k1/nQMDDXtR1jXL3g3gx3NEskJU
	 T3N0dR2StMvkBoVYzac/n216Jj6+b3aVWCg6NmYXMPikvzRCnXi65ejflOHJlGRhcI3Mf
	 6KMwwi9u2HWCNLBLxe67Q6dU+j1YHivGxLj67IuYwqEZmdjsCFJpZUV3e2w/nBg45//y3
	 U+fvp31fiWtyJo7Q9r3b8gWSV3ZO5tHZJdIPhFaQ4T+CffBTyrltlvl5vD9j7ZlMqxcqq
	 FJFbztblSTYjPY0Mj3l/YT+U0EFdlbv/rv5CuesydP1lkiVw5uob5FHtMDIpVSphDGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627877;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9f7agvAouJuMcTHUk7mJG4zdpVgO3QKtt/m/wEnOmSw=;
	b=VujtbB02tabtHspM5GgcMQ6y5lDW3lpB+h+rXYOUjK5F027auPTtUTQy1UT+lGjuUlVe
	 0YxlQL0SxFuOzbfMqBHl79MSyWQRjRRPXtHYXAKlikRwdrOTudlO1Kj2jzWjNMIUixmhD
	 iYUv8xiDuklZg94Z1KJwH/bmTvbKHYMZitwBxmbuDcIXx5/4ytLfbAXyole8Zk0R/wwxH
	 6BuuCmide6IMx07PtWRCWVmuJiqcSlg582KNCsW5Yms5Ssb/7nlZz0PkdUufaLqkhGHBC
	 boNEIUnlUN0SNlemTMbetu/ihF41g9R15pGriBJyt46qXxq6wQkXk7EPZlawV1QT7Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=HwAJc3HB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.115
Received: from sender-pp-f115.zoho.eu (sender-pp-f115.zoho.eu [136.143.169.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2D0606A32D;
	Fri, 18 Dec 2026 21:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=HwAJc3HB
ARC-Seal: i=1; a=rsa-sha256; t=1797627835; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ezpHK63ySfGAzvIk3d60sFgmeF5XOWjDZHvDW/+HxbOWnWeUWHCnsdzvbY2FfA/84YmdVPDshCC8jdQoJirG6hrbNkcKhRqTgthI2I7d7ieCw8QqbUfN2zUx7BaT77r1B0y3Lo3vBEgb+FHBCNgdvW5ibp98V8EEVau+JTfMC9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797627835; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9f7agvAouJuMcTHUk7mJG4zdpVgO3QKtt/m/wEnOmSw=; 
	b=h4APMJujJdafViNitd3c4f3GTnbdRLquQP6AKNZfufOATjJKN8P3w/YXKXhLEoMBO6ZFJnaTr+DuIqP4q0PrMxzs55tcuTFV01+yTzWxHGv5zViWIeWNKc7zWZ6zZNhewGhYToK9OE7XExh/Mj8kShCMys6E5nAARjMt3AHox8w=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=HwAJc3HBLfTO3ajhni+B5q7U33zkb84T4Ou2/uHosMLCUnMH9DS9gWX9kWQDxl0RD9vQVcVh0noAxlY8jH/Y8YmrCrwlae/qWtvpXodyFO688p0Fhbe+iUcPgUuKrE8cD4/6ECb6RLU4FK/gp7R/ZUs0kXTPbAcK+16F3NTHk1I=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=9f7agvAouJuMcTHUk7mJG4zdpVgO3QKtt/m/wEnOmSw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797627832681197.2002303920848;
	Fri, 18 Dec 2026 22:03:52 +0100 (CET)
Date: Fri, 18 Dec 2026 23:03:50 +0200
From: Igor Velkov <iav@iav.lv>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
Message-ID: <20261218-re-willem-rtl8211f-iner@iav.lv>
In-Reply-To: <willemb.10497252ac82b@google.com>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv> <179734835269.3136.6403872952382996258@kernel.org> <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com>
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

On Fri, Dec 18, 2026 at 15:06 -0500, Willem de Bruijn wrote:
> But this does sound like this is papering over an issue in the wrong
> layer. "With MAC-managed PM phylib does not program it again". Should
> this be solved there.

A general fix, phy_init_hw() in __phy_resume(), was posted in April as
"net: phy: Fix phy_init_hw() placement and update locking" (v3,
<20260412140032.122841-1-biju.das.jz@bp.renesas.com>) and is not
merged. Until then the PHY driver restores the register in .resume, as
kszphy_resume() already does with config_intr().

> If this is causing real reported issues for this device (only) and a
> higher level fix has obvious risk to untested HW, then we can take as is.

It is a real issue: on ODROID-HC4 the link does not come back after any
resume from hibernation, 0 of 4 before the patch, 3 of 3 with it. I know
of it on this PHY only. The general fix changes resume for every PHY; I
can test it on stmmac with this PHY only.

Igor
