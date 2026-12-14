Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249687;
	b=nr0GIinXXjQ/LBypQv2yMOCFjAWJWUrl1I/2bjxub4EH6Bh1VAbReH+fre2NU9via/6o
	 7he5QQK0owxK3fk2XvQCZsXuSWb8g3KKAD9zpB/APCOBiJMqxC5gyDj3aQ1ZDpKNB9n6l
	 8UgHQ2CIiz63YL66RAc1GzOKzL2Lfrf7TTW1SorY6sHemOYep+LLaQ4Sh5+nwLuhgQbsF
	 ZhGhuy1+A/hEOrMXELPxINkEgT+++SX13aM5IylPn2lBBLv4159XHqVaz1pzDafYOoiA1
	 w/LA67QduRNYF9C0VAv2U5ogF1aBB1Gt9Rcfz+5ZnWHJlvCchKzWvXFA2FNdHFHZU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249687;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=mVFxd1AuthozrXj0PrhP65Sx6UUVAHbTfBS96yOBtm0=;
	b=WE5PIXm6fJSTWNkpdTN8LdUe+/PXd/o/KUcoy4sIVbiTJOV3trWhO239ExlB/dFoS+o7
	 nvizuDqvyqmaYWiDHOmg4CVbSQHyl9r70PeK0yatuWD3tgGAD8sep7SHN/Deatb+/1/5S
	 6bNYw7gw2Xm6fSkWA00HHaG7ZJk5GcfryYiqnmoX6VtHvQ09yfFJ69I1a7R7I95bSktjI
	 ouayxkxtJJC/q2jFb8S3Ic0POgUVogHHtoIk+iHJNB785+L+CLYp8U/4KxkA1KJoeN4GR
	 ELKC2knpSasTGia+1nbYoM7cojm9qjltUGfhvSfkWVBmLlpzu4THSgUC8+vVa8ETGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UKQ2WSmf;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696A5606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UKQ2WSmf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5F8104E4199B;
	Mon, 14 Dec 2026 12:01:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1B37560223;
	Mon, 14 Dec 2026 12:01:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8FB3311ED037D;
	Mon, 14 Dec 2026 13:01:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797249679; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mVFxd1AuthozrXj0PrhP65Sx6UUVAHbTfBS96yOBtm0=;
	b=UKQ2WSmfjy8B4DjbbbNESolfqVBOcQTfJz1Vp6WTEkyhNizAKwUVWWwXIZhwmh4P31pNsy
	nATzOh1dKzu2eN7wl8+eMqI1VBMT+NH2cusZyfGMNnBdnL5TyR1TCpeC/bBdO/CmkeGG5t
	csL9XDYkOkmvi+sEMuw9G+NGEEw4xkebwT3b/ICgO1+BtWIiyfj3YhK5Zuu7vBY1AnVWhk
	L9lg9XPmiZCsarOJALNAZwbpNhsCZb5ohVyfM5Wp+Olsm27rmQt0GZnYywt2VWmrH6E4cO
	5+qXUEv8hKpANbjwQsWXNVUop2O9M+WEc7mA0Or2UALxa47wHFFxMIRifYJCBA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Phong LE <ple@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Julien Chauveau <chauveau.julien@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com>
References: <20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com>
Subject: Re: [PATCH v2] drm/bridge: ite-it66121: fix silent probe
 regression due to reset timing
Message-Id: <179724967233.103646.17187286516430141972.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:01:12 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Thu, 05 Nov 2026 09:52:46 +0100, Luca Ceresoli wrote:
> Commit e02b5262fd28 ("drm/bridge: it66121: acquire reset GPIO in probe")
> rightfully added code to make the reset pin really work instead of being a
> no-op, but that change introduced a regression making probe fail most of
> the times, at least on some hardware.
> 
> On a BeagleBone Black rev.D the IT66122 silently fails probing >90% of the
> times. This is because:
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: ite-it66121: fix silent probe regression due to reset timing
      commit: 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


