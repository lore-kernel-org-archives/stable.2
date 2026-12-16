Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384806;
	b=j3k/osb2vrwfN6xWd7BY9tW6HKIxtNuY0faIqHJGp1n/TKk+cgJh8OTf3tMoskVCGU1i
	 8kJz8Z+4oO+NplO6x31d7PLWXmBzSyF1W5M8jHZ0MPWujpMu52pdeQhCGAY4wlcQTfwXK
	 NLZIkxOl0zTApBp89jADqG7HaW7oG9KI8aqyCpox9XK5dJzR8ubWkWqhqnBt+DLNY4TBT
	 H6nN5HTGvCMxP16RnvqETiCE2FBu2OP4tuuhNmRnC++Y1KMMyr78wMd5vtUCIlhE9lt4G
	 YH680c0/dcOc3EgLv2lxuWG4MYaa/860ex9J4nZfBW/2e4nPckS9AUtj9nPugNkBm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+6Xb75HV6f6D32zYXvYUDyZdUyi6IKA230/FoIxRewM=;
	b=o5KMDHhh02I0I0z1cmWxKfFAtTYcNY1tYpyGgMeBZ6FstWlNzbrdu9EXWaNt/leaQmrP
	 w4cIa8UlmvWC7XGvzCMsbZN8BqutjQyiVmWbxhxDJv9JWcIoV94jM6YIcc0pwsCzRJTrg
	 D6gO5V1IJdt+CFKLrMoKpfUgZMz9KEopfx/qM3hqVO5HsYyy6j43fPkX11rWkJSzH1RvU
	 gO4teHKuytGK0UdIPZAOgGwu+WbEPCD+N6pOMiQQqhFth3sHxP8kkOSkjVyA1bstkdjfp
	 4iq8vWMTafFoOO1sKRR/aM4L4jUjpTQRitN3eAa8vsXdVRsU4p+gfhe0m3SrR9ksKhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKiBqw0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDABB606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKiBqw0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090871F00936;
	Wed, 16 Dec 2026 01:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384806;
	bh=+6Xb75HV6f6D32zYXvYUDyZdUyi6IKA230/FoIxRewM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YKiBqw0+j9kH7pHrKWRmktFGvxdy2om2eJp3+4m8A/G3TCzQDhlqWLqTAY7AIlICU
	 oZpiJovAZq/RLU10sRYJ3rBocla5NwafZ0+E/1MmBxBwEMlNBbzVkaqhxpa0GCb53i
	 2zrNQ35bQLHNdWUhCBkXpY615zDkHKQdb5RDQxcjVqR1Ka0h23Lzdo/aLwmdsPYmgG
	 2fyJeGkSKzgQ93i4gLeCx2CykTa6PfJbNMUAckt6PRgSmwN2yTw0jFlZRhUhsthJNT
	 aCPm56IvQRI9VxeJrYRQM3sCH5KZ9DTW+Dhf4Ry4teXIe8dCI/z40KIDWbxmf0jExv
	 QvG9+7/Huq/BQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Somesh Dey <somesh.dey@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] spi: geni-qcom: Fix sub-byte transfer packing and length calculation
Date: Tue, 15 Dec 2026 20:33:25 -0500
Message-ID: <20261216013308.1384171-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121515-reattach-mushy-fb39@gregkh>
References: <2026121515-reattach-mushy-fb39@gregkh>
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
[ sashal: Replaced unavailable spi_bpw_to_bytes() calls with roundup_pow_of_two(BITS_TO_BYTES(bpw)). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-geni-qcom.c | 83 +++++++++++++++++--------------------
 1 file changed, 38 insertions(+), 45 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index dea4e524553c4..d9e34d9117867 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -329,22 +329,26 @@ static void spi_geni_set_cs(struct spi_device *slv, bool set_flag)
 	pm_runtime_put(mas->dev);
 }
 
+static unsigned int geni_spi_words_per_fifo(struct spi_geni_master *mas,
+					    unsigned int bits_per_word)
+{
+	/* Each sub-byte SPI word occupies a separate byte in memory. */
+	unsigned int packing_bits = max_t(unsigned int, bits_per_word, BITS_PER_BYTE);
+
+	if (mas->fifo_width_bits % packing_bits)
+		return 1;
+
+	return mas->fifo_width_bits / packing_bits;
+}
+
 static void spi_setup_word_len(struct spi_geni_master *mas, u16 mode,
 					unsigned int bits_per_word)
 {
-	unsigned int pack_words;
+	unsigned int pack_words = geni_spi_words_per_fifo(mas, bits_per_word);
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
@@ -474,14 +478,10 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
 		peripheral.cmd = SPI_TX;
 		peripheral.rx_len = 0;
 	} else if (xfer->rx_buf) {
-		peripheral.cmd = SPI_RX;
-		if (!(mas->cur_bits_per_word % MIN_WORD_LEN)) {
-			peripheral.rx_len = ((xfer->len << 3) / mas->cur_bits_per_word);
-		} else {
-			int bytes_per_word = (mas->cur_bits_per_word / BITS_PER_BYTE) + 1;
+		u32 bytes_per_word = roundup_pow_of_two(BITS_TO_BYTES(xfer->bits_per_word));
 
-			peripheral.rx_len = (xfer->len / bytes_per_word);
-		}
+		peripheral.cmd = SPI_RX;
+		peripheral.rx_len = xfer->len / bytes_per_word;
 	}
 
 	peripheral.loopback_en = !!(spi_slv->mode & SPI_LOOP);
@@ -542,15 +542,9 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
 static u32 get_xfer_len_in_words(struct spi_transfer *xfer,
 				struct spi_geni_master *mas)
 {
-	u32 len;
-
-	if (!(xfer->bits_per_word % MIN_WORD_LEN))
-		len = xfer->len * BITS_PER_BYTE / xfer->bits_per_word;
-	else
-		len = xfer->len / (xfer->bits_per_word / BITS_PER_BYTE + 1);
-	len &= TRANS_LEN_MSK;
+	u32 bytes_per_word = roundup_pow_of_two(BITS_TO_BYTES(xfer->bits_per_word));
 
-	return len;
+	return (xfer->len / bytes_per_word) & TRANS_LEN_MSK;
 }
 
 static bool geni_can_dma(struct spi_controller *ctlr,
@@ -567,7 +561,7 @@ static bool geni_can_dma(struct spi_controller *ctlr,
 		return true;
 
 	len = get_xfer_len_in_words(xfer, mas);
-	fifo_size = mas->tx_fifo_depth * mas->fifo_width_bits / xfer->bits_per_word;
+	fifo_size = mas->tx_fifo_depth * geni_spi_words_per_fifo(mas, xfer->bits_per_word);
 
 	if (len > fifo_size)
 		return true;
@@ -738,16 +732,8 @@ static int spi_geni_init(struct spi_geni_master *mas)
 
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
+	return geni_spi_words_per_fifo(mas, mas->cur_bits_per_word) *
+		roundup_pow_of_two(BITS_TO_BYTES(mas->cur_bits_per_word));
 }
 
 static bool geni_spi_handle_tx(struct spi_geni_master *mas)
@@ -755,7 +741,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 	struct geni_se *se = &mas->se;
 	unsigned int max_bytes;
 	const u8 *tx_buf;
-	unsigned int bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
+	unsigned int bytes_per_fifo_word;
 	unsigned int i = 0;
 
 	/* Stop the watermark IRQ if nothing to send */
@@ -764,6 +750,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 		return false;
 	}
 
+	bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
 	max_bytes = (mas->tx_fifo_depth - mas->tx_wm) * bytes_per_fifo_word;
 	if (mas->tx_rem_bytes < max_bytes)
 		max_bytes = mas->tx_rem_bytes;
@@ -795,25 +782,31 @@ static void geni_spi_handle_rx(struct spi_geni_master *mas)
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
+		u32 bytes_per_word = roundup_pow_of_two(BITS_TO_BYTES(mas->cur_bits_per_word));
+
 		rx_last_byte_valid = rx_fifo_status & RX_LAST_BYTE_VALID_MSK;
 		rx_last_byte_valid >>= RX_LAST_BYTE_VALID_SHFT;
-		if (rx_last_byte_valid && rx_last_byte_valid < 4)
+		/* Include the padding in the last in-memory SPI word. */
+		rx_last_byte_valid = round_up(rx_last_byte_valid, bytes_per_word);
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
 
-- 
2.53.0

