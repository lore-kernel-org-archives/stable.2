Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350495;
	b=PyXrWZbe3e42hg5zHLmRXuSCMtxAZeFfDWgjS9HzBMQmeOTtuvX/UanNWNDCa5tDeH6y
	 utue6QJQgFpkhzWDGAZkyfbGYQjzuYHs6mVnLW+R2Cbt0hoJiNDeSLpxhnAiuJ9faXq0Y
	 UrkLuh2Pqps4aWn/jUO26MgrRi8PoWbRji79OSLS5nTIm9hC/xGDzP2NllW7Jh9b9zCM+
	 TaJJDvzuEZsNVAcUBZ2BtnDWV6a+nvDnfEtsbvinqfgZ394H8yhq7KDnQ+U25vPYopPEG
	 cyT2+5keI7j0dM0cVI6z7gfAT09QvGmKqIimar51pqgmZG3MU7MrK8S3GoG8DDXAQYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350495;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=slOkAzgkbctxIOt2rfB+8kqKpQsSC1jJodQ5CkAMUTE=;
	b=viT9DqWqQRRF+9lfol7lkbawlcsY5PbDylnVviFpJ9lzmF/DNa8kof03Wa2h1g+GqGQF
	 WGaJJ0seU2dzuSkoVTnjVJM3Floou77Dsn5CixUPRcZtFTFdW/ums3j/cu8gQfDaQeQoF
	 UncuAklbb5Sr3esASoQtHkgD6kD+WnwlyAh9rIoYL7WpAh/7Zt6zz+bQxA23e9QKCh/4d
	 iVMVrICgtCab/F+RhUnsjO9NIWyN2IDWW+qFh4n9b5ReUFGJ7ahHPxDNOPzyVpee7E3RN
	 My6FxXWGnvWMkKDEdLQuJaQUaaVG8NyMo7Wysb5ARF/SK0fTOsgBQ19rnLUDX2aMgng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L2ptc6d0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51E2606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L2ptc6d0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F061F01565;
	Tue, 15 Dec 2026 16:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350495;
	bh=slOkAzgkbctxIOt2rfB+8kqKpQsSC1jJodQ5CkAMUTE=;
	h=Subject:To:Cc:From:Date;
	b=L2ptc6d0psr1rSkVC5Xm5rKHv9axfXjPzy4UtUo3hD2V+PmLRx/5TwECG5R+P7ZEh
	 McPTvvh9EecVFGkb2Cnf8smwqzXAFnPwwFKMN5AZY0rJBJNdgXUUTfAVQjhUo4nPb5
	 3x1Bqnbw/hhrbNli5AxJ25fAkPMfxrvZvm+KxQy8=
Subject: FAILED: patch "[PATCH] spi: geni-qcom: Fix sub-byte transfer packing and length" failed to apply to 6.6-stable tree
To: somesh.dey@oss.qualcomm.com,broonie@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:45:15 +0100
Message-ID: <2026121515-scrubbed-resonant-0a1f@gregkh>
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
git cherry-pick -x 5bb070e3f968b58901b5899b6a8970042ecf2882
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121515-scrubbed-resonant-0a1f@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5bb070e3f968b58901b5899b6a8970042ecf2882 Mon Sep 17 00:00:00 2001
From: Somesh Dey <somesh.dey@oss.qualcomm.com>
Date: Wed, 18 Nov 2026 18:26:07 +0530
Subject: [PATCH] spi: geni-qcom: Fix sub-byte transfer packing and length
 calculation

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

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 91e75e213f92..bde3d434e4ca 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -14,7 +14,6 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
-#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/panic_notifier.h>
 #include <linux/platform_device.h>
@@ -306,22 +305,26 @@ static bool spi_geni_is_abort_still_pending(struct spi_geni_master *mas)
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
@@ -451,13 +454,7 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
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
@@ -523,15 +520,7 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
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
@@ -548,7 +537,7 @@ static bool geni_can_dma(struct spi_controller *ctlr,
 		return true;
 
 	len = get_xfer_len_in_words(xfer, mas);
-	fifo_size = mas->tx_fifo_depth * mas->fifo_width_bits / xfer->bits_per_word;
+	fifo_size = mas->tx_fifo_depth * geni_spi_words_per_fifo(mas, xfer->bits_per_word);
 
 	if (len > fifo_size)
 		return true;
@@ -725,16 +714,8 @@ static int spi_geni_init(struct spi_geni_master *mas)
 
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
@@ -742,7 +723,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 	struct geni_se *se = &mas->se;
 	unsigned int max_bytes;
 	const u8 *tx_buf;
-	unsigned int bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
+	unsigned int bytes_per_fifo_word;
 	unsigned int i = 0;
 
 	/* Stop the watermark IRQ if nothing to send */
@@ -751,6 +732,7 @@ static bool geni_spi_handle_tx(struct spi_geni_master *mas)
 		return false;
 	}
 
+	bytes_per_fifo_word = geni_byte_per_fifo_word(mas);
 	max_bytes = (mas->tx_fifo_depth - mas->tx_wm) * bytes_per_fifo_word;
 	if (mas->tx_rem_bytes < max_bytes)
 		max_bytes = mas->tx_rem_bytes;
@@ -782,25 +764,30 @@ static void geni_spi_handle_rx(struct spi_geni_master *mas)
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
 

