Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384177;
	b=vizAjX+UzYpJLuPYppoSNIfH+HdOL4X/DRaw14wqLgLbpsrCvhWtx5S6PIng+qGJQ0Ie
	 y/UrB/cUJUMTKOPgIvVL6ZXOGfcG9mUzqUELmTouQYlJrhewx/6ndgnqOmi6h6mWFVTTd
	 wYLspEsD7vk6SgcyJCNO8w1H5eAaqYr3q3KlojELJi0i/ljERp0RnLeVKOEkKI3IvdK2O
	 PoYEqnW97FhSM07sVZHQbQV9MIK9HUzwwVIzVLEWP0HUxt7OxKY9rT9yfHz6BsC7eJPE6
	 IHm+XlFG9Gy1lMG3QdFXbg4iVgles88DYBxGIaPSRjT+RQiTsz+iP3aF7rIR1n8yvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OmKIkQBN9rCe0vMjJjmL3Z3hcrkL0aMd7eXyX8RNH5w=;
	b=y1NpBDZihpneCjz8uSiQIem1ZPVrOGhelZQqKbTLgzHl3PH038Oh6m5Z7Qis8mbda48D
	 o9y8UFJ8eKHaNiX2JZ658HGHHO6SGzkq1qxbQjNM8xXgGKB38NB+TUPgDlTR7O8EBBwRQ
	 TjWqPiH/8BJbeilCtuL+YNyyWb96rOyAErHzRUyEd2qYRLsMAxxnxwXp+21962qVUCZtg
	 RgxVIo4t8Z5WmkVxQdnRVYnlbKzKgkMkjsfp8foyzgSfJvFYe9R17wCPFinJV/aJNwRaF
	 VLtLI3bLfvSBCy4Z+z8QdcFIFjtLQvTnv6X1Xx9/fuCHadZn3yPHYxBU/7VW719a2uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6nuQzJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEFF606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6nuQzJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3CA1F01565;
	Wed, 16 Dec 2026 01:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384177;
	bh=OmKIkQBN9rCe0vMjJjmL3Z3hcrkL0aMd7eXyX8RNH5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A6nuQzJyW1UIpoAWUqr1zsaynrONkUIhgIENay8CfKM7vtmrUxL1p0An/ZkvLoZ0b
	 WFFumoQA7sTqfpJY5WLGQ4djgzBGXgJ9KT6ztlWpgAd2eu2SLK/WKK2HpjVipKhxzG
	 pf7wsJOAuDVqCGVx5wxwVIWi9iYepJ3qIxoKfHRQaN//LMpSQS/Ey06gwoCOe20sMb
	 n59jGsEDHM/JDCmK2BPB19fsvzHBIHLRwQtCi8I8xdL+d6Z+p23XJks8hndI7NqyBt
	 7H3hgHScKTf6uqjos1ldlViDsGa1x5tR++3MtbueEYl4fvVF48CRMPseQ/SYWN6I6H
	 fgpQzMuYVjoiw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Somesh Dey <somesh.dey@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] spi: geni-qcom: Fix sub-byte transfer packing and length calculation
Date: Tue, 15 Dec 2026 20:22:55 -0500
Message-ID: <20261216012225.1315888-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216012225.1315888-1-sashal@kernel.org>
References: <2026121514-ruse-geiger-feff@gregkh>
 <20261216012225.1315888-1-sashal@kernel.org>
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
[ sashal: Adjusted the context around log2.h because the iopoll.h and panic_notifier.h includes were absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-geni-qcom.c | 81 ++++++++++++++++---------------------
 1 file changed, 34 insertions(+), 47 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index c65c1788325d7..1687dded94049 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -12,7 +12,6 @@
 #include <linux/dma/qcom-gpi-dma.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
-#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_opp.h>
@@ -298,22 +297,26 @@ static bool spi_geni_is_abort_still_pending(struct spi_geni_master *mas)
 	return false;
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
@@ -445,13 +448,7 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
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
+		peripheral.rx_len = xfer->len / spi_bpw_to_bytes(xfer->bits_per_word);
 	}
 
 	peripheral.loopback_en = !!(spi_slv->mode & SPI_LOOP);
@@ -517,15 +514,7 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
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
-
-	return len;
+	return (xfer->len / spi_bpw_to_bytes(xfer->bits_per_word)) & TRANS_LEN_MSK;
 }
 
 static bool geni_can_dma(struct spi_controller *ctlr,
@@ -542,7 +531,7 @@ static bool geni_can_dma(struct spi_controller *ctlr,
 		return true;
 
 	len = get_xfer_len_in_words(xfer, mas);
-	fifo_size = mas->tx_fifo_depth * mas->fifo_width_bits / xfer->bits_per_word;
+	fifo_size = mas->tx_fifo_depth * geni_spi_words_per_fifo(mas, xfer->bits_per_word);
 
 	if (len > fifo_size)
 		return true;
@@ -722,16 +711,8 @@ static int spi_geni_init(struct spi_geni_master *mas)
 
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
+		spi_bpw_to_bytes(mas->cur_bits_per_word);
 }
 
 static bool geni_spi_handle_tx(struct spi_geni_master *mas)
@@ -739,7 +720,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 	struct geni_se *se = &mas->se;
 	unsigned int max_bytes;
 	const u8 *tx_buf;
-	unsigned int bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
+	unsigned int bytes_per_fifo_word;
 	unsigned int i = 0;
 
 	/* Stop the watermark IRQ if nothing to send */
@@ -748,6 +729,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 		return false;
 	}
 
+	bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
 	max_bytes = (mas->tx_fifo_depth - mas->tx_wm) * bytes_per_fifo_word;
 	if (mas->tx_rem_bytes < max_bytes)
 		max_bytes = mas->tx_rem_bytes;
@@ -779,25 +761,30 @@ static void geni_spi_handle_rx(struct spi_geni_master *mas)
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
+					      spi_bpw_to_bytes(mas->cur_bits_per_word));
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

