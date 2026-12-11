Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991817;
	b=oze2OjH3kPaMXS0X2IVUEDUjlmAfdxlgWzaC4ISwKovm+UOZwwUv/AQfwvcFDDp3uStq
	 MM0A8l3j0BQN+20yrKZipMV0rpwV0HmRQdPvHNqvJIJCPN0Ot2HrP3ZoDodK9yHNymZ1J
	 KFZ9mRaQpDsDPSyJTlhSSaEeEihuGFlO2SiNegD1SZkclbznpJ9d8tQdWNrdOfw+0Tm7J
	 yGBOePmtagueRz/AgM4ro2rcfqxF3pipDwQB5u/2YVKkk73LxJgGN7L1H9KUl93J0VAuF
	 uWzLD2ZMciA0r94n4CCKeITDXGFGOl1USV1z2gf55bxPAM76IcoHVNTCnGp3NtPi6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991817;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=+WX2sxWOEQ/seP/wLOBjQG21EHl4H0D4kOfB1PoSyfk=;
	b=huivqY0OjP0F5d+hmtmkUg/BFykqEa0dgkonxe5tU7KCXFlFBNccXGJ+0WHHwacUIdiW
	 Q2f5NBsuyKXV8yoCJKSZMExhTX0chO+yEIXsEUERspAcaZh/jLcaStQuHFmvA660xYCa+
	 NcD3psEvkme6EOxPPq7MyFHV7oCqkf2UraIcYbog8OqTaS+brmBK6VsknjEMIs3IacZAD
	 AFH0BuHkI+njdWZpSBQM+j08g6rI3j0btjw0nBhjJxoVoeCiG11Rd+oTwQw2IkpmtkMlc
	 uRj72qVmm4GbRSCMopEMNR4s2vBPWb5Xbw2TCDY8FtzSc9uVjj1opDb2vfVH4UE86Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YRQ48uQy;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C28606A31A;
	Fri, 11 Dec 2026 12:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YRQ48uQy
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709bb85f9;
	Fri, 11 Dec 2026 20:23:30 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org
Cc: Vignesh Raghavendra <vigneshr@ti.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] mtd: rawnand: omap_elm: arm the IRQ after the controller is initialized
Date: Fri, 11 Dec 2026 20:23:27 +0800
Message-ID: <20261211122329.1163887-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-262919@kernel.org>
References: <sashiko-outbox-262919@kernel.org>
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
X-HM-Tid: 0aa2650efcc403a1kunm5a843a79dbb91
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDH0JKVh4ZTRoeHh9CH01OQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=YRQ48uQyXLoWdzxsvIQtF1AbYYaryame75GgQZ/yGIlIaUKPU4AGiEdG1xqCWlZdXKOMytDqJSSwVYBPLi58sFW4COR7h0i8OQ+mdYgsT37MRtKAXvK/i2YCUeZqBwH9sW1eRqFGLcIRPA/tGiT5Ft50mtPQcMhoilHUiqggqn8=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=+WX2sxWOEQ/seP/wLOBjQG21EHl4H0D4kOfB1PoSyfk=;
	h=date:mime-version:subject:message-id:from;

A bootloader can leave the page-valid interrupt latched in
ELM_IRQSTATUS with the page interrupt enabled.  As soon as
devm_request_irq() has run, elm_isr() completes elm_completion and the
done count stays set, so the first elm_decode_bch_error_page() returns
from wait_for_completion() before the ELM has located the errors, and
every later decode is off by one.

Enable runtime PM, mask the page interrupt and clear any latched
status before requesting the IRQ, and reinitialize the completion at
the start of each decode.

Fixes: bf22433575ef30a4807f0620498017df0f27df67 ("mtd: devices: elm: Add support for ELM error correction")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mtd/nand/raw/omap_elm.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

V1 -> V2: Enable runtime PM, mask the page interrupt and clear any
    latched status before devm_request_irq(), and reinitialize the
    completion at the start of each decode, so a probe-time interrupt
    can no longer leave elm_completion completed.  Suggested by the
    sashiko review of v1.

Link: https://lore.kernel.org/r/20261211084043.434604-1-yuanfuxie@stu.pku.edu.cn

The v2 module was rebuilt against the v7.3 forensic source
(c03c1a14507d).  The shared kernel keeps CONFIG_MTD_NAND_OMAP_BCH
disabled, so omap_elm.c was built out of tree with the option enabled
on the compiler command line; default and W=1 builds are warning-free.
The same stub device that produced the v1 crash (IRQSTATUS reads back
the page-valid bit; one interrupt injected while
request_threaded_irq() is held for 4 s) was re-run with this module:
the handler ran inside the widened window, no KASAN report or Oops was
produced, the probe resumed and the platform device registered, and
the guest powered off cleanly.  Writes to the stub register page have
no write-1-to-clear semantics, so the state of the stale completion is
covered by the code change only.  Reproducer available on request.

diff --git a/drivers/mtd/nand/raw/omap_elm.c b/drivers/mtd/nand/raw/omap_elm.c
index 6736dac26b2d..181f8bdd9102 100644
--- a/drivers/mtd/nand/raw/omap_elm.c
+++ b/drivers/mtd/nand/raw/omap_elm.c
@@ -340,6 +340,8 @@ void elm_decode_bch_error_page(struct device *dev, u8 *ecc_calc,
 	struct elm_info *info = dev_get_drvdata(dev);
 	u32 reg_val;
 
+	reinit_completion(&info->elm_completion);
+
 	/* Enable page mode interrupt */
 	reg_val = elm_read_reg(info, ELM_IRQSTATUS);
 	elm_write_reg(info, ELM_IRQSTATUS, reg_val & INTR_STATUS_PAGE_VALID);
@@ -399,13 +401,6 @@ static int elm_probe(struct platform_device *pdev)
 	if (IS_ERR(info->elm_base))
 		return PTR_ERR(info->elm_base);
 
-	ret = devm_request_irq(&pdev->dev, irq, elm_isr, 0,
-			       pdev->name, info);
-	if (ret) {
-		dev_err(&pdev->dev, "failure requesting %d\n", irq);
-		return ret;
-	}
-
 	pm_runtime_enable(&pdev->dev);
 	if (pm_runtime_get_sync(&pdev->dev) < 0) {
 		ret = -EINVAL;
@@ -415,8 +410,21 @@ static int elm_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	elm_write_reg(info, ELM_IRQENABLE, 0);
+	elm_write_reg(info, ELM_IRQSTATUS, INTR_STATUS_PAGE_VALID);
+
 	init_completion(&info->elm_completion);
 	INIT_LIST_HEAD(&info->list);
+
+	ret = devm_request_irq(&pdev->dev, irq, elm_isr, 0,
+			       pdev->name, info);
+	if (ret) {
+		dev_err(&pdev->dev, "failure requesting %d\n", irq);
+		pm_runtime_put_sync(&pdev->dev);
+		pm_runtime_disable(&pdev->dev);
+		return ret;
+	}
+
 	list_add(&info->list, &elm_devices);
 	platform_set_drvdata(pdev, info);
 	return ret;
-- 
2.43.0

