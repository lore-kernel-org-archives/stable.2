Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212323;
	b=j9SWNce350CqnsMS1dfmi7mrPUwAsa7q29UkxP9E8FynRV4FCOgb13EddH2SqHANuSPq
	 ZQwXiPlWhTT78AoBm48quhw2vy+MVnKKmokYuqVfT1Uaah8lU5VGL+s3mLBcARXNbz/8d
	 lpJIMKfB/d56pF2ifNxDR8Gjf4xw1kXqhKW9EGujaY36e5eePlxlIPdB9oFKADq8rtyzR
	 8CPIjCxas5Jb25sn2eMS9ckQgkRPT2YDc11vhEq8vsvfxrlaCGq/o2Cve3DdH/4puM2R6
	 OFK0G9bRwStV1sIySIMRGOzPn+7nRVg9wKUXgHcbHcZKsPdd5gQda/cGW+Jly4NkMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212323;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=T4oqy0HdlokklFu4p74JkkIVoOtq6d3+6d5rVmMS8oY=;
	b=e0mo8JJLuxD2u2sRxpmOinQH0ZJ8jLW9iQi1v5Z/YliOHIfpze8/xrcu2PSnVgeTdl5L
	 A7tsokXFhjYEDKjP4ylxlJH86rYI/eI2YOEVsLdpo8qOMkUWdehwuak93L4wJNgTBP57G
	 v3CBkKdwGvveV9ppQCc7Pmcg4eDfaAlX1gJQNb6N3PZWQL1RvQEsy0vkG1aVtCQA+B2GR
	 6ymjmOGE1r7v2SRAvZRgeThP1SjUb/WmfG1WmLr/x1mjxgdNh80a2qvc/x5puq756vY5h
	 HitPbhr2+dWvied7TSYJg+XPhRjx7e4ka0hPuM+sK0eO1oB6tttOfQ0+G73ywaCeO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mjiv/UeX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A35606A31A;
	Wed,  2 Dec 2026 11:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjiv/UeX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1521F000C1;
	Wed,  2 Dec 2026 11:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796212323;
	bh=T4oqy0HdlokklFu4p74JkkIVoOtq6d3+6d5rVmMS8oY=;
	h=From:Date:Subject:To:Cc;
	b=Mjiv/UeXbghld+y8iQ4jpPVwf2t1Ki/l99UhjwyyTTLEIvhUFJhb4t+NmjGqT1WDt
	 r4YQlnZiYqSG5rjEJro8uGK2jSmA7YBRTnkDWIqf1mduxwDV8km4RG2zA+DUdOMcsu
	 ETbZ+vXH+jhPEwC6J+1R30Qka2ad85wiW8ydAcKuL2EB8eJsybfvstXT2lVLCjxFJv
	 3KmrVfwTTmMorB4yxomvYhdEj5PtL2FwzTCP8X7NZIk5qHCLL/7FJUQMBqUfeAVBh1
	 stK9xktjqNhdF/O390+i9OYYzohkzV6VgflFphFTrpTydL2wltVOTy3v24rjtPqtqd
	 M1JP6MwRjE1Rg==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 02 Dec 2026 12:51:59 +0100
Subject: [PATCH v4] media: mali-c55: Keep IRQ requested during suspend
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-mali-c55-irq-supend-resume-v4-1-74cbed02e1c4@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTW7CMBBA4atYs84gz0xMfla9R9WFk4zBKiRgl
 6gVyt0RCFFVlbJ9i+9dIWuKmqE1V0g6xxynEVpTFgb6vR93inGA1gBb3tqGajz6Q8TeOYzpjPl
 y0nHApPlyVBTbOVt5tpYICgOnpCF+P/D3j8LAPuavKf08XjPd65PlZo2dCS2q+CClDyEQv31qG
 vWwmdIO7u7ML4ssV6sWI2Hlmk6C67gPwz9Lfi1iWbUECWvfiNTbUivv/1jLstwAaXVFtl0BAAA
 =
X-Change-ID: 20260918-mali-c55-irq-supend-resume-30b507a20011
To: Li Youhong <dayou5941@163.com>, 
 Daniel Scally <dan.scally@ideasonboard.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, 
 Nayden Kanchev <nayden.kanchev@arm.com>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org, 
 Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

The interrupt is currently freed on every runtime suspend and requested
again on runtime resume. Apart from tying interrupt ownership to the
power state rather than to the driver lifetime, this leaves remove to
guess whether an action is installed for the IRQ.

Request the interrupt once during probe and free it during remove.

Disable and synchronize the IRQ before powering the ISP off, and enable
it only after a successful power-on.

Hold a runtime PM reference during probe until the IRQ is installed,
and stop runtime PM and drain the IRQ before unregistering the media
entities during remove.

Fixes: d5f281f3dd29 ("media: mali-c55: Add Mali-C55 ISP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
This is essentially my reply with the "proper fix" for:
https://lore.kernel.org/linux-media/20260903025526.2657105-1-dayou5941@163.com/

Keep the Mali-C55 interrupt requested for the driver's lifetime instead
of changing interrupt ownership along with the runtime power state.
Synchronize and disable the IRQ before power-off, and enable it after
power-on. Hold a PM reference until probe installs the IRQ, and stop
runtime PM and drain the IRQ before removing the media entities.

Tested on the Renesas RZ/V2H board with the other in-flight patches
(DTS changes and the TPG enablement) doing full suspend/resume cycles
with wakeup from RTC and NMI and capturing images before and after
the test.

This patch was authored with the assistance of an LLM.
---
Changes in v4:
- Clarify the probe PM reference and why power-off follows media teardown.
- Link to v3: https://patch.msgid.link/20261123-mali-c55-irq-supend-resume-v3-1-8a933864e7aa@kernel.org

Changes in v3:
- Explain the probe PM reference and drop the threaded IRQ comment.
- Link to v2: https://patch.msgid.link/20261027-mali-c55-irq-supend-resume-v2-1-759b3f5b2cfd@kernel.org

Changes in v2:
- Drop the wakeup-source binding patch and all ISP wakeup handling.
- Drop the patch retaining ISP power for wakeup; keep the IRQ lifetime fix.
- Link to v1: https://patch.msgid.link/20260929-mali-c55-irq-supend-resume-v1-0-e3af34afff12@kernel.org
---
 .../media/platform/arm/mali-c55/mali-c55-core.c    | 45 ++++++++++++----------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-core.c b/drivers/media/platform/arm/mali-c55/mali-c55-core.c
index f28e9f4354ac..5e270d37fbe9 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-core.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-core.c
@@ -675,8 +675,7 @@ static int __maybe_unused mali_c55_runtime_suspend(struct device *dev)
 {
 	struct mali_c55 *mali_c55 = dev_get_drvdata(dev);
 
-	if (irq_has_action(mali_c55->irqnum))
-		free_irq(mali_c55->irqnum, dev);
+	disable_irq(mali_c55->irqnum);
 	__mali_c55_power_off(mali_c55);
 
 	return 0;
@@ -745,20 +744,9 @@ static int __maybe_unused mali_c55_runtime_resume(struct device *dev)
 	if (ret)
 		return ret;
 
-	/*
-	 * The driver needs to transfer large amounts of register settings to
-	 * the ISP each frame, using either a DMA transfer or memcpy. We use a
-	 * threaded IRQ to avoid disabling interrupts the entire time that's
-	 * happening.
-	 */
-	ret = request_threaded_irq(mali_c55->irqnum, NULL, mali_c55_isr,
-				   IRQF_ONESHOT, dev_driver_string(dev), dev);
-	if (ret) {
-		__mali_c55_power_off(mali_c55);
-		dev_err(dev, "failed to request irq\n");
-	}
+	enable_irq(mali_c55->irqnum);
 
-	return ret;
+	return 0;
 }
 
 static const struct dev_pm_ops mali_c55_pm_ops = {
@@ -825,27 +813,41 @@ static int mali_c55_probe(struct platform_device *pdev)
 	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
+
+	/*
+	 * Media registration exposes video nodes before the IRQ is installed.
+	 * Keep the ISP active so runtime PM cannot touch the IRQ yet.
+	 */
+	pm_runtime_get_noresume(dev);
 	pm_runtime_enable(&pdev->dev);
 
 	ret = mali_c55_media_frameworks_init(mali_c55);
 	if (ret)
 		goto err_pm_runtime_disable;
 
-	pm_runtime_idle(&pdev->dev);
-
 	mali_c55->irqnum = platform_get_irq(pdev, 0);
 	if (mali_c55->irqnum < 0) {
 		ret = mali_c55->irqnum;
 		goto err_deinit_media_frameworks;
 	}
 
+	ret = request_threaded_irq(mali_c55->irqnum, NULL, mali_c55_isr,
+				   IRQF_ONESHOT, dev_driver_string(dev), dev);
+	if (ret) {
+		dev_err(dev, "failed to request irq\n");
+		goto err_deinit_media_frameworks;
+	}
+
+	pm_runtime_put_autosuspend(dev);
+
 	return 0;
 
 err_deinit_media_frameworks:
 	mali_c55_media_frameworks_deinit(mali_c55);
 err_pm_runtime_disable:
-	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(dev);
+	pm_runtime_set_suspended(&pdev->dev);
 	kfree(mali_c55->context.registers);
 err_power_off:
 	__mali_c55_power_off(mali_c55);
@@ -859,12 +861,15 @@ static void mali_c55_remove(struct platform_device *pdev)
 {
 	struct mali_c55 *mali_c55 = platform_get_drvdata(pdev);
 
+	pm_runtime_disable(&pdev->dev);
+	free_irq(mali_c55->irqnum, &pdev->dev);
+
+	/* Unregistering an active capture queue can still access the ISP. */
 	mali_c55_media_frameworks_deinit(mali_c55);
-	if (!pm_runtime_suspended(&pdev->dev)) {
+	if (!pm_runtime_status_suspended(&pdev->dev)) {
 		__mali_c55_power_off(mali_c55);
 		pm_runtime_set_suspended(&pdev->dev);
 	}
-	pm_runtime_disable(&pdev->dev);
 	kfree(mali_c55->context.registers);
 	of_reserved_mem_device_release(&pdev->dev);
 }

---
base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
change-id: 20260918-mali-c55-irq-supend-resume-30b507a20011

Best regards,
--  
Linus Walleij <linusw@kernel.org>

