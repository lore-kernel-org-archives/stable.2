Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619690;
	b=egZzm+5IFLhRBYtetM886faS/m4iWSd3TduCelD4nuZTT2o/tf1j0Tq2uxUb7HIW4HgB
	 m/JAqWPXkbPrI+2XXbGqHsTSvY6kWNCSx3qWu/tD4kW06kL78btPuYE1cj9QWhCs7pAlS
	 YHEjsX1+2LrfCEyIeFPqsnA5nhooOzM3xaB9KrsI2F9Pxb83+2MjXhQSgSUZF6CAg657W
	 7uZa2cElLfBUx1X7eLnJ9/k6qMrRvQHQuzE/Nxy359stB1ODBHz9nrDgCYgEmlznr8XEO
	 KAFF8htVyd1/u8zkmyloPfR+v+3B6egd9wBOFsQl3O4QQIIX5OM+04aNSiUMbHg/AEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619690;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qfN443L9p2dM/FytkaPpUfMbgW77y672c8x2h/yB/xo=;
	b=WZ1R1VGTBy4KhtjyJUWHmSuEXPkFYgMRf59484OCcGrBbG9XyXwD9tzVWEaA/Pw3o5f1
	 Z0cDVfg9VNmulFF9XTrHNsuF9LeGFhAtdkh3YINUhC6U7RSmAhlo8ZVY++aVYb54LQ8vG
	 q+0msbAdiTXVRCswEnmcUvU0subub6v52q8Ub3zvNvrbuucYqAW+cFmyzuaDD8XpKj1gw
	 1+VjQ2PtQpkzsj479byHxG8wMpbIJLNttspmVmGh62Hm2lPiAe4akBvRoyUATIbLjXRa1
	 0YoVGBqaOdLvwr7dlV2MklVmiUQWu068fDlvq9uE0UUz+yWdIlqS5epu6d08CThv19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pHUJdq5y;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6BF606A335;
	Wed, 30 Dec 2026 08:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6BF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pHUJdq5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=qfN443L9p2dM/FytkaPpUfMbgW77y672c8x2h/yB/xo=;
	b=pHUJdq5yERTzALkgOQ0eBLlNmszNKdfytut+be3WbvsIXdeunKljckBzbh4Daw
	FimD/WM+YjY2y+fFIl03QrtGRs24vHH64jaHPG6G6VI+YLzKY4sbv/aPpbwqjBhr
	c5yrHpWTzMT9ke/XCVNXPRVag4MOoh03tRAebu+APgW8A=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAnL5jPwTRr1oiWRQ--.45088S3;
	Wed, 30 Dec 2026 16:33:21 +0800 (CST)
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
Subject: [PATCH v4 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:33:20 +0800
Message-ID: <179861960049.8848.12380261147688923571@163.com>
In-Reply-To: <179861959953.8848.1038507440272515679@163.com>
References: <179861959953.8848.1038507440272515679@163.com>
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
X-CM-TRANSID:_____wAnL5jPwTRr1oiWRQ--.45088S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw13Gw4UCr18Jr4kGw17ZFb_yoW8Cr4fpa
	y0kr47ur90qryfXr1Du3W8XF4fZayxJF9xKrZrZ3yIyrn8GFn5Xr17Cr1qgr45tFy7GFW8
	Xw4qq34Y9FsxAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcGYJUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xGMkGs0wdHKMQAA3S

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

