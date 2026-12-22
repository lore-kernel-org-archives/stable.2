Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957941;
	b=dBqVv3LAjq6jliGlEaQG4mkgGE4H/XSJGyBx+WuvpXGGEtU39/cGnZDWPeQj3ZFsKpMp
	 ZZc+1npb3jgxOteJzIavqJ/Bt8Ai+1uL9VWufSm+2IvTYKhEU5JXRVSj/DTxAEyeOvain
	 jvj58nVq56Tmk7Qhr7xPJNqiUgcw0ByW60s/3SzhaHIOT9N6SULIU8Vp5gbQkaMjCiV66
	 rokuHuDwecQADNa9cMlN/o6dcfP7JomNN8aOivFtIQgZCQxV7n/fnlzskGVQBFH5ihG4C
	 rC0jVYCl46kZy4eu/Oo3NewfXObhd08Rl3nyJ2msozprw/mvsPXmAwZSGrrqQdTEG8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957941;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Aq5rYe2nUDErWu1SAlirwnK//YKCv/+Ol7LzuhoQCuc=;
	b=uo8fkWLtszuUDI3zGf0tlDwJHylwpBF0EiodNkeCANy8L4tBfcMPkrYEjgqA3cTiTq1O
	 lrvfyviaebXdoZknq9oE2QPlL/96VdkONm22bhM0Kx1cJvEZ5W6P4IWeWdxzo9BpdH42R
	 29aFTLUErD+LLl4Pn+xuHZYC1b4Q2ix6+IcdSENmaA7Q8QuZo6Zf8NnRKyzvXeW4kQgR6
	 VWdwMV43oFJD1pfapM3NYrNTa9RUGNzZPLHmIIHlwT9ZhpkE/Tx/ZEzydlOihWUW5EvjE
	 R4Et4wzjc7o93TTPR3p5DYADOee15h2lAa0gv8pLZUOQG7tJ8hxT4J3ReAQgiMMBrHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1CbTQjpk;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C612606A339
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C612606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1CbTQjpk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 87411C072A7;
	Tue, 22 Dec 2026 16:45:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 341F3602E5;
	Tue, 22 Dec 2026 16:45:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 16B68103C1953;
	Tue, 22 Dec 2026 17:45:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957937; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Aq5rYe2nUDErWu1SAlirwnK//YKCv/+Ol7LzuhoQCuc=;
	b=1CbTQjpk9RS4OEnJYc29zr52kGoZ5hPDTNKnYROsHLM3nRXtXuJkSHGDLosEboqy8cyoaJ
	JetSS9Xc9OhJOuvT6Uxg+Z/PwZq+rT8tMgekBjB2Kd0SDsCBM/nCB2ZOV/EYi1y+cPMDN7
	pzLVVppSe4e2ib/B0EerbjHzO+bag0YC8QUsXH9xhoW1iSqTlre1b8/VLN0ZmK8CNBgQhr
	kw3ZJgvUL7blu3S+5wLogGmF8pUSpSVQkkjsf6XzrL/SMtWiqJJPaLcERQCdc7gVs7mYuW
	x/N2X1pgbSswLotjewiJSgGKF7Y1OOfhhDK3pbPDyn7NBpyGmLMgJV5NRU9RIw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:37 +0100
Subject: [PATCH v4 04/22] phy: cadence-torrent: make cdns,num-lanes
 optional again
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-4-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 stable@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

The driver originally defaulted to four lanes when a PHY child node did
not specify cdns,num-lanes. A later change, as specified by the "Fixes"
tag, made the property mandatory, causing probe to fail for device trees
lacking this property.

Initialize the lane count to four before reading cdns,num-lanes, so that
nodes without the property work again. Explicit lane counts continue to
be used and checked against the total lane limit.

Fixes: d09945eacad0 ("phy: cadence-torrent: Check total lane count for all subnodes is within limit")
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 1e178aa2ffd7..42d60102c0f8 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -27,6 +27,7 @@
 #define REF_CLK_100MHZ		100000000
 #define REF_CLK_156_25MHZ	156250000
 
+#define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		4
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
 
@@ -3033,13 +3034,8 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 			goto put_child;
 		}
 
-		if (of_property_read_u32(child, "cdns,num-lanes",
-					 &cdns_phy->phys[node].num_lanes)) {
-			dev_err(dev, "%s: No \"cdns,num-lanes\"-property.\n",
-				child->full_name);
-			ret = -EINVAL;
-			goto put_child;
-		}
+		cdns_phy->phys[node].num_lanes = DEFAULT_NUM_LANES;
+		of_property_read_u32(child, "cdns,num-lanes", &cdns_phy->phys[node].num_lanes);
 
 		total_num_lanes += cdns_phy->phys[node].num_lanes;
 

-- 
2.56.1

