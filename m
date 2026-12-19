Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687478;
	b=TS1cc+ZFhiX5+kWNWN6Hr9DUdq0Di/KXjizbRNwHjZ/064IdQ+sIo61dP+LvxgQfiCX2
	 1H0DUoPSo0DwwEEuWXabNdm/Q9vXZ8u500isnJPNYoKL2/JN+XIPnzB/z+Spo6eL1kRnj
	 QxD4uC3YN9nKAiPhywQPpttKi4YVjlkvgaT/FG2w4xNMeICQukbuUdEiPYcRJGuyes6Ny
	 JfkqeIzVrJmKH0Rj18HJIGtyZVgJXyPKVTwiWKjD4RXoB0HKqEdaAVgkq2dO+mSHT0pLV
	 kevEKR0DQ3vSE0oKUkGhq+qhhpvvCwY9qrvcCBe0954PXcG/Q2nsfeKUHzoiwXmxo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687478;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sY3sMIdZj/avGiDu7UqnqjEVX+vdiktCHrW3w3OIpRM=;
	b=ld6X4HfG4tC24QIeK5F51s98uuQyP2u84cE+C6SCCGp6YZETlpdelVpKXcT+2K5yTlwm
	 3H3/2ZfHNgei4Wqbso//HNArscCcq2gD3RjYjkqlMOj3NnhThkigWUe3x236IDeId82NB
	 aIlbGyCdGAj6erJbE2I+BSgyFcyMyTSoWjUtd006Vo+iFYDL1O5taXS2dMW7yrXEu/AMJ
	 8TbnGywxVU9fB1cjQPZ0PhmaWyUi51QAlwdzT3bY2AmzVQH2eSLXuvf8vC+YP5OIRw2vX
	 l8WjhTBJY0294+UCp7edrOQ7RkUpH4jOuAGwUZpePHfWooESzLtTimFKES0xo8bFcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dYhDv6TU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BA6606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dYhDv6TU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44871F000D9;
	Sat, 19 Dec 2026 13:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797687478;
	bh=sY3sMIdZj/avGiDu7UqnqjEVX+vdiktCHrW3w3OIpRM=;
	h=Subject:To:Cc:From:Date;
	b=dYhDv6TUfjDRfHED97jhcSeo2iida3M8m17bd5Qu6w9lJBPxhiPLlEeFlG6V7TK6b
	 16TQrx2k8ovsSvU4yPJOqt3wQYLTI4VkiTgZY9bT1CtEbcVRgd1kLuunsWJ8G9vIQn
	 Wj9RYixxJdotVYNb2TripqPqyzA01Uf+0ek6wRTg=
Subject: FAILED: patch "[PATCH] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in" failed to apply to 6.6-stable tree
To: lee@kernel.org,bartosz.golaszewski@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:32:39 +0100
Message-ID: <2026121939-bouncy-uncommon-999a@gregkh>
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
git cherry-pick -x 05a86b7a2153f94da495e48f5c57fa67c8a0039a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121939-bouncy-uncommon-999a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

