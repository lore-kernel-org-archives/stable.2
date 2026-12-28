Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462356;
	b=TPjpTYwkWtShaHlcT8uppVY0+UNTiavm9d4y0MV264VFCdzY7jlE7nJyk0ANMJnNf9U8
	 MYMzkBsxNSd6qMBxcArcBeNE0te98vQzEsxDmx/Hl/OiM53nLaz+/8bGsbMrV4SGSXT9X
	 4slFdOVtGJazs9GfNFqig6v+xDocIPvXNLptCkF6hIBCasUgbbMExyBIGiCwMld5ByzRq
	 /BKoaUA6P8LwvibtJuhFHqZr1iaKt8pnBSl+Ay+svimTCgD46X7nzPpP2xhTL48fvecI4
	 BBLQA7UTjDhbyuKZ+pVuktCTDtnaZTArT/2I86yvSqxgODWghUXzaE1uHT+ROF78nYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462356;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uXsafUQq0di/0+D7EfDgO2xGhufvJIsZEg/NVhCvV7I=;
	b=b3/RniQYoGFM+jN5/It/gbUqKzTeWxY53duZg9X1MMHqzKqtFAUrk5jsQA6oLejNnTkI
	 B564wISWKvEdND9WhQBxvthu3GtigW8q964FYk+RjsKztUuXZteeb2gSCP0iOTRJzo32n
	 je/gwJ5Vpup+wj00e5KazmEtgCPR3ic2bzTWzwf93Rh03SDjHT/Pvu58vQG4zM+SeRuKY
	 8jjKmjP3h4eRuE3z0ZSpt9oKmNsyZeagRagLo3f9+wKKN7z40fc+2oCw5ZKu6V9sk3UVP
	 AqAwvRZ+boq69BB9Rnmss320LSmMypS9wG91hoRfsQ7sFYiRNr04e/WKKNlwtoBasQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SGNliJtH;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91D3606A689;
	Mon, 28 Dec 2026 12:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91D3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SGNliJtH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uX
	safUQq0di/0+D7EfDgO2xGhufvJIsZEg/NVhCvV7I=; b=SGNliJtHDYVKHm1oQd
	XXINhl5MZcpSOFZ1md8rOYekvI3vRW+h0lHGIrZgGvp7AhRPO+xU0ubVj1YNT0dp
	J1Y5EBfCkJUKu9tqJOXxnfG38LCpciuIyso15MfqNCqyH8iJoFgFaC4BNSlbadUI
	N4RZZBH0CGE33DbFf2jRQhV+4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXTqIpWzJrcO1_Rg--.48620S2;
	Mon, 28 Dec 2026 20:50:50 +0800 (CST)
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
Subject: [PATCH 3/4] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Mon, 28 Dec 2026 20:50:46 +0800
Message-ID: <20261228125046.3955-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wDXTqIpWzJrcO1_Rg--.48620S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFWfCw1xCFW5Kr13CrW7Arb_yoWkJrcE9w
	s7GF1fW3yUWrW7Z3Wftw4UJFWjgF47Za48Kw1IgFs7J3y8Jay5J3Z7twn5Wr1ku3W8Wr45
	Kwn8Xr93Ga42gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0gAw7UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wtITGsyWyu0QAAA35

The capture snd_pcm_hardware advertised rates up to 48 kHz while the lpass-tx-macro already supports 96/192 kHz and the WCD938X TX rate mask includes 96 kHz. Raise the q6asm capture snd_pcm_hardware rates/rate_max to 96 kHz so PipeWire/WirePlumber can use the default 96 kHz/24-bit target for recording.
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 44a047f82..3c7829d9f 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -98,9 +98,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_capture = {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S32_LE),
-	.rates =                SNDRV_PCM_RATE_8000_48000,
+	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
-	.rate_max =             48000,
+	.rate_max =             96000,
 	.channels_min =         1,
 	.channels_max =         4,
 	.buffer_bytes_max =     CAPTURE_MAX_NUM_PERIODS *
-- 
2.43.0

