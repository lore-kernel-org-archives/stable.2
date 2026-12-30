Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618806;
	b=ltsDRYaRdX74H1FmUSqWIYnL+T+jJG3QWCAl/ts4E/K39GnZwgNQz23K9yqEBTyewKP6
	 pztYQX5cA3KrkX1KZ7mVlZvX6YkgZj6kv3fkeDj6/WiVoIx/2TwQFlmF2lpkpAatN4BRz
	 WYxDmZLkXJXqKZL/F9Sa1iXyGOfypWrGteto65q7BGZapl7/NlDW3MRdjEht4C5n39bNL
	 a1t1dImmna1y4sZBIhY33nQiYt0gtPSDhLjUPlmcbbJ7rBM2MU11/foLEYKn8V5bujcn6
	 vuucykImBAh69JYOwwvA1ICe2aqMO+ys3G7N4EUzktQyPLKbzyxMeF2HigG+GODva8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qfN443L9p2dM/FytkaPpUfMbgW77y672c8x2h/yB/xo=;
	b=0QD06C7by/d66YmSGL36E3sCl4QBWX83coZ3FIYXz3Hpo2+TsR4E4QSRNrkjUh2vIYEm
	 hadrQgPx5c175ni+RCexTA5uRSVn2rypGTDquod3UBqFgdPO/mofgcTmqwrPyUXtNar53
	 SA9v2fH7/MaEZAZF0rZkK0vE2GC998WZjIlVJBj+Et8c+eaKBApUNDNZkzs8xwusdUS5a
	 rTV+jNKiEoNsclWQy9xKH1ggcRcnBDd/SxJZHQok7PJ5uj4QmL69CTLw3UrVFqKwIuLKF
	 xxZqZjIk01uagfZsM2S10htWARr7K3hOP8XaSr+LUhDffMAeYfXmNA8M5ONGFgnM7rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KbMqXwje;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D15A606A688;
	Wed, 30 Dec 2026 08:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D15A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KbMqXwje
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=qfN443L9p2dM/FytkaPpUfMbgW77y672c8x2h/yB/xo=;
	b=KbMqXwje2vALFVDkktkFmbIxbpfjQsTxKWf+EUOzRPyKHCmFDbFShvfa084CAn
	L4gZUXr8FM6+gQDJ9JFcj9xEjag8+VxJPjWPa8VAoSZ0rBimXbvPI5Z/BW2+Y7Y7
	oyAuDDqbvdN5ABGQyjIT5dGRWKMXSjyNsiJhOYgULZ1so=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3O3dmvjRrquIFNQ--.63169S3;
	Wed, 30 Dec 2026 16:18:47 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v3 1/2] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:18:47 +0800
Message-ID: <179861872721.9388.5149747350842272482@163.com>
In-Reply-To: <179861872626.9388.4041115127084787641@163.com>
References: <179861872626.9388.4041115127084787641@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PCgvCgA3O3dmvjRrquIFNQ--.63169S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw13Gw4UCr18Jr4kGw17ZFb_yoW8Cr4fpa
	y0kr47ur90qryfXr1Du3W8XF4fZayxJF9xKrZrZ3yIyrn8GFn5Xr17Cr1qgr45tFy7GFW8
	Xw4qq34Y9FsxAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcWrAUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wixtWs0vmgwyQAA3X

The q6asm capture DAI and snd_pcm_hardware advertised rates up to 48 kHz
while the lpass-tx-macro already supports 96/192 kHz and the WCD938X TX
rate mask includes 96 kHz. Raise both the DAI capture rates and the
snd_pcm_hardware rates/rate_max so PipeWire/WirePlumber can use the
default 96 kHz/24-bit target for recording. The component hardware still
caps capture at 96 kHz.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-da=
i.c
index 57cbce2..fd87bf4 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -92,9 +92,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_cap=
ture =3D {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S24_3LE),
-	.rates =3D                SNDRV_PCM_RATE_8000_48000,
+	.rates =3D                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =3D             8000,
-	.rate_max =3D             48000,
+	.rate_max =3D             96000,
 	.channels_min =3D         1,
 	.channels_max =3D         4,
 	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
@@ -152,7 +152,11 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_=
playback =3D {
 			.stream_name =3D "MultiMedia"#num" Capture",	\
 			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
 				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+				  SNDRV_PCM_RATE_24000 |		\
+				  SNDRV_PCM_RATE_88200 |		\
+				  SNDRV_PCM_RATE_96000 |		\
+				  SNDRV_PCM_RATE_176400 |		\
+				  SNDRV_PCM_RATE_192000),		\
 			.formats =3D (SNDRV_PCM_FMTBIT_S16_LE |		\
 				    SNDRV_PCM_FMTBIT_S24_3LE),		\
 			.channels_min =3D 1,				\
--=20
2.56.0.windows.1

