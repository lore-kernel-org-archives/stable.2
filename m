Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385201;
	b=Ev9ERh9VnNHcMDGI5+nEnHsV1Fl6fpYV43M0UsooelcogZmPOpnANGg8Pb4vs2Klgyis
	 rpJFHj5BXz3Logej+goOIQfDMBcordirZEu8F8x1hb4tYFN2S9BhzUTubFXZF0Q/idq7b
	 DfgahU3vAq6reuX1GrsJT0nvul23I8uTnFAbqShMlQgcO3Yas6noT3R1WPbVOxrteATTL
	 MMSmU3WR8QiNjMk0UvX5EQRhMDXOjrUNSKAVYdDGjheOmvzVGclJFOiyxPueF91zWfzaF
	 VkkHUIACBjCqCynNYMX7dIPQlwjpbcvvbMdq+OqJ2kO6/cquCYrocOXeBXH/ODO9vYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NRpf6eH1ByBalBy6u95aMWzy0DStTj6HbmG/VDjhU9M=;
	b=Gabd1W+4U75azxSfY3iLB1JMDC/P/s1wFmJh8e6YcNM8pse9u5ola3S3mm6HGkiAVx5h
	 UOa1wPY4oGEsAUXYNtcXQgRovhWMtHnDtzgmgbRtVb/6+GV82KZeI+08v8o11vE7THwar
	 THBP2z8nrSPaiLeLTx7UD8ej3434f5AplTvJEIQzqL+bU0ey9P97Co6A1VakD4FwXiuoE
	 0wvpAnxGPrItwcLOmQ7/viICWpCBYDxmuymeZr6TJLI/wnVJqcM6N1sWh+/xcq9VBi39o
	 C3WpJgzyPxpQnMtLMofeonn0gTmZIpYWmN/Wh56LFWhXtayqn6P7EonGvsSZ/nPlQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHZPt0c2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562CA606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHZPt0c2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89361F01562;
	Wed, 16 Dec 2026 01:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385201;
	bh=NRpf6eH1ByBalBy6u95aMWzy0DStTj6HbmG/VDjhU9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kHZPt0c25ic4yVyLJsz7siPfN8B9ujohuycBuG8ApcUftRS0vaJ0PKj5jgGfGCz6K
	 jLvA0abKw59lb303pgnLN8+jWN+6LOJjHmL+QHtEpELVqs2UsCGuBmrpn2kZSR6fpD
	 3LNIpM+BmfJ0jcnULviZOhVLMUuFb2CdWQVsdwqllM9lp6vZzuwcHse1ule6dxlG5I
	 gwCQLnT+pV5v1NsqclYS2PZKPdD/Hep5CFFpohHPE52E9Ws/6Ei3FXS7PSoVcM5yG6
	 iJIVBMrOtUn+3wdmE+0/i1ismXzRu83CgmqpuF7LOhkNvYJqpaJ0Pg6vMi4JvtOmZ/
	 5xBz73Ax0NUXg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Somesh Dey <somesh.dey@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] spi: geni-qcom: Fix sub-byte transfer packing and length calculation
Date: Tue, 15 Dec 2026 20:39:59 -0500
Message-ID: <20261216013943.1412294-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121516-ancient-landline-ef0e@gregkh>
References: <2026121516-ancient-landline-ef0e@gregkh>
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

From: Somesh Dey <somesh.dey@oss.qualcomm.com>

[ Upstream commit 5bb070e3f968b58901b5899b6a8970042ecf2882 ]

On iq-9075-evk, short four-bit SPI loopback transfers can time out
immediately after boot. The failure is reproduced with spidev_test:

  ./spidev_test -D /dev/spidev0.0 -s 2500000 -b 4 -l -I 10 -v

The test reports "can't send spi message: Connection timed out", with
the following kernel messages:

  [  732.730335] spidev spi0.0: SPI transfer timed out
  [  732.735216] geni_spi 880000.spi: Can't set CS when prev xfer running
  [  732.742882] spi_master spi0: failed to transfer one message from queue
  [  732.749619] spi_master spi0: noqueue transfer failed

At BPW 4, the driver requests eight protocol words per 32-bit FIFO
entry. The GENI helper needs one packing vector per sub-byte word
but only supports four vectors, so it returns without programming
the packing registers. This leaves the transfer dependent on the
previous packing configuration.

The driver also assumes that a buffer byte contains two four-bit
words. Linux SPI buffers store each sub-byte word in a separate byte,
so the programmed transfer length can exceed the available data.

Use byte-sized packing slots for sub-byte transfers and derive word
counts from spi_bpw_to_bytes(). Share the packing count across hardware
configuration, FIFO accounting and DMA selection. Account for storage
padding in the last received word, and drain leftover FIFO entries
without relying on a cached word width.

Fixes: 561de45f72bd ("spi: spi-geni-qcom: Add SPI driver support for GENI based QUP")
Cc: stable@vger.kernel.org
Signed-off-by: Somesh Dey <somesh.dey@oss.qualcomm.com>
Link: https://patch.msgid.link/20261118-spi-bpw-fix-v1-1-e475586ca8e8@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Replaced the missing spi_bpw_to_bytes() helper with an equivalent local macro. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-geni-qcom.c | 73 ++++++++++++++++---------------------
 1 file changed, 32 insertions(+), 41 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 61c50adac0435..eb166151c31d2 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -41,6 +41,17 @@
 #define WORD_LEN_MSK		GENMASK(9, 0)
 #define MIN_WORD_LEN		4
 
+#define GENI_SPI_BYTES_PER_WORD(bpw)	roundup_pow_of_two(BITS_TO_BYTES(bpw))
+
+/* Each sub-byte SPI word occupies a separate byte in memory. */
+#define GENI_SPI_WORDS_PER_FIFO(mas, bpw)				\
+({									\
+	unsigned int __width = (mas)->fifo_width_bits;			\
+	unsigned int __bits = max_t(unsigned int, bpw, BITS_PER_BYTE);	\
+									\
+	__width % __bits ? 1 : __width / __bits;			\
+})
+
 #define SE_SPI_TX_TRANS_LEN	0x26c
 #define SE_SPI_RX_TRANS_LEN	0x270
 #define TRANS_LEN_MSK		GENMASK(23, 0)
@@ -270,19 +281,11 @@ static void spi_geni_set_cs(struct spi_device *slv, bool set_flag)
 static void spi_setup_word_len(struct spi_geni_master *mas, u16 mode,
 					unsigned int bits_per_word)
 {
-	unsigned int pack_words;
+	unsigned int pack_words = GENI_SPI_WORDS_PER_FIFO(mas, bits_per_word);
 	bool msb_first = (mode & SPI_LSB_FIRST) ? false : true;
 	struct geni_se *se = &mas->se;
 	u32 word_len;
 
-	/*
-	 * If bits_per_word isn't a byte aligned value, set the packing to be
-	 * 1 SPI word per FIFO word.
-	 */
-	if (!(mas->fifo_width_bits % bits_per_word))
-		pack_words = mas->fifo_width_bits / bits_per_word;
-	else
-		pack_words = 1;
 	geni_se_config_packing(&mas->se, bits_per_word, pack_words, msb_first,
 								true, true);
 	word_len = (bits_per_word - MIN_WORD_LEN) & WORD_LEN_MSK;
@@ -413,13 +416,7 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
 		peripheral.rx_len = 0;
 	} else if (xfer->rx_buf) {
 		peripheral.cmd = SPI_RX;
-		if (!(mas->cur_bits_per_word % MIN_WORD_LEN)) {
-			peripheral.rx_len = ((xfer->len << 3) / mas->cur_bits_per_word);
-		} else {
-			int bytes_per_word = (mas->cur_bits_per_word / BITS_PER_BYTE) + 1;
-
-			peripheral.rx_len = (xfer->len / bytes_per_word);
-		}
+		peripheral.rx_len = xfer->len / GENI_SPI_BYTES_PER_WORD(xfer->bits_per_word);
 	}
 
 	peripheral.loopback_en = !!(spi_slv->mode & SPI_LOOP);
@@ -630,16 +627,8 @@ static int spi_geni_init(struct spi_geni_master *mas)
 
 static unsigned int geni_byte_per_fifo_word(struct spi_geni_master *mas)
 {
-	/*
-	 * Calculate how many bytes we'll put in each FIFO word.  If the
-	 * transfer words don't pack cleanly into a FIFO word we'll just put
-	 * one transfer word in each FIFO word.  If they do pack we'll pack 'em.
-	 */
-	if (mas->fifo_width_bits % mas->cur_bits_per_word)
-		return roundup_pow_of_two(DIV_ROUND_UP(mas->cur_bits_per_word,
-						       BITS_PER_BYTE));
-
-	return mas->fifo_width_bits / BITS_PER_BYTE;
+	return GENI_SPI_WORDS_PER_FIFO(mas, mas->cur_bits_per_word) *
+		GENI_SPI_BYTES_PER_WORD(mas->cur_bits_per_word);
 }
 
 static bool geni_spi_handle_tx(struct spi_geni_master *mas)
@@ -647,7 +636,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 	struct geni_se *se = &mas->se;
 	unsigned int max_bytes;
 	const u8 *tx_buf;
-	unsigned int bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
+	unsigned int bytes_per_fifo_word;
 	unsigned int i = 0;
 
 	/* Stop the watermark IRQ if nothing to send */
@@ -656,6 +645,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 		return false;
 	}
 
+	bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
 	max_bytes = (mas->tx_fifo_depth - mas->tx_wm) * bytes_per_fifo_word;
 	if (mas->tx_rem_bytes < max_bytes)
 		max_bytes = mas->tx_rem_bytes;
@@ -687,25 +677,30 @@ static void geni_spi_handle_rx(struct spi_geni_master *mas)
 	unsigned int rx_bytes;
 	unsigned int rx_last_byte_valid;
 	u8 *rx_buf;
-	unsigned int bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
+	unsigned int bytes_per_fifo_word;
 	unsigned int i = 0;
 
 	rx_fifo_status = readl(se->base + SE_GENI_RX_FIFO_STATUS);
+
+	/* Clear out the FIFO and bail if nowhere to put it. */
+	if (!mas->cur_xfer || !mas->cur_xfer->rx_buf) {
+		for (i = 0; i < (rx_fifo_status & RX_FIFO_WC_MSK); i++)
+			readl(se->base + SE_GENI_RX_FIFOn);
+		return;
+	}
+
+	bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
 	rx_bytes = (rx_fifo_status & RX_FIFO_WC_MSK) * bytes_per_fifo_word;
 	if (rx_fifo_status & RX_LAST) {
 		rx_last_byte_valid = rx_fifo_status & RX_LAST_BYTE_VALID_MSK;
 		rx_last_byte_valid >>= RX_LAST_BYTE_VALID_SHFT;
-		if (rx_last_byte_valid && rx_last_byte_valid < 4)
+		/* Include the padding in the last in-memory SPI word. */
+		rx_last_byte_valid = round_up(rx_last_byte_valid,
+					      GENI_SPI_BYTES_PER_WORD(mas->cur_bits_per_word));
+		if (rx_last_byte_valid && rx_last_byte_valid < bytes_per_fifo_word)
 			rx_bytes -= bytes_per_fifo_word - rx_last_byte_valid;
 	}
 
-	/* Clear out the FIFO and bail if nowhere to put it */
-	if (!mas->cur_xfer) {
-		for (i = 0; i < DIV_ROUND_UP(rx_bytes, bytes_per_fifo_word); i++)
-			readl(se->base + SE_GENI_RX_FIFOn);
-		return;
-	}
-
 	if (mas->rx_rem_bytes < rx_bytes)
 		rx_bytes = mas->rx_rem_bytes;
 
@@ -761,11 +756,7 @@ static void setup_fifo_xfer(struct spi_transfer *xfer,
 	mas->tx_rem_bytes = 0;
 	mas->rx_rem_bytes = 0;
 
-	if (!(mas->cur_bits_per_word % MIN_WORD_LEN))
-		len = xfer->len * BITS_PER_BYTE / mas->cur_bits_per_word;
-	else
-		len = xfer->len / (mas->cur_bits_per_word / BITS_PER_BYTE + 1);
-	len &= TRANS_LEN_MSK;
+	len = (xfer->len / GENI_SPI_BYTES_PER_WORD(xfer->bits_per_word)) & TRANS_LEN_MSK;
 
 	mas->cur_xfer = xfer;
 	if (xfer->tx_buf) {
-- 
2.53.0

