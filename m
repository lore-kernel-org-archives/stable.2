Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525760;
	b=Ra+3HnTkSu9l7XON8t1JH6DgFXyQrF1CjqTZF4213/S3b+Av4XnhxQPrMR/1qRBua2Aa
	 fzdl52bw84Vu+3fo0rdR08Mui9eh4gjslLZRELicYd9UokaVIfuLaoIPWYe0iVC14AJUY
	 1QJC22Brw+BjlAd/P0CaiYkk6B0f7iOqvEOACRBD2hkXH4AnFUG9cWW4Fzm98exJB5GM1
	 Yvnw0UKO/AxE2pRrcHYlgkfFkdF/70J5HMa1UiZHfGRS9xZ+0gb4hZwhnS37HRYu6+MgR
	 O+85vkfPgech6CoCSwK1xnr//5pZQwk4MJ+Fdnxp9wWhncpMSr4X+xcRxU6/hoydfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yh/PyCQYhfF0WT2zcESA3kcIiQjs7bG2rxgHOhqb7rU=;
	b=BTrU7LUmk7mJ1MAXsBFndn9bZ3lIQqYcoeO3CYL9w7fy8wqM3UBw7CMOQ4qqWdXJ8l8Y
	 cd46pLug/BiJvXkXs30n6xIyyzjVYjbXOh7ghLxe787BUK48LbtAMV9S5sMU33XMLkVo9
	 OQTuQtcR/BNdhA4UjGgR245aa+pg0PvMn1nJaph2cC1PauZCSRVtlWAT1qG0mj1wCk745
	 RlaBwUcPVDPXI8PJIMqppSk8grGkc3Y485hIEIrxTZx16tGnFN29F4Rwzx7LtipAoD8N3
	 FNCx08mJicVNXVxnpBttTtONEShyUYuC3fc7ONodSl/vrhzbTBPw8jBZNguNUebi7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+2N52Ak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C06606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+2N52Ak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB421F000DA;
	Thu, 17 Dec 2026 16:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525760;
	bh=yh/PyCQYhfF0WT2zcESA3kcIiQjs7bG2rxgHOhqb7rU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M+2N52Ak7bwqY9c56SJeSLZDnS0krEVusNQ20RmTGlmLHsQ5Io2oPgtHKUGUWE7KX
	 cpsQWBhsk/YsiD1wfKD0YJ9RTfXF22NrLe8sSYEwH8FCQLKaoEtqES0wjnfB/Koq0A
	 Ek/D3xGAOegeUPEBGizepoKxU9ESpLqCFIQ+DPl3mdBczfkOUEXHkYnoQm+/BQMKjR
	 f8nFcTpnPsmo30DuSKF4ap+aSUbDHQ/YqjlFKJDMIapqLZzifMEjsmkM0nvUs6LqrN
	 ukUcnZZxU4/9G/hMRBnYI5p50LvrJBWVHYPUBV0EEfOOSUIT2BojJy7QNlqzcYu1Wf
	 GvAt+Yphg7Kbg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	Igor Velkov <iav@iav.lv>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] watchdog: dw_wdt: manage reset line during system suspend/resume
Date: Thu, 17 Dec 2026 11:42:37 -0500
Message-ID: <20261217164224.3333307-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121652-brim-headpiece-3c9b@gregkh>
References: <2026121652-brim-headpiece-3c9b@gregkh>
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
index e3e09dc38c655..92e1eee6b803b 100644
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

