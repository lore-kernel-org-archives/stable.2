Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525221;
	b=KMHCobp9qigIqDpOWQHCFR9KKWTFWBpnRt5fH7DN22MQcmsv3WNAOZJQ37DK5/jhpyjL
	 5gMaQo6nJQwzKTj2d5agx4wFC81zomzqkJyYqK7Vvn+yKYwBYD9ZJuwddpZW3KM8tieIV
	 vKvBuv/FaAVSkbK6JzjoaHRpy/VRA6RLlLwkgPcBjherObHZ/NjNV8X/W1juKLTlVe+xQ
	 F10sEJyyj2Zjv4+RC78pSLTRRnUcEEHFkIEl8/7buZnoYwrZ0glea7IXl97pJp/C+levr
	 JvqZbRSzGmZ666nY8kHINq/UnZdhEf+m6VDkIiBKV/TgOC6DZPiIuVBp5PIOZNTfUDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3pMR/6uaNzKIo2dYHImZVw7ZtDB87kh9J7/SiPtkTNw=;
	b=vXRxoaZIPaPb01Zbf04+ZG/4u6CdUklnDhV+1PgyqbBcglLH1Dxju7kGmzNaNXhFkH9p
	 jPPGPpgCi54gadLMQGlV0lLgP5WL5JNwCIyvpN29niNdM/o/5YU2Dzqc5VkoG5TlF9/mC
	 SDIiJ80U97dqm0tW4p1/8hvp1cd75mg07nnnugBVz+0ImDAeEDLPKxvDj1sGHWXp3YWBn
	 2xbFdl9EKtT6pPtG2PUzaikV53UUE0CCJf5Fc4oVZeqYpXmu51eKEM+OVQFzPlQhRXwvK
	 yNfK2ruzLvgCAlFyNCWZB/282dxCLrdt+BNJESH5Ay9z1ynudjQD9nMqJGjr5mjet/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCoSasUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13064606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCoSasUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6FF31F000DA;
	Thu, 17 Dec 2026 16:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525220;
	bh=3pMR/6uaNzKIo2dYHImZVw7ZtDB87kh9J7/SiPtkTNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iCoSasUYzANkghQ+cfw+YvKupHK8gTL998G9WfbPDA7rIREEUKMa+4/2EiabJX3B4
	 jxi+46x+c0iXKzFJMJSuuutC3gssGaAnvUUECSTFrkzX/KFqv0NrK5RscHFe/ru+e8
	 FEoqgF6oI6DXevoxZkWfTVEc8Bb83lwubNFDInKooLjzsXJGQsouABEKIbs57XN+s2
	 UB0FVAF/otmFcJFLwZLqlUFAPdX/t/NNT8+E/0fu55Ngz4X3yIDTac/VErx2/XxaCf
	 eVejh8uiJ2PmUTfzEEM2Kq3GZCSjoqSRCKgyYnpG5anpnQLMsU5T/1o9I4r3+dzJEB
	 lUN4h4y23hRnQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	Igor Velkov <iav@iav.lv>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] watchdog: dw_wdt: manage reset line during system suspend/resume
Date: Thu, 17 Dec 2026 11:33:37 -0500
Message-ID: <20261217163325.3324486-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121650-labored-cuddly-3ea4@gregkh>
References: <2026121650-labored-cuddly-3ea4@gregkh>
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
index 014d6bfe26fa3..37468348da1fd 100644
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

