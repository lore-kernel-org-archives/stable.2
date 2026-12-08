Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747603;
	b=m1ipcnDbokG2m8tRjDm9hvsHdrlHJ7W3rtZ0KS6S9Y3McpytwApi7JxZQS+yMQoQ+zYp
	 BRMtxzVVZPP91kipydzlmHUA3GbYdsUWoy/0umsUR9/WPtGuWIEJyJU0rSZ1CdgirweFh
	 ZHP+ikzrsRv28hmgvNkisltRzs3yc/C5G4Nup0WqonfwksLL6fygf3ilw3WjcmBNKPCir
	 MNWx4uB6gCf4dUjlpw+uLrk97RXfT7ohy2QhI2jjsxDWCI+C/DVeziJj5nG9Ov3huWP33
	 I2FwjqQ44RkFxgR7UN5Sln8yAK+kK/Kgka1bnMTk+60iNqiCiALEaXRE1mUtuCkm8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fi8cq5BDveX9gDmmbf2LBg/rw9l8d6XPgSTuYa9fy2k=;
	b=zjX6jP45ob56t59gQHIEvvknhEu7Wu4BRJVbDpytjDnYnVe0W3AeNR8AAsUUw2bMoP/T
	 4yxu0RBKfKZ1Ta8CwyaZjDvsK0oo2GGkmMEM/StIiCRPCdlKubRT9jjFtwO+0CbsSXsWA
	 k7aVvdHD5LwENBGG291QZEwywPbmZASc3hsFBwR9I4Si1fykl6Q1O5U8kGRqyni4yWt3a
	 uTJOlqOuZVLbeEk1K2dkV2bxLQoKk0hxvXUm8VXL3oBsJ8IozSlSb9tmmZ8/KYbGSEKhU
	 27yYrItuEB3HsrxUIhtQAZvjfop4eKGDOAD0+zinAKA9vHEt1aBkclHU37K+jMuG5rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLixOOhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABA9606A32D;
	Tue,  8 Dec 2026 16:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLixOOhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE641F0092B;
	Tue,  8 Dec 2026 16:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747603;
	bh=fi8cq5BDveX9gDmmbf2LBg/rw9l8d6XPgSTuYa9fy2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLixOOhTaaZmO18x5jnVs0NmIHozell9jKsQc5bst5XoenASUMVS+Y7+2xuK5YYI4
	 zoOr70adVHGc9t9y71YUQVI98Fc+a62nDHu8o0Ow1PR0hykXFNkFpDWjvPlyMfeElP
	 qLwFfNJdJptnqpRheQZM2HAbB0TgSzwi6ArOrPCm2BaT+4XNFq/8mvxRvgmOJ0rp9s
	 VW08oBdXP28lwZ5qymPqD7tk1/jhp/gWL59J24p9mdeqTiF7e0HijgRQFmae5BPRcm
	 cfoxZMQwRXk7pU9zlMlhT/E36TqKLrt8NbFrshzi7NADrnRtqwpbaV1C1EPcw8FF19
	 EDRlcpIaUfv7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Carlos Munoz <carlos@kenati.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/9] i2c: sh_mobile: Terminate DMA before freeing bounce buffer in sh_mobile_xfer()
Date: Tue,  8 Dec 2026 16:31:46 +0000
Message-ID: <20261208163248.1658285-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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

sh_mobile_xfer() calls i2c_put_dma_safe_msg_buf() before checking
time_left and calling sh_mobile_i2c_cleanup_dma(pd, true).  On timeout
or early NACK (ICSR_TACK), the DMA bounce buffer is freed while the DMA
channel is still active or its callback is running, causing a
use-after-free.  In addition, sh_mobile_i2c_cleanup_dma() reads
pd->dma_direction before dmaengine_terminate_sync() and without
re-checking it afterwards, which can race with
sh_mobile_i2c_dma_callback() to select the wrong channel or double
unmap the buffer.

Select the DMA channel from the immutable message direction flag rather
than mutable pd->dma_direction, terminate and synchronise the channel
on timeout or NACK before calling i2c_put_dma_safe_msg_buf(), and
re-check pd->dma_direction after dmaengine_terminate_sync() to avoid
double unmapping.  Normal completions continue to unmap in
sh_mobile_i2c_dma_callback() before advancing pd->pos and
pd->stop_after_dma without incurring dmaengine_terminate_sync()
overhead.

Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buffer")
Closes: https://sashiko.dev/#/bug/linux-af86edab-c752-40c1-9d09-2abb42f140f3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Call sh_mobile_i2c_cleanup_dma(pd, true) only on timeout or NACK so normal DMA completions avoid dmaengine_terminate_sync() overhead
 - Preserve original sh_mobile_i2c_dma_callback() ordering so DMA unmap finishes before SW_DONE can wake sh_mobile_xfer()

 drivers/i2c/busses/i2c-sh_mobile.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 0d10742a8ec0..cf4552c61df4 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -445,12 +445,17 @@ static irqreturn_t sh_mobile_i2c_isr(int irq, void *dev_id)
 
 static void sh_mobile_i2c_cleanup_dma(struct sh_mobile_i2c_data *pd, bool terminate)
 {
-	struct dma_chan *chan = pd->dma_direction == DMA_FROM_DEVICE
+	struct dma_chan *chan = (pd->msg->flags & I2C_M_RD)
 				? pd->dma_rx : pd->dma_tx;
 
 	/* only allowed from thread context! */
-	if (terminate)
+	if (terminate) {
+		if (IS_ERR_OR_NULL(chan))
+			return;
 		dmaengine_terminate_sync(chan);
+		if (pd->dma_direction == DMA_NONE)
+			return;
+	}
 
 	dma_unmap_single(chan->device->dev, sg_dma_address(&pd->sg),
 			 pd->msg->len, pd->dma_direction);
@@ -682,15 +687,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data *pd,
 					pd->sr & (ICSR_TACK | SW_DONE),
 					pd->adap.timeout);
 
+			if (pd->dma_buf && (!time_left || (pd->sr & ICSR_TACK)))
+				sh_mobile_i2c_cleanup_dma(pd, true);
+
 			/* 'stop_after_dma' tells if DMA xfer was complete */
 			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
 						 pd->stop_after_dma);
 		}
 
 		if (!time_left) {
-			if (pd->dma_direction != DMA_NONE)
-				sh_mobile_i2c_cleanup_dma(pd, true);
-
 			err = -ETIMEDOUT;
 			break;
 		}
-- 
2.56.1.987.g2ec0ab4260-goog

