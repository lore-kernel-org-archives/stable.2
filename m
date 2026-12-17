Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541023;
	b=nQlYHm3lFxMDTysK5Zk8c2OpiYIpruTwq4gWFag4ixjQPrZeT1qmyNsQyuMvXWWZId2P
	 Rdc4Hxjo0tj6A8La7SOI//IdXDupv4M2PtBMvJlZlPcjG9EUFqx4/1Yb/oLr1LrZpZaco
	 x24z7DDx0F4b791lPPnGdlGRaLVROcIZI67SOsHjv5jYiUYUB1Io4oWyir/2Bsk2H6UK8
	 TPR1o1KiFk0WOAFYUbCFO7CwzGGJXRFGdspzzGf/W3nN9nGpo/eevJyPGxoFzCvFBx1Df
	 373DGtAvw4k80o59GpeFwSaSmGbFrAAJzqX7shUYQ+tXF9roGBlKEUPddhwsO8rnELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sCpIhADIZSbUqRTSJG8dEGP2TxnKBPJayE4eAFDWbtE=;
	b=GmWOiauvWOzMk3msSiUiPMzSv4DYNUPzgWncL+m7LWQdr1RAvm/u0EgAsjzU7yw+Y8xa
	 06sK42NNxhpxThFE0PzxNL2LIEm/XYWxvh2tEl7Uw9n97zMFf/PJi6l5a1m+dlu0VCyu9
	 0YhH+tFbKKGs8zyujj/leiNYxNKYRLUcx5zBKfAXvkZuFwyED9Mn382fF3nCMC1gmFjKH
	 wUYNXESrz4jCzv0IEQu30/y42l3FpxiHZC3gS6A4GSiB15w7dOdMAS5q/4h4JoQec3lq+
	 Av2502b1Lr0rwYLjBxo7InQIh1NHJEkxQ+TyvlYDY83BUFtp8l9ZyBnXF7suimLv7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLYeyxY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA78606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLYeyxY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8848E1F000D9;
	Thu, 17 Dec 2026 20:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541023;
	bh=sCpIhADIZSbUqRTSJG8dEGP2TxnKBPJayE4eAFDWbtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lLYeyxY2+VvJiUcofs4knzrImt8iraUGQ1o8UMt034/ZjHG5JMOuxRTlWWKlhsCCe
	 6dtI6Su9w+LoDurTYz+Udc2zZaH5VThltEB8Gk7OVfpHV2YTCeezJ89QIjLiZt4Ef5
	 NY//nDJJn4CeP013Ou4NqUqVICHNVNb8yLJ7OzCZJHRSdFfdri0S3Om+tUH4wtm15L
	 7xoM3kC3F2rgDuTYwUZxD1tFPF62YvoXZrDLOtTfmm0f3Gx+I1ZHlqQADcjoQxNsIw
	 POuo/w2AnodY9zJcuUnKtHYFXRSHZbO9m1/1UQrTvYaxqWlH9qQNkNioJQQURtsUwW
	 syhRvrO1IfDkg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] pmdomain: imx: gpcv2: Take a reference to each PGC node
Date: Thu, 17 Dec 2026 15:57:00 -0500
Message-ID: <20261217204937.4026765-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121632-manly-able-aafe@gregkh>
References: <2026121632-manly-able-aafe@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yige Jiang <yigejiang86@gmail.com>

[ Upstream commit 42b59cfdc681c5a55a974809c61f00ac708d36e1 ]

The child-node iterator owns the reference to each PGC node, but
imx_gpcv2_probe() assigns the node to a newly allocated platform device
without taking another reference. If platform_device_add() fails,
platform_device_put() releases the node through platform_device_release(),
and the iterator then drops the same reference again.

Use platform_device_set_of_node() to give the child device its own node
reference, paired with the put in platform_device_release().

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260530004541.E04701F00898@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Replaced the unavailable platform_device_set_of_node() with device_set_node() using of_fwnode_handle(of_node_get(np)). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/imx/gpcv2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
index ec1fe960c16dc..b6346305cea6b 100644
--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1520,7 +1520,7 @@ static int imx_gpcv2_probe(struct platform_device *pdev)
 		domain->genpd.power_off = imx_pgc_power_down;
 
 		pd_pdev->dev.parent = dev;
-		device_set_node(&pd_pdev->dev, of_fwnode_handle(np));
+		device_set_node(&pd_pdev->dev, of_fwnode_handle(of_node_get(np)));
 
 		ret = platform_device_add(pd_pdev);
 		if (ret) {
-- 
2.53.0

