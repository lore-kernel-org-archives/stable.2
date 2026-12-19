Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687486;
	b=STOAJ9paJyw6NFWKqR6BKYd0SVPADItbARR1va4xjpP2o+9SHM/2GM9MEnwhx9UqPjTY
	 aSPXEuRVRH4nI1o7wZZisXUGvkRa0rv2L9xxCuOgy3M+Duz/aKh7SoAHsHqH738oS1gwx
	 BqzWFOcj3F1xUrJ1MFyMGFmiLvazzQXjPv9zNuesUTr9Tb1mis2+FD3jQQ09vKlGwkdNZ
	 TdwE5rMgC+okxiM+K4i9PpUNa4sNtENwUXUW4nZOYzOHPeaSw/zpS4CqeqqI+f9WJtyOL
	 F6CJMgh1Rf91t2W2DrPp606AnJjZcGMXEQdn9B0IxMtEq06xezEHEna3On2p1Gkkmbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687486;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E3Pc6zil4w/yALM1E4Cvie7n6b2Qed86MrDULtSfBPc=;
	b=rOuTtzcH96coclwfsKxYNNfTj0C3uLn8j86IRhFneBy4QnTtYjXw87ZfvxCl0RvTUtkO
	 4ywhNDHz8GN3WaAE5dNpFVOaPG4wObM3z/VcYCVBFGPhg3bUoG0EkJ4XYAd8ukg+WD9RI
	 4dN7sPwcY8VDgZ6NEXhAfEiKvbWCcVOMrBwK/byHiJzRNUpAMmGwlxAH3vmGYGOCarZ/o
	 D3vE6b/kvN4DRtMrO7nZcmxsSyGTVDgnFb8k/c8u2F9I4bg8M8jMwBbikLD7EWAZ/WOH1
	 RJnmzudmARbdTAsHa/YB31LVjhgszP+HmQvP2U5b4Q8KVPdPRJlPZYFD4flOG1X8IvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YX+aq1rI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BA3606A33C
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YX+aq1rI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2B11F000DC;
	Sat, 19 Dec 2026 13:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797687486;
	bh=E3Pc6zil4w/yALM1E4Cvie7n6b2Qed86MrDULtSfBPc=;
	h=Subject:To:Cc:From:Date;
	b=YX+aq1rI95xLHTIpVP0Rf7h8m+TgAQ1qbLOlIwSupNQnUhvWhnxivc6KKTw6OVvAZ
	 6Dmljos/9Fh3BdpydMxCZp4420zaxxrXSodL8srlYCcpQrFCJf+g0+nWM2193kVEeZ
	 L2S3jC1XKqm68hHhsjUg4Lj6yB6yNLddTlNdPoTY=
Subject: FAILED: patch "[PATCH] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in" failed to apply to 6.1-stable tree
To: lee@kernel.org,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:32:40 +0100
Message-ID: <2026121939-boxlike-doorframe-ad4a@gregkh>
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
git cherry-pick -x 05a86b7a2153f94da495e48f5c57fa67c8a0039a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121939-boxlike-doorframe-ad4a@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 05a86b7a2153f94da495e48f5c57fa67c8a0039a Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Sun, 13 Dec 2026 16:40:28 +0000
Subject: [PATCH] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in
 davinci_gpio_probe()

davinci_gpio_probe() validates nirq against MAX_INT_PER_BANK (32) but
never bounds ngpio against MAX_REGS_BANKS (5, supporting at most 160
GPIOs).  A larger ti,ngpio value causes out-of-bounds reads past
offset_array[] and out-of-bounds writes past chips->regs[] and
chips->context[].

Reject ngpio values greater than MAX_REGS_BANKS * 32 with -EINVAL and
size offset_array with MAX_REGS_BANKS.

Fixes: 8f7cf8c65746 ("gpio: davinci: Remove gpio2regs function")
Closes: https://sashiko.dev/#/bug/linux-59cf1b6f-2241-467c-a82a-93a3d1bf5d16
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-2-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index 5f24367ad9af..f1f2b8f75761 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -43,7 +43,9 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
+static unsigned int offset_array[MAX_REGS_BANKS] = {
+	0x10, 0x38, 0x60, 0x88, 0xb0,
+};
 
 struct davinci_gpio_irq_data {
 	void __iomem			*regs;
@@ -179,6 +181,8 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "Failed to get the number of GPIOs\n");
 	if (ngpio == 0)
 		return dev_err_probe(dev, -EINVAL, "How many GPIOs?\n");
+	if (ngpio > MAX_REGS_BANKS * 32)
+		return dev_err_probe(dev, -EINVAL, "Too many GPIOs\n");
 
 	/*
 	 * If there are unbanked interrupts then the number of

