Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622250;
	b=z6d4QdwyehI+7/IOHWlszEQ/Bk8wA8myesV71kI9Sj49h3yHrV33gzDEOMFACy1Shx5M
	 OXdegQ1GCkQNXLzWBkvE42WkLl16oz/xfYotHe6ACDjCUAQqqt/Jsu2aGohy1KodHxitQ
	 yuTjPtB7W9tcpplOzAnwmaEkdwd5XJ3KtDSJMAw0x+XEXjMkpJ+USUlibsNeakFkJmiRJ
	 oMBJUHYk5TvqG/7Soi9/+WieBEfbCrCJDGzpFHBHFaKjf+Uaxx33zU+IqQlvgwBJ61zko
	 cw4KEMhil0NoNrThfiBgypk/wYzExM3YRoDIgg+Rz22GTqfsgJtyGmR2Dzl0RRv7MAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622250;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=q7qNykd+/4aaj3Y7NqNMuQze3xJo5uKU6oPBMCaqpR4=;
	b=yb6ujB23HavlXFbZ/krz5s1tQ0BS/YEFMyPyN/MNH6EAIQdhOhpxnvCq7P0jxAnldQY2
	 KcbySZBrF9RyHILMuOktUFp4oax4qtb+n6XkGc2nLD10yyWJyaanc0nJbcIDB0kHOvPyj
	 C4ppzX181ZM0fdAbgBAokWD0EeXCyEJoMLlTLs8tmWj/kYIj6ljXY+V8yx6UssXUPjL+0
	 zVksx9COY/S61EDGNj8M4TKthrcQULGmKh3aUHisC9XMLFCZfJOG4qZG27MZDK1L87IMF
	 MgMxT4KZ23HDMY4cSfG3KSQ1TCrs0/gdMIYmazBx3X6p9Kpmd0E0DrtHA2rQaRPdhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ef9hszz2;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D26606A31F;
	Wed, 30 Dec 2026 09:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ef9hszz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=q7qNykd+/4aaj3Y7NqNMuQze3xJo5uKU6oPBMCaqpR4=;
	b=Ef9hszz2+cwRS9q4k5vWzK7ZR1bz6csur+sWu0Va9LJNATZFLzF61rOKXvEoqF
	o//oQWtgjyO9tAGJMmcZcEuK+eHpal3XorFPAZB2XdwyZJuwzadlF1PPZYCmo22m
	eyQizi4naLcspVR9fjyBQ7w5dr0wnoWkzzZuR43g68sV8=
Received: from NUCI9.lan (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX6nL6yjRrJ7pjOw--.50323S3;
	Wed, 30 Dec 2026 17:12:28 +0800 (CST)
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
Subject: [PATCH v7 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 17:12:27 +0800
Message-ID: <179862194748.9920.9413415512010981184@163.com>
In-Reply-To: <179862194654.9920.5140754385607753267@163.com>
References: <179862194654.9920.5140754385607753267@163.com>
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
X-CM-TRANSID:PygvCgAX6nL6yjRrJ7pjOw--.50323S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4UKF43Xw17tFyUWr43GFg_yoW5Xw43pa
	y0krsrur95Jr4fXrnru3W0qF4fAayxJF9xKrZFy3yIyrn5JF95Xr47A3WqgF45Kr9rGFy8
	Xw4qv34S9FsxA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joOJ5UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xzZ3Ws0yvyJWgAA3J

The q6asm capture snd_pcm_hardware and Q6ASM_FEDAI_DRIVER capture DAI
advertise only rates up to 48 kHz, while the lpass-tx-macro already
supports 96 kHz and the WCD938X TX rate mask includes 96 kHz. This
prevents PipeWire/WirePlumber from using the default 96 kHz/24-bit
capture target.

Raise the capture snd_pcm_hardware rates/rate_max and the capture DAI
rates/rate_max to 96 kHz. The resulting capture rate set adds 12 kHz,
24 kHz, 88.2 kHz and 96 kHz to the existing 8-48 kHz rates; 64 kHz is
not exposed because the Q6ASM playback/compress capabilities do not
support it. The 96 kHz ceiling is kept in both rate_max fields.

The 4096-byte capture period cap is unchanged. It still allows 10 ms
periods for 96 kHz stereo S16_LE capture; 96 kHz stereo S24_3LE is limited
to 5 ms periods. Raising CAPTURE_MAX_PERIOD_SIZE would change capture
buffer sizing for all rates and is left as a separate change.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: 96 kHz stereo S16_LE capture
was recorded to a 384044-byte WAV file. The capture rate mask change was
compile-tested in the Y700 7.3.11 tree; runtime validation of this exact
mask is pending a reboot.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-da=
i.c
index 57cbce2..ff98047 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -92,9 +92,13 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_ca=
pture =3D {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S24_3LE),
-	.rates =3D                SNDRV_PCM_RATE_8000_48000,
+	.rates =3D                (SNDRV_PCM_RATE_8000_48000 |
+				 SNDRV_PCM_RATE_12000 |
+				 SNDRV_PCM_RATE_24000 |
+				 SNDRV_PCM_RATE_88200 |
+				 SNDRV_PCM_RATE_96000),
 	.rate_min =3D             8000,
-	.rate_max =3D             48000,
+	.rate_max =3D             96000,
 	.channels_min =3D         1,
 	.channels_max =3D         4,
 	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
@@ -152,13 +156,15 @@ static const struct snd_pcm_hardware q6asm_dai_hardware=
_playback =3D {
 			.stream_name =3D "MultiMedia"#num" Capture",	\
 			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
 				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+				  SNDRV_PCM_RATE_24000 |		\
+				  SNDRV_PCM_RATE_88200 |		\
+				  SNDRV_PCM_RATE_96000),		\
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

