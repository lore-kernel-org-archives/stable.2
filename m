Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324609;
	b=4Pqi/iBmO869eJnM2tOb0DGMK8t5/s3ZAr/SOBkn6yEvnt7R+UPW3F4Ak35DCHlEwNPv
	 pVtH45d8+EzjBvwtk+paWaAMjrk5v86JSxbyk+Yt4SPXx15gstkpqyTcJe/rZVlYNVJo2
	 DtOoA+Qdyj1PnyH99tiylG4sJGgn/o/1fdv1VF3m8dtyRJQ+NFQte4cNW9pIL/PVZtA9a
	 cE1GD2mFELhOOmDVYeSAXOwGNXX/8dQWEBiiGiMF2NS0xmqOE2AvYiR1cdHq5k7n0V2wg
	 DWsOMJeWF6lUjmmk6lYq/R2u68H6K9AnCn1FqG6YJQSRbwbFfHHD0r8NtHqLsucHmwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XG2ZrIDSy1Yfm+OSl0AqaoOWJspNcdMb4HVl/NHh6ew=;
	b=1Qo9lQwTP4geJ3aHtWwqo0HmlfEzR+P5wTHq8d8OHZE0HziyQOiNeblR2kXyQco/b7p2
	 pvJdJimMEXSlTrGOp1Wykw9IOnHvYPdq1ldJk/cABG/CDsf8n0Fh/z9dQscs+yppcTzYW
	 o2SQblbcn3NKqiH5JaMcRA1RoaeRa4hzt+Xn/gShgxeJqiaEOq46F+JyCIrwLcIEN8Xxf
	 QAfgLRQaryzaT7RFn3XLCwBDksZqfadoJQnybEXMIkQsz3+4SqXKjCbvW+Dx4znB2TzCb
	 6J6b8JVt8MLGgaVkxKP22Z6WliT0yurIrS5jEKXLhPtAUFTG2v9qExe9WOZL87PM6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK3HBM0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE90606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK3HBM0w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04CD1F000CE;
	Thu,  3 Dec 2026 19:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324609;
	bh=XG2ZrIDSy1Yfm+OSl0AqaoOWJspNcdMb4HVl/NHh6ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FK3HBM0wuS/yFdxCAp3wVjrKcwlAbi4qk5blOJGGOznIUDZ8kcGhYkO+SPJOdmVNQ
	 bFm5gws4QxYeTVFVs1ajP/AtgfrmCSXoN0wfOcqAJNYE00mgo5HY/Gn8hFfY222tLs
	 jpb5hIulieZS8fz4nrO3DBEfpbWiwbVT17TwpB4g7/3LB/JbVpoxJ9aDmoYJm/RTgs
	 VKbfyrMhjmVZIaT1AvyCza/PhUyqqoBUKN+uVS2O5tvYrXhL1h6auXY3bw5ZFywkzI
	 Gg2K+dMYpm4l9JNqVQMYHPI9w+RjBt6cMwzHGrsxrnArFOhZB1Z/1bOn0KDGZmWCRg
	 a05570yl1Ai/w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marc Herrero <marcht@proton.me>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM
Date: Thu,  3 Dec 2026 14:03:27 -0500
Message-ID: <20261203190252.572012-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120223-railing-comic-6f19@gregkh>
References: <2026120223-railing-comic-6f19@gregkh>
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
[ sashal: Adapted the PCM hunk to the older context, keeping the existing single memcpy for channel mapping instead of the newer logical-mapping loop. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/qdsp6/audioreach.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 2365424a9b42b..8c15856543ad0 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1143,7 +1143,12 @@ static int audioreach_pcm_set_media_format(struct q6apm_graph *graph,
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
 	memcpy(media_cfg->channel_mapping, mcfg->channel_map, mcfg->num_channels);
 
 	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
@@ -1197,7 +1202,8 @@ static int audioreach_shmem_set_media_format(struct q6apm_graph *graph,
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

