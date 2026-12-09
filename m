Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805491;
	b=nTmRvi/LxD3A/5aihoip/BxGtZ5Oxh21GMye4I3xPP/UR7B/nxfkKRKt7X4cSrsH7rxC
	 KbSDtiHdkJCUBQYxHkpW5vhxG8uTDl8eeBo4aT4Ilkny7PKvgqN99g71VEVz8/Y6MtW0Z
	 qQ3OgepHivQSN/hyYz3RBKymitRIq9F44B3o4IzxmHXuExh4FU6yU4fqL1mneFoc9FSdM
	 K74SApcPxuhsMVvknMXtw4P29+DvVnbWx3aV7b7Y1C9T7n/XG64pQYoqxsBPxssl0qPrd
	 o2uM5U7IneLXj68hZQF4UsuLsDCo4+cB3PxW+sme0JzoU3GDaKF94xUCyV1WXcLuV1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805491;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=fmZnETiT83F3SLxybP33JVY+t4St0MdXDGlDVPLWKhQ=;
	b=xNpBgfw1REiNRE5xPj6Jdsrmh2YWjYZqVQUdcsYWioiGWCneXvVgYFdVQ2n/OwaUsOxZ
	 r6SwtItzCV5IaQAzmzknsdeIlxHD0ecjELPa7x5enWdvhYAy/xLvoDoim6gmdDhhwXHdx
	 u56iLISovLBQInEFEE9W9O4WBK61Lx/cDGekTY9uf/k1zuhvxxTtIE6a8BWg54BiiqT6A
	 lM/4dBm5ITKS1TAlGgA8NwOToR6LHGYaO/azbK2OllG6aCaJK0Ic4nQI+mux/xfk2FCmH
	 oGQ/VooN2Lox3g7Y+bPZvCQweDbztm+qKhepQzCj95aiUwlXHLj3Wr8N7LSASaZYNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OgCm5THG;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6561F606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6561F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OgCm5THG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C44FAC08C9F;
	Wed,  9 Dec 2026 08:38:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B5892601DE;
	Wed,  9 Dec 2026 08:38:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B2DB911ED065C;
	Wed, 09 Dec 2026 09:37:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796805486; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fmZnETiT83F3SLxybP33JVY+t4St0MdXDGlDVPLWKhQ=;
	b=OgCm5THGQiwMFALrHn6fsV1Uz+z+2Qh7iQ+flTR9+l65b9Ej/cRWblxOFOalFBjNHy5Alv
	iysC57HIZFq0vr1S230jMv9MQ7adULmy/HQdSnW9aZldPk3xoFM2qxT0IAZvui1au1m+Gq
	nDINftGCXzTb7hHpIUhxz+eIF6R6Di0OP5Jhb6xRY2NTVyoj9g6ors2XaaAkN1s5CKuApT
	fiE4EG00hXtzsTwmKqdiM6Ja0XO5LYtm+YE92vSwA27XspA2N5eVHLQbr4oa/n33uzSPN6
	AwBWYzFlFkU5OkiyNGLKZkP+rD4GxTMAj5rjaQ+vtogn+8hkOWy+bgK3XU/jSQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Rob Herring <robh@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siddharth Vadapalli <s-vadapalli@ti.com>,
 Andrew Davis <afd@ti.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, thomas.petazzoni@bootlin.com,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make cdns,num-lanes
 optional again
Date: Wed, 09 Dec 2026 09:37:55 +0100
Message-ID: <vu8NViMlRySeCKjr0_25CQ@bootlin.com>
In-Reply-To: <20261208171801.GA972052-robh@kernel.org>
References:
 <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
 <20261208171801.GA972052-robh@kernel.org>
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
X-Last-TLS-Session-Version: TLSv1.3

On Tuesday, December 8, 2026 at 6:18=E2=80=AFPM, Rob Herring wrote:
> On Wed, Dec 02, 2026 at 04:08:48PM +0100, Benjamin Robin wrote:
> > Make the cdns,num-lanes property optional again by defaulting to 4 lanes
> > when it is absent from the PHY node, restoring the behavior before it
> > was made mandatory in a previous commit.
>=20
> Why?

I am confused. Because you clearly confirmed to go that way:
https://lore.kernel.org/all/20261201205904.GA3870511-robh@kernel.org/

Or do you mean that the commit message should be improved?
=20
> > Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent=
 PHY bindings for generic use")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > ---
> >  Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
> >  1 file changed, 1 deletion(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.=
yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > index 9af39b33646a..827f76e5edba 100644
> > --- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > +++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > @@ -129,7 +129,6 @@ patternProperties:
> >        - resets
> >        - "#phy-cells"
> >        - cdns,phy-type
> > -      - cdns,num-lanes
> > =20
> >      additionalProperties: false
> > =20
> >=20
>=20


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



