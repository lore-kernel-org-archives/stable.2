Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740664;
	b=ER8nsYPaPOWcj2F7sBF0aeRE16d2z0/1CcHOcyiuJKVWbEH0C3GFgf/uEto4C8G1xPig
	 FgnfYh4FD45uAPDwwONi3T0hatMHtQ/jpm/cDPLirg0WD4dS41/RbgB7vx4pf9VztH5oe
	 lN1MrPom7OnRYVll9Uh+SK8ka2uunibF3PDiSPOb50z88BGW92HHeT4ifvMn+gKINC3or
	 p+UQc2bhJ47WDuLwuSSyYoOxICaV5tcmJGNODB8miJu2uEz9N9vIDrAaD0jR9tHLuVKEm
	 nvGSirlRFrcJtuOED7xLcZ9T8vaQllZLvhJCO0dg58xeredvfDZTWW/+VFS7kTtE3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mV+qL1XswjJBBiW3XsR1K96pYoRAjoXK+lxQdPcp44A=;
	b=k5ZYtd5R/9EJ4ksrU3Qtn7u7cZklM5/tS1o3Ivo8elPr5sOIyMk8CyHJewiubtczIlIy
	 9AYLqBK0pasOCpvl9haE1bRv2AOrTKOxtaEz2bSHuVV9pHdL/2LHQ0Z6pMyGiIJBxPGk9
	 yt0IqiwCsorxWLD97R9X/WhQy4LS4XFMV4SFPRNMD+Lym2aqk/LlKZYZJlJ9vMEQ92Uyf
	 n1NIEgw71KnnuwsGBwIOgzVbAM/nE/jQtrrcZ4BZiQ8OSZGE6ab0LwGklfiACMbp+3kAG
	 30XjbYTRNT/aCsKDivxjIISZHa18XS7HN4ihk8rWUArcntaeCCI3qyAW8DODWTcErkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmRLgIes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13630606A31D;
	Tue,  8 Dec 2026 14:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmRLgIes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F091F00936;
	Tue,  8 Dec 2026 14:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740663;
	bh=mV+qL1XswjJBBiW3XsR1K96pYoRAjoXK+lxQdPcp44A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NmRLgIesfHgUnzn2nN9SP1T0zkfhPDEV5yKAb3o9khyn8Xi6y2+r169h5YXdXzLSd
	 sAuHlfuwrZqAt7ePdHCUBu5ltLrQLvhKvCM27tmWF7f7qVyQLeSfTzwfUpnQARc36X
	 vYLbY6Lxk0zK8Qk7Zcq+eXAfbRiA2PCMhIsxQgzpOMZipzf1N7EgupMb53qWRtlNS4
	 CImtdzWLvbm7bhUFLFbw0HZ6/mdIJXsQeNPKPkf1+MYntQsp3uCKUay1ZGpqEsRCQC
	 u7NIGu8XLuji0O6Sj57tLGPXw7ncni8jwfbmsDPmkyNqilRT2ydXfL/iKlnd146EKl
	 388bZkH7DRFyA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keerthy <j-keerthy@ti.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	"Software, Inc" <source@mvista.com>,
	Jan Kotas <jank@cadence.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/9] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
Date: Tue,  8 Dec 2026 14:36:21 +0000
Message-ID: <20261208143729.732005-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208143729.732005-1-lee@kernel.org>
References: <20261208143729.732005-1-lee@kernel.org>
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
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/gpio/gpio-davinci.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index 15c6420d25c4..60a044f12750 100644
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
-- 
2.56.1.987.g2ec0ab4260-goog

