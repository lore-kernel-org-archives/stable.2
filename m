Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524967;
	b=2vpTxch/xu86lj2e+w/up1R+hW/1UgPxZbzQVmae9Cj/b2nj7RlGgiLy4lBQBIzBrA7z
	 xJZawdt1LqCgH6BgTlP2MOV9DcHMIJ6aDpxCFE+2THzO/gZLiAybbQ61RiwRxLRWkGjji
	 BIPn+iybbcFRzuGd3aKUCLb0b/7L7p5FeE6w7D3VZLavh00Qlwd57W7OGSHAMVQNp1Z3o
	 UetZPS37cJg2BkpE1Tzusf3KD5PAYPZXnd3MirTsrfLu5d6tcNTWZalu+w5R5ktVtMIhY
	 g2gXQE2m38fng4pbffg8pc91RfNwzkX3SWigBjqWcCLq/n3pltXZMgITapzKGqut9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7Qhg1nT0/JQ86Yuo1BO4deFmkGdWSlhYihQ9q3wa+OA=;
	b=Dx/EL2unrdWBWOmH+tuEL9GlbX74tHPbMx8dZIo3ywgtI8i0JqcVFBmn8rjnkOpfFi/4
	 rPVvoKFoHBWkpvwZI2QspAI294onFZtt3iBiRxcgRFvfQSRQ7JommPo2HvWhomW/n3b0i
	 1bxSkhZHXliAfqFgfa5UIesGiTx46/z7Pntg8zSEc5eNh/Ii3Ahw7oT76b0dj2Vu50mIB
	 UD22dokUF1uAlTIbrqziGFviujH74g9rD4bbehwvBptq6u6u+hPLHl3s/r1/OGMTsf/kn
	 aTDPRYM/qrAlqHypUwDfOZSPeLBF1wMQNtc0MthpgPYUTAVqs/wIn+L14l0DTkIgNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TaTj0Nh/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA75606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaTj0Nh/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693971F000D9;
	Thu, 17 Dec 2026 16:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524967;
	bh=7Qhg1nT0/JQ86Yuo1BO4deFmkGdWSlhYihQ9q3wa+OA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TaTj0Nh/gzutzZZz1ZvKkZVLzyNlNuhZz2RKEy870ptLGjc7oed4NlqxAH7HpAEFF
	 3UruNppRU+XlVYyJn62GxXJZf68upuSJkLAcKEHngEw9b6dqbqGTrHjXNubcpf3VDY
	 BBG9NLhw7aV4fysF1JfFWmT3P6fZyq5qpjdoaHKF6azcBmhRQUVM0sQ6qbU3RS7y2e
	 6mefal5TEnManY3IP07eXaknIZFzMc7tWlW50BpJym1B41ePTCpMrRe4pxZ2Vmoxmk
	 zh65LLdz8Jp60y1a1iPm+9vBbvmxe6xrK5QdocXgDJr2AnNs06Pn2rUqAXaR1l92vT
	 Br4Vp/8Kos1Rg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	Igor Velkov <iav@iav.lv>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] watchdog: dw_wdt: manage reset line during system suspend/resume
Date: Thu, 17 Dec 2026 11:29:24 -0500
Message-ID: <20261217162911.3322276-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121650-engaged-impure-2dd5@gregkh>
References: <2026121650-engaged-impure-2dd5@gregkh>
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

From: Artem Shimko <a.shimko.dev@gmail.com>

[ Upstream commit 7985dcee602df5b97c75362dbab24d3746f2f3ef ]

The watchdog controller reset line is not currently managed during system
suspend/resume. This can lead to an inconsistent hardware state when
resuming from suspend, as the controller may not be properly reinitialized.

Assert the reset line before disabling clocks during suspend to ensure
the controller is held in reset while power is gated. During resume,
deassert the reset after clocks are enabled and before restoring register
state to guarantee the controller is properly initialized.

Tested-by: Igor Velkov <iav@iav.lv>
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Link: https://patch.msgid.link/20261024140854.25664-3-a.shimko.dev@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: dbece9ccb781 ("watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/dw_wdt.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index 2f9133156a849..deb084eaabd9b 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -378,10 +378,15 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 static int dw_wdt_suspend(struct device *dev)
 {
 	struct dw_wdt *dw_wdt = dev_get_drvdata(dev);
+	int err;
 
 	dw_wdt->control = readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 	dw_wdt->timeout = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 
+	err = reset_control_assert(dw_wdt->rst);
+	if (err)
+		return err;
+
 	clk_disable_unprepare(dw_wdt->pclk);
 	clk_disable_unprepare(dw_wdt->clk);
 
@@ -391,16 +396,19 @@ static int dw_wdt_suspend(struct device *dev)
 static int dw_wdt_resume(struct device *dev)
 {
 	struct dw_wdt *dw_wdt = dev_get_drvdata(dev);
-	int err = clk_prepare_enable(dw_wdt->clk);
+	int err;
 
+	err = clk_prepare_enable(dw_wdt->clk);
 	if (err)
 		return err;
 
 	err = clk_prepare_enable(dw_wdt->pclk);
-	if (err) {
-		clk_disable_unprepare(dw_wdt->clk);
-		return err;
-	}
+	if (err)
+		goto unprepare_clk;
+
+	err = reset_control_deassert(dw_wdt->rst);
+	if (err)
+		goto unprepare_pclk;
 
 	writel(dw_wdt->timeout, dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 	writel(dw_wdt->control, dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
@@ -408,6 +416,13 @@ static int dw_wdt_resume(struct device *dev)
 	dw_wdt_ping(&dw_wdt->wdd);
 
 	return 0;
+
+unprepare_pclk:
+	clk_disable_unprepare(dw_wdt->pclk);
+unprepare_clk:
+	clk_disable_unprepare(dw_wdt->clk);
+
+	return err;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(dw_wdt_pm_ops, dw_wdt_suspend, dw_wdt_resume);
-- 
2.53.0

