Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474709;
	b=duLZbYD6vdUqViNQnmVwC2mDD/FEs0aNtHqhI6M552HsePg7Y+mv7J9M5k7TghQdYd/O
	 F6VXygRDpq3R6xogVNC6F72KjH7NuEs6RakDY5x+Mo2o7DArX2LejxW+Ws9zjsxNoW0Xq
	 fIRENcUX7VSPB6JjDwGYajtAdd4fd7UH1flWACszAtLzvy37nIOMBcJHT36Gg2tViGoRK
	 9oeRYeCkBZLndZmkcapnPNDzK/meeXxomDGZbV9VtPTZFO9bPkI3SyTdiWQISw7N1ZcaY
	 N1iIJhIOq+mk1Yzx6DqWpzMFEneeGN2VhV6rv48xgOAcXxS8849+Mrrp5LmTvqUxgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474709;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=YzG7jGhFsVKDjobl+PlfvUtz9QS1AtNS5MuLLSE3pd8=;
	b=kha0ISherLKpa7MtGoevUMMjkOqGayuqmr0zajMm1xPEaocYXbx6sd4+JnwozWyrhA2m
	 ZNAi+IgfkwCf1WPp7+QbLcNToNY16fjPbHwi9YRyk529MFSmU9vlX0utlyui6CEDndZ9c
	 osOaPACVEbPa6uDTjVEIDk6mshFezfx1i+t2tpihPI/j5wz2fywhfWLqKuYXeKehUGhNa
	 R6iJlxgJLsyHTEz9dSKeUEVlAbhj++FU+89bVfUUB7ug0PRfcqVFr8YnyMAm6arOIV0Ew
	 M4Ru1mK9iKbBrPkMAXtq0QrRggi4m5w2JPEbIwPF1iRb0379IGJ+OPDQ4rcMv9eXMiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jydDY+51;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F446606A31F;
	Mon, 28 Dec 2026 16:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F446606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jydDY+51
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Yz
	G7jGhFsVKDjobl+PlfvUtz9QS1AtNS5MuLLSE3pd8=; b=jydDY+51OqrC8Bsb5U
	VMF1yDjQ4jG34YOUoyySs604d7EroLkf6CrWEmZ520zEp6qsdGWBG9gfFUtxFT0u
	eH0+m4BN/6vEhOcaOpyYeEYJ+0urmG+EjdcyX9vppK1SPfgGomncc8uWPhzFnvG7
	eyViXCs2bOwMCGKBx28Ysu30k=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P18+izJrDlSdRg--.28246S2;
	Tue, 29 Dec 2026 00:15:59 +0800 (CST)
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
Subject: [PATCH v2 4/4] ASoC: qcom: sm8250: cap Y700 playback to 48kHz for CS35L45
Date: Tue, 29 Dec 2026 00:15:53 +0800
Message-ID: <20261228161553.6172-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wD3P18+izJrDlSdRg--.28246S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF48JFykJFyxXr18tFWkJFb_yoW3tFX_Ga
	1Yga1rZFWqyrs8A3yDtrsIyrW5XrZ2y3yqq3ZagF4UKryUtFZ5AryUXrs3WFWkWrs3Aw15
	W3Wqgay8ta4IqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1BbytUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B9ZXWsyiz9dtgAA3x

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 sound/soc/qcom/sm8250.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index ba93032d9..2e74ba8a8 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -76,6 +76,10 @@ static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 
 static int sm8250_snd_startup(struct snd_pcm_substream *substream)
 {
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
+		snd_pcm_hw_constraint_minmax(substream->runtime,
+					     SNDRV_PCM_HW_PARAM_RATE, 44100, 48000);
+
 	unsigned int fmt = SND_SOC_DAIFMT_BP_FP;
 	unsigned int codec_dai_fmt = SND_SOC_DAIFMT_BC_FC;
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-- 
2.43.0

