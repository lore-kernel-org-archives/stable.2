Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657051;
	b=PjbWPhvyTqnCM0oHiLfBF+vTnH6IkIVKQXU2/6Oks5juFKDGnKC83YGQR6B5A6dDa2DF
	 +gc4FjDlWsR3zMJHPnr6U1BWSgtGaHP+huNmdBrlYdfGigLXHTCwT02YLJTzrMjWQY3Tq
	 yXiW9qoEhWRidHpeaDNOBvo2xDWY+/9e1aaCApYgJoy8n5hxA/bSii8CGRLokchUApngu
	 6d0cmKhXiRAGI1aKilhke9C9s25/f+xymcKzEFlw/woDUFCZSdCIEcBunVCa9EZj3myws
	 F3YokdZylhSkkgrsMFIN98v4KbR7WmtIlEo83YLCJ5nQku7YTmfcY/KiZhpcEWuo8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657051;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Kl7I8iwlGl3+/u70vSFmK/Ov8tiFQBkeOk0Q9btUaB4=;
	b=SJt3BdC3WshMn/2/9jZdex2WRniqDPsDHpXNGOAVD82n/a2WK3WnmVpfDL80IPlkMKAL
	 cZnVPPFnKVWfKvcKY7OeULoUktK9VMpFU06tjqnEb2280FOBsBSeOKif3DjWtiyPUOBJ9
	 vWdgUN0sC5zKh26YVRGYZxcPxAHkfOCBjU+bHylSvKOxfT3fC7FwiKLJctYo1OV4n9jk4
	 6ZyldTZT2XK2Sd/wtHgYCkPn5ZkLy7FWehUSmVjtyFqBCQO/Y6kL7gRCGPJykpnGHb7Xx
	 Y0J1/D5V3jO2EWPRYFWDSgKCz0EghPG4twHdenYTKW4HdQptvWZjrjdT3veIxeP/JIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seaslug.moe;
	spf=pass smtp.mailfrom=rsend.seaslug.moe;
	dkim=pass header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=x+Qrn6Or;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=dBVhYHea;
	arc=none smtp.remote-ip=23.251.234.53
Received: from e234-53.smtp-out.ap-northeast-1.amazonses.com (e234-53.smtp-out.ap-northeast-1.amazonses.com [23.251.234.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F07606A68B;
	Mon,  7 Dec 2026 15:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F07606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seaslug.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.seaslug.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seaslug.moe header.i=@seaslug.moe header.a=rsa-sha256 header.s=resend header.b=x+Qrn6Or;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=dBVhYHea
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=seaslug.moe; t=1796657048;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=cIvyjDUNHSVUp/Q2vJFCZxTBN6hm5FZPpVP4qp88+vo=;
	b=x+Qrn6OrbAVkhU839crJf7z+tcQZz/8h9YaWFQOGMTCfYhvcKoBstF9BGFYxBSWf
	wJnQ7RAvRkplm/2VPLYui+NB15du83jWZvuzfzXL9kn/kbvmTLJ1bXh4So8Lnmq7GeI
	PquMqYWbFusXjiIThjxnUgsA63tQvwrwGINM8bIw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796657048;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=cIvyjDUNHSVUp/Q2vJFCZxTBN6hm5FZPpVP4qp88+vo=;
	b=dBVhYHeaGv/FB/aHHrweWWgf5fPOzZE7yEZGUzNIKu7OHv4Jftgk/OvOIx09kSax
	MasjgGXuExm5DsaRZZ26t1cK0WkyKVGcfsTqC3mLOm5Xu4AI1Du2Rb6XH+IHGEMp+v3
	H5M+y/r+Yhma4v2f078H7+p0H/TwcXWakYBsmjlg=
In-Reply-To: <cover.1796657039.7a3321e242b0@seaslug.moe>
References: <cover.1796657039.7a3321e242b0@seaslug.moe>
From: Jiekai He <i@seaslug.moe>
To: srini@kernel.org, broonie@kernel.org
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate to
 u32
Message-ID: <010601a2511aeb17-0f405f3a-7ff9-4b3d-afe5-b398aee9feb1-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 7 Dec 2026 15:24:08 +0000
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
X-SES-Outgoing: 2026.12.07-23.251.234.53

struct q6afe_cdc_dma_cfg.sample_rate is u16, but the value written into
it comes from params_rate() (unsigned int) and is then copied into the
u32 sample_rate field of struct afe_param_id_cdc_dma_cfg before being
sent to the DSP.

For codec-DMA ports at 96 kHz or 192 kHz the rate does =
not fit in 16
bits: 96000 is truncated to 30464. The DSP rejects the port
configuration and q6afe_port_start() fails with -22, which surfaces as
snd_soc_dai_prepare() returning -22 for ports such as
RX_CODEC_DMA_RX_0. Rates up to 48 kHz fit and have hidden this.

The field is only accessed by name in q6afe-dai.c and q6afe.c, and the
packet sent to the DSP is built in the separate union afe_port_config,
so widening the field does not change the wire format.

Fixes: 150b2e86c54ad09c26e60f32925aeaf1fca1a5d3 ("ASoC: q6dsp: q6afe: add =
support to Codec DMA ports")
Cc: stable@vger.kernel.org
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/qdsp6/q6afe.h =
| 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -197,7 +197,7 @@
 };
=20
 struct q6afe_cdc_dma_cfg {
-	u16	sample_rate;
+	u32	sample_rate;
 	u16	bit_width;
 	u16	data_format;
 	u16	num_channels;
--=20
2.43.0
