Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236957;
	b=wID6I5WsIUMFDxQlGCwJSRTtTzNsy4xOFeukWmAv2th/pXT16GK7BPteleH3qH1PMc4n
	 n9CrKkfueKnbPJwXzSx59C7ndj1vYwsV8PZ7fwHU27uBs9tROW9EynewrP2jJLNqFNGSk
	 28Kkfsx3HfDGBWBTonQqxGBpCe6IOYQh6qU7az/Rc1Kc429d/eDALi33B9cAJ7bRa/oAE
	 o/WwgM23O1HuYf86BWcXliYX9QKj2svRfFqSd8/pJAgaiOQK+wfxLr/+XuPkASBSujNUJ
	 EYlY764f1wi1Gk8GJJiFME19SJrEvQi7z8WKKoCJO+qMZw4yFFvjjbssYP1fdpBI6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236957;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=rLDYe0HpiFiWbWJ33WDb3aiVzsHin/NMpwBZoLrViZ0=;
	b=3v5BYCaT4X9CnOqswFLkEIoR9JrM1Hq4sZOVkcMZZ4Zjp6OEf2KYk8Hy+12sVJNPwaR+
	 hlMyQaE5alK7J20cWer9QpOSixpN0iPESA008MmPLFNLAg7Rw5t8th0X5NKghlPFFdx5k
	 POuJR89XtQlp1brwAosi5txe6UrNxdcepHqAtmVO1Dc72a12Rs89tP2eTCF8ZWMl7bfjc
	 tkLuQZCM+jFsIrAkpNHJWvTQ4NeYPhD3MD38CRY2gWQU/jiqlcDDII1sR9wYQspNmatf1
	 HjYx6krugXRVjnY2GXAplvtnFiXhIgaSxj82RkN7np2LLxoRpZJP+gB8EkvRidNrYiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IlKN35gm;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520F1606A31D;
	Mon, 14 Dec 2026 08:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IlKN35gm
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d3844c2;
	Mon, 14 Dec 2026 16:29:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pwm: sti: mask the capture interrupt before requesting the IRQ
Date: Mon, 14 Dec 2026 16:29:12 +0800
Message-ID: <20261214082912.2497222-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa273ab90e003a1kunm50fce51c19023f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHU9PVkxIS0NPTR5JTxlCTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=IlKN35gm08N+ozWBs5CvDfPbkuT4XzyBexGVKMz7rWos4s854KwmzGVZ/vkuOGhh0BHyW/xZFwllUrc5M7pkjaj5ohCLzb68Ps80405/dZ7l4Z5I7rGHb+kZ5vdgvS2XuHGKwuIMwNRMAzvqgZkpNslDczAGRRtZpr5zFDbVhds=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=rLDYe0HpiFiWbWJ33WDb3aiVzsHin/NMpwBZoLrViZ0=;
	h=date:mime-version:subject:message-id:from;

sti_pwm_probe() requests the capture interrupt before it initializes
pc->dev, probe_regmap and pc->ddata, and it never masks pending capture
status.  An interrupt that is already asserted when the line starts runs
sti_pwm_interrupt() against a NULL pwm_cpt_int_stat or ddata, in hard
IRQ context.  Mask STI_INT_EN, acknowledge PWM_INT_ACK and complete the
initialization before requesting the IRQ.

Fixes: 25eb53809674 ("pwm: sti: Add support for PWM capture interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
W=1, before and after the change: no new warnings.  The patch applies
cleanly to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.
No runtime test was possible.

 drivers/pwm/pwm-sti.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/pwm/pwm-sti.c b/drivers/pwm/pwm-sti.c
index c1beacb..3c1fc03 100644
--- a/drivers/pwm/pwm-sti.c
+++ b/drivers/pwm/pwm-sti.c
@@ -564,15 +564,6 @@ static int sti_pwm_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(pc->regmap),
 				     "Failed to initialize regmap\n");
 
-	irq = platform_get_irq(pdev, 0);
-	if (irq < 0)
-		return irq;
-
-	ret = devm_request_irq(&pdev->dev, irq, sti_pwm_interrupt, 0,
-			       pdev->name, pc);
-	if (ret < 0)
-		dev_err_probe(&pdev->dev, ret, "Failed to request IRQ\n");
-
 	/*
 	 * Setup PWM data with default values: some values could be replaced
 	 * with specific ones provided from Device Tree.
@@ -614,6 +605,18 @@ static int sti_pwm_probe(struct platform_device *pdev)
 		}
 	}
 
+	regmap_field_write(pc->pwm_cpt_int_en, 0);
+	regmap_write(pc->regmap, PWM_INT_ACK, PWM_INT_ACK_MASK);
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	ret = devm_request_irq(&pdev->dev, irq, sti_pwm_interrupt, 0,
+			       pdev->name, pc);
+	if (ret < 0)
+		dev_err_probe(&pdev->dev, ret, "Failed to request IRQ\n");
+
 	chip->ops = &sti_pwm_ops;
 
 	ret = devm_pwmchip_add(dev, chip);
-- 
2.43.0

