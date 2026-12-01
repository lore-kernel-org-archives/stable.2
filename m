Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117359;
	b=NILfvj7wFGTFm3BXWQL7QqP6KxpBBORyH0oCy2xfHGgTry4GT5xHzDIetDa+Y4PEsqSR
	 slpUE07S/oucRBCwmXYOf1+hcHWW+IZ9VstlWTDIpv4oFLhAcKhoKVb+M8qodirIAe/2q
	 2XfbBgcG5Fv3y9vXFJQBaltiIB+UYkVGzJ7YneVztCPCjSntc1+i/Be9PwEiDPDK1T9LB
	 Kt26MfQSFutEB9i1cz5zhMAGOP9u8ewH52/GyvINdfvotnqWsoNINzyEl/4s/77Hy0AD0
	 L2MVl017Lo66eJL+WK3yPCUkLp14jxoBcHFmfwZlaRzcI+ZXSx/lDyZf5ZpEk/1NE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117359;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=HkB7pId98mwaJ2mE6r1c2Nvr/6xFnJMxiP/dkkNQDNc=;
	b=Lqb//rM+Yvzd7dQxhzRYWSpo79NcnskWXgacmoJ2aIFG8pwtUxYK3roVoAdiKdwYOAMC
	 yu4znghJwFdIbl252uXjTEgx00d8RbjucbV6ODaeFxfTxFtjUUZXqBgZnjZmcZ3oaFoc4
	 5HOtZcUAkGooTU/kH4SdJpOCeYhNXHUVi+AITFt0TG57LAumsvRjA76yd941V9OZ84rEs
	 dLUail+VbaEJ73DsOJRqQtVkiH3Uvu2JFOh4tCn7wgaHahZM+V4ygqaiqPrSsuyMHR1R4
	 5cYdRmbilJliaKUIFlgcnOLZvHjQTG6ieUBoGinPAIHBGURPYq1THbE/3XTMDuCu5SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZHcGATCC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A74D606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A74D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZHcGATCC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E14C64E417D4;
	Tue,  1 Dec 2026 09:29:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B4599603CB;
	Tue,  1 Dec 2026 09:29:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 10A8711EA0BA5;
	Tue, 01 Dec 2026 10:29:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796117350; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=HkB7pId98mwaJ2mE6r1c2Nvr/6xFnJMxiP/dkkNQDNc=;
	b=ZHcGATCCIRJ6a/DWbPo1Wq7ZXJa2RQbkHWSn29HFwY0UQPBLkUkIiBQI6NJNtqMNxRpzQ2
	rfb9eAKUw0bUo4vjsZsAOL0IKSeG2iOavNFbT4oNfIDFjwNh7Tgchs9xoDZfM9lar5Su2h
	v8U+2J8iZD7Gx8tMW+BN5OdP7PZBwa6G/iWrYBI7az8WBPaTowSyUJW2vpfn2msoiGc5dy
	EPaKP6SpkWxq33RwYhZth5crzEak1l8jav51C4dI+v4rMxZfRKnsQhm9wP8v27m2uxffY6
	b8sV2rNrhClHZzxObhSpUXAJjmVEywlF5ZbFDW5XiKW6GJgXM16Iyh/GyJ2Jtg==
Message-ID: <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
Date: Tue, 1 Dec 2026 10:29:04 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] drm/tilcdc: Fix the driver data used in suspend and
 resume
To: =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>,
 Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201091036.230021-1-maximpedraza@gmail.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261201091036.230021-1-maximpedraza@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/1/26 10:10, Màxim Pedraza Padilla wrote:
> The probe stores the driver private structure as driver data, but the
> suspend and resume callbacks read it back as a struct drm_device. Since
> the DRM device is embedded in the private structure, but not at its
> start, they pass a wrong pointer to drm_mode_config_helper_suspend() and
> drm_mode_config_helper_resume(), and suspend oopses:
> 
>    Unable to handle kernel paging request at virtual address 3bd8be0c
> 
> Get the private structure and use the DRM device embedded in it.

This has already been fixed.
https://lore.kernel.org/lkml/20261103-v7-4-topic-am335lpm-tilcdc-v1-1-b7f91f9c9a05@baylibre.com/

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

