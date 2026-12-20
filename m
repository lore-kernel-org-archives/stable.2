Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798321;
	b=VLFIMxv7PggtFvHAroYs6t/1JqePxkIBLuDYgFr+fid26O79nkLSYByIlbhXbu3s0inm
	 DaJC40t7LXNtg/rty3sltJuvdWDuM3VnjKyk1RNfffZk5imjm3detMUZXNd4FxMkLWfAt
	 gbiSUxMCpgjoF3018lkWCXS1c2TIzecM/k2SQi3sKYbbaQrdn0MjCZVrVVoULSfqVbjA5
	 de582KhzfEvTeH7kDWv9JYJOSxB7xvv3rr5hX3yW5TQ18pGBzvQ0vQVktQOb+saRlSTO/
	 /sGwVzheLDrMT8AhsXe6R1fXc96HeUB/Iol7Q9alvcAbQ+3oe1EkyV9bmk4FX4xx/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qHa1Kq5hJUKWNKCVi3Woa/XchcyTacs1blz5AMsvzcM=;
	b=zRp9AFRvFPMa6oXbjuORcDivCl3brT57QfXUUkLN7PQtMKG7Q+RwXkSJ2wRit0zmZBhn
	 u/7deE9JhGDb0zil420jJBtmrJGbCbrBx6a31bP3y2AFd/pDnyugRK32swHxB0htS0xE0
	 krPEOa0s7oRgh5VkG2CgtcsEHvPfMJCk0sn8KOMtzWV5g6xcqmJejoDmfVQFH6YtkkPME
	 921Pfdeavddkg8IpV9u07RV/Aw/deFgT/tvCbgGM6rwHfXWDDIudtbWlez31iLNjHYMWD
	 OzIr8ICqKNeOkN0Y3b5HLvjYSk4Gnj8j/RvbKEtIR7kT3rC/Sr6/H6v0nmHEnvwSh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0E+Ba31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC13606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0E+Ba31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883C21F000D9;
	Sun, 20 Dec 2026 20:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798321;
	bh=qHa1Kq5hJUKWNKCVi3Woa/XchcyTacs1blz5AMsvzcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d0E+Ba31wqcoYlr6qz4evXDXasSPPZ0WCoErnpBR0bw8xfoD2ndpke06Vpn8Zm03f
	 zJJFhh44QZu4F6k1dYbnBudOGgp4qTYk5YWjugj8MSs6bIm8GJugtG+xNe9WbrWMnl
	 8vJ2N8EH/7lsMrwly2l4a1/RmMR0KY6c4UEOODEDTQNKwEjPnn1wd6GAo5zgMfX25R
	 xU67Wv2cEJwQ1IOHyHtsakvYh56Rh5c4emTnwolttvPRCvjjXIqEPRTDq74k0r8IB6
	 s0jWyhkYkpXfgeKULOOA7kv02puAeq+3nzZV0VIhzZgeWhTHi4p53CwDlyyVOhGRu5
	 ++glcrgR3SeSQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: bui duc phuc <phucduc.bui@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] watchdog: orion_wdt: Propagate errors from optional IRQ lookup
Date: Sun, 20 Dec 2026 15:25:18 -0500
Message-ID: <20261220202455.918570-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122001-degrease-sulfite-aad6@gregkh>
References: <2026122001-degrease-sulfite-aad6@gregkh>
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

