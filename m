Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122914;
	b=0QsT9H6Gag9Meywa5MewgCruU8wj/lZk7245ghCFzsnWNuc33t+1LzEr4JUOd7hs7WsY
	 aMX7agNt/8AUNwKQdgAwAbd1nl6pmwwYjKaoKjsxzsWF/4dzGoBK1joojKG8SXptpWCNM
	 7LZefW+wc7Ej/6plaoWFkSykB6doVQLUo88o4nmdmn3ySeCoS5DW1WtkJnJgMJNcIiPKm
	 27gP5D5ZPTdxvoO1yloiBkfQN9YZns3kGxaAKDpNuZLWAtRm+3+XpsxXRRxjL4/CB4axR
	 +Nife787N5tipocJ09r4sbVV0zlvWEdazB1rulnovoOWF8PxTHTjhH5S9ekjF3g65pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FeMX3TFBcNcv2SKl6okx74vjQC8R4gPLIBOBYYNmx/c=;
	b=DU+RdPdWS6bEjDI4CYqtw+JsXVh+16k6ShAo6LVAXNk9ORgyJET+hW1TiMz7rAAjMizC
	 vsZFu/Rlztz6cMm8U06JOTn/TE+Bax0+x8acdPZTrHQPRsrsyhM1VYkFuNE1hY1nDiYbK
	 bASMjDBPQ0BzgpQGm75EHEm1boCAC3BGOy1qQZzaGKzjjp0F3Cbjvd2qc6P+RC68QeBH7
	 VK/1YrXQPDZV4176eI2omvQcbSQqm7y3p2UZuPUHQduN+vB7a3Ul/o9+OeYSKOXNt2bjV
	 FWkCouYlU5bXO1l5eglGc7rpW0Qnt3jo1lDV7lZW2t/8+LILYQkXT8XqeOg0UhuHbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=jlg4786K;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05233606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05233606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=jlg4786K
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1873198f8f.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122912; x=1798727712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FeMX3TFBcNcv2SKl6okx74vjQC8R4gPLIBOBYYNmx/c=;
        b=jlg4786Ktu2jxA4+TIRD3h9L9YjnLbS3XLrJUI0DGcpTjmsmmTuTdc4lsne9IZVrXr
         JW0mUJlYh1vwuHlkwgw47xRSB0QnyyLqPtRQWhKXdHdNrjJ8k2JM3TXMq4Ki+NIi3+XJ
         +nIiNBEs0er2bDftdZ9W6xbzJudD0BT2zU4BNCr8ahGNMymVPtFi1wr98rJ4VcO5uEdK
         Aqjxy+VEOL1yDqTC9PkHW99l2ytIktO/aYPEbSNNxsPjPK23ZmKejunevKFMjTZLgN1x
         EiAvDmz5LL9nMaoIGeR0t8PP5Gt2nMBIn/ZK5a0jCPqSVnqxJVMnuts4u5YOqaZCU8UB
         U4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122912; x=1798727712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeMX3TFBcNcv2SKl6okx74vjQC8R4gPLIBOBYYNmx/c=;
        b=08T+pUo+Cv5mYdnXkElYOcTDqkfrIs3uMgkDU0YX/JIt4otcVhDpDoWYXgKM6dDcox
         ah1kf4sEFdO9OQcFyA00Tu5LvuOWrMMhjuTuULwnrv1tmBA6Z2+ounEe5C2V/fFRJBgW
         1D1qkFsVb6KdiTP8Y7aey34oqn1kI0g/6j3OyOiNT7xF7oEtrR8apOjax//XkOUF2pCU
         rxCne1QXjc7Hs+5wcJqLwkLndKPd3vpiIWcl+dxTmGG2ifq2XmTgdu3AaVCk05kjSdk5
         mPZvHTS+4mrJfrjlcx4bGsPvXVHWrcWvuU075orgmX15OI09Gn9uPL3E7H9t0pgVSEZ4
         mqWA==
X-Forwarded-Encrypted: i=1; AL+hErGvdpd+xxiuFW3AuPpCSMXNVp8jZoxfhDTBjEa+XhRF8E33kqyeLnL6wj4zgUggnwAdntE1gz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTPQV1N7/TDHr1eRsJcCA5SGg6mZK8vHjZYTHtJ5tpcXIeLjeJ
	sJT7HG//V1H0B3Pg9xFLsWr1kZiHEMs42CqwBiXGN7GvYB8Zg3IDgO4RGk7AeJodgh8=
X-Gm-Gg: AZFdTZe+usBDVxbhvgZ+/Yuxtx+LSRquOm5GpWTDtl6R0JjC+xR0jBZEaqr9tptfyNt
	2ozwt5QLeFufGzrrQAfC5LDJyue0VrGXR32akVqlmYUKeXC0UYkrJwFTH7rjh482oIIpnPXo+Jr
	vkJTOA9I/aJYzw714C9sAR1roQNiGaryVOcsebZz5AHc0LGT+lLs1tWvxXmEAz9fxdjD7yrr8gr
	zg17Z9mgOHV/t+vbRyn7CU597AskDJfDGOpdCCqi9Mw6hGCKJfI1xcZILKPXMLYQQS4rfMiw1nn
	INJTcXmmTxWtYghKmsKYORl1DPOVYclQ+PEN0aPKOGoip+DBQgBnqXT8HTKjt2x8j9qDbGgg3KU
	DYB6YUZ1z6HmNzljzfqCplHVA2XXL2V7QXzEBw1sAQ7dQlkXAQUcvxdpEF+Vw6eIgQ7jW+YySIg
	6UbVfzZdJViNbIV8wxpkRYTocaew6PAotj+yEYlSmqJf+RLIpcVE0bC8jB9KYtQU6KE6yR4oeK8
	onPJtH2Bax+T9Nkc3KqZRVw6BPily1EusXeIoN563SHOyNa0t5xEXgwZVqCmO6etVwsgf/fAF0G
	2vPui5TnmbKX1ik92/R19G+dOtrLRPQpIeC8yWw6c/+057GI/mwaJu1H4SIaPxREgnZ1Kz7s6Bg
	a4UlBWQnJy+51aapXcAHtMLLj+yM=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr2576220f8f.2.1798122912339;
        Thu, 24 Dec 2026 06:35:12 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:11 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/6] ASoC: renesas: rz-ssi: Fix channel swap
Date: Thu, 24 Dec 2026 16:34:42 +0200
Message-ID: <20261224143447.519469-2-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224143447.519469-1-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Commit 52a525011cb8 ("ASoC: renesas: rz-ssi: Fix channel swap issue in full
duplex mode") fixed the channel swap issue by detecting full duplex when
both streams are open. The first triggered stream only records that it was
triggered (one_stream_triggered), so that both TX and RX streams are
enabled together when the second one is triggered.

The problem with this approach is that it allows only full duplex for the
linked streams or half duplex. Some applications may fail with this
approach (e.g. alsabat).

The channel swap issue that commit 52a525011cb8 ("ASoC: renesas: rz-ssi:
Fix channel swap issue in full duplex mode") addressed comes from the TX
start in DMA mode. As shown in Figure 35.25 "Generation Timing of Transmit
Data Empty Interrupt" of the RZ/G3S hardware manual Rev.1.30, setting
SSIFCR.TIE enables the transmit data empty request, which triggers the DMA
transfers to the TX FIFO. TEN is set right after TIE, so if the DMA has
only queued the left sample by then, the transmitter sends it in the left
slot, the right slot underruns, and the right sample that follows goes out
in the next left slot. From then on every sample is sent one slot late,
i.e. the channels are swapped.

Another problem that leads to channel swaps is reconfiguring the SSIF
before it has actually started. The RZ/G3S HW manual, Rev.1.30, section
35.4.1.1 Control Register (SSICR), note 2, explicitly states: "For example,
after enabling operation, make sure that SSISR.IIRQ = 0 and after disabling
operation, make sure that SSISR.IIRQ = 1".

When switching to full duplex, the SSIF goes from one direction active (TX
or RX), to stopped, and then to TX+RX active. This is most visible with
linked PCM streams, where the second trigger arrives a few microseconds
after the first one. Without waiting for SSISR.IIRQ = 0 after enabling
TX/RX, the stop issued by the second trigger may see SSISR.IIRQ still set
from before the start and proceed while the SSIF is still starting.
Experimentally, this leads to channel swaps. Wait for SSISR.IIRQ = 0 after
enabling TX/RX, as the manual requires.

In DMA mode, wait for at least one whole frame to be in the TX FIFO before
enabling the transmitter. Also, after enabling TX/RX, wait for the SSIF to
actually start (SSISR.IIRQ = 0) before continuing. With the root cause
fixed, start a stream immediately, even when the other one is already
running, as was done before commit 52a525011cb8 (“ASoC: renesas: rz-ssi:
Fix channel swap issue in full duplex mode”).

Another problem with full-duplex is that rz_ssi_start() reads SSICR at the
beginning and writes the value back after adding the interrupt enables of
the new stream. When a stream is started while the other one is already
running (half to full duplex transition), the value read still has TEN or
REN of the running stream set, as it is never cleared. The first SSICR
write therefore re-enables the running direction, and SSIFCR, including the
TFRST/RFRST FIFO reset bits, is written right after it while the SSI is not
idle.

According to the RZ/G3S hardware manual Rev.1.30, section 35.4.1.3 "FIFO
Control Register (SSIFCR)", note 1, the FIFO reset bits may only be changed
while the SSI is idle. Changing them while TX/RX is enabled, doesn't
guarantee the operation.

For this clear TEN/REN from the cached SSICR value and set it back only
with the last SSICR write, once both FIFOs are configured.

Fixes: 52a525011cb8 ("ASoC: renesas: rz-ssi: Fix channel swap issue in full duplex mode")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 68 +++++++++++++++++---------------------
 1 file changed, 31 insertions(+), 37 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index b9ce2a8c4885..8bdffb48df4d 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -132,12 +132,6 @@ struct rz_ssi_priv {
 	bool bckp_rise;	/* Bit clock polarity (SSICR.BCKP) */
 	bool dma_rt;
 
-	struct {
-		bool tx_active;
-		bool rx_active;
-		bool one_stream_triggered;
-	} dup;
-
 	/* Full duplex communication support */
 	struct {
 		unsigned int rate;
@@ -342,17 +336,19 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
 static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 {
 	bool is_play = strm->substream->stream == SNDRV_PCM_STREAM_PLAYBACK;
+	struct rz_ssi_stream *other = is_play ? &ssi->capture : &ssi->playback;
 	bool is_full_duplex;
-	u32 ssicr, ssifcr;
+	u32 ssicr, ssifcr, tmp;
 
-	is_full_duplex = ssi->dup.tx_active && ssi->dup.rx_active;
+	is_full_duplex = rz_ssi_is_stream_running(other);
 	ssicr = rz_ssi_reg_readl(ssi, SSICR);
 	ssifcr = rz_ssi_reg_readl(ssi, SSIFCR);
 	if (!is_full_duplex) {
 		ssifcr &= ~0xF;
-	} else if (ssi->dup.one_stream_triggered) {
+	} else {
 		rz_ssi_reg_mask_setl(ssi, SSICR, SSICR_TEN | SSICR_REN, 0);
 		rz_ssi_set_idle(ssi);
+		ssicr &= ~(SSICR_TEN | SSICR_REN);
 		ssifcr &= ~SSIFCR_FIFO_RST;
 	}
 
@@ -380,22 +376,39 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	rz_ssi_reg_writel(ssi, SSICR, ssicr);
 	rz_ssi_reg_writel(ssi, SSIFCR, ssifcr);
 
+	if ((is_play || is_full_duplex) && rz_ssi_is_dma_enabled(ssi)) {
+		unsigned int channels = ssi->hw_params_cache.channels;
+		int ret;
+
+		/* Wait for the DMA to transfer at least a frame in the TX FIFO. */
+		ret = readl_poll_timeout_atomic(ssi->base + SSIFSR, tmp,
+						((tmp >> SSIFSR_TDC_SHIFT) & SSIFSR_TDC_MASK) >=
+						 channels,
+						1, 100);
+
+		if (ret) {
+			dev_err(ssi->dev, "DMA failed to fill the TX FIFO, TDC=%u\n",
+				(tmp >> SSIFSR_TDC_SHIFT) & SSIFSR_TDC_MASK);
+			return ret;
+		}
+	}
+
 	/* Clear all error flags */
 	rz_ssi_reg_mask_setl(ssi, SSISR,
 			     (SSISR_TOIRQ | SSISR_TUIRQ | SSISR_ROIRQ |
 			      SSISR_RUIRQ), 0);
 
 	strm->running = 1;
-	if (!is_full_duplex) {
-		ssicr |= is_play ? SSICR_TEN : SSICR_REN;
-		rz_ssi_reg_writel(ssi, SSICR, ssicr);
-	} else if (ssi->dup.one_stream_triggered) {
+	if (is_full_duplex)
 		ssicr |= SSICR_TEN | SSICR_REN;
-		rz_ssi_reg_writel(ssi, SSICR, ssicr);
-		ssi->dup.one_stream_triggered = false;
-	} else {
-		ssi->dup.one_stream_triggered = true;
-	}
+	else
+		ssicr |= is_play ? SSICR_TEN : SSICR_REN;
+
+	rz_ssi_reg_writel(ssi, SSICR, ssicr);
+
+	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp,
+				      !(tmp & SSISR_IIRQ), 1, 100))
+		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI start\n");
 
 	return 0;
 }
@@ -791,29 +804,11 @@ static int rz_ssi_dai_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
 	return 0;
 }
 
-static int rz_ssi_startup(struct snd_pcm_substream *substream,
-			  struct snd_soc_dai *dai)
-{
-	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
-		ssi->dup.tx_active = true;
-	else
-		ssi->dup.rx_active = true;
-
-	return 0;
-}
-
 static void rz_ssi_shutdown(struct snd_pcm_substream *substream,
 			    struct snd_soc_dai *dai)
 {
 	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
 
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
-		ssi->dup.tx_active = false;
-	else
-		ssi->dup.rx_active = false;
-
 	ssi->dmas[substream->stream] = NULL;
 }
 
@@ -909,7 +904,6 @@ static const u64 rz_ssi_dai_selectable_formats =
 
 static const struct snd_soc_dai_ops rz_ssi_dai_ops = {
 	.probe		= rz_ssi_dai_probe,
-	.startup	= rz_ssi_startup,
 	.shutdown	= rz_ssi_shutdown,
 	.trigger	= rz_ssi_dai_trigger,
 	.set_fmt	= rz_ssi_dai_set_fmt,
-- 
2.43.0

