Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620140;
	b=JjyVEJxAdkafF+66EGNIvHpin/pG7W8NQKoRTULJqyDeLyX5zrJ+Oc3QBwtt+1ZYbpco
	 VYfyD66TddXWe0Nh6Uych4n2JgfoZwnNjBJIZPZB9UHTtSa9UuhpCnF0tPccjmq7v8eZS
	 8cfIzb7BDhH9gCxooM88AJgs5OCyJ3ba62wC79nrene+aX15L/1itDdogdgfFMWjg7sx2
	 9JSa0TvaEoXgWd+uFlIQY9rwi02fqan417hBsVpj+ezzr/MKR4Bk04vfEWd8q+hF+lHts
	 i1rREBt/qvGjqHeuE0UzmMFA+Pet6RcOdGFDl3lkJjgRahZT8jI6QEijMCzaaCTWqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620140;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HCIr/ENGkMfg3o/KPqtY9ATwpYsrr/SfaZhINaz+WUc=;
	b=tl6PJP61+h/NfOIGMZ35KX3o0HdatA1+XZmL30VWDU9a4RIJlhuGEQD+a9adncynex6U
	 AaQhg/BDqErzWL5KSQU/B0LIuhCWW7rPITKdiZq7DomAADjw8I/bML1J11UIz9t8VoqmN
	 xjCwo2uZv7M1i0Blsg6ZFMXSddrYKXAJDqupZL3kVMfqO3Gc4/6HPIONXNNzXOn/K1set
	 BWXduQAj8mDKJIFU8HlOtnzNru0kQH8aH/eZT26FqpEOPlxUA1opHIwfmYO2/9hywC1Qa
	 I8byr7YH5Em5IKX6bv4puGNkzC41wdKqz+VP1cR6KG+vNgXnh6+mscHCdsmxTIheIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="nO4gMDw/";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535E3606A686;
	Wed, 30 Dec 2026 08:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535E3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nO4gMDw/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=HCIr/ENGkMfg3o/KPqtY9ATwpYsrr/SfaZhINaz+WUc=;
	b=nO4gMDw/pDWkOkl8zNUD13Q1UYEH8tvNShbuZ7TeFWD8c9PREtWAP/iwv9aO4f
	UHPO2n5sjWBlF6Z6PatgaSxnEwUXFbGsX+XasBkWQ5xz/8u/sGo+8f/t31/wtosW
	7X+MMrQSWHHLP3EwX02B5UsgoNmXUbLKPbvOwnc/MZ67g=
Received: from NUCI9.lan (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBn9JeIwzRrIyoIOw--.38538S3;
	Wed, 30 Dec 2026 16:40:42 +0800 (CST)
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
Subject: [PATCH v5 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:40:41 +0800
Message-ID: <179862004143.11796.9209166762188058381@163.com>
In-Reply-To: <179862004045.11796.8543406607782416682@163.com>
References: <179862004045.11796.8543406607782416682@163.com>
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
X-CM-TRANSID:QCgvCgBn9JeIwzRrIyoIOw--.38538S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr43ur47XF48AFyUuFy7GFg_yoW8tFyxpa
	y0kr42krZ5Jr1rXrnru3W8XF4fJ347GFnxKr42y3yIkr1rGF95XF47C3Wqgr45Kr9rGFW8
	Xw4qv34S9rsxAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcWrAUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Ar6-ms0w4oYywAA3n

The q6asm capture snd_pcm_hardware and Q6ASM_FEDAI_DRIVER capture DAI
advertise only rates up to 48 kHz, while the lpass-tx-macro already
supports 96 kHz and the WCD938X TX rate mask includes 96 kHz. This
prevents PipeWire/WirePlumber from using the default 96 kHz/24-bit
capture target.

Raise the capture snd_pcm_hardware rates/rate_max and the capture DAI
rates/rate_max to 96 kHz. Use SNDRV_PCM_RATE_8000_96000 in both places so
snd_pcm_hw_limit_rates() keeps the 96 kHz ceiling instead of deriving
192 kHz from the mask.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: 96 kHz S32_LE capture was
recorded to a 768044-byte WAV file. The capture rate mask change was
compile-tested in the Y700 7.3.11 tree; runtime validation of this exact
mask is pending a reboot.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-da=
i.c
index 57cbce2..22418cf 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -92,9 +92,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_cap=
ture =3D {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S24_3LE),
-	.rates =3D                SNDRV_PCM_RATE_8000_48000,
+	.rates =3D                SNDRV_PCM_RATE_8000_96000,
 	.rate_min =3D             8000,
-	.rate_max =3D             48000,
+	.rate_max =3D             96000,
 	.channels_min =3D         1,
 	.channels_max =3D         4,
 	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
@@ -150,15 +150,13 @@ static const struct snd_pcm_hardware q6asm_dai_hardware=
_playback =3D {
 		},							\
 		.capture =3D {						\
 			.stream_name =3D "MultiMedia"#num" Capture",	\
-			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
-				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+			.rates =3D SNDRV_PCM_RATE_8000_96000,		\
 			.formats =3D (SNDRV_PCM_FMTBIT_S16_LE |		\
 				    SNDRV_PCM_FMTBIT_S24_3LE),		\
 			.channels_min =3D 1,				\
 			.channels_max =3D 4,				\
 			.rate_min =3D     8000,				\
-			.rate_max =3D	48000,				\
+			.rate_max =3D	96000,				\
 		},							\
 		.name =3D "MultiMedia"#num,				\
 		.id =3D MSM_FRONTEND_DAI_MULTIMEDIA##num,			\
--=20
2.43.0

