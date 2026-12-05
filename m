Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796453486;
	b=ffdmkR+ONKrZA7In0pgurO0I0o+eOt197RWSptI6hOjwJ3ccYkZBUr9MvyYlK+rgRTjM
	 o7Co0T1eIEexU93YwLN7EH/JhAhg0HdkfgwbUc+qRGc0Ei/vw0E9Q/mjYjIaRYfSAivPJ
	 uNypNReSna3SaaAYj7SJ5Pu+GgwVTrCRPyWuoQq83eY90k9qqt0ufUV97iTmOKdH32vrD
	 TgHt5qLuKvPyHQVJ2Fl3pqLZhntlnz3XhCWGCUZsmYM9wDMnZZzJcNeIWE6eRde0Kdf+t
	 XgtNSnb47TgEHYl+p6SZDrHyMacBlGpHs+Ucf+09cNpMeHnnDuILqUsFBi8rNnAD48w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453486;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DStHvsdFhMhwJFitkhrh4rF6svz2i0ZcCqhQSS2YCqI=;
	b=DA41wwOFW+WzIMwdSn2/NTliq8RHd3Ra9k0+pW7nS66A1vDGtsmdnqQuBHwRAXFKjZ5j
	 NMysfO0q2ieENTL4H6XcD0Sz2wdSNDAe5ueoYAap4aVecy8CdQCD0Mpt3cjO+OquZxzYe
	 /wlkBHQfHASCnwUmMpBKVpjXx3030wVdypYAanAe9JWgDvraSMQXOSog0ijTgigAax+JI
	 wORm4skpsNDfwUIzfjfsE/luoXAR/g+nVpYo+DaxZ7JRTsvKhRzMYguTO6hvLDeqUzBX/
	 yp/IxpL30qhAWSpaGu1VoHltxrbTFMCOlFabl2MrMG7GIDe9GK9AsojFKVpkm3nNwYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wah3Xr4u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468DB606A32F;
	Sat,  5 Dec 2026 06:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wah3Xr4u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796453486;
	b=Bkiw1T0w6fK0ZzpS7oXab7pYI6DsajbCstzv1O8dT/5XTWOo9YrDPJmQjTyysNP5HCNU
	 oJHhwa/Vv+z5e2PjC9ohwj8jgE+JfJP3RIVAtP/qrnFYhlbcgFRwCs7STf446pGfxpctV
	 8QhMv3u25O74ImDKEAzzcT9MuY5t6xgvxNU/Nl0ncFLMWsGQPK4HmRAR+jwzxqXX6pRlp
	 iH0qZa0q+vBBY8JOxn8ctxePFSSQlydXUje39qL+P4Sv24ybZVmoqd7z+skisJSM69NYh
	 t+30xSEAym9inltcrBhro/bKIKdcnVUokPFURKpsYt1+yKwMcLuCreVfcQHlHG/WBvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796453486;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DStHvsdFhMhwJFitkhrh4rF6svz2i0ZcCqhQSS2YCqI=;
	b=tSU5POfjYMWrcIJ4LjtsFpuP7KW90ZvTiNgfhMC60vKvzYzkkmEew7RcdtccraOAaQKJ
	 lFk9LlwltAZJ3OToZpy3McnT5+GU/Ade4gwAQxGax5nlG/OANL9FE/p0ZqXxw8B1K8A/9
	 MZVcGaU7ooLzu17C7mxvSRB0dDI3kOLYMgXW/lJoBAZoOzpAr5X45JincEVBAvlQ5bBwF
	 wcVeuJAgzjdc3EiMKQNTeFzSjSnHkp9lJwrIxWVu+LSL8K82UDQCDYNAf08DcuAppd0WJ
	 VKibl9ETOCxnSWmaqio4oyLCJgvFlKFGGsDe1EsLj3zXYtimVA2TUAk65ZQiHDzAOBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 919DC1F00A07;
	Sat,  5 Dec 2026 06:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453486;
	bh=DStHvsdFhMhwJFitkhrh4rF6svz2i0ZcCqhQSS2YCqI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Wah3Xr4uRB+0lo5N/nXq5P68ZVtqdCTxdg3wmmmVYihJaGyi912NNWrGG7fAQ5LOi
	 /YArItDL7PACdg+3ClotrD2ONHpcAnX86bgh8q97MBETwFU8D6NEaE5y+HvD6zwToq
	 a9AdOozgECKvY3yeZt/BJ0C0GrSO9ulnMyoUZ0qTZyZdzDGT+2Ah7g+UN98N9wp3By
	 mWLVExRpheRw+2EykuWlAIW8rOBl6bbMBKy3Kj9lkiz47jqrOgKsR1tLQrCv8sYYEZ
	 /bgDHcGsWHtY1/bVSNthbLcJDV5vOxt30hqCi9F/A/f/fC6UtdtKCNX/gCq98/BN3X
	 R8t3oego9/Hyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24F07501C6;
	Sat,  5 Dec 2026 06:51:25 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v6 0/2] media: verisilicon: Fix VDPU2 decoder error
 handling
Date: Sat, 05 Dec 2026 06:51:23 +0000
Message-Id: <20261205-vdpu2-errreset-v6-0-efd43e527e33@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XPy2rDMBAF0F8JWldBr5HlrvofpQs9RolKEwfJE
 S3B/x45IdTYm4ELc+4wN1IwJyzkfXcjGWsqaTi3oN92xB/t+YA0hZaJYEJzzoHWcLkKijlnLDh
 So43pGJO9tJI0dMkY0++j8PPrmcvVfaMf55Z545jKOOS/x8XK571Xeb8ur5wyGk20ikmnrbQfh
 5NNP3s/nMhcXsWCC7bhonETFUYA1AFxzeWS8w2XjbNOOkBwIWi15mrJ9Yarxm0P4Lg3rn235vD
 PBVMbDo2jB8f6zrbplnyapjuGK1h7ugEAAA==
X-Change-ID: 20261115-vdpu2-errreset-8688700393a3
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453484; l=2923;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=0h4MqftdtYBNSK78RD6wet/Iw2915Q28UyGTaL+oyiU=;
 b=vuJ6jbaEuEF3EOOTh277mM2bn9ox3NHgQrsZBXSTU2w9T/mfDPz5l1dVfrgb5F8Dm2X3xTupe
 kPOmhku/yKOCFMWorXVMfQE26c6BcpdH1OkSMwjWU3smZN0ZkjnMlEG
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

The VDPU2 decoder reports failed decodes as done, and after an error
its interrupt handler can finish a job while the decoder may still be
active.

Tested on Orange Pi 5 (RK3588S, VPU121) with KASAN and lockdep: an
MPEG-2 request with an all-zero payload, run twice, raised buffer
empty; the handler reset the decoder, the request failed and the next
one completed, with no IOMMU fault or timeout. 88 MPEG stream decodes
are identical to the unpatched kernel. Two of the 88 are 16x16 and
32x32, below the driver's 48x48 minimum: their output was garbage before
and is unchanged, and every frame now returns an error. 1300 + 186 error
interrupts, no
reset timeout. H.264 MR8_BT_B 25/25 and VP8 61/61 pass, JVT-AVC_V1
results are unchanged.
Build-tested on media next. Buffer empty was hit with MPEG and H.264
streams; VP8 never raised it. RK3399 and RK3568 untested.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v6:
- Patch 2: soft-reset only if DEC_E is still set, the bit G2 also
  tests; poll the reset bit every 1 us; log ASO errors; add Fixes
  (Sashiko)
- Link to v5: https://patch.msgid.link/20261204-vdpu2-errreset-v5-0-ec5b097a5b0b@gmail.com

Changes in v5:
- Patch 2: also reset and fail the job on buffer empty, dropping the
  keep-job branch (v2) and the DEC_E read (v3): on buffer empty the core
  does not reset itself and stays enabled waiting for stream a stateless
  job cannot supply, so keeping the job leaves a running decoder that can
  only end in a timeout (on RK3588 it read IOVA 0 into an IOMMU fault)
- Rebased on media next
- Link to v4: https://patch.msgid.link/20261126-vdpu2-errreset-v4-0-a955b1c8b119@gmail.com

Changes in v4:
- Patch 2: soft-reset the decoder after a bus, stream or ASO error
  or a timeout, before finishing the job (Nicolas)
- Rebased on media next
- Link to v3: https://patch.msgid.link/20261121-vdpu2-errreset-v3-0-073b5e5bdd64@gmail.com

Changes in v3:
- Patch 2: read DEC_E before clearing the status, as G2 does (Sashiko)
- Link to v2: https://patch.msgid.link/20261120-vdpu2-errreset-v2-0-8f4ef55e6dee@gmail.com

Changes in v2:
- Patch 2: no reset after an error; handle the interrupt like the G2
  handler instead (Nicolas)
- Link to v1: https://patch.msgid.link/20261119-vdpu2-errreset-v1-0-f8fa403b6a3a@gmail.com

---
Arun Iyengar (2):
      media: verisilicon: Don't report VDPU2 decoder errors as success
      media: verisilicon: Reset the VDPU2 decoder after an error

 .../media/platform/verisilicon/rockchip_vpu_hw.c   | 39 ++++++++++++++++++++--
 1 file changed, 36 insertions(+), 3 deletions(-)
---
base-commit: d99d0a5a82f54a169b45b81a5da8a0985008a205
change-id: 20261115-vdpu2-errreset-8688700393a3

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


