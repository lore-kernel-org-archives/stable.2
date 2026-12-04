Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366083;
	b=fqbc8eAOkzXXxElpcYaZ++yKKOQJfZKtBgYdH/dHqGV06H6Q/1o0bvE5NLoK61SLp/Rv
	 cgH3H2iibDZ2kCirOQk9V8JSYZ10bIYcqCGTeNN1iN9NrRsyJEvBanA/YkUlkcdVO/LyR
	 HOUN2NRWpIOaiaA4NcAvfNGyHXC/klYwqxdN4sRdg1mhYV+v//YxiK3Pht+yli/XwvZZr
	 UdUt25q8bW2AS3Lq8aXKmIaFRuxZe6/Yd9R5T1NT0p3UJnXc2vlU1HZIVpuQfk3LjjVMW
	 Ntnk6im4+nU3LoQKIzR0hO45NOv4KQU46pnhkpFL1fT3Ah5lPf6N+YukNA+d3mxMSzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366083;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dAWytczgXbr6kbROkkJDsHEyYjYVyxOE0IwtpMNFpS4=;
	b=W/E54c4oaUNsxe5yclPU1XrqjjBoFTqOCHEiLWdMJIQsQFzEtXSZRN34BvIQ0BI3Bt5K
	 Rbh+QI9pQ/Pc9jCHKRDf9yZ4uXp/KTGduD4nPBcM533cBWd53BlHiN9WYtCI43hfSX2ze
	 Ms4dYV85+vWk+mEzkCjSCRxK44l+QXBptDibaUxHTFKdU+qo2/fm9LGybT1Ix1Yi0/aPC
	 frPgB+al8YylSYVmq572LP9Xro6TpsyoZB2M+pDIMRyRN8795tgVju7R0lKTDAW/rNgOk
	 5PaniDm8GGA9TbtGxl3ru3hxX9yMZ4l71JOz/HOlKCl7m+ib3bX+76BZasJE32jm+1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMBW5CAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82230606A32C;
	Fri,  4 Dec 2026 06:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMBW5CAi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366083;
	b=CFXl6o4dqB6OIgnp3sv/hChTjoM+gWKSIbcmBc+RSHDIt/VZ13GDCrEHcpYH0Aa/Z6AL
	 D9uU63/JUoYoHA7VMel+4DbbVJ1QFLKulAV2S8g5iagohBAOHuJzM75vM83CB1oXwyTuz
	 DW6sB1N3dQ+fnquWMJgugSHsEsuwONfA8l5uv9Dw1ygQoidIgtv8scQRjqyvd2Xulw/J8
	 Dq7dT14MVmtrOOnQFBxSHmb1ohZR/pq/ryw5AtfLIXfHNer/VK2dtpqW3KE2k38EtXCRn
	 PJ0kgThGuyOYv4CKBGW4rY6imImRwEb9IgomnQ5jG0E/TWuJZONNNFIe6zesgkxku3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366083;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dAWytczgXbr6kbROkkJDsHEyYjYVyxOE0IwtpMNFpS4=;
	b=0LBFG6gZah3nZA3kJgbHNhhIh4UgYREmAbHqXSFmJqSByqL1SjgbkKCzTERMoj6wkfnR
	 wjn3b50ae/HGxBI9z0+2g9wdBqICGwgIJWawGtx2C4CWICwCBN3ORnnsBylRBcgwxZ6Be
	 aq06jksDMLk7VhWgKruUq6Wxk1j/AEfUOOL+SjhPyWkQiIL9kIZvIgdaj2KIEn/7pRKKH
	 3zrbiALrqCuHGMbyIOh9S8O/tgORyN9siaML7fa+UrSZlnRw6TIMT008Juosuq4j1YQbF
	 yzOEwQKwRK9dqCJJRiFTxFLHOi+vWX4ji0k+pGE38Y7fBOY9b3YZjyaSMTD5yetkk3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 919C81F00934;
	Fri,  4 Dec 2026 06:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366083;
	bh=dAWytczgXbr6kbROkkJDsHEyYjYVyxOE0IwtpMNFpS4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lMBW5CAimT9x/GmAuO9Ln9jnEBZPSkpP+epcrCGmkN8FIcllvQZsuIIk+FeSi70mB
	 GceKyajAzOHIcP7KTaKlLotikBSMHvNB5HdSJj8yyuMYQ90w81bflz2qzE4A2JqE+Q
	 U3cWz/K97tgDwqD0QzqYjGfyyZhe1W52RUMCpKlj94bm1rlI4wDdHVXJrIZWULDvEx
	 IVQyS/XBJqcRfLJPTCgLTmrBrdpTReMb1wtn6SKOci0PJDqGOstdwau5s2v8y4fZ2x
	 DE6NGxNEiVDtBwlZ0+jYwDMKih9XQ9kiDdw3eMkFzicDYxAjtJOGNcNRfNH3Dr5KXt
	 5n+/Xx0fa0ifg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5A884D95D;
	Fri,  4 Dec 2026 06:34:41 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v5 0/2] media: verisilicon: Fix VDPU2 decoder error
 handling
Date: Fri, 04 Dec 2026 06:34:40 +0000
Message-Id: <20261204-vdpu2-errreset-v5-0-ec5b097a5b0b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XP3wrCIBiH4VsJjzP8n+uo+4gOdH5uRm2hS4rYv
 eeKYGyHP/ieV3yjBDFAQofNG0XIIYW+K0NuN6huTdcADq5sxAhTlFKJs7s/GIYYIyQYsFZa7wn
 hFTccFXSP4MPzGzydfzs97AXqYapMF21IQx9f3xczne7+8WoZzxQT7LU3gnCrDDfH5mbCdVf3N
 zTFM5txRlacFa69AC8lKAew5HzO6YrzwsmeWwnSOqfEkos5VysuCjeVlJbW2pbfzfk4jh+KcKZ
 rewEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366081; l=2722;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=ySxUAI06D9i3oxjen5abxXYH3B7pTR3PG3T8PbxMAGk=;
 b=kj/18xQ4Ue0N/aqq54Cn8s4hBUCO52buaqQwmU2wsQna1F51ONbBY+6aQxN/jBbbizAxZ+b11
 dQGr7UvVjLBCbBnUCxoXZSgSo7JGVgm8N8TiE4qX4uYvqziGLrPYqKt
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

The VDPU2 decoder reports failed decodes as done, and after an error
its interrupt handler can finish a job while the decoder may still be
active.

Tested on Orange Pi 5 (RK3588S), v7.3-based KASAN kernel:
an MPEG-2 request with an all-zero payload raised the buffer empty
interrupt (status 0x41); the decoder was reset and the request failed
in 2-5 ms, with no IOMMU fault, interrupt storm or timeout. Decoder
timeouts over that run: 0, against 10 unpatched. 88 MPEG streams
decode identically to the unpatched kernel; MPEG-1 decoded three
times without a hang.
5 bus errors, 5 timeouts and 3 buffer empty interrupts, injected by a
test-only patch, each reset the decoder once and ended the job; the
next decode was bit-exact. 1097 resets in error-stream stress, no
watchdog; VP8 61/61 and H.264 conformance unchanged.
Build-tested on media next. Buffer empty was only triggered with
MPEG-2. RK3399 and RK3568 untested.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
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

 .../media/platform/verisilicon/rockchip_vpu_hw.c   | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)
---
base-commit: d99d0a5a82f54a169b45b81a5da8a0985008a205
change-id: 20261115-vdpu2-errreset-8688700393a3

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


