Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311345;
	b=YSvJXYMhPyWU9hPmAqwTHteW78vH5bNoYCbvlB9Wys7em/jBpe2IPUirP18zuVN37vQk
	 bN41ST9BW8RVqQjQ5NLMXmf89TuBHhtKDeAXgCQkbs6+VaZt90IkEMaECg6IvKVUP/bW4
	 YOgXrxHO9oZTKDV2g60C+4PnNzV0N3qbEazxIeErhz1Tbhc8bmoCl5ByAAiGIRVCzJFrs
	 q+0iVYqCrvtvJ/50Z6IuZPSSa2iiHCgMEiX6K0WhGHIasysXwAvxZJ9YZLVTBZvynSdcS
	 cQ0ucrTC2RogHNXfkxCqczDZBPg9ThxKWVGwOtNezHLVSVmshhKHtUrTmQ5tTo8tsPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qP8zZThCV3jSD57XUJC5K2V0Xun/zXNGuncyQHl8Af8=;
	b=H012DcvcqRajfnaEYGkBPrNK46D/ezKrsk9T9xIrWun2zGvClDbz92W+VvVqgIvRcdxR
	 8y/GiatOk6ohs3x076Vejfak3yr8sUBX1GrKVJcPGqqLJ1uwU6q0ft9jAs5vjqj2EezeM
	 Qhfv9zTWAc2owkBMrF2GlaXoL7KbTUkjm81gif1DnB8QzTS9KGTDPAgpKiDuUbiMOMQI/
	 TrVMuSr37LC3M0ji6DB1MC4bIo3q+WXOc9LeF/vndzNEpBPlxMA/J8J4jdew1X6+jFxpU
	 Fkdk8+tkDHO4H1U2LgcWD4YqDdxcFX6Iwo1rOqRn18wEEQl9aRX3yGvyLJb86gu4ImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1r2vsrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11945606A31D;
	Tue, 15 Dec 2026 05:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1r2vsrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB271F01564;
	Tue, 15 Dec 2026 05:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311344;
	bh=qP8zZThCV3jSD57XUJC5K2V0Xun/zXNGuncyQHl8Af8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o1r2vsrYczsXO9PCnp2D0NR3Zf9ZKYw9mN89RGWY/SsU7q7f263H+caaY4jzSiwxd
	 rU6mcHg4jQlqynoPuwETrMubck+HYJ1ZO5EcPDuTTd+skfbYBK/WIcRyFCqheffzKx
	 ctaOP1LTiQw5bwtYzXNLQAIGLRn6GzptCJOtH8Im/s4ulj0Y4S5jQqQ1dJ3GI8MtGs
	 W1xVzyTsW35rDc0K3Zfx50BKH77h5Q1nVwfsw7M3JVvL5OVl0N0iYs//2vm1INfvzP
	 V2HA1Cts48UbQjlqNdOcUpKmD9TEyC7PvLVNRTV8Fg81dt5bW4n1ED5UjTfhKCjR2l
	 i+hl6bDk36/og==
Date: Tue, 15 Dec 2026 06:09:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Abhash Kumar Jha <a-kumar2@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Rob Herring <robh@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
	David Airlie <airlied@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	dri-devel@lists.freedesktop.org, Philipp Zabel <p.zabel@pengutronix.de>, 
	Manivannan Sadhasivam <mani@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Andrew Davis <afd@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, linux-phy@lists.infradead.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, thomas.petazzoni@bootlin.com, 
	Andrzej Hajda <andrzej.hajda@intel.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	=?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>, Vinod Koul <vkoul@kernel.org>, Jonas Karlman <jonas@kwiboo.se>, 
	Swapnil Jakhade <sjakhade@cadence.com>, Robert Foss <rfoss@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	linux-kernel@vger.kernel.org, Milind Parab <mparab@cadence.com>, Nishanth Menon <nm@ti.com>, 
	stable@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes
 optional again
Message-ID: <20261215-glorious-slick-marten-facefc@quoll>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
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
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>


On Thu, 10 Dec 2026 15:57:12 +0100, Benjamin Robin wrote:
> The driver originally defaulted to four lanes when a PHY child node did
> not specify cdns,num-lanes. A later change, as specified by the "Fixes"
> tag, made the property mandatory, causing probe to fail for device trees
> lacking this property.
> 
> Initialize the lane count to four before reading cdns,num-lanes, so that
> nodes without the property work again. Explicit lane counts continue to
> be used and checked against the total lane limit.
> 
> Fixes: d09945eacad0 ("phy: cadence-torrent: Check total lane count for all subnodes is within limit")
> Cc: stable@vger.kernel.org
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  drivers/phy/cadence/phy-cadence-torrent.c | 10 +++-------
>  1 file changed, 3 insertions(+), 7 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




