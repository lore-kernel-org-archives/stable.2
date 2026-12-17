Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524692;
	b=kMyl0Ns66UBtfLLT+MEhLgdXspHvwg23lO6HJRojIsUL4kx39DrVXac3zHPa2h6s9cYA
	 v1JFkHGDfZyUC8GnozwMAyus20jVpo7NfaFwNiTDKiHZbAPdHGkELiDOP7GHtAGYz6rJC
	 acEUbNmykPOKshoGfE0tL5i0O4JIsWVq0juF/qmr+dpcrXhqUGoDwUc4G9QIdPyC7ikjX
	 hTrMs4iK4BUZHRvo70+ptj0dw7EApDN+D7sB7aVTwAoDs2GqGEtTqf5+P3LdUkdwVOIAG
	 APNblzDRNkk67ztuycejZd/CvFnZ8PWxeRUWavOIn/fcxAs69eQgyKbRzLSJLyoOArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YMdrtPyUZktQG0adfkpqcxoL2LAFYezTpMX7kSFpEF0=;
	b=lG5Ut4kN2/04Ys7EAwHBoegmGoEyNLmj6m5xf2FzGSTki8U73QHwJoA3JGl5GrPihDo1
	 iKNTIqrWubtJ2pmI3aoOx05fNu93f1FPMRgp7br74qPm79t59iI2zEXq/5/6V2JWb4W19
	 GGvPF7OeeZJsOy4X+u0kcGC2ki05aGXRTtif9CHPGXY+lsEXuVBZLyz6AwvRDPA1yf21T
	 SvacJBEWrbCQJrDA6iwSqFj/2D3ddHijOWT5riMmropzW0mRdTjNRD/7B8rp8A+2uKPPT
	 A/Gh8mTGEPyAJENuHuncsEOVfw6V2Lv0zTnQVcreiab7iSYP0vxaZxU1gswWUAk7J8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLdMPv77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B29606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLdMPv77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDCE1F000D9;
	Thu, 17 Dec 2026 16:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524692;
	bh=YMdrtPyUZktQG0adfkpqcxoL2LAFYezTpMX7kSFpEF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lLdMPv7723eN7Erj7CdS4g010zMqs1ScCSICajPxm/iukoj7bNNV2nf5XrXs1oFyO
	 xHUxXzsEhu6610u1PDgjhFr3u1FhgRg0StkgnpKWxyt3hBNyFv7572etIAsKBGEl0j
	 oFOXgLIPBeq4v4hUUmPs1KEB2qy9P/203vLL9HbTZUaIwDxuGXGw1sXFwRebFMTnnz
	 GyBZBWruznyn+FwYid79R+BuwO2ES8v+7EOVK5zXq8dAWnXgJn3BD9PHE28Cs11rPW
	 hcdsh52rP85vPp367v/MvLMw8UWXjHuiEMurCwXRFEyjEF26DxBBQ3lykdryrs5+GI
	 ddF3ukhD46Zsg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	Igor Velkov <iav@iav.lv>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] watchdog: dw_wdt: manage reset line during system suspend/resume
Date: Thu, 17 Dec 2026 11:24:49 -0500
Message-ID: <20261217162435.3318288-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121649-science-parabola-f047@gregkh>
References: <2026121649-science-parabola-f047@gregkh>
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
index 869cff2000e60..16dd8d272ee33 100644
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

