Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138818;
	b=2GQTRCcIANukoQR0W3mSGlfKeRwvm5gujvNEmbIBvbYwKmlsoE2RFq6HO6j+kIssRzTH
	 ctJ2B0qad8ogBHcDQH2heQO5zzTtcqJHBbB8xmQkeuYYlzu8d6Ry/V+w7Wr5UDJnVHAoQ
	 jYxXlBVZ+Hc28QmDvcSAoTmmOWJN9vZXU2bLazKwljz2VAHU+2RCFGAcFeDGAf5DRV6hS
	 ibq1X0GXYjq8N1eOyCcn4JhT2L0spoU411XE2AlUkVVzaiHyfrYcn1Dx/8YR2Gs9zZ8oy
	 qk0N8DbcttgCZVGF053H2gJqNV9gGx21beHIHwn6c5BtdYy1oeGJPHnW6ggqaglxxtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138818;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=elsHpj2YmTBoRkaANCCEeSB3WYVDYBTYuS7GPNedXCM=;
	b=UZ71XUwWpR5eEzDGasa8j+YlEk05WzyFLrupynpzcwdf3BDdKT1/rnYvwaQkXKhDPgGs
	 mWf+ZupaYsHOtshoGfAW4TmZBTtkBDeyeJ2i3lZ8PvY9Y88iILV3Xu5/r7HNZHNHM/T9F
	 7PMkqpdfmvYNMYYabvxxrOSVCULxfKf9VTq/oCOvAuymjpAUQeoLXBSig1w21pfCcZgTD
	 YFYVynFWxqTcVvpy0hzikt2KLF6IOQUylkSLZ71OeTNHOMhBDJM0RPRK/bZJIIvMBDaOn
	 Jxacm+ySNMB5mzqbrjW+KCIOS3TrsZvBH3FQ9XdxHYW8L2nKZM8UiJ7r2bDAgTpdGZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PauG4q5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BEF606A31A;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PauG4q5p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138818;
	b=GAtFTC/QRAIAo+upZ4OKGjK9M5JMhC9XcVZVgyvS5a0gVzw9WafFjPW6MWy7tPuFYxHh
	 mTjb65zOw2uEhKlduNb9l1zDO5xcj5jLpfOjG4RpDDphht7JQfFrfXJ/QYlm4BjEwzIGK
	 VxKiFZCU+8Wc1M4xbJJGdUCBKHIKgNpG1gmXJOGDb64CY+RFDAQ4RBQ9vNBfQyRZ2Kagt
	 n/HyKsNGd48iu9lL7AD5Pl1eNvGehKYZ2dx6PTydqVuJkCC5lCuXQbyTX5TN3oMDkhoEr
	 v+Ty3w9+ryshaPW8UqQfBAjoZedNfyzjjxGPdeU4Syq3LgwYQ4o6HNTKKH1ZOgSbZjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138818;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=elsHpj2YmTBoRkaANCCEeSB3WYVDYBTYuS7GPNedXCM=;
	b=3IVTocuI2hkBCdXhjEGxmiIq25miwvNpAUiChjqXBFx5/90V5q1n9I0CiLd+DcM4qU/7
	 g5vXlIZ0ZQ4EwDunF5uenouqdeUYdOm+O4QT+hXtMon+bwHx0E8cZClnenpGRH1I+kWhT
	 1mWW74QNlJrEM2p6S63avY3Bx4gxTdmrajGy0lPh9W7BlaPNj5vDeUFXvvLyqGDm1HbNR
	 4Cz1cMGZKqKfSs32HF4UHrXvHnjKr9IxpLlj0Tq7Rndk2Q5dEPKKndDhF/ykkPAf21iO2
	 lqWsxEfWvJt9j0KloZCWcSUH5PkR1njIQSbsc9YsxfE5lQQo/lnnQGvD5I5QPmNpLpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4BD91F00899;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138818;
	bh=elsHpj2YmTBoRkaANCCEeSB3WYVDYBTYuS7GPNedXCM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PauG4q5p7B51KP/f3kt9UYYNCYf10NEc5ngpMN8BexOh7IPC7b/kFUb6e5GhncOYv
	 kdlvdn2yW4vdoHEO+3F58PY8VYY5qviN1nM7/GBWg2DbvYbeOHwyRgbzs7KELm2HLq
	 HeZHKnYvJWBSoDLg9szfAE6y3tXDX/vk1nDzAOrCX4z1jmM9OOvzSBAicNVNUACft3
	 VcXw4+34Alyrhn3LXzO+ZVOk3w7D0k+QX2xkXYnMM3XEIoNSdOCjwBkVqz6ZskB9fi
	 1W3urusYKMbDXyogtDCfuCvmfKd3dcDB+3CDCBlqeh/m48ciwhiYbbDz0Egu9GKzX2
	 F/r3dkVcrsfRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1DF5D4EE5A;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader
 setup
Date: Tue, 01 Dec 2026 15:26:56 +0000
Message-Id: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ7CMAxG4atUnrFEogharoIYkvgvmKEgu0VIV
 e9OgPEb3lvJYQqnU7eS4aWuj6kh7DqqtzxdwSrNFPfxEELsuSSuEFuci86GLDBOQ+5FxnIcEqi
 VT8Oo79/1fPnbl3JHnb8r2rYP828YsXcAAAA=
X-Change-ID: 20261128-b4-cedrus-bitreader-49a8ddfb794e
To: Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=1855;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Esv4GGftyOz8FYPDqpYvx1D4chNrGvbZhiN7xyAHvTA=;
 b=rBAe3BQ+oAOLE7JsTCI38VZNFR/GKiDSJ1MKgrT0K+5HyGg2TG4GlNqriBBRb7fAmRIEPAKRH
 Qp0w847aOVRBr55KsgPY/CnWFV6T50c/HEovwLy2G6jYOQhiMhR9UEU
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

Cedrus sets up each slice with its bit reader in device_run(), with
req_queue_mutex held when called from the request queue ioctl:

- patch 1: the H.264 bit skip can wait forever, hanging every close();
- patches 2-3: userspace bit offsets past the slice can lock up the SoC;
- patches 4-5: H.265 and VP8 ignore bit reader timeouts. Patch 4 is
  Dmitry Osipenko's 2022 v1 [1], rebased.

Tested on an Orange Pi Zero 2 (H616), 7.3 based kernel, with the bit
reader stalled by holding the VE's IOMMU masters in reset. Before: the
H.264 skip spun until a VE reset, H.265 offsets past the slice locked
up the board in 2 of 3 tries, VP8 decoded until the watchdog. After:
-EINVAL or one -ETIMEDOUT within 30 ms, no lockup in 9 tries, and 42
conformance decodes run afterwards match the control. On this base:
build only.

Developed with Claude (Anthropic) as a coding assistant; I reviewed and
tested it.

[1] https://lore.kernel.org/all/20220914150105.209484-1-dmitry.osipenko@collabora.com/

---
Arun Iyengar (5):
      media: staging: cedrus: h264: bound the wait for the bit skip
      media: staging: cedrus: h264: reject a slice header larger than the slice
      media: staging: cedrus: h265: reject a slice data offset past the slice
      media: staging: cedrus: h265: fail the job when the bit reader times out
      media: staging: cedrus: vp8: fail the job on a bit reader timeout

 drivers/staging/media/sunxi/cedrus/cedrus_h264.c |  31 +++--
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c |  40 ++++--
 drivers/staging/media/sunxi/cedrus/cedrus_vp8.c  | 159 +++++++++++++----------
 3 files changed, 143 insertions(+), 87 deletions(-)
---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261128-b4-cedrus-bitreader-49a8ddfb794e

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


