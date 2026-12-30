Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618802;
	b=teVQE5m8wLsp03d8RlZhHRNh1g76YVgbDTFc0/rb+VfwhViM0aIpHYZs4mb6tgwvG31G
	 tE1JTIR/9rnxUinQYjmxghe+rKyQQOZ1a7zcglF9775IAkSYuGqYHkv+hOMRHvrup7D4Z
	 ofO7/0lQs7Cno9zUGTNNQvX3/ro77qResLX+ocC07tAxURxiXn5X6sBQX+uZWzYrTImjK
	 YjlVmNZS/CM8Dv449rAOngnyXrh9wdK2J62llMlpUKnxGxDmtIDRmnduLFso7fmI7lCiM
	 JjGKcHtQikJmHtl8uVvRDdV7cqml5MmVDJOloCnEKLhwSYcrTSYJPmnfGgdbW/iQEKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618802;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=I/UnXKgRAOw46iOZgxaf3/BoPpds+za38NvyYPVqJZ0=;
	b=UC+Gld9NThE0j+I8wlx3J1kSwYJwwL4i89lLKtXgMhHRl6MSovRs7/JtnpbyksrhqrkK
	 zt8flOy0lUtedpsnDhkGZOqcYGW5vZNJHbdOLlUzlrsGTDMwBWskA+EngSqXh70SLMH6y
	 g3XYwauq9f1UJX4cE1JCFoxtzUZMoxFNdJEQcKr+V/Db8C4K7Ttdc8qlPCeRQ5KUWjRC+
	 iOY1nLiMJlQU12D9yBiji9lceg7Z91zUM1E+03ZBc4O/8D8gc8wqhwBNePa6AhhTjGOxr
	 kEVPWffOmwZN+/zsG1N5g5SRzXTbB9wBs9sAXv5mpMKjO1F660Vowo6G70CLHCnoz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a3R4DkuH;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB68606A31F;
	Wed, 30 Dec 2026 08:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a3R4DkuH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=I/UnXKgRAOw46iOZgxaf3/BoPpds+za38NvyYPVqJZ0=;
	b=a3R4DkuHMJFp8mjY3RqSQrnj2SAos9KtD9StdopJDsYlrQviEz4OjDl1NniXaj
	PU8AREkNO26/ZDkGRyWKM/sXZFEFSZnTUfcENGZ7dIuFlnIK3TopLRkQBn+h/1Pq
	LY70dnBiib34JWkJygzlqtaFfnpZjG/iFLGFEVRrE2YXI=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3O3dmvjRrquIFNQ--.63169S4;
	Wed, 30 Dec 2026 16:18:50 +0800 (CST)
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
Subject: [PATCH v3 2/2] ASoC: qcom: sm8250: cap Y700 playback to 48kHz for
 CS35L45 protection DSP
Date: Wed, 30 Dec 2026 16:18:50 +0800
Message-ID: <179861873018.9388.8861697667021939487@163.com>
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
X-CM-TRANSID:PCgvCgA3O3dmvjRrquIFNQ--.63169S4
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFW8Zr1DZw43KrW8Ar4fZrb_yoWDAwbEka
	1Yga18uFWqvrZ8J3yDtFsIyrW5JrWIyw1qq3Z2gF47KryqyFZ5A348Xrs3urWfWrs3Zw15
	C3WDWay8ta47tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0La93UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AuxtWs0vmsw3gAA3H

The CS35L45 protection DSP only supports sample rates up to 48 kHz on
this board. Cap the SM8250 playback stream to 48 kHz so userspace cannot
select 96 kHz and trip the protection path.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/sm8250.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index 89e5259..9be9a5a 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -116,6 +116,10 @@ static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_=
runtime *rtd,
=20
 static int sm8250_snd_startup(struct snd_pcm_substream *substream)
 {
+	if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK)
+		snd_pcm_hw_constraint_minmax(substream->runtime,
+					     SNDRV_PCM_HW_PARAM_RATE, 44100, 48000);
+
 	unsigned int fmt =3D SND_SOC_DAIFMT_BP_FP;
 	unsigned int codec_dai_fmt =3D SND_SOC_DAIFMT_BC_FC;
 	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
--=20
2.56.0.windows.1

