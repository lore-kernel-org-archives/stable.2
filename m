Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325902;
	b=m5/gDXlZgyVamxJ98KtdCJlXFJMST+cZXrZGghf9tqLhS7WoQ8zWgroRCTHkEr05wc4X
	 LbkLty4smhlhO2F9Lq2VHLkFfLqCEFR5q47os5IpW503adI56LxFblQhq0N0/Nuu53Lyu
	 f+s3nnAwsrKuj7b1Eg32VaHsdPcbgq6dcCJR4WW9KRdXF4FxrYglmRZfEvJfM495/lCAH
	 px6z6GHR51mmGVJZ3iMUJ6bDqH7lJK25ETkjAAIvkAlkyqLAPDcyXonOfckE+o11kwoSp
	 pOgYstMM89CtxCoVqwt78sNW7DIMumbZ9hTbqEDMgvuR3VKhnaB+lLbFShG4QQ7OnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CMwtaG/wqFVad/T9RaIhM4y1Lhru9v6g/TEXKH5orT0=;
	b=C3CtgBd/5ptpfdmVeY/sYwGZY0mRQ8WnSlRl6l36+Dj8wREIeBuHNVMqRDVUMclg4Xgx
	 bJLTkKKFRd+vzktwqNqLKEtAYKgHOVA8z2ZqDHR5xhrAasI5POxJfC5fjNo06CaFp8I1z
	 k9caHpUT+mfioF+VYjDNSzja7OatQhEs06L0fpWAf4uQDlQbeqWi7f/+sxSWtQKO6IdZD
	 sqUqvUK8peKviUXw9A/DZHl+OilsEIluzpxW6rjkTXvsGvPXTWu7poZodJXXIMUnXM6Tt
	 zMSPNWo/MQZ6R1ef46AwEOoPWmBg90bFW7jPXoLIW4xEh85sQpjnSihAhb9y7G4UrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opV3XJM3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95F7606A339
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opV3XJM3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028071F00933;
	Thu,  3 Dec 2026 19:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325901;
	bh=CMwtaG/wqFVad/T9RaIhM4y1Lhru9v6g/TEXKH5orT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=opV3XJM31n5xWVKSNmh+QGQ4cCZLJMoCp2V7b/SXjHD2WAM4yYuXda8ehVZ9GPacE
	 QoZGMR9o0Q1GQGGu7glwE3nFXpChLLVTLXf2XppNOdmmYJHsA9Ka4NHXoEjCO0dBkv
	 +A4itqegp7SqNIC+4lK4TQD03ZaD9+u7hJVI/wuK+ph44F3s+OEV6MGHEH1qDZ+wPm
	 GSSYLTyWHOUi+QOj7tK4zbED01XXuWRmiWQcjpgF+tZBZTP2CgEfbUZV5krcqIMEyy
	 NiP9Urh1hD6+ebLbD1v57Cpo5QpEfKHx+xwtMXPfObOPTmaskmvBuDzqzdmqByOmsH
	 g5PzVj3fWtj5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marc Herrero <marcht@proton.me>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM
Date: Thu,  3 Dec 2026 14:24:59 -0500
Message-ID: <20261203192421.634924-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120225-slain-clean-0174@gregkh>
References: <2026120225-slain-clean-0174@gregkh>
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
[ sashal: Replaced media_cfg->bits_per_sample = mcfg->bit_width with a 24→32 ternary in both functions, adapted to the older tree's context and one less indentation level in the shmem function. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/qdsp6/audioreach.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 918c9d3f49388..5a8910b6a7209 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -849,7 +849,12 @@ static int audioreach_pcm_set_media_format(struct q6apm_graph *graph,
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
@@ -909,7 +914,8 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
 	cfg->sample_rate = mcfg->sample_rate;
 	cfg->bit_width = mcfg->bit_width;
 	cfg->alignment = PCM_LSB_ALIGNED;
-	cfg->bits_per_sample = mcfg->bit_width;
+	/* S24_LE: 24 valid bits in a 32-bit container, see above */
+	cfg->bits_per_sample = mcfg->bit_width == 24 ? 32 : mcfg->bit_width;
 	cfg->q_factor = mcfg->bit_width - 1;
 	cfg->endianness = PCM_LITTLE_ENDIAN;
 	cfg->num_channels = mcfg->num_channels;
-- 
2.53.0

