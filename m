Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244509;
	b=BbWl0PDTp88oCZoJgMoNA6i77/vgUByV64dfa1WDXasdK95gUS1Y7r5C0GtuQl84zCqo
	 odXn/g3bioW3lDFWk1tPgBm8iUMjqqfeZvJecOAKmZ5YgmS7VthaPaVbk1R0pY4o6sUtZ
	 CqcIRq4cz0vSz2vA4oTil7N16uMKcny66dxsUMottDHp7T1RIofWlPbTYbpctEgCsOCJS
	 vfrAU9s6TZaOFO8t14v7eTN+vcI4hIdk50zcKCWweEvb/dUL5GBk562meqR/sxTczedRF
	 zFvD1LrLmzrarFnFGpJa3NZSElwdp8k+cRwD1X/NO3erj85Np+3uy6DMOQ9yrPB6psg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244509;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=0ZEIK4RNnNKVupMmvpkM5OctAh5Z578I2NqId+NYOF0=;
	b=sDFR6wJmHKvwT310S9bLCWRdVYxxM6Lczk6+nKgrvTg21M9dHUSrVSL5sVwo5lKqJ/iz
	 Vn/aQO+h2y76FIyc4WhRPKeDyTs+yzAqfN31qUoPBoVkv0IB1KjUoKwwoXuwrhpsu2Z9q
	 A+5OhRnvy9EafH0UZwhdcSrsQCsaJJix2aw/iBX5L0i4E4fyRJ/N2CltwkCPSiyZN+kSe
	 68wIf6Its3O5P7HdQNMyLeSU7Yd3WnbguZKg97eUrO4V5zDdZgI//JARCClaUTJgQ/iFC
	 IDNh3Ernzcq2xNttmCgMv60CRvQH43nFMrkuTeIzBHau5qx0kXBxUjUrCpkhkeSvO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=a3XGLsRG;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3FE606A32C;
	Wed,  2 Dec 2026 20:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C3FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=a3XGLsRG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5649C4E41846;
	Wed,  2 Dec 2026 20:48:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 071226075F;
	Wed,  2 Dec 2026 20:48:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2B70E11EA1BDE;
	Wed, 02 Dec 2026 21:48:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796244500; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0ZEIK4RNnNKVupMmvpkM5OctAh5Z578I2NqId+NYOF0=;
	b=a3XGLsRGS2YxEXWAL3zc5IfWqBkjXv2Lgw9Qmn4sGysZVpTgWwnt8SdvShHdgnQ9cixr69
	qbdjNNARMTrpdtBlTbX1oLgbYgXdDf0p8U2Jxt45W28Dq2LOO+GqswPCZVVCDs8q8ML29k
	3wWy3d24KdEVcjcZZIO+gJZEJZkRh+wH1sltLHqYnm/LPSPSXCwCNOINZHwHHthPbTwN2X
	MQF+KjKh7YDtuiAu/7gQhXOYsNaPDbXfCXieUfjaIS+vj/XIOB4nz/36GwWvmPAA4dai45
	t0ECtIXiH2cwDi9WJTWGGSid7Wt2yGJ+vh3l6wiCXtSRnZBdY0Y+fdQYRjS+Pw==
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
Date: Wed, 02 Dec 2026 21:48:10 +0100
Message-Id: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
To: "Sasha Levin" <sashal@kernel.org>, <stable@vger.kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove
 now-redundant call to drm_connector_attach_encoder()"
Cc: "Andy Yan" <andy.yan@rock-chips.com>, "Thomas Zimmermann"
 <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>,
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Simona Vetter" <simona@ffwll.ch>,
 <dri-devel@lists.freedesktop.org>, <linux-rockchip@lists.infradead.org>,
 "Sandy Huang" <hjc@rock-chips.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Samuel Holland" <samuel@sholland.org>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261129232003.1013697-1-samuel@sholland.org>
 <2026-12-01-1-daily-reply-0008@kernel.org>
In-Reply-To: <2026-12-01-1-daily-reply-0008@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello Sasha, Samuel,

On Wed Dec 2, 2026 at 2:48 PM CET, Sasha Levin wrote:
>> As a result, in v6.18.65, the connector is never
>> attached and HDMI output on RK3588 is broken.
>
> Queued for 6.18, thanks.

I hadn't seen this earlier, sorry about that. Thanks for reporting and
taking action.

However I'm not sure reverting this commit is the right thing to do. Here's
why, and the alternative I'd consider.

First, I wondered why this commit has been added to stable in the first
place, being not a fix. Because it is a dependency for applying a following
fix, I guess (0259bf47f8f78297777c12f10e11c869fef51616 apparently)?

The reverted commit comes from a series of 41 patches [0] where:

 * patch 1 adds a call to drm_connector_attach_encoder() in common code,
   to avoid the need to call it from 40 different drivers
 * patches 2-41 remove the same call from those 40 drivers, one by one;
   the reverted patch is one of them (patch 30)

So this means there are 39 other patches doing the same oneliner change,
potentially needing to be reverted as well, in case their drivers have
similarly conflicting fixes.

So an alternative option would be instead taking patch 1, aka commit
dcad6dd16e87 ("drm/display: bridge-connector: attach the encoder to the
created connector"), so that any of patches 2-41 won't regress, if applied
to sable branches.

In other words: all of patches 2-41 do depend on patch 1, even thoug they
apply cleanly without. So when taking any of them, I think patch 1 should
be taken as well.

I'm available for any further clarifications that might be needed.

[0] https://lore.kernel.org/lkml/20260423-drm-bridge-connector-attach_encod=
er-v2-0-2ae6ca69b390@bootlin.com/

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
