Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797751;
	b=rgfmbTKjMLxSaEIyF0Pcfaf8joN02n6qjiyGhTdoxFtUFJlHZm+jAVbtABA2fhQ00MUB
	 I6XgRp2XvOVM1XGxAlkC2nWdpuGQNd5hvkzmYbA8H57Xg/XgRJZkdta7aDjoICgATeo4d
	 z5B19+9rATv9lbB9SPQJmM/9kfuT6G01fDKN54W/CWqHh10ewnnQCwIAT9Nn9A1MlsFBa
	 CRhw821oBMMlAE22m4OaWWyfk+P/jl0D3dHK81q1QrEXYJ2yGG2oWsxGC5pIGprl4nXVr
	 TzaxU9ldwQduYw6zlkBIWLKJLdUQVd307b4/zmctwP1L8qCASfLR+sHcIXKXQJ3eEqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8U0DyR3/C7jLODw4p3U+ftGQIr2FQvsM1NHZimc2pjo=;
	b=5RltVrj/K6xgVu1JslXpWwuLnyt622HBGjDpmABXluMhlf9NUFPMJy9f0xiVvYszKhOb
	 Pehu0SnvYRGa6B0TzRPf3K5BrIp2p8FNN3J20JE8d3GlcnX/6Fl7j7FXqxcqyzw1VU8CO
	 DwXf35UNmKSh0DQVFaBjfOx3+wue22fDosjNlWGfwuoSmtzQi35XqI5g9ai6wytj3OT2T
	 Ix57YrquxR9epMe/mnwTvzRqMmItf7gdkh1Ca4o4U2ZP83XFmgiwiX8LgGZxNRECrdHch
	 xChezIW5jVhzrHTMenPfbcbafbDTEhgPjzRDSaEWEuC3WTXq/voYnHXsiTT8y2wdhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVRjh6sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5948C606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVRjh6sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627771F000D9;
	Sun, 20 Dec 2026 20:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797750;
	bh=8U0DyR3/C7jLODw4p3U+ftGQIr2FQvsM1NHZimc2pjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VVRjh6srblTofNemzhsBIsHoqxMUl4xmZA/PFlBB0fUvmpYOIDETPlAobpUOuZCRR
	 ppaDd3+ClCUaeen1a0iqNnLl6oSb2QfPzaFHSTINujDDo8m5B5/TeClar6mqbJo5nu
	 4Z50qot1Eq52lu18lSht+LJoi57bx26Y86a3s1DH42Vt/H69zZQfjaVsQ3Y5v/Yghe
	 WLhHtQOavbzKgKffJBxhJfd9XlTXF0fqOY/NYZk/3RK8649TXKJ40y/vR5Tqmydypq
	 d5P0I2UwitGGdIH4EY0PpJWL+KN2IUrgdHd3ENuABFCbX88iewk0G0SKslZjNTLKrw
	 CMZc4cm0DdpNw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] watchdog: orion_wdt: Propagate errors from optional IRQ lookup
Date: Sun, 20 Dec 2026 15:15:48 -0500
Message-ID: <20261220201527.888351-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122059-hardcopy-canal-967a@gregkh>
References: <2026122059-hardcopy-canal-967a@gregkh>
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
index 25a983b2482b0..6a932026f3d2c 100644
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

