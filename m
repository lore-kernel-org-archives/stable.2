Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621050;
	b=e0CbhTtBYZKa2ZW04TWz1rx/SZdGBVUPMcIHc6PYELC4N05vE3zj1eb/XQrz3dnjXcD6
	 cW8R8HiwdrnXRI+RO5PjXVEIdyxpeelyKcwjLif+/vJk7SXQrMLkjkMU0MmiEoYoL42H0
	 Pg2uFidrQDf7kG0lZjlaQPXAR1xQc1XGaODNSmr0esZqCFoP/zw27eqVGCOYzLvqIEEYH
	 uepd0mR+P285OnwP9NstuWbhnWZLbzfBxJDFPKWmHj7zQnHv9xc6ZD4k9BuHOowUwZWHo
	 2Pn5cITNvl/UrRiwGaMg5N0I73Wa0i3S+MShbVpHNjlaS96Z+0uPT1S/mVo+fWtfxuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621050;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hKv8GipSqm/bmwe2zjTgwdJJAQa2OsCuEmJ0wPM34Yg=;
	b=j8mAZGI46tw9KAAI1S5fHjIYBjCEXse5lAAy+m+dEYh5IcrXts9EhaIAIcdr9JacjnFA
	 srNPdWvBYcyAEqFvqowEvy+U0LYmsl539kR1PaFDYr4rfFh7h5QFf1ikWC943WpwES0d1
	 X2WqjpHZ/ic1ghFCDwsjo6kdClwKDQG2YVK7ggPYMAnMsPkejF/3kGNS93BV58q9gTKi3
	 7XqR56j0nCmSEI0KMBnj+IrCfSebWSNh2R9QIH96PjvMR2ueZla8U5UvaUcgGNDUP7b+u
	 b83d6+CN+PoaGCGsg3fWAMoziNmqG58th5guGEZa4ty5cR3iUwNLSBeKfQQglzwCPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HThMeI2A;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D88606A31F;
	Wed, 30 Dec 2026 08:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HThMeI2A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=hKv8GipSqm/bmwe2zjTgwdJJAQa2OsCuEmJ0wPM34Yg=;
	b=HThMeI2AKYqPFf8D1XRdyPg9TboBLVP3MQM1eyMDfP3pC5aUSWZp2pOkGmuyIg
	BdHKfZNbU95+5u7+4QIMYq3s9LwHm/NFC23ibyjbxtR5uAAJx5cDWN9/zV5T5hu2
	EuiCIDH62BbUOPmVgV7KnOpaojQf5mmQURu5v3Rlfzb6c=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3nxIkxzRreYCaRQ--.29103S3;
	Wed, 30 Dec 2026 16:56:06 +0800 (CST)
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
Subject: [PATCH v6 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:56:06 +0800
Message-ID: <179862096610.3992.11918646143100123953@163.com>
In-Reply-To: <179862096512.3992.3158524164715507640@163.com>
References: <179862096512.3992.3158524164715507640@163.com>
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
X-CM-TRANSID:_____wD3nxIkxzRreYCaRQ--.29103S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4UKF4xtF1kJrWftry7Jrb_yoW5XF4rpa
	y0krsrCr95Jr1fXrnru3W0qFs3AayxJF9xKrsFk3yIkr15JFn8Xr47A3WvgF45Kr9rGFy8
	Xw4qv34S9FsxA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcWrAUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wfi5ms0xye6owAA3O

The q6asm capture snd_pcm_hardware and Q6ASM_FEDAI_DRIVER capture DAI
advertise only rates up to 48 kHz, while the lpass-tx-macro already
supports 96 kHz and the WCD938X TX rate mask includes 96 kHz. This
prevents PipeWire/WirePlumber from using the default 96 kHz/24-bit
capture target.

Raise the capture snd_pcm_hardware rates/rate_max and the capture DAI
rates/rate_max to 96 kHz. Keep the existing 12 kHz and 24 kHz capture
rates and do not add 64 kHz, which is not supported by the Q6ASM
playback/compress capabilities. The 96 kHz ceiling is kept in both
rate_max fields.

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

