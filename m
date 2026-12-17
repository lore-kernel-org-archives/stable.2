Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525499;
	b=SP0G3gtDcqYVxMAHPXgtqxIY0vA/fgpImgb6lCf7QBGUIu7VbkyYl1YReB2V0YENNjLR
	 BPKRoZCRi0HKwsaQmwWzs8aARzMMg4WLLeZCdUETIesOfs0CftaDIfOAPuNOA4RU/RmJV
	 PzdPG6krrbqwsecdfuGwXjVAXdghGF7AYhACmte90hRRFf0ttbfysCZWXHJzNQfI7u6LN
	 8Jys5mstHA/cQcWAYCtKfC9GYxWfxCI1wQ43Zm/GFCX1iRH0ezzN6BAd1jvzPGb8O2AGz
	 LEXtC9JiQ6Xc1syhCZD6li+Gn72tzllRgDlwTYnw7RTQRqHF58gTMzdhy8btf9M4hxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3pMR/6uaNzKIo2dYHImZVw7ZtDB87kh9J7/SiPtkTNw=;
	b=Mb0Lc2ahhQqqvdoUPSnc3nz3EjEiBO7OjMyRQ7tofi6Pfmy+PrJud+smc1pbnwpeJ1OO
	 lrXTHpB8hsmylxr3bdmeTGkW8/rm14+IOAqrF0AK4yMwQ5rPbDYTUcL0/Z68tIYwPOEWG
	 uQ34LJveDcwjx1hnW7tNuBlEmUrvUm7Scb33j2AdazPa+wOL0eTRgSlZ/+WodMqnRqAmW
	 oFmGcwNW00cil3Qk3+bEe1b6NL9Zt0+6VqoivyktGwV4iUSIAljAmZc4GelSKlYlF3/uL
	 eZhwer5Zxd6JwCgdbSmowA9veNWRS3AvaimoJta/uLSifYDrsINVEKd87y4mIDlAULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuicZQVA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79238606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuicZQVA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65FC01F000DA;
	Thu, 17 Dec 2026 16:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525499;
	bh=3pMR/6uaNzKIo2dYHImZVw7ZtDB87kh9J7/SiPtkTNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QuicZQVAQ/IiyfkVCbgFEJxdnBtSqMRdZcfke+Mzf6zh0OcyQhoJIvNyWyhmOTMcj
	 CDmbHcQYsa992WTAtNXgSXQlxx7ajyxY5VjO+f0NgCB3PXjwtvGm0ZmCsCJPqhuNSG
	 VQIfXI3FNT07uSj1LebHc7IVkWFHz7MVmUEH9KV3SLFlYTZCVhUVorPpd6hXp9/ckL
	 qmp1bD8hqV6lCHfq7GL+P91jv76ADTDik1PZ35tldgr0Ge5/6E9EVYlVyA4rXhJbU9
	 ROg/FJI5gPtllQD8BKVA56RXJUZ80Bsu70UbVzv+ar3bRgnFPBvPaJRDJxuX28eRvt
	 afJeaLZf8N4iA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	Igor Velkov <iav@iav.lv>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] watchdog: dw_wdt: manage reset line during system suspend/resume
Date: Thu, 17 Dec 2026 11:38:16 -0500
Message-ID: <20261217163805.3326674-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121651-ninetieth-attractor-fb86@gregkh>
References: <2026121651-ninetieth-attractor-fb86@gregkh>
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

