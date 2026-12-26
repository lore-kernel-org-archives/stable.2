Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308726;
	b=jlWgdTNx/lfmAJ+p69QDInITVnCweBv/qbD7rvBhJftBKMJnoM4b3AIaQutzE7KVPHCj
	 TgpyUBP/TanYv+l8ePltoK0aBE/u+dTOGASDT23ebsvmw6wME9XG93fcMcmhN4oZ/Gmmt
	 lMeGfXF770Y8I7SlSt1CxYyKVqutb2uFe/QN5q4tKRbvYMAU5yULgWREMl1PHUEUFtNqO
	 N5ygRfhhOjdMr8SJR9yfhRLygMI53NqnZbYAf4BbaVuT9QqCE7a8bg/UrIsCF8EfgIGFo
	 /LQjsj2v9a76trq/OHvNIRziwWXAmwJqWGuPXbtbTuKkk6tjwZD45nQoBXiBPi1FyEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+eaX+NxfnRbw5B/umIuMsW2tBCSVrngI/wbgLxz+VqE=;
	b=l4t2nWp2HTLbagNyR8+ytPJZMy/DcW2c4EnIuPmcX/T0gh8BSo76jEmGYbihcRdKUTNS
	 cKVuErPnzdBn9KY9HpRXHjq3UehX3/64bqVIRRuI09ack/9C5p5BVhBa/0wodzqAsMPHi
	 quy5n1V1ISjOalRGYztu5LHtVtQTD5BraLVyIjdJ+V3RW7lumMFhL4OaJQ2aVdhtRkNI3
	 RtFcrosBL0AXHtI0KtEXyEXnX2ZOD/2jG9i2h4co0dvOmWhHcoc+/oziIVf8c70WOlZ4R
	 Y/HzipfwbQjqtqzOl0jQMRTZ6yL2jW0DssjUphXo9Y9mklfTD8XZb4cGidKRtX3LCbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXXvjw+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD82606A31A;
	Sat, 26 Dec 2026 18:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXXvjw+5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308726;
	b=hjI4F72RaHqAbImXlob3DiOJyWLtxHrPp3QHj0ZbCOQPYiRNk8oa6UGlf30gTEeaFzI8
	 s7lIFhScMpnH7SptB9xWehL9g7L9WoL0yFkAI2wMxqoqHNaqkeQ2RkKUS3JhLYxOBzEGj
	 oTmXqgv6gujaEkPj4XmA54FRFvWCQzZRoOOrrkoLv5Bd4oI5FZvLcTkG8Q9DbaLzB5vBA
	 e8jVudwPoubQN/jMqQmRZHGodgbi/qciriqPa8klv1WmzMiGvHXhmjkObD3ljyQIvgA3o
	 +2biboeBTVYJyX8FzCFhTpmn8k41/40MuiLmDamRTmGYPiTSj/H+39kilSlKGN4xdsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308726;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+eaX+NxfnRbw5B/umIuMsW2tBCSVrngI/wbgLxz+VqE=;
	b=xn8tX4AvwVpcAHy7tDI8316QnIiQsjAditCrIgWcGc0ySImC3cBpeVI4BCCRNJdoiTri
	 k2xpyCU3U6oyzNUlqFXI66yTWMxzl5R6e4ZpiLfTwNELRwXPBpDpQvGgRMoqEplqQgizU
	 SIq+OvjRmfTTgxSd8opqnJPUr5ELp+NURIh+KKEY45qBMQZx+I4GBVlDmNTJQDwWPa62I
	 6iwNlcTCRBteYoF2/1aepSm2aKoFILK7SC+ZnZfH88cuTKExTRunl5Dm5P3Y0KX2Z3S4b
	 gTSHoqsBgfRoAqYn5t+7bvdsJOK9cjtfMJo5uv7ZmLwC+YB0BW1MR0t/euqCQShrnEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8937B1F000D9;
	Sat, 26 Dec 2026 18:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308726;
	bh=+eaX+NxfnRbw5B/umIuMsW2tBCSVrngI/wbgLxz+VqE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mXXvjw+5uLBnByaCE/NDL+HTi1gZiuothw4y1HTAeyVSGcYQ0iomsW+YLXxpDNCXa
	 0WMnxjLkKtDqHsziBhOmV9LtixYyrLkHx9WFsyqZ6XvEVA0YnXSKSqf1VNNVFUgbYf
	 NwthwP43S4RueKIz8Xt1xZRACG4aGU4qD9Y4nOVVeAaKrb+f0jzBGfaRwyPOwCzvQz
	 2Lg6N4Rbk0YFQRxuq7e5qs5u4R3eX3Wu1FQ8kxivPbKB55gvDfSeBKiSSMvSEXlsmj
	 IwCqU8GS3OpzEmAbyRw0l9F8py9ZJU6S+mjtvHZ7NLDQDq/GFzrvsysNwswOIBafDU
	 gmcCvb5z+XHfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19D2C57DAB;
	Sat, 26 Dec 2026 18:12:05 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:12:03 +0800
Subject: [PATCH] mfd: qcom-pm8xxx: Mask stale bootloader and unmapped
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
Message-Id: <20261227-lumia-13-pm8xxx-unmapped-irq-v1-1-eb05c64f3d73@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHIDMGsC/yXMQQ7CIBAAwK80e3aTsk2k+hXjAWHbbiOIIIak6
 d9FPc5lNsichDOcuw0SvyXLIzSoQwd2MWFmFNcM1NNREWm8Fy8G1YDRj7VWLMGbGNmhpCcaq8n
 xxMNJj9CKmHiS+usv179zua1sX98T9v0D2FaFcoAAAAA=
X-Change-ID: 20261227-lumia-13-pm8xxx-unmapped-irq-ac72defe3978
To: Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308724; l=3326;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=LvwWvC35JwmynannAw9Bo5q+oY6wrrBE+Fu7FvuG3KQ=;
 b=3H/OiEvFNnGzWmocfhyTIXFdEilq8SslM6dCC1BGYpbBCvyWUIjRE+joAGKEz9K/h4gJqqsE3
 SQHqPI3Nr1cAWDamaOagvtmXyRDJth0WtZGvTmfQnRS4aRFdNIyG5Le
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
requesting the parent IRQ, mask and clear any unmapped sub-IRQ if
generic_handle_domain_irq() returns an error in
pm8xxx_irq_block_handler(), and return IRQ_NONE from
pm8xxx_irq_handler() when no master bits are asserted.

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
 drivers/mfd/qcom-pm8xxx.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index f2c931339..0ce7cae13 100644
--- a/drivers/mfd/qcom-pm8xxx.c
+++ b/drivers/mfd/qcom-pm8xxx.c
@@ -141,7 +141,13 @@ static int pm8xxx_irq_block_handler(struct pm_irq_chip *chip, int block)
 	for (i = 0; i < 8; i++) {
 		if (bits & (1 << i)) {
 			pmirq = block * 8 + i;
-			generic_handle_domain_irq(chip->irqdomain, pmirq);
+			if (generic_handle_domain_irq(chip->irqdomain, pmirq) < 0) {
+				u8 cfg = (i << PM_IRQF_BITS_SHIFT) |
+					 PM_IRQF_MASK_ALL | PM_IRQF_CLR;
+				pr_warn_ratelimited("masking unmapped pmirq %d (block %d bit %d)\n",
+						    pmirq, block, i);
+				pm8xxx_config_irq(chip, block, cfg);
+			}
 		}
 	}
 	return 0;
@@ -185,6 +191,8 @@ static irqreturn_t pm8xxx_irq_handler(int irq, void *data)
 
 	/* on pm8xxx series masters start from bit 1 of the root */
 	masters = root >> 1;
+	if (!masters)
+		return IRQ_NONE;
 
 	/* Read allowed masters for blocks. */
 	for (i = 0; i < chip->num_masters; i++)
@@ -564,6 +572,23 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	if (!chip->irqdomain)
 		return -ENODEV;
 
+	/*
+	 * Boot firmware may leave PM8xxx hardware IRQs unmasked. Mask and
+	 * clear all lines before registering the level-triggered parent IRQ
+	 * so an unmapped sub-IRQ cannot trigger an interrupt storm.
+	 */
+	if (data->irq_handler == pm8xxx_irq_handler) {
+		unsigned int block, bit;
+
+		for (block = 0; block < chip->num_blocks; block++) {
+			for (bit = 0; bit < 8; bit++) {
+				u8 cfg = (bit << PM_IRQF_BITS_SHIFT) |
+					 PM_IRQF_MASK_ALL | PM_IRQF_CLR;
+				pm8xxx_config_irq(chip, block, cfg);
+			}
+		}
+	}
+
 	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, IRQF_NO_THREAD,
 			      dev_name(&pdev->dev), chip);
 	if (rc)

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-13-pm8xxx-unmapped-irq-ac72defe3978

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


