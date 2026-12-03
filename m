Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325191;
	b=Z8pSx9oiwN5qYpeoMMZwHXc/+IJ1AskSrqv2TgCtkMpzKbhttFCfZr7brBKxUn23GR5r
	 Anv50HmsbblcYydTGSxrP34/OuakzHp3EDpDkYF0mfUTjqi7EyvU2PNOlPlZmBxRQgw65
	 nuiy/k+MYlHQ5KImSm1N49XDPhlhoKy2Sen1pU/6W8ojiE93nHI0n32M5eKBgTRM5CW+A
	 QVPHtbNnOuy/N6EZY/j4W7pi7Uw8cY0w6HHXT8MWGttdS8uUsEy/U+EmDNdKhmXVtX6aw
	 3q0ohzXyTu8CTqIBpVlcV5OZfEUaKAh2HgUa2Qd7VWOUTdoj3Qupd5yjbrnR1kFRM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZVAEeoOHi3adur5ySG4eOSFi/bgwToaIZd5IEXOuWr0=;
	b=XtXz31QQCPzq2iYVBGgWYABryQ8gzQmvsdCVkGui5MaNkCG9hDYWN7i94nTxRsymraTv
	 rhNQXQKNU9GqgwNUf+KI3boM299qQThxjQy3biCvKyjJly1NyTmxRf96l5bxfMniYG+Mf
	 7ZUP46GQoPyvY9pODGVR3IJYJn/s8pnNYdV0T1AcIGOTOnzOHE4Cz8bfnxzBrwvAwSQoC
	 lqv+uQf53Rcfc5FoO57u/TY/gq4BEoetSXMGpw0h0MYL/+R8bIpKvscRPqW+hI7V2wpLp
	 yZbYORnaIPlD4UwhUpm2qudCXmoWsMZAgwoNR7wfaBd2aEkw57KidRff/Ty3Z1ioETw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jI04TZrK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BED7606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jI04TZrK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EDA31F00A1D;
	Thu,  3 Dec 2026 19:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325190;
	bh=ZVAEeoOHi3adur5ySG4eOSFi/bgwToaIZd5IEXOuWr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jI04TZrKHRru0kQ5prOZ0eaL/oP+uj6QaWqezlBkvMDuuBvwTxuBd7uDzZRRozjID
	 U/dFxGOp7F9KnvqDAJzaA9Yn5oJPOOOZnaZxaAaxvocmW8ge1cF2wu+EOJ31ws9x1W
	 y/rqCAxvfdIId87R42dMXVCF2QVnNrWLyNSa1/yVNm798oyB/gwQRRu9IHfswCY3qI
	 3k7PlVrSl2B65uxrD9t7oA4DhVuSif2K1SLjpbGuN4bvnQStDPsly23ob/3+2v0+S7
	 e2e28nThN8n5FWDO3zCBTpSWI6OLrKNrkkhsd5UyzLPUbNbAjOybufLRgcavoLJSty
	 vtyCoiuAbaywg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marc Herrero <marcht@proton.me>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM
Date: Thu,  3 Dec 2026 14:13:08 -0500
Message-ID: <20261203191234.613216-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120224-unmasking-obtuse-3dbb@gregkh>
References: <2026120224-unmasking-obtuse-3dbb@gregkh>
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

From: Marc Herrero <marcht@proton.me>

[ Upstream commit feb416ba626e95b12fc238587f8fee93cae66c9c ]

SNDRV_PCM_FORMAT_S24_LE carries 24 valid bits in a 32-bit container, but
audioreach_shmem_set_media_format() and audioreach_pcm_set_media_format()
set bits_per_sample = bit_width = 24 in PARAM_ID_MEDIA_FORMAT and
PARAM_ID_PCM_OUTPUT_FORMAT_CFG, which tells the DSP that the samples are
packed 3-byte words.

q6apm-dai advertises S24_LE, so with a topology that allows it on a
playback front end the DSP walks the buffer with the wrong stride. On
QCS6490 (Radxa Dragon Q6A) this crashes the ADSP audio_process:

  PDM: service 'audio_process' crash: 'EX:audio_process:0x2:...'
  q6apm-lpass-dais ...: Failed to start APM port 113
  remoteproc remoteproc0: crash detected in adsp: type fatal error

Use the container size (32) for 24-bit data and keep bit_width = 24,
alignment = PCM_LSB_ALIGNED and q_factor = 23. With this change S24_LE
playback works on the headphone path (codec DMA RX -> LPASS RX macro ->
WCD9385), tested with the back end at S16_LE, S24_LE and S32_LE and at
48, 96 and 192 kHz.

The DSP then reads each 32-bit word as Q23, so S24_LE samples must be
sign-extended into the top byte, as alsa-lib's conversions do.

Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
Cc: stable@vger.kernel.org
Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Marc Herrero <marcht@proton.me>
Link: https://patch.msgid.link/20261116-q6apm-fixes-v2-1-ea89fb43316a@proton.me
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Adjusted the first hunk's context because this tree has an older num_channels == 1/2 channel-mapping block instead of the physical-to-logical channel map loop; the two bits_per_sample edits are identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/qdsp6/audioreach.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 3eab43e9efb32..3a61961191f2c 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1088,7 +1088,12 @@ static int audioreach_pcm_set_media_format(struct q6apm_graph *graph,
 	media_cfg->interleaved = module->interleave_type;
 	media_cfg->num_channels = mcfg->num_channels;
 	media_cfg->q_factor = mcfg->bit_width - 1;
-	media_cfg->bits_per_sample = mcfg->bit_width;
+	/*
+	 * bit_width is the number of valid bits in a sample, bits_per_sample
+	 * the size of the container it is stored in. S24_LE keeps 24 valid
+	 * bits in a 32-bit container, so it is 24/32, not packed 24/24.
+	 */
+	media_cfg->bits_per_sample = mcfg->bit_width == 24 ? 32 : mcfg->bit_width;
 
 	if (num_channels == 1) {
 		media_cfg->channel_mapping[0] = PCM_CHANNEL_L;
@@ -1149,7 +1154,8 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 		cfg->sample_rate = mcfg->sample_rate;
 		cfg->bit_width = mcfg->bit_width;
 		cfg->alignment = PCM_LSB_ALIGNED;
-		cfg->bits_per_sample = mcfg->bit_width;
+		/* S24_LE: 24 valid bits in a 32-bit container, see above */
+		cfg->bits_per_sample = mcfg->bit_width == 24 ? 32 : mcfg->bit_width;
 		cfg->q_factor = mcfg->bit_width - 1;
 		cfg->endianness = PCM_LITTLE_ENDIAN;
 		cfg->num_channels = mcfg->num_channels;
-- 
2.53.0

