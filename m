Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836458;
	b=Qk9OnvsjdPThFclGzO7mSKK4ihoOQZ8sj8EOogBhBZeFQ6LU3kyQuKyUvlo9pD9R6/yE
	 tWTh5CCw/Rp1HJeuJjphBlhaMBQLnOWtj1WLhacFq++7wvbjhX33TctZYhZDgvEB5k6gr
	 F6k3/nRlESzMY9YQlltksDn9YIT73t4okmYA6m6xDVMkangQXMYLtI//XNDu8dnRnE1+Z
	 XeU6lVYe0QOy3XPf5KLiTV02IfIH9+GGgfbRn2id1//RkPX0tndI40TKJFVWFtw4MJuiR
	 +HECI0ZqFC/67kHL3G/JpTiTZJEvELbWhgFAHFMqgRnAKfponjg71+tIaQ8vsscv37w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836458;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FbflQq4jEt1xICGBmw/WAdkX7CFmkpVo4WGsM6kzfMI=;
	b=bCnOVj/jqTHbYiMuxxA34kenqeDe6OzRilSsLLQJvHnlk9QzgjVK0TOurP/2JA4w7Fr/
	 iW8hgLMoKnUZsnZBJW0Immm7jnOi8Gi0s2NBMciox9W5Dn7rsvMQz+JdWnSgIUSmmM74O
	 /QJCSsOlL55l0r5koG/3B8dKZk/rfeOVeyi7igwP5dU0QGxJZkSltA2Wfljqdi+HZAgb3
	 nlPdjZ2yLYpKrTpwBEZ0DK5GKYv/R28qIXUAS0hvhZLAr14NIHT5VV+OsO/F2Ah6QhU7h
	 NupEwpzapyWaBhqBhx1t1Fbn3wcUgvb4ALpseojocqyKUxlKVwICZ4HssXIRVJRxyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxMbM1SQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5C606A334;
	Wed,  9 Dec 2026 17:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxMbM1SQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645A71F00A07;
	Wed,  9 Dec 2026 17:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836458;
	bh=FbflQq4jEt1xICGBmw/WAdkX7CFmkpVo4WGsM6kzfMI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CxMbM1SQcTVEbg7y1OwrwXQ/zZKEk2Z8jiZSg+O7N1YvUp53fanEyhWFL7wRAasxy
	 G58R188vo6JP+ALxiwQTEWaEdeTb9UHIohb6KQyx9gGcyGyHf996V1UZ8TwwkWSzgU
	 JmzjlH4bB5JdT/hCg6arv+ChHOpSTEsCX9Ksdw0wecHPk+6GgB09evCOrkOYrak78U
	 eoheXneOhYPFZvaqiRJ3diqH+Ujg4FeuLBJ+cHyygJmpIyZQ3J36OaGrb9bImdYcLX
	 zSK/yyED9+lEY8cn/ynDR0iZT7j2xeGFAFex3p5mAxyh/bj2C11NftvToq8kUipcMF
	 Uq156nHJTRU1Q==
Date: Wed, 9 Dec 2026 11:14:12 -0600
From: Rob Herring <robh@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Swapnil Jakhade <sjakhade@cadence.com>,
	Yuti Amonkar <yamonkar@cadence.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>,
	Abhash Kumar Jha <a-kumar2@ti.com>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-phy@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
Message-ID: <20261209171412.GC2241606-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
 <20261208171801.GA972052-robh@kernel.org>
 <vu8NViMlRySeCKjr0_25CQ@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <vu8NViMlRySeCKjr0_25CQ@bootlin.com>

On Wed, Dec 09, 2026 at 09:37:55AM +0100, Benjamin Robin wrote:
> On Tuesday, December 8, 2026 at 6:18 PM, Rob Herring wrote:
> > On Wed, Dec 02, 2026 at 04:08:48PM +0100, Benjamin Robin wrote:
> > > Make the cdns,num-lanes property optional again by defaulting to 4 lanes
> > > when it is absent from the PHY node, restoring the behavior before it
> > > was made mandatory in a previous commit.
> > 
> > Why?
> 
> I am confused. Because you clearly confirmed to go that way:
> https://lore.kernel.org/all/20261201205904.GA3870511-robh@kernel.org/

That was hundreds of emails ago, do you expect me to remember?

> Or do you mean that the commit message should be improved?

Yes, commit msgs should answer why, not what.

Rob
