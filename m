Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708280;
	b=vEEXSrGmIv+tYJvHeK+gkaIGJ2pdTQi2qif8CTVP1TSOXjcE5S58CtQFCKYKwG3Q7dzw
	 RyUXTZduvtP569EfBjOzERdwqNzdF8IfmjY7LwL18JV5ExZvfQBuzt/1R4mVjpj3znBom
	 hwcTEsMz4TZkjKVSEpFE7YIk66yVr4LLjSPhA1jVO+ozEfgBfs9vEI66m87ID6jExUzkc
	 7zjx3hRaGvBHKY22bW3GeHkkl7LUp3aiqJ9cdUjc5mtQhRJwzV+2E8dhV+pRUzY8BA5bN
	 D9JyYpMkdriuZ+vpiMISBMxt9xax4wZba5ysY4cv7BdxB5ZeExmPepUyN0SKXb6JR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UsmafQyXeGQEzvYHdc3mYJKo8G1UPHmINrIDxx0fznI=;
	b=WR5wDknmkZSYZG3TpmsdOojPdhEzanvsQJiQNbWjKVMqONjgNVDvBsA8eOdH41mgh3N/
	 0oS4GezIFA6nojG4M2FqRv7xstnZarUNxFcL0r43jESzbdeRJlzfh6U/I4a1nRF+Ys0oy
	 IgJ+IyYTp4ZNH3kiNtrnVsSN+cwljOaObDhXqrjIIgie032h2BUJYGiWcviCvzHYLsOxh
	 ATSSjQ+cWlJvhhuosPwaXVIuvjyB04UoUENcJBLRF7DYRku81NrjiQpIDQIIW+eIJ+xzY
	 O5Xun5HtzjCG3lJbduVPDpZhXleyyO7WaepoGtjtpetL+Rldg3mgfXIrA10/TBIb5pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVKghyDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0D5606A680
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVKghyDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C9371F000DD;
	Sat, 19 Dec 2026 19:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708279;
	bh=UsmafQyXeGQEzvYHdc3mYJKo8G1UPHmINrIDxx0fznI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JVKghyDkwNrT27ufZ0a6rFTN1v03EIyBy+7yqNjC3OCZE6sgnD4S6IIVRqnJWIFdb
	 ahnNgGp+5yWc+mprI/2IGGHOlWiJMaZGek2vEbPvZwi7NYEF8Vz3WKwJBe6br4T5lN
	 4XBo8gOzrisbfgkC0ag9M8Vs3/4qO4saP4DPFhjqaksg6uI3YN59OykacnOvhPq/Lu
	 pKRwI/rbYoOJW57sH98agWqBT8VTadbgD61Egyf4YBa+0DxvEpzqY7sMUbO1oChp8T
	 OKSRyrwMt2mWa7AhRCNqBO2nqrD3BKrngO5bK3ihE6+fAB0f0ZdR68W1Ie5caaph6p
	 FWAVwlhP5k0MA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()
Date: Sat, 19 Dec 2026 14:24:38 -0500
Message-ID: <20261219192419.1564965-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121939-bouncy-uncommon-999a@gregkh>
References: <2026121939-bouncy-uncommon-999a@gregkh>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 05a86b7a2153f94da495e48f5c57fa67c8a0039a ]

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
[ sashal: Adjusted context to preserve the existing ngpio assignment from pdata->ngpio. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-davinci.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index d640506f3d943..5d152c9cdc7d0 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -44,7 +44,9 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
+static unsigned int offset_array[MAX_REGS_BANKS] = {
+	0x10, 0x38, 0x60, 0x88, 0xb0,
+};
 
 struct davinci_gpio_irq_data {
 	void __iomem			*regs;
@@ -214,6 +216,8 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 		dev_err(dev, "How many GPIOs?\n");
 		return -EINVAL;
 	}
+	if (ngpio > MAX_REGS_BANKS * 32)
+		return dev_err_probe(dev, -EINVAL, "Too many GPIOs\n");
 
 	/*
 	 * If there are unbanked interrupts then the number of
-- 
2.53.0

