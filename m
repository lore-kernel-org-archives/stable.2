Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932188;
	b=fJ8UQqqumcJN5JK/EztZr3Y68FjNDq9Yd7MJFJZDz2OhFHGkCkf35XGfJzaF1kbVNMp/
	 Fxm0H4/pmQWPJotFO166+ecnACVgaD/BBxGv6resqRd1RBuV+9czj6vdRn6xnsCoiTy/J
	 nYION8cdbMh9Lx6WyITHia/sPX/YgEVBpwohUBsVZKik7M6MfaZsTQsq0PZPgJZPujcWs
	 7BWV3F5XBW4EQ7UcTNoloOQ89YgNi8uqYl+keA0QaQKGACGRc+sBEtTITvuAIEbGkEv3M
	 HHdoNw6LSHjxU0VeWQjM88DkqFQEWv9RiCGWwrRfz15zx63ge2rznFEl+2Mrp2aMdaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932188;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A0459BIvuHLJiNv9ILQXWs+LMbtKt0UERLcck7efJcQ=;
	b=1L2MaL4edKa07qZgVGDXC02Mnr6o3AHhHvuUY5W2TTtE4eQAitcQbmLx7bXw1DR/Na+7
	 NBhyTtQqd/kkMpWRy1N1G/j4bKEA3EjKuJLMro/r7ZdKAtRu4AiQ2RTeSsIMBMC5KVFvc
	 H7jeQmmGmYhhQKQxwFb766q1OxJbklhFtG6FseTBKpgjA0e4HoX3cL7rlj2nHJF80FkIc
	 J5yYwnS5FgTZbZSCu8PXheP8H4kHeHJpoRBdRbef3rRlq/SbW3u9mzIR3pjBKpzEvmitZ
	 nx2epfT7lObcmzHgOCuSBTqNoAF7OrBRYkYVImqDplO3rK53K9Yao7ZJ8K4vcFZGn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E70606A339;
	Tue, 22 Dec 2026 09:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E70606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfua5-0000000050O-28OE;
	Tue, 22 Dec 2026 09:36:23 +0000
Date: Tue, 22 Dec 2026 09:36:20 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ryan Walklin <ryan@testtoast.com>,
	Andre Przywara <andre.przywara@arm.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: stable@vger.kernel.org, Marcus Cooper <codekipper@gmail.com>,
	Philippe Simons <simons.philippe@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH v2 2/2] ASoC: sunxi: sun4i-codec: Double the H616 module
 clock rate
Message-ID: <8809a465cdca7dd1ec59e947d6cd5f4cf205ba17.1797902264.git.daniel@makrotopia.org>
References: <cover.1797902264.git.daniel@makrotopia.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797902264.git.daniel@makrotopia.org>

The H616 DAC needs a module clock of 49.152 MHz for the 48 kHz family
and 45.1584 MHz for the 44.1 kHz family, twice the rates in the
sun4i-codec rate table. It played at the right speed only because the
CCU reported the audio PLL at half its real frequency, so a request for
24.576 MHz landed on pll-audio-2x running at 49.152 MHz. Now that the
CCU reports the real rates, request twice the table rate on the H616.

Fixes: 9155c321a1d0 ("ASoC: sun4i-codec: support allwinner H616 codec")
Cc: stable@vger.kernel.org
Cc: Ryan Walklin <ryan@testtoast.com>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Marcus Cooper <codekipper@gmail.com>
Cc: Philippe Simons <simons.philippe@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
Depends on patch 1; on the current CCU this patch alone makes the codec
play at twice its rate.

Measurements on an H618 (X98H TV box), DAC drain rate from AC_DAC_CNT
and aplay run time of a 4 s 48 kHz stereo file (4.06 s is real time
plus start-up):

  kernel            CODEC_1X_CLK  real module clock  drain    run time
  unpatched         mux 2X        49.152 MHz         96360/s  4.06 s
  patch 1 only      mux 1X        24.576 MHz         48160/s  8.03 s
  patch 1, 2X mux   mux 2X        49.152 MHz         96360/s  real time
  patches 1 and 2   mux 2X        49.152 MHz         -        4.06 s

With both patches the 44.1 kHz family runs at 45.1584 MHz and also
plays in real time. Codec streams of either family keep their rate when
they alternate with streams of the out-of-tree Audio Hub HDMI driver,
which retunes the PLL between the two settings. A guitar tuner held to
headphones on the line out read 440 Hz for 60 s sines of 440 Hz at 48
and at 44.1 kHz, and 880 Hz on the right channel only for a 60 s 880 Hz
right-channel sine at 48 kHz.

v2:
- new, split out of the v1 patch (Jernej Skrabec)
---
 sound/soc/sunxi/sun4i-codec.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/sunxi/sun4i-codec.c b/sound/soc/sunxi/sun4i-codec.c
index 9d5bc3d7b4dfa..759343bec42a8 100644
--- a/sound/soc/sunxi/sun4i-codec.c
+++ b/sound/soc/sunxi/sun4i-codec.c
@@ -333,6 +333,7 @@ struct sun4i_codec {
 	struct reset_control *rst;
 	struct gpio_desc *gpio_pa;
 	struct gpio_desc *gpio_hp;
+	bool double_mod_freq;
 
 	/* ADC_FIFOC register is at different offset on different SoCs */
 	struct regmap_field *reg_adc_fifoc;
@@ -661,6 +662,9 @@ static int sun4i_codec_hw_params(struct snd_pcm_substream *substream,
 	if (!clk_freq)
 		return -EINVAL;
 
+	if (scodec->double_mod_freq)
+		clk_freq *= 2;
+
 	ret = clk_set_rate(scodec->clk_module, clk_freq);
 	if (ret)
 		return ret;
@@ -2147,6 +2151,7 @@ struct sun4i_codec_quirks {
 	unsigned int reg_adc_rxdata;	/* RX FIFO offset for DMA config */
 	bool has_reset;
 	bool playback_only;
+	bool double_mod_freq;
 	u32 dma_max_burst;
 };
 
@@ -2237,6 +2242,7 @@ static const struct sun4i_codec_quirks sun50i_h616_codec_quirks = {
 	.reg_dac_txdata	= SUN8I_H3_CODEC_DAC_TXDATA,
 	.has_reset	= true,
 	.playback_only	= true,
+	.double_mod_freq = true,
 	.dma_max_burst	= SUN4I_DMA_MAX_BURST,
 };
 
@@ -2365,6 +2371,8 @@ static int sun4i_codec_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(scodec->reg_dac_fifoc),
 				     "Failed to create regmap fields\n");
 
+	scodec->double_mod_freq = quirks->double_mod_freq;
+
 	/* DMA configuration for TX FIFO */
 	scodec->playback_dma_data.addr = res->start + quirks->reg_dac_txdata;
 	scodec->playback_dma_data.maxburst = quirks->dma_max_burst;
-- 
2.56.1
