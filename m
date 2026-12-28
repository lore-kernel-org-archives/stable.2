Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462354;
	b=0mcX8vxy/j3vtqaogx+xL9eg+JwJQaf9pSxafAh3F6YracOCLLmzDA8Wa+XXmjur95bd
	 O2Sr6/0wb0L05I87OTmfHT0rmvFCUB/QpFHIE/fI8noP/Pz6kkT5Xac18sX4FX0slSDsg
	 kc+JTSuVhCcIHdqvxZpsb+nn1MWjfywdUeP5POXriAvWKAcvIdYkfoSe4b8sNr0+f1ohP
	 /btDw1WPKjuFpS4nmXhgofjnmZ1yKnJstJnfhT95yGh+fgVS1N4Vb32kWeWsflxB87LYG
	 Tv8z1BxkeMlWZTJzQ+LbFhgDCVj/Cbg6dtsMfbJtqI9+TkqC2IE1rt88yw4YOAT13Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462354;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cbhx/X87tQF4ilUuPVbZJlTGhD+zQF66BkIg4VnTKwk=;
	b=WcJTnBP3pMFTAeplKKydxv+DMUXbg/iziJByYMD5PZSQFQBqgvBFBUwl3fNj9BPVGCRN
	 Ry5A74zvPHgAQQYK9GU1ANnv+rT8AtiQgOCGm/TVD42ZoYVhw0mtPWckJQkpwFA+5sxE2
	 A9322TB3WqDttFSv8VQTAsY/ux83gTwp1g2uo8VM6rUE6wzekMOXj/0cPhpUTScRdaTzL
	 AmBXVA7xS5O7liKBpGmiKBPNzzUZaccKTN8CGWLo6BWC571rOBIPe5XwHx97oORA9ovAE
	 EBr0M0HAjdZfyI3kUfmwGe6NhAM4NBpj/a4Wo02lGeXx3kkrM06lRj3RbSDG4QK3W4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BpW8oueW;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5774B606A68E;
	Mon, 28 Dec 2026 12:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5774B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BpW8oueW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cb
	hx/X87tQF4ilUuPVbZJlTGhD+zQF66BkIg4VnTKwk=; b=BpW8oueWW0GvrIQ6lL
	gChfk4uG76JdkMinEscUh2ytExytMRva8k8jpHKfgWW04Zl6TVCyoQevI1Ol5GUA
	7/0GfS+ayH/AFU0SiegzBBNAPx/sGgWRBbRLzgUw/3P0s+dO/V3ydOUfCB2L98Yd
	oT1aejjivKdqi8dS8V+v24mh4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P55JWzJr5A70OQ--.4844S2;
	Mon, 28 Dec 2026 20:51:22 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] ASoC: qcom: sm8250: cap Y700 playback to 48kHz for CS35L45 protection DSP
Date: Mon, 28 Dec 2026 20:51:17 +0800
Message-ID: <20261228125117.3969-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-03-audio-cover-20261228@163.com>
References: <river-03-audio-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgD3P55JWzJr5A70OQ--.4844S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFy5Zw1kXw4kWF4UGFykZrb_yoW3Arc_Ga
	1Yga1ruayqkrs8A3yqqrsxtrW5ZrZ2v3yqq3ZagF4UKryDta95AryUXrs3WFZ3Wrs3Aw15
	u3Wqgay8ta4IgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0gAw7UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7ApQVGsyW0rosgAA3w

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

