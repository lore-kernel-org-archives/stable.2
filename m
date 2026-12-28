Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439530;
	b=KTI3igBqwPdd/kYN4t6rC941STADM2Xq4TH9uImymxl8f/YlOkCX+B92nSu5DJEhvkRY
	 BdSUgsE2RXAVlgB3ywVQZOwSJPZlBeb3We6MJNgRZ6An2rF5ugpPKydU7KcXxXYmvvHZ7
	 cp5WB28aY02JzAnm4SkoX/ENsCVwrL9CTPPhMGWSlRWDHXC2BY4YIMopamLweTJ1DRMdy
	 2RL9MqVLl81YPWfKBYrJqD1BdCG834wHa+g8+rJj2C0c8HugjVeoLm9xmo4GR4hvFQgm/
	 7w9UN1rRiq1ND3lAeGxYbNChnOAyWPUf0W1W/ygFELhvdNoy4Gy8aXsCB6fSxLSUbzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439530;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=o/oqfvZ70l1MHXm9F/3XDAqfclVfPsY8JwwtsXy/axo=;
	b=pbQFc9FGrcXNgshCczmEFBgpO+YhXmNzjtsYn2V2JRJxAMIKY9G7aC0xYjJL36ASDmxh
	 6LUMwd2tzZJ1mW1cK/2eGF7LV7Ogyw3e/JoIbPkkH9xB4Mj76p1h94bNeNDyQU4gs8A2J
	 2dwnt9zDgDVmrz4cWVORpvIfJwRxuRMFukdJo/G+SIkzL24b3n+aucHmd63oMVuGMbY92
	 G1e/2gm4Gp9SKi1F9alxX43GBVXkxmiJEzCMETKUmKXKnADSmpmqvYgNBG70chB1y1o9w
	 dZpCO/6SfPmXejRyT7O0dChZkuhmOgHWyMlRj8EU468zlsahRYb70n+1OOXM/AqSdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K3FnlZK8;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA34606A31F;
	Mon, 28 Dec 2026 06:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K3FnlZK8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=o/
	oqfvZ70l1MHXm9F/3XDAqfclVfPsY8JwwtsXy/axo=; b=K3FnlZK8eJkeJEi4Yl
	+yg93ST5+KOBdjWKfLno7uTcElkv13C9lWfz5DmX23EeIujtFmque6zR/fuO4zvM
	jTKI/2mbjqGRsUolno4GHDzMMDWQ7DJhZWVzcKrtaRlLhjJuUNo9rHxe/7RZC3MU
	tMVtQVhCeS98XBloj9THLYqVc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3X8vdATJrSCLzSA--.32873S2;
	Mon, 28 Dec 2026 14:29:50 +0800 (CST)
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
Subject: [PATCH 4/17] ASoC: qcom: q6routing: handle S24_3LE in routing_hw_params()
Date: Mon, 28 Dec 2026 14:29:46 +0800
Message-ID: <20261228062946.1814-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3X8vdATJrSCLzSA--.32873S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WryfKF48Cry8GFWfCrWDCFg_yoW8GFy7pw
	s2krsrury3ZFyxAFyUAw1rWryfZ3s7JFyDWr1UZ3ykJ3W5uF95WF9rtF10v3y5tryrK3yx
	Xry7Xw4FkrZ8Ga7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSFALUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B7e4msyAd4hjQAA3k

From: Jiekai He <i@seaslug.moe>

routing_hw_params() only handles SNDRV_PCM_FORMAT_S16_LE and
SNDRV_PCM_FORMAT_S24_LE, silently falling through default: for
SNDRV_PCM_FORMAT_S24_3LE.

When a backend inherits S24_3LE from the frontend on a cold boot
(for example 24-bit playback over RX_CODEC_DMA_RX_0 on SM8250 /
Lenovo TB-9707F), session->bits_per_sample stays 0 from kzalloc.
q6routing_stream_open() passes bit_width = 0 to q6adm_open()
(ADM_CMD_DEVICE_OPEN_V5, 0x10326), which the ADSP rejects with
"DSP returned error[1]" and q6asm_dai_prepare fails with -EINVAL.

Handle SNDRV_PCM_FORMAT_S24_3LE alongside SNDRV_PCM_FORMAT_S24_LE
by setting session->bits_per_sample = 24.

Fixes: e3a33673e845 ("ASoC: qdsp6: q6routing: Add q6routing driver")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/qdsp6/q6routing.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index d076c99f1..854cd1aca 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -1157,6 +1157,7 @@ static int routing_hw_params(struct snd_soc_component *component,
 			session->bits_per_sample = 16;
 		break;
 	case SNDRV_PCM_FORMAT_S24_LE:
+	case SNDRV_PCM_FORMAT_S24_3LE:
 			session->bits_per_sample = 24;
 		break;
 	default:
-- 
2.43.0

