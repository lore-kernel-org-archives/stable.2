Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798020;
	b=JM62rxvMbv/nmqbY3Q5kTvXxVdcIbnIM/bPngGll+LgAu56K16dOtgdQNR8urAl/UaFg
	 7L8OCeWu0Vz2Dcrla8D8d/1OLd/0gShNzKyfWh05fdNOkayRjqsJw6J5qqM99R/njKKW4
	 jgzOlpynvrckFLCEhjG0pb3KXyByqz/KAMyI/l6Qbb7TDSZYMRl7va3mvzX76ByrFS7ap
	 NMa+/2rRYv0tRmuS/kOygqXE0lilmlR7mNEMQ+z+/GlsPkGOgrc9ACtaZzb9fvWixj235
	 LR5TkLOLW5WAv4I8wnDPU1WYXRnO02vzU9d06LREc1DRy20fPqhLhuNngC5nAgOiDAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qHa1Kq5hJUKWNKCVi3Woa/XchcyTacs1blz5AMsvzcM=;
	b=yv3ct0r469L1kjVnJyI+narx/5gDFv0GFb4dMY3qc003nex7rAKCbwVqi3x8+AWrffG0
	 oYhYzH4wxDjWNiqXw7ImVJ69G1ECKb2b/v/55EYzI3NQxfRIZZoBX2sfJ1kNyfNLgtAus
	 bvCO8GhJ2vk0O2SGnD3KPx7pq1vF0gl7XNY2cTvHFaCNnIVzkp/T5SajEMSRb3l8frY1G
	 P6g3jICcCPDiZmawoXWbAmQpzUdXGbOIxrYKdQadcoEHckf7u19gd7FurfG0M0yKNPWAG
	 llD8RN0Bhb12PqwinXuLn6gWBUETJIOyQg0MDHS0z7P5RCF2UbXSA7IgDdlvuoyvf9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5EwV1pa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED278606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5EwV1pa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058DA1F000D9;
	Sun, 20 Dec 2026 20:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798019;
	bh=qHa1Kq5hJUKWNKCVi3Woa/XchcyTacs1blz5AMsvzcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K5EwV1paPkipBzBnb6HZMah/52DujYsb9yHOtkLTSI4Oa1PNMQ2P5mPxyFOYezP/g
	 klvVkg5Eaopf9xaXIO4HDgRsgA1/JNpD6wEuUKBppJ+XjAzb0NwNibEQJrQiZ4wkTB
	 uOffT29UIKAhLEqZs25cU0U11l0yE51f5dhQhdkeWSsp52/YCUoLVbRyfCqHn7gfzs
	 Tynl2qUJ28fCHTIwXCplsrOwuoJaMCryE+i7CfKaTOZCtoAqfUEDg90hpcpWoWD0ql
	 Qhk1cKClZh4sb5t4cPjDsdcYwBTixPaCDlLIHdbHNSK0b2yew9EhJc9x8Rx/jcFezF
	 GJW063kGgpvAA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] watchdog: orion_wdt: Propagate errors from optional IRQ lookup
Date: Sun, 20 Dec 2026 15:20:16 -0500
Message-ID: <20261220201957.912897-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122000-margarita-celtic-9a7a@gregkh>
References: <2026122000-margarita-celtic-9a7a@gregkh>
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

From: bui duc phuc <phucduc.bui@gmail.com>

[ Upstream commit 3bbbeb7fddf54a7d7116b2defe0a63a9b583c84e ]

platform_get_irq_optional() returns a positive IRQ number on success or
a negative error code on failure. For an optional IRQ, -ENXIO indicates
that no IRQ is available, while other errors should be propagated.

Propagate errors such as -EPROBE_DEFER and -EINVAL instead of continuing
probe without the IRQ.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
Link: https://lore.kernel.org/r/20260810082606.42623-1-phucduc.bui@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: 196df36d1e82 ("watchdog: orion: clear pending timer events when stopping on Armada")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/orion_wdt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 84d3bfb4efd6d..9877fcba6f146 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -622,6 +622,10 @@ static int orion_wdt_probe(struct platform_device *pdev)
 
 	/* Request the IRQ only after the watchdog is disabled */
 	irq = platform_get_irq_optional(pdev, 0);
+	if (irq < 0 && irq != -ENXIO) {
+		ret = irq;
+		goto disable_clk;
+	}
 	if (irq > 0) {
 		/*
 		 * Not all supported platforms specify an interrupt for the
@@ -637,6 +641,10 @@ static int orion_wdt_probe(struct platform_device *pdev)
 
 	/* Optional 2nd interrupt for pretimeout */
 	irq = platform_get_irq_optional(pdev, 1);
+	if (irq < 0 && irq != -ENXIO) {
+		ret = irq;
+		goto disable_clk;
+	}
 	if (irq > 0) {
 		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
 		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,
-- 
2.53.0

