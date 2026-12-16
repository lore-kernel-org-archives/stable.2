Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407966;
	b=qgLqc4Bzg3OO0PkFyGeUM/YH7lUXjQOwFWj48xpujtC7IRy26h6sb1X/fxyB5XVfsX7R
	 W59IUlak3lI51I68yGzbVqfLZpT22k7X5pPdjEP/lH33aseINhvCK5nl1Ll0LKulgyC1W
	 zPVZnRHuG0oRS3x+Y6wVnS7FVyCvsZoCNSDo5oKFmufS2IX18TDDNhnw+3vQwnqZxRqAy
	 hxGGY2oft4G+5T52qqdLr+xEihVgCQwF9yzxgQc/PtO36OsISlM1xD+NyptjH15MhUkbY
	 wUdimhJRdplC2fqvMYJatH2MlPZzK1aK4e8oULrLvk4XfMvRgdhfuxT0rkOJbcJ3kIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407966;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YD9Rk1Ue80XUbWO+AdGr49rGH32hwUqNRHfw3kaYkUk=;
	b=OoeuEMAKehz0hmuXbaxlLlD6Bt8PqcZH3B9LXQxAwfSTyu/7iRC/9SgfA0++RllBumUG
	 dpD7c3z5AnyhTWKULhHDR8yL2QLqWqyA7EA9XZtNUkbVHwzt7B4VXR/z7+8UsQcm5Fw7t
	 OWP/G0bAsy7UqI910LTfAYgvjsVLKfhtFgHHLEbOt1MIvnKUjLZTfzk70Rm0dsTZ8G5FO
	 ZxabVRB8TKW76JPrc8Z+ooJL0OfOh3w+oJvx19iRJn79savudzR/G+pgOjbRwPSFZ8yDY
	 l9kZMnD328tzOa4owpTOyHn+8kpNiq6K/t5pSGoYT8hlKyKsXM/egfA7mB2Q4wmc+Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRXhk2mj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7742606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRXhk2mj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488E91F00936;
	Wed, 16 Dec 2026 07:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407965;
	bh=YD9Rk1Ue80XUbWO+AdGr49rGH32hwUqNRHfw3kaYkUk=;
	h=Subject:To:Cc:From:Date;
	b=lRXhk2mjZ2NTxro35xMwl9bsPYJtwDg7QMOV6oPCNTUK9121ro/R+KMS7NbK5IlsH
	 mO1un/ATT53I5abYQLHFd7B4S8hiijD5OqgDqszqVnz/CovEJqQTOTckBxbyH7MP/3
	 F6NJvo7wj6G17B8Y6h873g3xRs8+DgurJaAzhkzA=
Subject: FAILED: patch "[PATCH] Input: mt6779-keypad - enable keypad clock before programming" failed to apply to 6.1-stable tree
To: lee@kernel.org,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:55:39 +0100
Message-ID: <2026121639-preformed-galore-8733@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 5ceb392b2f932617960eca362c7d1aeceddc4f37
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121639-preformed-galore-8733@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

