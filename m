Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912505;
	b=GkKzQkcgwG21gEbnDXJ/4zBZ5IXPbBdUyHL3DMqA0+fUClLTl3vB4JVoKbZP29bbyov6
	 tjVOVkfEQfR2uQbpqC59/rFSjMrOZ4lfRraoQCQFAt1s0+SvUEdiSwohbBp8CRl3RjBbB
	 wF20Mg+R/65S7TH0HOgqCXh2sImfMGrp/KjhNfDz4yPeyWva41vy2HqgwhIRBuLd4jsS7
	 xUv+sakMeYkSbemfTim6sAHNIrprIgte64DccSetIFk12FuHm2YhzrnW4QaqkXpJY/c+L
	 rDhYrYXQPoFEYWIHLYqVs9op6xIHfWyiGDbGyXVX/kN/n0A9a2G9E5p1H4nlN1+eBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Dpkwjk+PzU8HXlj3It9cOMu8mH1ZS7pfwOKKKLAwXSI=;
	b=wlJF220h+UqD86bxlt7wbsTF6ZpxTFOdP1QpbY3376nnaVuIionLoLmJwlicLkI+OHUN
	 ZFa5ENnLrEi9CRz6ERjp+GaJrLBP4DZ8SiLgQFo+OJjOnSg9RynDy1fqAL3/UrYSYAGo+
	 +cJRuHHAC7OZavah5YweKuOOWGkA7C4cSPLMuMiyToxvHjMVwaAWtIHbrIMM1D2YNN4v0
	 ZkhDh/Ppi9O7POvY5OEKOrIveFCO7MRM9QyJJEjfSWP1JRUpTT8kABHNzcs5Gg5nSnKRJ
	 ELTWrLbdHFGwq5a0opG2Uioietyywvd9lySh9Y1FeL7eR/qxPH7L/cRO1MTr5beJ1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRE3Jjpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E88B606A6B4;
	Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRE3Jjpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11121F00936;
	Thu, 10 Dec 2026 14:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912505;
	bh=Dpkwjk+PzU8HXlj3It9cOMu8mH1ZS7pfwOKKKLAwXSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XRE3JjpvdYGvPfmKbGHWBSWDzxnSPSKDrnjddWVbOUTeN80HIl4nZrQsSh1FaJeHf
	 2NxFlHJ7wRG6TL6n0CeSIIxPzv8jmlWnysp2W+MC8qqdvtRvyOsNS2dUMnUmjDuQoF
	 eqUNJoHSYeJaLI82EQqOHyfifvk03SmzdF+z4rF9EZscF+9/VrCgadKjHD05+Erg7G
	 i4w9yr6RPq3H2LHl09NdUsH2nh3oXD9nLmZ8oKVPRXPxTM4bqinoTUKwFGzFBZcTM5
	 TMz3A46ufjVnSWn8aPVCwMUoyTw8pWEdYArw4MTujgrH4baR6Sv+JfeUcuD1Cyrzgw
	 uD9vbIXkFLE0Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: stable@vger.kernel.org
Subject: [PATCH v2 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
Date: Thu, 10 Dec 2026 14:20:29 +0000
Message-ID: <20261210142101.2525555-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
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

sun6i_msgbox_shutdown() disables the channel receive interrupt and
immediately flushes the receive FIFO and returns to mbox_free_channel()
without waiting for an already-executing sun6i_msgbox_irq() on another
CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
the FIFO, and the ISR can invoke mbox_chan_received_data() after the
client is torn down.

Read back LOCAL_IRQ_EN_REG to flush the posted write and call
synchronize_irq(mbox->irq) after disabling the channel receive
interrupt and before flushing the FIFO.

Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd2f9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Read back LOCAL_IRQ_EN_REG after masking interrupts to flush the posted
   MMIO write before calling synchronize_irq()
 - Drop Chen-Yu Tsai's v1 Reviewed-by tag following the code change
 drivers/mailbox/sun6i-msgbox.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 4c5669035420..3d88b779d59f 100644
--- a/drivers/mailbox/sun6i-msgbox.c
+++ b/drivers/mailbox/sun6i-msgbox.c
@@ -146,8 +146,12 @@ static void sun6i_msgbox_shutdown(struct mbox_chan *chan)
 		spin_lock(&mbox->lock);
 		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
 		       mbox->regs + LOCAL_IRQ_EN_REG);
+		readl(mbox->regs + LOCAL_IRQ_EN_REG);
 		spin_unlock(&mbox->lock);
 
+		/* Wait for any in-flight ISR to finish before flushing. */
+		synchronize_irq(mbox->irq);
+
 		/* Attempt to flush the FIFO until the IRQ is cleared. */
 		do {
 			while (sun6i_msgbox_peek_data(chan))
-- 
2.56.1.987.g2ec0ab4260-goog

