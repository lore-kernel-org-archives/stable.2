Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622037;
	b=WZWGvXQBLyLrlZq/LgHo1VDVOIpJ/51nOIPnEGPxg/LZ0nRM7aZ1FvCzvKzGYLLBni1v
	 y4vZFhvKXXfJtRf4ZUoYi+4QBBLxf3uk/wBX88vSc5VVI1n1foU8HF+mnQ6GBA9MtCvhP
	 wkegporebjfBdbuMxf8aLls0i1bU+SYv6Qfd9k/CzjI49XdQ9COGWquM0M37Iom402blK
	 1EpNme/5ni2JuO3BMtezx97RCBAL72n/D0TVIIDPB15GPeiEbeBFbLEz4k3iBzHEE9Taz
	 N3pM1ota+DjgwlUJZ7/HGbPf85B9sFcjpM6nGSE0b6pAmGBDbZSG37rfXBSE/Uyjd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622037;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eDIL/SB/YcisOtgkVtHp6ECMuf5hbXATNXh7l33Hja0=;
	b=YOuvrf9yf2KlQvHtGVyrFDAe/UPuJwhDWwfHvOZFI/EUitVJBERa/1TMuOuCAY3djlR5
	 ad6NmXES3uD/97JHQ69cdBI+iBhVdVmaD+xSPutBRoLwpjrS08xLgifrwasb2BZbEn44H
	 Pjh9iKvnEuQjBrtlWh0Uq3nG7QO4uJiS0Gr/V3qlRUpwOBo+jyEkNOl0Gkh08we7Sy0VV
	 mlwCLu8ouOlv96ydxwVD2DPhmzz3DK+IhwipjIDJSb5/YYBU00yiRIHSTQO2pOXQsaWpL
	 Zf3J1uQtNN5UiYyG5wOGrBEOLbS8AmjzNTRRYKsQZoFid6i95JYjLCdqBdhWqIfcGxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i991qRFJ;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F19F606A31F;
	Wed, 30 Dec 2026 09:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F19F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i991qRFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=eDIL/SB/YcisOtgkVtHp6ECMuf5hbXATNXh7l33Hja0=;
	b=i991qRFJ9fKQ7YB7+j+PzofgfizGFUTFDKzM9EBh8Txl7926PSvUNXztDIz8Ln
	WJ6U1yNtbSP//OEkVgcWY5J3elyjbtwL8VngVwwLi8Vv7Ot9Gwmh8vHip2qBEyVq
	weLUQugIxFtesu7YRQEGzEuoLBy2pUXWcXJgd6u7MdYFk=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3fx27yjRrNiuFSg--.50623S2;
	Wed, 30 Dec 2026 17:11:24 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org
Cc: david.rhodes@cirrus.com, rf@opensource.cirrus.com, lgirdwood@gmail.com,
 perex@perex.cz, tiwai@suse.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, rriveram@opensource.cirrus.com,
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, i@seaslug.moe, j@metarealtyinc.ca,
 gregkh@linuxfoundation.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 sakari.ailus@linux.intel.com
Subject:
 [PATCH v4 0/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 17:11:23 +0800
Message-ID: <179862188331.18100.14129856246413087224@163.com>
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
X-CM-TRANSID:_____wD3fx27yjRrNiuFSg--.50623S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XFW8Aw13uFy3WF4rKr1kuFg_yoWkXFg_uF
	W5XrWDG34xGFZ8KwnrZr4YqF1fZayjkFyqyrnrtay3Kry8Jr4xua4qkrn3Ar18XrZayr9x
	KrsYg3ySy3yS9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnoa0PUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BzJzWs0yryBlQAA3J

This is v4 of the CS35L45 boot sequence fix. v3 was sent and then
sashiko-bot found two issues: the boot sequence should use the wm_adsp
pre_run callback instead of flushing dsp.boot_work and ignoring regmap
errors in cs35l45_dsp_preload_ev(), and the commit needs a Fixes trailer.

v4 moves MEM_RDY, CORE_SOFT_RESET and PM_REMAP into
cs35l45_dsp_pre_run(), registered through dsp->pre_run. wm_adsp_run()
already flushes the download work, and cs_dsp_run() only invokes pre_run
when cs_dsp.booted is set, under pwr_lock; the callback returns any
regmap error before cs_dsp starts the core. The commit also adds:

  Fixes: 74b14e2850a3 ("ASoC: cs35l45: DSP Support")

The SYNC, firmware-uid and hibernate changes from v2 remain dropped or
deferred. The patch applies to current linux-next and passes checkpatch
--strict. It was tested on the Lenovo Legion Y700 Gen1 (TB-9707F,
SM8250-AC) with Linux 7.3.11 and the corresponding board support; other
CS35L45 boards were not available for regression testing.

River Zhou (1):
  ASoC: cs35l45: fix DSP boot sequence after firmware download
---

