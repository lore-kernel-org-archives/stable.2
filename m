Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716530;
	b=QsI+r0cCPdxrvsXRpNl6p0EI6qylTUsafdJ3TPUGOErnhUOBoDHy+qwWpcyL93Mr0kmh
	 lIkG/FM8g5juSw/5Si2dBjLb/jrn3AfmxjyWDNHEty3iMHX1WXdYaAtmZZSwIUnsKLCrt
	 dNh0ZsFwhAi3yFLH6YEQdqvoBGvJwOIdgZrIksXD9A8nbQGLIL9KBuGBXoIjjsGtrvDYy
	 PfCpdw+g2ikvZK+AvS+xdr6vcLUH3MznxtvGDF3bWDT9z8ng5+lPouukxBb9yjTz2F49u
	 oo8itKYyXW59uxK3YxrVNCgilWO//rxv6SwDfOB9rV4qsFCiOKnPjePAL3Rl1r2eaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JR9YoghbV1E2AzGX3ezyCItFlfuDyp9cYeYgzTu6ifU=;
	b=qppVTP4hC2VSR90nhnFNdV8DLcdzYOVK2vCHwtaLmpPFI8CKLfbZ2p8FU1hwaQdsTgzj
	 ksp8jPICYIcyfPNp9lEqymN4wshZoXKIRNzS8q9TF9HneyMSZlTWOiYAUawvclPrWvICE
	 hItm3xYUNRspuqSKQgdYD7ivl3TzjfMDkpS0ZvCh5JxHlpIcaMZuX7UGBljIIkC5xtUgY
	 pyIJzLeu5i1tSYe3LGuGEh5ECE9D3mLhtjmBoJVT8Da0p3bg9R00qF5FQ+xBsDTHQY8Qx
	 ysgzUSX+cP1p21FxTyFiQj0p8B7R95YjJZpSBiiQ6LBzZK0HKUCdbdILVrIr6RPcAMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8qymEX5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA6F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8qymEX5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926291F000DA;
	Sat, 19 Dec 2026 21:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716530;
	bh=JR9YoghbV1E2AzGX3ezyCItFlfuDyp9cYeYgzTu6ifU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U8qymEX5/z7RR+8MTqHK4x8XVQfUEv+ChYo1W3pyVUw3zaiyBJA/pxuWkXeuJ6EDM
	 /AE0bKpr/Blf45vXoTQzjY6cq5hg7b+K35oOcS05y3cv91r4U6mw2HlIwhmRZzRCBY
	 /vMfSLzOQ0a5sXLhsr40Cb+o2AeRpAPxfAtUZ740cys1flHb/ncYp+8TpalxiwAs8D
	 zAjRdntnyw5cxB8Tw6NmK7GMylVJyqnsnWzrQ9hYU+8rkqrkdNE0wKbdeVTuDQ4Nju
	 dC9ugOfHAXrTkJRpE2facyh/6LbiwoDoVUyYw4hmIlc8IQaGzGJVM8VpyzgZuxraeE
	 GOOs13e6ZSLnw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] pmdomain: sunxi: pck600: Initialize pd->pck in probe
Date: Sat, 19 Dec 2026 16:42:07 -0500
Message-ID: <20261219214201.2795342-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219214201.2795342-1-sashal@kernel.org>
References: <2026121931-pantomime-varmint-d109@gregkh>
 <20261219214201.2795342-1-sashal@kernel.org>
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

From: Alastair D'Silva <alastair@d-silva.org>

[ Upstream commit 1f72ce5236bebb40366627962874512e1338e4ff ]

sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.

Assign pd->pck = pck during probe.

Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PCK-600 power controller")
Cc: stable@vger.kernel.org
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/sunxi/sun55i-pck600.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/sunxi/sun55i-pck600.c
index 32b5aebe768ac..f19da5c1a68be 100644
--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -172,6 +172,7 @@ static int sunxi_pck600_probe(struct platform_device *pdev)
 		pd->genpd.power_off = sunxi_pck600_power_off;
 		pd->genpd.power_on = sunxi_pck600_power_on;
 		pd->genpd.flags = pd_desc->flags;
+		pd->pck = pck;
 		pd->base = base + PPU_REG_SIZE * i;
 
 		sunxi_pck600_pd_setup(pd, desc);
-- 
2.53.0

