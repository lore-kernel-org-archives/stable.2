Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474621;
	b=vjq4LJw8TnOm8TWfCxkVNfMMFY1sR82GuF9RrMH6Ca4RIZuB67nhQSBEIr1HspFJYQRD
	 zauy146xRmUwF8wcAw6iQ0Ht6XZ0RQquj+ijzPfzkTBOUfxKsdiM8z76S0lrWYCtBTEG3
	 p0MhykWKdIbFGsjslphfhTvCbu9mMz8QJIgVQaf/tLh3jnkr7OQeFj119vrvZ9rIzYZX6
	 RSjP+GpEYL2EX2bt+4ds1sLZYuyd4eiOjKAPHw4BiAdnzX9zljAVRpbY9CbI9XuXTlbOG
	 26AQMCywPh+Cw9w723Xp8o/4RLGiH+uveZriMp76bpdQG1zmcvc8su7H4aWXcG8bw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474621;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/B/UEMNX90iqebqjDKk6fC9omFPMqic5BIr9hIjFGmw=;
	b=T12HoD3otGVI9DEHTo0zeBAioEu4r8W/m9xV4dl1PC8DhUC/M9XqzV6kk1PaH/Hhghsx
	 kVPtcuBJCYGKbvDCnW5Ny+RT2a7exeOk0lSPUtbI9E4hWW/oJd/yj8drd643daDSatTGF
	 g53PqyEx3yG3mKbtnolRKF03qHaFtna+qovkFwsTH0WrFo0dmP7sFCQ1KWEgCzPzLuk3V
	 0spmcgBfcUW5kbksipmPdzsE0C+V7NImWqq8xOKv0MRxjOVJwyBluz4JPmFB6BKw17zVc
	 0sVGbU9R6iN6O3VUFwICx2sH7OTabR+gzbv21Jbmw14njPqUzyxV22wluRp/R10e6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ezbYVZ0K;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234F8606A31F;
	Mon, 28 Dec 2026 16:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ezbYVZ0K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/B
	/UEMNX90iqebqjDKk6fC9omFPMqic5BIr9hIjFGmw=; b=ezbYVZ0KHVJyBorWVm
	vXBNQWWRE9C6T42ykuwEJuLCS7bO5botmpAhvBfGUidEYQst8fNmjZkGhXPXNi5K
	gE0MIxoobJlIuNmyLz7DlUG2yheWA3xHNyJ5EKVmCyO5eBjZTmnSB5TBnBmkqo+X
	tWugomLg3TG+SjPJL+iOmkF9Q=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD332v6ijJrb5dZSQ--.13474S2;
	Tue, 29 Dec 2026 00:14:51 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] ASoC: qcom: q6asm: expose MSB-aligned 24-bit capture as S32_LE
Date: Tue, 29 Dec 2026 00:14:49 +0800
Message-ID: <20261228161449.5038-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-03-audio-cover-20261228@163.com>
References: <river-v2-03-audio-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD332v6ijJrb5dZSQ--.13474S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr47Cr4fCFWDAF1xCr47XFb_yoW5CrWDpa
	97WwsrKryrAFyfAF1UGr48WF1fA3y8AF9xKr1DZ340yw1YkF95XF12kr1qgr45K3y5GrWx
	XrsFq3yrurs3G37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_3kZUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BtITGsyivtW4wAA3u

The ADSP linear-PCM capture with bits_per_sample=24 writes each 24-bit
sample MSB-aligned in a 32-bit word (low 8 bits zero).  ALSA S24_LE
expects the valid bits in the low 24 bits, so requesting S24_LE produces
8-bit-shifted samples - the q6asm capture S24_LE misalignment that forced
WirePlumber to pin the microphone at S16LE.

Offer S32_LE instead of S24_LE for capture.  q6asm_dai_hw_params() already
maps S32_LE to bits_per_sample=24, and q6afe TX CODEC DMA port only
accepts 16/24-bit widths (bit_width=32 is rejected by the AFE with
-EINVAL), so pass 24 valid bits in q6dma_hw_params() for S32_LE capture.
The ALSA buffer is then a normal signed 32-bit word carrying 24 valid
bits: 24-bit ADC resolution in a 32-bit container.

Verified on Lenovo Legion Y700 (TB-9707F, SM8250), kernel build #62:
PipeWire with audio.format=S32LE on the microphone shows S32_LE in
hw_params and captures 24-bit data.
Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 13 ++++++++++++-
 sound/soc/qcom/qdsp6/q6asm-dai.c |  4 ++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ce7e9ebcd..c6348ac5a 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -484,7 +484,18 @@ static int q6dma_hw_params(struct snd_pcm_substream *substream,
 	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
 	struct q6afe_cdc_dma_cfg *cfg = &dai_data->port_config[dai->id].dma_cfg;
 
-	cfg->bit_width = params_width(params);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE &&
+	    params_width(params) == 32) {
+		/*
+		 * S32_LE capture means 24 valid bits in a 32-bit container:
+		 * q6asm-dai configures ASM with bits_per_sample=24. The TX
+		 * CODEC DMA port rejects bit_width 32 (AFE returns EINVAL),
+		 * so tell AFE the same 24 valid bits it gets for S24_LE.
+		 */
+		cfg->bit_width = 24;
+	} else {
+		cfg->bit_width = params_width(params);
+	}
 	cfg->sample_rate = params_rate(params);
 	cfg->num_channels = params_channels(params);
 
diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 2055a7b36..44a047f82 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -97,7 +97,7 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_capture = {
 				SNDRV_PCM_INFO_INTERLEAVED |
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =              (SNDRV_PCM_FMTBIT_S16_LE |
-				SNDRV_PCM_FMTBIT_S24_LE),
+				SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -166,7 +166,7 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_playback = {
 				  SNDRV_PCM_RATE_176400 |		\
 				  SNDRV_PCM_RATE_192000),		\
 			.formats = (SNDRV_PCM_FMTBIT_S16_LE |		\
-				    SNDRV_PCM_FMTBIT_S24_LE),		\
+				    SNDRV_PCM_FMTBIT_S32_LE),		\
 			.channels_min = 1,				\
 			.channels_max = 4,				\
 			.rate_min =     8000,				\
-- 
2.43.0

