Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657054;
	b=f9ydTEg/WdbYEA8ogVTufgMxMEt97zhU7U6jtZMPBqQZPGFu0KjFJLTyQUhudJCEBQES
	 Qmfyv6FKexrG8vnNoTcRPriVqacdnBG+5u4kp9Ow472eiEJSbiBWGCMcyaUThe9WZ5Wfo
	 rbTPVWrsMFuwnsaUrfLl83gn4xRCp0Ek47GwFGC+bd1025U989pSq5hWeX6wyyQDid3Tj
	 Wd/LFOeVHJv0VYwb2JZKSeS2o/O+pJ5GUh9N4raRSvDxjBN6fg9vobmxWNxN6Vf8sJX3v
	 1G5apRgIiIGSqOWwcSRJbxKPMzRJRzQHYVdoNJjLNmXBUPg5HF6uRWJ1w15UMwF346Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657054;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:
	 Feedback-ID:X-SES-Outgoing;
	bh=aJg/jn2ig0hbk/sx/xnrb8IReXxivfXoVm3gBOFaJ08=;
	b=KwegXjXDwJcNCzHCKTgsV7CHUq4rgHD1yihfFrSJLR+RM0yyy5W3d8hqvhdXH8fyLlM4
	 1tPHmgal6eM+oPq+0CTy8Z01wDna4TVtHP6j9A4nmqsjeoUWCw7qz+pfZ71IgnElVU0W8
	 SGeNpYmnMYpfmNbFkzNfplN12ZDg6fjx4muPlHEB7LScIp/44icyC9D/Z6EFVvGYIt1gO
	 O41Ni4HZwbkX1z8j4yOrrY1Ai3KGRJ/lTO3+Lgs8/IevcCbAGAWj3fYiU+KwJG8wR8Wmc
	 NhwbRZavOSEpRKHrj+2H0MUVi7M/MJcIrBvntpfW+OTN18Bd7XdH7VJxfmXF0YfOPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seaslug.moe;
	spf=pass smtp.mailfrom=rsend.seaslug.moe;
	dkim=pass header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=BOMbw1JO;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=AcPfRwsi;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BB0606A699;
	Mon,  7 Dec 2026 15:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BB0606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seaslug.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.seaslug.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=BOMbw1JO;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=AcPfRwsi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=seaslug.moe; t=1796657046;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=O4AFAP0jWWvOy8NyUJ8NyqKfkv2gZmrFlOB4/e1OOMM=;
	b=BOMbw1JOtxRgcGwCAYSSnqCXJZIAb4EhFC0VPICfvXfKknGSjInMsCJd8uiU0o5s
	DKLwcQpwSCrvUbZI2UP5x4O/8wmH/HX8n6v3cz5ShJG/0WLxo01aG0gTQWaQXsPD+B7
	xljyyK2deDLRTgT+G7lRUWEvhDtC8lsRy7xVW3kw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796657046;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=O4AFAP0jWWvOy8NyUJ8NyqKfkv2gZmrFlOB4/e1OOMM=;
	b=AcPfRwsiegiadZy1kF1OwK0PJejvn0nMhu2ocQGPI1vTLchNZkgTdy9LDOtzH2Qg
	z94jd7JapuHASI23Sew1/M4Hoh7NMVvuZdMh+WMWLAAS2Cut3FnbtGJtuwC89j7XXcR
	B11aR4ksCvt+CbwLL10i5SWD/y9PHZVOwFM87ps0=
From: Jiekai He <i@seaslug.moe>
To: srini@kernel.org, broonie@kernel.org
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 0/2] ASoC: qcom: q6dsp: fix 96 kHz / 192 kHz codec-DMA
 playback
Message-ID: <010601a2511ae0ec-50a40828-1f2f-4113-ac43-1cc975d577d0-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Mon, 7 Dec 2026 15:24:05 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.ZNuWYJTX3AC0+KBOptCLUmfpt7SHI3IHQOkB5LcUBhBP6cY5WSpWElQ2N5/Rm+HvriE3mnDhS+CVg02tsA3KAKkClMNixvejJkY0vVdjLtRJQuD2EBZHHHT1rD84raItQTVO4CxeNwLsHKoTx4hYfcdB/UVTn0LeTis7osgztBXJRrMsmYLNe50eLAKwP82x:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.07-23.251.234.57

96 kHz (and 192 kHz) codec-DMA playback fails on QDSP6 systems because of
two independent defects on the same path. They are complementary: 96 kHz
sound only works once both are fixed, and either one alone leaves the
higher rates broken.

  1/2 q6afe: the codec-DMA port config keeps sample_rate in a u16, so
      96000/192000 are truncated and the DSP rejects the AFE port with
      -EINVAL. Fix this and the AFE port starts, but the COPP open then
      fails.
  2/2 q6adm: the device-open request leaves endpoint_id_2 as 0 instead
      of the ADM interface's "ignore" value (0xFFFF), so the COPP open
      fails for high-rate streams.

Observed on an SM8250 platform: with only 1/2 applied the COPP open still
fails (DSP returned error[1]/[2]); with both, 24-bit / 96 kHz playback
works. Patch 2/2 builds on 1/2 - its effect only becomes observable once
the AFE port is fixed - so the two are sent as one series in this order.

Jiekai He (2):
  ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate to u32
  ASoC: qcom: q6adm: mark endpoint_id_2 unused in device open

 sound/soc/qcom/qdsp6/q6adm.c | 2 ++
 sound/soc/qcom/qdsp6/q6afe.h | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

-- 
2.43.0
