Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407968;
	b=gf59O33hPFPfJXAgLEyn0LaFSup6Qb/yHZ2vg3W6Dss9Tgs8knCcNSzcWkF5PS9fe3M7
	 bf29/RwjQomDhzCigZS+iyzwK8SzH8fDufXcG0xfZ/2bLOhTPqJ8TkBTTNoEhHef4AQvM
	 bohmn0SuYi1Lhy5tOgGb5v+D/KO2VPvYD6DPMlt2oDwLoCx8KlVQ9wHlgUFRiTEsPFjIw
	 31pJo4b9+j+v0XMsX8BuZELLphWsgchGnCQ/O6VKi2D7qo7B4f/Xr6BhF8leTnvuk7ueL
	 QJerQQ4//86Rf8oRfNaNI4LTC4pwlkDrbRH70fTqMmRemp/EJDtzoY8fjkB6Wbjct4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407968;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JaQepIzNkKYzHnzQMN4QP32kQad+9rXMiHSBy1wmvrw=;
	b=G/XFZZ85frIFjVR6IG/KvgWsIBQx38wk3vT8kqwiUFy9+hU4yYNh4x3OTJfvW8WFEmRD
	 iXWDjEV66oGIypsIYkMtYhdKBo9cCuV3cVW5dCFt2aLFOZ3P3Y23cBqmBYmLUb8aod5uq
	 fZpHWqvj7s/nR9z47nbV/aicW6dsv+RdXQUdcKA4EGfvuodzAczglvXxdYZ2gUTbWWNGx
	 5CmpkEPE0oRlXeNGS7wQvS2fh5wNm9wkUu+kFzkyxotJDrZMyokQdiX2ydbr48pDhbNMG
	 OArkBPVASDCMmlwrjaV2BgAIqhvouU5wKHIXdGC9+DypwUzGP54iSiZN/ghsJIlvNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rpSlHd4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C89606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rpSlHd4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241D81F00936;
	Wed, 16 Dec 2026 07:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407968;
	bh=JaQepIzNkKYzHnzQMN4QP32kQad+9rXMiHSBy1wmvrw=;
	h=Subject:To:Cc:From:Date;
	b=rpSlHd4dSmOq1KdDRzJwiBIwvJd7wOV8gOOYqibf9mp2C0aJAocFjzm+nH62lVKHp
	 igPka4w6AoZBIZg1yj3PGxE65MQrGOCbLJXBa8VsAcKP0u0mkVc9aUGzQsooA+PIm5
	 AW2hVPC3Xs7iT1GSgz8VqVFqCH28prGMMH0Y/a2M=
Subject: FAILED: patch "[PATCH] Input: mt6779-keypad - enable keypad clock before programming" failed to apply to 6.6-stable tree
To: lee@kernel.org,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:55:39 +0100
Message-ID: <2026121639-drainer-partition-1976@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 5ceb392b2f932617960eca362c7d1aeceddc4f37
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121639-drainer-partition-1976@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5ceb392b2f932617960eca362c7d1aeceddc4f37 Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Mon, 23 Nov 2026 18:31:14 +0000
Subject: [PATCH] Input: mt6779-keypad - enable keypad clock before programming
 registers

mt6779_keypad_pdrv_probe() writes the debounce and matrix selection
registers over MMIO before acquiring and enabling the "kpd" clock via
devm_clk_get_enabled().

When the keypad clock is gated off at boot or its clock provider defers
probe, accessing unclocked keypad MMIO registers can trigger a bus abort
or silently drop the configuration writes.

Acquire and enable the "kpd" clock before accessing the keypad
registers.

Fixes: f28af984e771 ("Input: mt6779-keypad - add MediaTek keypad driver")
Closes: https://sashiko.dev/#/bug/linux-fc15622a-407a-48b2-88db-195cdb311dbf
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-9-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

diff --git a/drivers/input/keyboard/mt6779-keypad.c b/drivers/input/keyboard/mt6779-keypad.c
index e5eb025c5e99..c678ecb0467c 100644
--- a/drivers/input/keyboard/mt6779-keypad.c
+++ b/drivers/input/keyboard/mt6779-keypad.c
@@ -195,6 +195,10 @@ static int mt6779_keypad_pdrv_probe(struct platform_device *pdev)
 
 	input_set_capability(keypad->input_dev, EV_MSC, MSC_SCAN);
 
+	keypad->clk = devm_clk_get_enabled(&pdev->dev, "kpd");
+	if (IS_ERR(keypad->clk))
+		return PTR_ERR(keypad->clk);
+
 	regmap_write(keypad->regmap, MTK_KPD_DEBOUNCE,
 		     (debounce * (1 << 5)) & MTK_KPD_DEBOUNCE_MASK);
 
@@ -208,10 +212,6 @@ static int mt6779_keypad_pdrv_probe(struct platform_device *pdev)
 	regmap_update_bits(keypad->regmap, MTK_KPD_SEL, MTK_KPD_SEL_COL,
 			   MTK_KPD_SEL_COLMASK(keypad->n_cols));
 
-	keypad->clk = devm_clk_get_enabled(&pdev->dev, "kpd");
-	if (IS_ERR(keypad->clk))
-		return PTR_ERR(keypad->clk);
-
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;

