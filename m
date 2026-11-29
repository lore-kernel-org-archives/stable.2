Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939007;
	b=pXcJAsJlQZkNZ8Xgv59qt95FiGY4cf/RZG28C+UDHVUCbpMyBYovOI8bjutYm1hdMArN
	 hzWcDbKYexT+AQocT3uxv++EESW7yIKyBgSFQJBv/O32eU/Bqbgm0dSsnkrBSIBetK9lS
	 CAceVAsEwdVfeUC9G3/N6mQJYfCx/yluXxbANJREzySY2ljLVrF9/kUfaTg1cVNQ0aMVb
	 N9LVcQpKzXrhdhzBTK43rIt2S7Y0knwC3AjfuCmp5pxLtcwJyzPjwR0wSRN6KyqJXhQ/c
	 /0+C4au1qfjHvcIDkA0IDCkFRDqcT8usg0dXFv2Ym60a563fmNo1+o8YjsNL9auFhYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
	b=OUzm+dGBB/is4tP82sksf49lnGGhJTOKPTwkUbkzLTLrgvuVhzzDx5dP7rrMeO9hHsss
	 SOzf76nU8VyyREeKbM/Fek6PK1RQV0MPH9HJ9s1LAfkHhaRvtydT3PxvfBvxu00RQASqF
	 WqkG7JEaHAJBtqtjqahmLmrni4vU7/NSdjeMI127Y6v9ngt1sJ/GJaNip0oUKhNyLq+WO
	 otsUe4vsAYp7Qe3k0rXKC+tK545VxoSPJAwDYEVnwWkzM/+9QyWb5YG00D1uGyE8nAxPd
	 6D5pyA02WteC4VnkkzJ4kgH1RXh+Ny5BsEgIUk7utTImIJcT9Kh5RnAiY329QV0500g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUx1t6kI;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D214606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 07:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D214606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUx1t6kI
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862df509ccbso4738372a34.2
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 23:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795939005; x=1796543805; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
        b=VUx1t6kImI5a4MjaY9pf8LNXprvnqcDI9I6BY9pfhFKOwyN4MgfFPAIBWB0w831c6G
         tir9BzM/7tJFKwG2Ix00/JNW4reo/3fgsvNmufbKEGF2x4cSN90qSifJUlRnDoJo8avT
         0Twoyo95prrcAy+KrLX7Zzy5zwSqozUTLBLsV6F1GFKTtusuBYrRkEkJJg0lhrCo5Tza
         Y7mbyhYMPR6F+kKxK2Fz0bsNjFEuunrdtExc42FUgGSMIWotvVzeOpIFXNjKEf8ouE7S
         GfjqYTkB2J44s9bIoLVNWjmLeHsR8p228eDq/9GzLYTtrJxW13nz3e1QobNTteWykpqS
         WzjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795939005; x=1796543805;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
        b=K9T1Nm4o8ooBID9XYXr5hq1HvDujwgTyYM5aPL2Q6BQWm8+vxYTNRAglbj6+NQ4zKW
         CbVyL7rSdsuX0iMT05EpsbGC/XnIND9i2Fbp4imV1mVUqgCWzC3/yagy025Oke0ADV3i
         cOWE9uxkDQ4ZqMx2v7tAPGTCFP0Yre4jEQXOrxrpAFgACESQ1EnQOgJiVvQGXmZRVOde
         X/wKoHxjtNCM0QYDfxH43kEQJxE5fOqGaJA4LEMf6z4JZMPaq+XqV+e0j+Td4tN6o3xZ
         dDVyEd14p/tq93GAJEDTiFbXhbTl5xoJ5O0j1uLod9B7dST4bq/KGt5YLZM8Vbm+NT0d
         0SJQ==
X-Forwarded-Encrypted: i=1; AL+hErEYJrly7Zjb2XkjGhhsK0LyJ3zQ0sF9dpxEGQXioxNgGgG5RwvA9dwAhdLig/nyfDOFMqXdhxY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s+V8G+jPy00o89fl6hGZ6KeMEjr7ZPEX8X4S6AYRlOBFOS7ai
	SkuyVka+JbAbpM1bic/lEFClyQ5CaHPk59HkeG2CjZAaL8AySBxlQigQ
X-Gm-Gg: AZFdTZezhPc1/8We8ibWw+Vv+MDop81L3752ia+2COsMlKyL23a4ybF+LlLMg344/iS
	gHiTp4iP1xZtmNkgdpXjc62jPfFJ/b8ToYvJIvXBqvzXIXzeMfPrzczh0v473jVLo38hX8bUNKJ
	CtfLxRGv9KwN9CZ8snjcIjnKVYrBhPDKblBoCOeCOHLYL/ttl+67WYN0YRr5TtJoizL+xGEXExH
	dbTg3waPODEScOtqiYTEJ0qoWd69rdIBmp4PIQeqCyPSFvmRNDUz0P9I+zGwppMRDy2P6YmHbYO
	RnqHU+LB7wSOyuucVVRjhzlO1ha2qJBwlWsRk9L9Ok3YqEz3abAWCmyIiav/o6X9mCVE9fFiAzT
	Bh2HQl7BAjShi3XpS9Q14dOueyh/x8PGYfzj0CJdYYRU+My+R6yPUPb9A2lz9Xelcqi5JQJxBTI
	aR1q5pEiFn/Leim/EPFQj2IjCxXBD3n9Duk9K77OqvYZ+Tsys6OsXC5+LbY/iq7OqGz32pkVy3J
	JqpPznAbHt2OBJXpEbe0n4hSXuDItBZ1+pTIZ3JENc/oYZHdHMLY9Ky0b+2muI7dTkSZhS39Let
	C4n94zDU1dWtGYRRG9OLz4LHyTMp1hIR0m0wuTlthwrVC81TU3WfGGGAC9iJfHs8mchS8a8fUaf
	5LpZbdFQ/8J1LWdqdN2o8Z/a70b0OtDg6oef9KUVEcXzWNGIsQSFQTfdXN6iJKNR/E82439esLP
	L2QfbsGOpmM6beuVaXUTRJZlNVbIQFIAJRRRVMq/eLnktjoBkOXflNdQ==
X-Received: by 2002:a05:6808:4f0f:b0:567:c773:39ab with SMTP id 5614622812f47-57a0aa2ee51mr38536625b6e.39.1795939005534;
        Sat, 28 Nov 2026 23:56:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35055486sm21105639b6e.12.2026.11.28.23.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 23:56:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 29 Nov 2026 00:56:38 -0700
Subject: [PATCH v2] mtd: rawnand: tegra: drain the IRQ before disabling the
 clock
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-submit-tegra-nand-irq-teardown-v1-v2-1-3bca5788d65c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OSw7CMAwFr4KyxpCkUD4r7oG6cBPTGtEUklCKU
 O9OAmKP5M34WeP3EoE8UxD72Ut4Gjhw7xLo+UyYFl1DwDax0FKXSskNhHvdcYRIjUdw6CywvyV
 Eb/uHg0FBKU/lalfIot4akTxXTycePz+O1ZeT5EwmZnG+qDEQ1B6dafOqi3aZzUtHY8x5yyH2/
 vkpOajs+fXZ/tEnjQJt1huJdoVam0PTIV8Wpu9ENU3TG9+pB/4EAQAA
X-Change-ID: 20261107-submit-tegra-nand-irq-teardown-v1-60f649303b8c
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On unbind or a late probe failure, the NAND clock is disabled before
devres releases the IRQ. The handler signals command and DMA completion
before its final write to the interrupt-status register, so it can still
access the controller after the clock has stopped.

Register the runtime PM cleanup before requesting the IRQ. Devres then
frees the exclusive IRQ and waits for any running handler before dropping
the PM reference, on both removal and probe failure.

Fixes: d7d9f8ec77fe ("mtd: rawnand: add NVIDIA Tegra NAND Flash controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Manage runtime PM teardown with devres so the IRQ is drained first
  without an explicit devm_free_irq(), as suggested by Miquèl.
- Link to v1: https://patch.msgid.link/20261108-submit-tegra-nand-irq-teardown-v1-v1-1-2c570ad4a22c@gmail.com
---
 drivers/mtd/nand/raw/tegra_nand.c | 43 +++++++++++++++++++--------------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/drivers/mtd/nand/raw/tegra_nand.c b/drivers/mtd/nand/raw/tegra_nand.c
index 199b3a8e552a..4f9c4aa75ed2 100644
--- a/drivers/mtd/nand/raw/tegra_nand.c
+++ b/drivers/mtd/nand/raw/tegra_nand.c
@@ -1143,6 +1143,15 @@ static int tegra_nand_chips_init(struct device *dev,
 	return 0;
 }
 
+static void tegra_nand_disable_pm(void *data)
+{
+	struct device *dev = data;
+
+	pm_runtime_put_sync_suspend(dev);
+	if (pm_runtime_force_suspend(dev))
+		pm_runtime_disable(dev);
+}
+
 static int tegra_nand_probe(struct platform_device *pdev)
 {
 	struct reset_control *rst;
@@ -1180,13 +1189,19 @@ static int tegra_nand_probe(struct platform_device *pdev)
 	 */
 	pm_runtime_enable(&pdev->dev);
 	err = pm_runtime_resume_and_get(&pdev->dev);
+	if (err) {
+		pm_runtime_disable(&pdev->dev);
+		return err;
+	}
+
+	err = devm_add_action_or_reset(&pdev->dev, tegra_nand_disable_pm, &pdev->dev);
 	if (err)
-		goto err_dis_pm;
+		return err;
 
 	err = reset_control_reset(rst);
 	if (err) {
 		dev_err(ctrl->dev, "Failed to reset HW: %d\n", err);
-		goto err_put_pm;
+		return err;
 	}
 
 	writel_relaxed(HWSTATUS_CMD_DEFAULT, ctrl->regs + HWSTATUS_CMD);
@@ -1197,31 +1212,18 @@ static int tegra_nand_probe(struct platform_device *pdev)
 	init_completion(&ctrl->dma_complete);
 
 	ctrl->irq = platform_get_irq(pdev, 0);
-	if (ctrl->irq < 0) {
-		err = ctrl->irq;
-		goto err_put_pm;
-	}
+	if (ctrl->irq < 0)
+		return ctrl->irq;
 	err = devm_request_irq(&pdev->dev, ctrl->irq, tegra_nand_irq, 0,
 			       dev_name(&pdev->dev), ctrl);
 	if (err) {
 		dev_err(ctrl->dev, "Failed to get IRQ: %d\n", err);
-		goto err_put_pm;
+		return err;
 	}
 
 	writel_relaxed(DMA_MST_CTRL_IS_DONE, ctrl->regs + DMA_MST_CTRL);
 
-	err = tegra_nand_chips_init(ctrl->dev, ctrl);
-	if (err)
-		goto err_put_pm;
-
-	return 0;
-
-err_put_pm:
-	pm_runtime_put_sync_suspend(ctrl->dev);
-	pm_runtime_force_suspend(ctrl->dev);
-err_dis_pm:
-	pm_runtime_disable(&pdev->dev);
-	return err;
+	return tegra_nand_chips_init(ctrl->dev, ctrl);
 }
 
 static void tegra_nand_remove(struct platform_device *pdev)
@@ -1233,9 +1235,6 @@ static void tegra_nand_remove(struct platform_device *pdev)
 	WARN_ON(mtd_device_unregister(mtd));
 
 	nand_cleanup(chip);
-
-	pm_runtime_put_sync_suspend(ctrl->dev);
-	pm_runtime_force_suspend(ctrl->dev);
 }
 
 static int __maybe_unused tegra_nand_runtime_resume(struct device *dev)

---
base-commit: ec1e844b9486302a488abc03ea918db60709766e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261107-submit-tegra-nand-irq-teardown-v1-60f649303b8c

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

