Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750284;
	b=RsQfmMyaAZiQj7SKpJ4Is/OlrXxUYBvNl+lVXoPh6KnMKCdoFRLWaIGXnBziQ8JvLHPD
	 imvgc26c/XhN9LLcrE21T3i+UAqtLkjmzSZWigp4T6VnIVwqoO6ozdb5HW5pRpD6hxpiy
	 8h4CKIsu0cuSFcGFSa0CFB2xGkQNQr0zvE4tVbkB0lcUs2XhNoLbHrmWFnecZx4Wr6UMu
	 tE8TaCCrPrTCHAP30BxGMGpyyzvhTK+Tmlh6rjg2/nCJ+9O1/TSM9//XVlMGEMUskwhU0
	 tYrf2+8k6mZ4dbyk4w0s7xJUgHbTefugqPgzPJjMX6Lo81X7GMysdkOj3wmDTp7r/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FpYh0j59UrDH97kQUV+GGb6Zi6cYNit3XTVnRuMCKfc=;
	b=sxMKmTgHWFBmD+aPxqsJJT45WXGnTL7YYFs4AP51WLhZLAWtQaki7Ml7rmgib8zM/Uex
	 zr4x2j+kRNrLZYtfve8SRdbWmMg1lMwvYEvjImuxQHjmXyM40YUA9ucb09sLXrRLJf5/n
	 EHABY/nw9lkhgqQmQbm2ZAiF3fRvCmOEFRYcXt/hk0mdL7dtmPXjzZFgiFWOGtYAbleTs
	 iAVG9+Ok57kf5SM4Tok53k+lMVyQDwj3XQga6k8gMfoo7atamNQrCot/GK3CsRJ696WPN
	 STJDmTPDrIGvGbqbFVhJE7TalqiR660tB9A099UXA+GIj+hlHJJJs19rlNF6Xle/uwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NACuOBLh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB11606A31D;
	Tue,  8 Dec 2026 17:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NACuOBLh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE8E1F0092B;
	Tue,  8 Dec 2026 17:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750283;
	bh=FpYh0j59UrDH97kQUV+GGb6Zi6cYNit3XTVnRuMCKfc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NACuOBLh16KE6Yu8Pj6Z4rOWDzJasxr1vSFIPfusdCeSpOJsYSXWPI/LwEW5FcQiq
	 RoB3XAWUpn7c3951BfY79uVevqm3OKDUOIuraKj06sKgHeTv6O55zmXmArToXBZNfQ
	 oFwvTW9aK4s4TzPu8SyYQTNGvF4fXtkLgGp//kJrmsdNYr5RdovLSraENpdLB/y/K8
	 /Fpuou6HLsxN3DyH0g+MXwtszviVOHgg34zhKPFIEM+h0rJaD4x3VPcrG9kn912SfB
	 eVOJWUWmR/78HSCAGFaWc0Oa1Lzm0xWt3uA+0k0kuESp0tR4i0BRoZ4XDDa3/1Oe5T
	 qFyALkaqyoCCg==
Date: Tue, 8 Dec 2026 11:18:01 -0600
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
Message-ID: <20261208171801.GA972052-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>

On Wed, Dec 02, 2026 at 04:08:48PM +0100, Benjamin Robin wrote:
> Make the cdns,num-lanes property optional again by defaulting to 4 lanes
> when it is absent from the PHY node, restoring the behavior before it
> was made mandatory in a previous commit.

Why?

> 
> Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent PHY bindings for generic use")
> Cc: stable@vger.kernel.org
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> index 9af39b33646a..827f76e5edba 100644
> --- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> +++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> @@ -129,7 +129,6 @@ patternProperties:
>        - resets
>        - "#phy-cells"
>        - cdns,phy-type
> -      - cdns,num-lanes
>  
>      additionalProperties: false
>  
> 
> -- 
> 2.56.1
> 
