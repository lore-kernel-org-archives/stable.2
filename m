Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621121;
	b=xXX0Wsehn02//ALQm93SbZZ7ye9iubcTK5efjRQ0+MaB/l+O+fSadpFXbPBDCiF1OWNA
	 gsZHHXX5ZZ2QzXrr1PMI9ArjmurDgzcwqOY6ICkI0l1s7ctarDRttaaPxA5fq0SJc7c73
	 5EPp5TrW0vhCUZfYG7MbsonFXA+aDZ1ABWVKO8ubjWnaSslMoJ3QtAN+gha6xivdNf31v
	 V4SfFJsGBXupQJe1KHMEgk7KHmyXjmH61V+dv3P+tuaf5JYPHL2x9O43pszpQe97LUIc3
	 8nEtSK7Z1MTDKTFs3A88Y0j18hyg4znEk2BBfOiNAktYLp1+/RqBX8UdDjsWFZJaAFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621121;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=j0BiZxd3V7jQannYXbCFmdYnO/uhi4E/PNlMTDYOufo=;
	b=woApwNcsN8UTPbhUD2cNkEgFfQu2YbxgrR1twHPNiTJpT1GDjwHtVYoATW4yUH5nix7G
	 /9Vy6XnP1vCQhPIkiOWCx2PIBJIjHWw3eZqVRlyQyvN7QiiDj2lsCe/RxdJ1hVpGMlRGo
	 f123e+oWJnIYZU6dFX6egPJonbAZcGfQxUa3bB3Hvjl/2TxFMEIgHjqajijyUqqHsKszu
	 ulAy93fYPihPzXFhcUpumQVvfZo/v4ZybmQ25/IhiMzEuspNbCfeUqdK5Oy3VlsGhZAZJ
	 cC+Yy/qXgKAjpXC5fjNgZvDxGfgr8yl2X8NHLwtmZ3neEEAVXINfDnrXgn1bgGJs3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TfJHMuUy;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A80606A31F;
	Wed, 30 Dec 2026 08:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TfJHMuUy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=j0BiZxd3V7jQannYXbCFmdYnO/uhi4E/PNlMTDYOufo=;
	b=TfJHMuUy/U7BqtlSUkkvq7/qBrg/kqb4Qb0Au/0sWVn373e09jrbjhmUSpDfEp
	FqOGiOhMuv+UWHg7rAH6x7D++u9U6MFjTzZYppICwkZF0E3X+woVEs6qLZb7wniw
	iXpi6xYuVldsinwg/1ufigj/KyiUdwOtLMbWgW2omtl3E=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3nxIkxzRreYCaRQ--.29103S2;
	Wed, 30 Dec 2026 16:56:05 +0800 (CST)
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
Subject: [PATCH v6 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:56:05 +0800
Message-ID: <179862096512.3992.3158524164715507640@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3nxIkxzRreYCaRQ--.29103S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw17Cr47Gr1kXrW7Wr47XFb_yoW8Gr1rp3
	yIyF4rA397Ary0krnrCw10qr4rJayxGrWrKFWjv3yIkas8JF18GFyUA3Z293W5Gwn3G3s7
	ta1Duw4a939F93DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3zVbUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wbi5ms0xya6eQAA3U

This is v6 of the qcom-only audio series. v5 used
SNDRV_PCM_RATE_8000_96000, which adds 64 kHz (not supported by Q6ASM
playback/compress) and drops the 12 kHz/24 kHz capture rates. v6 keeps
SNDRV_PCM_RATE_8000_48000 | SNDRV_PCM_RATE_12000 | SNDRV_PCM_RATE_24000 |
SNDRV_PCM_RATE_88200 | SNDRV_PCM_RATE_96000 in both the hardware capture
table and Q6ASM_FEDAI_DRIVER capture, with rate_max 96000.

The v5 commit message also cited an S32_LE capture test, but upstream
capture advertises S16_LE/S24_3LE (S32_LE is playback-only). v6 records
the Y700 96 kHz stereo S16_LE capture test (384044-byte WAV, rc=0).

The 4096-byte capture period cap is a pre-existing limit. It still allows
10 ms periods for 96 kHz stereo S16_LE capture (3840 bytes); 96 kHz stereo
S24_3LE is limited to 5 ms periods. Raising CAPTURE_MAX_PERIOD_SIZE would
change buffer sizing for all rates and is left for a separate change.

The patch applies to current linux-next and passes checkpatch --strict.
The exact upstream mask change is compile-tested in the Y700 7.3.11 tree;
runtime validation of this exact mask is pending a reboot because the
device is in active use.

The v3 2/2 SM8250 playback cap remains withdrawn; it needs a
Y700-specific/CS35L45-level design.

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

