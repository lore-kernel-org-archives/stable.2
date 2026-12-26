Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310346;
	b=pP9+3sfSL11BEq5eQYEJIw0BENC5RDi7JNEITBqYkl8MIou/52I9vokJlfAMLaz4nBmW
	 +BA2pSUoXoGU9OSNORDWmaKvbD6vCWx4xHXJda1p//kHOMDgmpY3EBC9ml3v8uc2lzui4
	 WhFsPK1GxqB00PS1TuH8ANRegchuBKkyvVzep7U3MbmxJIVk+Q9aoc/co/+iE6l34Z8n/
	 DsV0NIMiCDsdl7LgZ5Vcd6ru8MoZb4dM+Wt5bTXiwpXn07dEmK29EA9A8jhH/SAWujTln
	 /jDj0RDhJ4dVWQdASlMSHZQtKw/RsOSDa+oz05dsyqzRfT28Ezk/HPqLDYbRG2jjnJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310346;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+lOObUONh8UZTrSlfH1hVrblhzoL/hZyLEExAueHWqg=;
	b=LQ82RGVeCpc7pmycaJnOg/p3q6KRuLiUx32uFeaFJU1NAIal9NV+m+LIo99pEcGCzWSE
	 KqauMOs4tPHSbQQaPrywd/9vW/NEEBsVBMpm+EkCwhtKgZOBKOOu3xDfBSuLvLnCSfLlv
	 lHExY+4foJkdfuNx6tu2NmqpfTsBc16f6kngNvTN826wZoJlgewDTEelrBy+UZWMzjO7h
	 qRtjER2ZwiXDfZwqvrkfbK9UFsSRUWQhRHc/GB0L3kF5NDenH8wfUhWA6OszHx8qko54X
	 guo3/T57m1sgVrkgZo+ZQyjlZ6r+QPFu3ynenFsOCwrh2YNfN/qO8aWp0J72OhqW1GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+SMrg6j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671D8606A31A;
	Sat, 26 Dec 2026 18:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+SMrg6j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310346;
	b=JN9hajhd7wtEvyL1vmtIGm3gLdGEhE0NUsXygl32LF6Kw6wuikTkmKS+wXIyl54yn/3F
	 ubaurE0PcIIxQ1NFoARgO75iSRnkplrRKNe16LYb+vhxgROICMXFS1d89n5U27zVdeEf7
	 G9i/M5cgBEfTeAFzILhlIvrAXxDB8P97w5kIH2+Mwdq7xg53rdwPFAONq50uYEtMdfT7S
	 Khl6DCTu+oXx6JZawmoABwZcR5XKRlezj7ErzXgYhg2preubH+iT+xKhqJlXFkOqUrsGx
	 tlTRLzxN/avAMaSVEtrS6Nxr9XsyJZcL19p+yDeMz0B6p8X7ld8W1aK6I5cb/dPtHIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+lOObUONh8UZTrSlfH1hVrblhzoL/hZyLEExAueHWqg=;
	b=CQeUb49kqlI1t1Neus5rFhjCkZHWMgrECNL91dJUf3n4wi4A6d7lera2jrQblJQeilUW
	 TJtNrrCKSE2LZQIM0gleu0vdjc0eX9h32ezc2358U+UUXSXX1+lFXRBXiMmHj0se50Erq
	 II7FDaTm+pf0cYt7q0A3pJYlbSn9usv81AU26DhHQWWBcX7+bTFWVwPOsXWwYLEauePAC
	 Jt3I2kMjrko4NdM1qwUfE45giaONnMdvSwW8mskQ5t4rSCaZiRW/vLDhSqIAp7vklL4ky
	 ed0bRe+pEepqQ4zPdjloWaIcxReCnoTpXZsr83f1aywfDEe5mUghC9CV4gcHB9fo7Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C7BE1F000DB;
	Sat, 26 Dec 2026 18:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310345;
	bh=+lOObUONh8UZTrSlfH1hVrblhzoL/hZyLEExAueHWqg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=H+SMrg6jI6VVF6ZA/OzghGrRKp8HGNiDhgNjFRBOU+BaqaOTrDGBAajJzzDVSUoRZ
	 1nuw6lSvXx/UYkFteYBtgZWfO5sp7QgfTe+J6y1qUue03yIfYxHGBXB3KpKtp4MZcl
	 boSHbRN1wvkHGd2dJiOQYUleeEEfDYwLWa8vbknsUECcj0T6/HQKaQ3Kt9fq76XHcM
	 yGqRHX4PN6/Fe5c4IcyEGbWoL9j4CBJT+TFh3BkUCK/RhRHCiUA0f2EpmKESyVROgt
	 a5Gnr62FDY6DR27vFKjySPIUBA2RgjsaRGLY2miwoESJIRu8iygiJbtEkMkZwo+Pz8
	 LwIGkbS2zI6Xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D401C57DEA;
	Sat, 26 Dec 2026 18:39:04 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:39:02 +0800
Subject: [PATCH v2] mfd: qcom-pm8xxx: Mask stale bootloader and unmapped
 sub-IRQs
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
Message-Id: <20261227-lumia-13-pm8xxx-unmapped-irq-v2-1-6ce3f6f818fe@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMUJMGsC/42NQQ6CMBAAv0J6dg1tFdCT/zAcSrvAGgq1BVJD+
 LuAH/A4yWRmYQE9YWD3ZGEeZwo09BuIU8J0q/oGgczGTKQi40Lk0E2WFHAJzhYxRph6q5xDA+T
 foHQuDNYob3nBtoTzWFM88s/yx2GqXqjHvbkbLYVx8J/jP/Pd+3M1c+CAVXrV2aWWJpePxirqz
 nqwrFzX9QsH+uXr2gAAAA==
X-Change-ID: 20261227-lumia-13-pm8xxx-unmapped-irq-ac72defe3978
To: Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310343; l=6525;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=qAFn0UHa8vI7vSL7o2pKoSs5OTt4/EKVQiawS7f+LEQ=;
 b=Sz8WxobJZsG5c3w/zqJMt024dgJ+yTO6rRRHxEa/VDRPUWbaf5/jyUWmeeuD5bzBWOHbEM3Wc
 STe87xT4QuADH9hDwmDQ8V41hFbBvfUXmqAmNmARiEW/B3FOBWgMK7Q
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

Boot firmware such as UEFI on MSM8960 Lumia devices leaves PM8921
hardware sub-IRQs (for example charger and BMS events) unmasked. Because
the parent PM8xxx interrupt is level-triggered, any pending sub-IRQ that
has no mapped Linux handler causes an endless interrupt storm as soon as
pm8xxx_probe() requests the parent IRQ, starving CPU0 and locking up
boot.

Mask and clear all PM8xxx hardware IRQ lines in pm8xxx_probe() before
creating the IRQ domain and requesting the parent IRQ (aborting probe on
SSBI error). In pm8xxx_irq_block_handler(), re-check
irq_resolve_mapping() under chip->pm_irq_lock before masking an unmapped
sub-IRQ to avoid racing with concurrent child IRQ setup, and propagate
SSBI errors to pm8xxx_irq_handler(). Finally, mask the master bits to
chip->num_masters in pm8xxx_irq_handler() and return IRQ_NONE when no
valid master bits are asserted or when handling fails.

Tested on Nokia Lumia 1020 (MSM8960 + PM8921): cold boots cleanly from
UEFI with no spurious PMIC IRQ storm.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with diagnosing the
PM8921 UEFI boot IRQ storm on MSM8960 and drafting this patch; verified
on real PM8921 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12
and rebased onto linux-next (next-20261221).
---
Changes in v2:
- Re-check irq_resolve_mapping() under chip->pm_irq_lock before masking
  an unmapped sub-IRQ in pm8xxx_irq_block_handler() and move
  pr_warn_ratelimited() outside the lock to close the TOCTOU race with
  concurrent child IRQ mapping/unmasking.
- Propagate SSBI errors from pm8xxx_irq_block_handler() and
  pm8xxx_irq_master_handler() so pm8xxx_irq_handler() returns IRQ_NONE
  when masking fails.
- Mask masters with GENMASK(chip->num_masters - 1, 0) before the
  !masters IRQ_NONE check.
- Move the pm8xxx_probe() hardware masking loop before
  irq_domain_create_linear() and abort probe if pm8xxx_config_irq()
  returns an error.
- Link to v1: https://patch.msgid.link/20261227-lumia-13-pm8xxx-unmapped-irq-v1-1-eb05c64f3d73@gmail.com
---
 drivers/mfd/qcom-pm8xxx.c | 78 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 67 insertions(+), 11 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index f2c931339..076f0dcb0 100644
--- a/drivers/mfd/qcom-pm8xxx.c
+++ b/drivers/mfd/qcom-pm8xxx.c
@@ -101,27 +101,60 @@ bail:
 }
 
 static int
-pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
+pm8xxx_config_irq_locked(struct pm_irq_chip *chip, unsigned int bp,
+			 unsigned int cp)
 {
-	int	rc;
-	unsigned long flags;
+	int rc;
 
-	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
-		goto bail;
+		return rc;
 	}
 
 	cp |= PM_IRQF_WRITE;
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_CONFIG, cp);
 	if (rc)
 		pr_err("Failed Configuring IRQ rc=%d\n", rc);
-bail:
+
+	return rc;
+}
+
+static int
+pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
+{
+	int rc;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	rc = pm8xxx_config_irq_locked(chip, bp, cp);
 	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
+static int pm8xxx_mask_unmapped_irq(struct pm_irq_chip *chip,
+				    unsigned int block, unsigned int bit,
+				    unsigned int pmirq)
+{
+	u8 cfg = (bit << PM_IRQF_BITS_SHIFT) | PM_IRQF_MASK_ALL | PM_IRQF_CLR;
+	unsigned long flags;
+	bool masked = false;
+	int rc = 0;
+
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	if (!irq_resolve_mapping(chip->irqdomain, pmirq)) {
+		rc = pm8xxx_config_irq_locked(chip, block, cfg);
+		masked = true;
+	}
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+
+	if (masked && !rc)
+		pr_warn_ratelimited("masking unmapped pmirq %u (block %u bit %u)\n",
+				    pmirq, block, bit);
+
+	return rc;
+}
+
 static int pm8xxx_irq_block_handler(struct pm_irq_chip *chip, int block)
 {
 	int pmirq, i, ret = 0;
@@ -141,10 +174,11 @@ static int pm8xxx_irq_block_handler(struct pm_irq_chip *chip, int block)
 	for (i = 0; i < 8; i++) {
 		if (bits & (1 << i)) {
 			pmirq = block * 8 + i;
-			generic_handle_domain_irq(chip->irqdomain, pmirq);
+			if (generic_handle_domain_irq(chip->irqdomain, pmirq) < 0)
+				ret |= pm8xxx_mask_unmapped_irq(chip, block, i, pmirq);
 		}
 	}
-	return 0;
+	return ret;
 }
 
 static int pm8xxx_irq_master_handler(struct pm_irq_chip *chip, int master)
@@ -184,14 +218,16 @@ static irqreturn_t pm8xxx_irq_handler(int irq, void *data)
 	}
 
 	/* on pm8xxx series masters start from bit 1 of the root */
-	masters = root >> 1;
+	masters = (root >> 1) & GENMASK(chip->num_masters - 1, 0);
+	if (!masters)
+		return IRQ_NONE;
 
 	/* Read allowed masters for blocks. */
 	for (i = 0; i < chip->num_masters; i++)
 		if (masters & (1 << i))
-			pm8xxx_irq_master_handler(chip, i);
+			ret |= pm8xxx_irq_master_handler(chip, i);
 
-	return IRQ_HANDLED;
+	return ret ? IRQ_NONE : IRQ_HANDLED;
 }
 
 static void pm8821_irq_block_handler(struct pm_irq_chip *chip,
@@ -559,6 +595,26 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->pm_irq_data = data;
 	raw_spin_lock_init(&chip->pm_irq_lock);
 
+	/*
+	 * Boot firmware may leave PM8xxx hardware IRQs unmasked. Mask and
+	 * clear all lines before publishing the IRQ domain and registering
+	 * the level-triggered parent IRQ so an unmapped sub-IRQ cannot
+	 * trigger an interrupt storm.
+	 */
+	if (data->irq_handler == pm8xxx_irq_handler) {
+		unsigned int block, bit;
+
+		for (block = 0; block < chip->num_blocks; block++) {
+			for (bit = 0; bit < 8; bit++) {
+				u8 cfg = (bit << PM_IRQF_BITS_SHIFT) |
+					 PM_IRQF_MASK_ALL | PM_IRQF_CLR;
+				rc = pm8xxx_config_irq(chip, block, cfg);
+				if (rc)
+					return rc;
+			}
+		}
+	}
+
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
 	if (!chip->irqdomain)

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-13-pm8xxx-unmapped-irq-ac72defe3978

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


