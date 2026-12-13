Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177854;
	b=4VpiVAZ6DC75m5TymEn/c/Ez95fJQ/iaJlHl7KVFHgBb1Y4wAPfnOpdxh8ZGwItnUERs
	 ln+s5619mtwlNxz6qCaCW5ezZRDPHDgXslIeULPJdfK7S7FvXsTUUhrsGX0eKPRYPSw4C
	 64F+jznuKPfD8qIegvJtjaU1QdSN5TndJH6iNudTS0UkB1xq7lYqtvXhcIdDmO+j9g6pz
	 O+Ii8hLnC3AFZXXomYBnU60Ukf2thSSFuQfywzjcessw0UnzF6KYxz7VVwCOvFzP9NwcO
	 VABDQLYagmJkZHOCcGBxA55+zY6TwPEuWWyfOxHtpG/Dt+/m+oKLPDcYq2aEQP+eoZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gpDsN5Ah1MQ9RjAZ5joeWW499iapfMo/pkOUtcn6dTU=;
	b=CeAdrBu9Tn7nR4E7P/OEFPgpKTfOck/B57NDdsokMPgBiG1vXo22a63A7+3dPFky3s75
	 XoXjJRyp6u9Z/ymC+q2sXIZbrGUQhlH9O7cZBCTOoOJwf09FFoJsgDiUyGGPKKCfjI/HG
	 ysAyzy+WQwwjqjSkZPp8o3otIjLhQEh4U1GXkSo2nJTwOk7EvTRec0YPG1bY47Q6LdDl1
	 azhzBJyPYl2yR+b7qYEC/7PLMakcrpeXvRHYh0XQQ0k8EN8IwHJxkeKGTO27AwVgDYlHF
	 d4p8SXWiqi93FU+lxP/isex1jHiNQi2GjTWzdKZRPPQenA2w4OIOKUPhGKSh2aU54Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+ne1yTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA522606A336;
	Sun, 13 Dec 2026 16:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+ne1yTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6B31F01565;
	Sun, 13 Dec 2026 16:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177854;
	bh=gpDsN5Ah1MQ9RjAZ5joeWW499iapfMo/pkOUtcn6dTU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+ne1yTM55Y1qHUP2M2S1CeMaZFHXG/d8EDLbPh12zYE5zqJmZ21Q8KTjSLuID/AT
	 f8GlIdxlVqNo//upQDl8vo+OBCip3Mqur4z2EvNHhw2NY0Oxsf4NzAX21EQWI7GV0u
	 xs5VluC5IDT5FzDClus9erekfHk9shFljH+nF0jTP+8gJKrOGmNrik22weHnt+3Hu1
	 WxkfPmSC4YLuY2/3Q42jkFWoUcnRmwQNGbdzEzfuyekyxkc+lpj9SvXiH4sWtNDkoG
	 HVAsEat7H1a37xvsdZCWrD5D+owfJ+cmYooUu3fSlKjX+iFE6pY995ycN9KBHM1xq/
	 sDdXniPNDD7fg==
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
Subject: [PATCH v3 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
Date: Sun, 13 Dec 2026 16:01:17 +0000
Message-ID: <20261213160241.3094679-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

v2 => v3:
 - Add a short comment explaining why LOCAL_IRQ_EN_REG is read back
   before synchronize_irq(), as requested by Paul Kocialkowski

 drivers/mailbox/sun6i-msgbox.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 2898e67cff57..46c938212e29 100644
--- a/drivers/mailbox/sun6i-msgbox.c
+++ b/drivers/mailbox/sun6i-msgbox.c
@@ -145,8 +145,17 @@ static void sun6i_msgbox_shutdown(struct mbox_chan *chan)
 		spin_lock(&mbox->lock);
 		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
 		       mbox->regs + LOCAL_IRQ_EN_REG);
+		/*
+		 * Read back to ensure the posted write has reached the
+		 * register before synchronize_irq() waits for in-flight
+		 * handlers.
+		 */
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

