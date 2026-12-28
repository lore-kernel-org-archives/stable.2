Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439454;
	b=qXesQuqUbTP6WIug50AfBFlcaOwyco7xMrp7p/00zeY4MdC20zs2IUAfbMvJ89p6Zhaa
	 uwDFUdopH8EsAiSWUuhoQrlwkQyNflL9A3MwHwrPcU5C5xZnaHD5TaYAZVVwy4AIyixeO
	 C2EiGkY7WKN2MAPPK9+8tBcIHVzk/qMqWKd7hMdPZWwt5y12gTNDJGUQNgB2B/6/5QsWh
	 EW1pB/SxHLcffCcehm0vWMZpttKzeAtNUcf/sqWecnDzl1r3qS9P7W+i8pyW7XhN0zi9h
	 ban0PG/vBiaXcYxYZsmekuJQTZ8IOegie90wHVpouOs5e16/baVjgMTUqz/wmeyQwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439454;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=AmfRysucPc+qx+yJCKtxurpJmtl+a3VBx87ASeQGhM4=;
	b=EJCCs/gdT0NHaS581ilPtgaxyhlXHfSKU1hhetsBrbbDgTLav/B5CA272axPTaKcPe/P
	 co8crVBpE0Y2aM+rhR9koZCYStmxOATozWeu8q60DNEfJgw1h+Y/jgdUg5+dy8Dqrqdan
	 iv0NI6MnUl9D04M40Exaul03K+w51Z/mfzfbmd0+LuuOGKoZV54zmn651U8Nwk2Qc/7ON
	 biW5euTP1BHjrCz5e3Xrnf7H7EpqveGYg7baod5qtH3ne7fLaAiPQktxRS1Gwz8+lAw7u
	 ss9U3iBTC5i3pDJV1uvZ6HbrxLwJcVyyptbKoZmwoMK8ZxpdvXNbXR5LGc1toZzRWiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtuiE6Qc;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413E2606A31F;
	Mon, 28 Dec 2026 06:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtuiE6Qc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Am
	fRysucPc+qx+yJCKtxurpJmtl+a3VBx87ASeQGhM4=; b=RtuiE6Qc/gCotebONt
	jyEZXCwj7/RM8PmiWKtcX3vrmg52pS89qRALFAJWN3Nr3Zwscxi2F+6BGsU7JnFQ
	9iDmZpU7hfE4+yMivDgdDm4CPugkYakCDmuKcQn3LtiR0G5MrGikqwEq9HP88SCx
	/lr3IOLFS1Nlls7gSmqcfELm8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3vx_ZATJr6yplRw--.56112S2;
	Mon, 28 Dec 2026 14:29:46 +0800 (CST)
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
Subject: [PATCH 2/17] ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate to u32
Date: Mon, 28 Dec 2026 14:29:42 +0800
Message-ID: <20261228062942.1786-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wD3vx_ZATJr6yplRw--.56112S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1rJr4kuF43Ww1ktFy5Arb_yoW8JFW7pa
	s7GwsrGrWkJFyfC3Z8KrW5Ga40kw1rGrZrJa10y3yUtwn8ur93urnIv3Z0kFWUJryDWFs7
	XFWjgrn8Ja9xJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSc_-UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xrd4WsyAdrrrQAA3J

From: Jiekai He <i@seaslug.moe>

struct q6afe_cdc_dma_cfg.sample_rate is u16, but the value written into
it comes from params_rate() (unsigned int) and is then copied into the
u32 sample_rate field of struct afe_param_id_cdc_dma_cfg before being
sent to the DSP.

For codec-DMA ports at 96 kHz or 192 kHz the rate does not fit in 16
bits: 96000 is truncated to 30464. The DSP rejects the port
configuration and q6afe_port_start() fails with -22, which surfaces as
snd_soc_dai_prepare() returning -22 for ports such as
RX_CODEC_DMA_RX_0. Rates up to 48 kHz fit and have hidden this.

The field is only accessed by name in q6afe-dai.c and q6afe.c, and the
packet sent to the DSP is built in the separate union afe_port_config,
so widening the field does not change the wire format.

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/qdsp6/q6afe.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
index 0b8c3ec13..1ac70eb62 100644
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -197,7 +197,7 @@ struct q6afe_tdm_cfg {
 };
 
 struct q6afe_cdc_dma_cfg {
-	u16	sample_rate;
+	u32	sample_rate;
 	u16	bit_width;
 	u16	data_format;
 	u16	num_channels;
-- 
2.43.0

