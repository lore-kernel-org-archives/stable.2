Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405072;
	b=HZkVnNAm0qexDY+u1TPOUPdon3KJv+4RvJHcAZ1k+f3Y1+m0EmZ3UyqHrtJ3IDb+pE0g
	 2Vr8l3xFtWolSM+M73xCL7vNyD9lyy+Dn+EMKVxLDxAf0adP6XYpvqYVpvC02aS2o8qIc
	 jyqv+/OzGlP5NHf4AmABYr9qtAaScSpPyIhRfRgWsykgAryUIDAJFC4Fh+89FrHRxxuYn
	 2P5oSPxd5S4czx03k76ZpP/p83l2/i2K8EZ1Qim9WVU90DR4e+wbzqvwJZndfk4L74Ldm
	 FOvrMir+LBJWz4Obgoiat6Dare/wTQptcvBV6+je3Bztcbz0DwCWcLLIDANp7RqNMnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405072;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BxDQTc3H+U2aO7uBM+0rMTE9CRvli2hXi7Jeh8Jnhr0=;
	b=Qjh54KnnOPGtLrJMhrl6VIXJy6s7dzM7GArUbN1OM6tcYo/xBH2ABR9n95G84jkTyGya
	 2G0E3gYIObSEMOuUPnIsHAscppvSKUvgyo//eqk1WqGYzbSOUMnjAcDYr3QUE36jsGguE
	 MXpkkxrRgsgo1SNgSyWuUAwK9jP9SkffF7siwiiISFK0sA5unNHxLDBeklpGI6ox/69uo
	 4IlM6fcwL3+Yk+MhFc+1cQ4rBLY5DYjF8VA/YrbzYVG1dEBenbFMQ20g21O59UNfEaMML
	 T9apV7dWpZ7HZ71TcZIP/xcpIXz3gIzhNXLK9b78Flwqxrx4DEcoBLUCLVAacTHvpiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeOZ9GU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63E5606A31D;
	Wed, 16 Dec 2026 07:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeOZ9GU0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797405072;
	b=D8bRS5BqAKE6+G1sZQyzGBEGS5yxc9RS1dO+D+5sBHoGHTWAcgs28WO+xoK66nwO5M7j
	 C7pdAxawVzOpOL1qRMkUFKQUbSGr9Bn6uyrogoiGjsDHOQdVGAmPAAnmhH+2ql0OheA84
	 y0ry7UK8y4yj62PGYHwCMPKip+9kXaYeOFXZSuXrKBQ3sxgerVbesvoA2GOEwEJBdTtJ5
	 P6R54hX81zKC5XRJ7DjI4tiqhtJtwU+nKy5CYs3fCqa3YnQUYsjkUQQBe8XBWZcIHq+i4
	 vnCa6YmPDvoVlo/lOwYxbcv8aXcARXQ+zYQeCEJSrVSB2LvTM6eAKjpnj/D9MkN+B1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797405072;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BxDQTc3H+U2aO7uBM+0rMTE9CRvli2hXi7Jeh8Jnhr0=;
	b=riX+v7gwHX6gOLtE98fR04MzXQkIqhj9oVRjH6Q9mp4lTM07iMt2yx+sAIpjcMTkoiN8
	 zYVD5K28VApcMYZlU4SO4KNL6+wNMKm5+n4E8Hb7MarMeG3swLGEDH5j5ZMR+sDCjbFQa
	 hLuZM2W1iF7bjKwsXDEz/L+cM/wqe+dOT+CTDGyTRy4Wl8be7AGr4fEEXGtOMltWSL5pJ
	 sSb4aPxqrcvPpvJ0DIbxbJNh1tTlPRKeYL5SLEP2su2nkvcvyVfmD2wwqTvT7uQ4ri96S
	 VKZrhW7dt43vsUsqDI3mc3VArD1pgiSbUcAKED58vVGEjzLQxJdy7EII3H/61sHwX2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D97BE1F00936;
	Wed, 16 Dec 2026 07:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797405072;
	bh=BxDQTc3H+U2aO7uBM+0rMTE9CRvli2hXi7Jeh8Jnhr0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IeOZ9GU0uywszBW5TS1+Ws5f0nt4SCjAh88YWE2uLjGWqzvrW4dmiwCK7duP/hj/d
	 fZJfVZBOQqYCVmOAG97oCSlW10G0g6IJObqA7gC2ym01u9p+gobrtwTVgkNgxc7qp7
	 FkbJSYq6A9cItB1n5GXvwCsthCIqBAFeV+zIkqKtcPNo+zmmYFgiJaFoZ9RhYiRDXH
	 6eYwpcUywQPJwYylhmb4PLjPap60rRnjgv2wQwHv4PvsGJwbwo68+hSlNxJmM0iJId
	 CwRh6jOakI1LOOrhEHgA58qOsOKBSrMMiVI3H8TJK+hIlU/GjcfKQtYHgUxSFWYw5K
	 TziuOEAbaQwww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FEA25453D;
	Wed, 16 Dec 2026 07:11:11 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 14:11:10 +0700
Subject: [PATCH] media: stm32: dcmi: Clear prepared flag in buf_cleanup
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
Message-Id: <20261216-kbug-l2557-v1-1-33002bef6db6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAI05ImsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3eyk0nTdHCNTU3PdxGRjcxMTixSzFHMjJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAFXBbZ5uAAAA
X-Change-ID: 20261216-kbug-l2557-ac37448d6d72
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, 
 Alain Volmat <alain.volmat@foss.st.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-media@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405070; l=2358;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=4ISRHt6jzY9BvSk3Ug/PVZnGGeguMe9/tFse0STI+8Q=;
 b=CBE+AThXSLP+Q5M8j9mp12YBfsQB2pI9szT9lryC+28xHsRReNAhOv5Av3kOgkXhKhWmrD4lx
 Jye01NdfTM7DXDDRJ0GOAS82aUGl2U1uWuIR9bN4rpr1mv+irIqCVj6
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

dcmi_buf_cleanup() frees the DMA descriptors and sg tables of a buffer
but leaves buf->prepared set. When a DMABUF buffer is queued again with
a different dmabuf, vb2 calls buf_cleanup and then buf_prepare on the
same buffer, and dcmi_buf_prepare() skips the rebuild. The freed
descriptors are then submitted, causing a use-after-free, and the
capture is still written to the address of the previous dmabuf. The
descriptors are freed a second time when the buffer is released.

Clear buf->prepared in dcmi_buf_cleanup().

Not tested on STM32 hardware. Tested under KASAN in a KVM guest with
models of the DCMI registers, the DMA engine (built on virt-dma, like
stm32-dma) and the sensor. On the unpatched kernel, queueing a buffer
with a different dmabuf gives a slab-use-after-free in
dcmi_start_capture(), then an oops in vchan_tx_submit() on the poisoned
list node or, with CONFIG_DEBUG_LIST, a list_del corruption warning and
the next frame written to the old dmabuf. On the patched kernel every
frame lands in the dmabuf that was queued and KASAN reports nothing.

Found by a static analysis tool.

Fixes: 9b6f6208f40d ("media: stm32: dcmi: only create dma descriptor once at buf_prepare")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/st/stm32/stm32-dcmi.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/st/stm32/stm32-dcmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmi.c b/drivers/media/platform/st/stm32/stm32-dcmi.c
index 3d774cb4907b..3e1de0a34425 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmi.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmi.c
@@ -647,6 +647,8 @@ static void dcmi_buf_cleanup(struct vb2_buffer *vb)
 		dev_err(dcmi->dev, "%s: Failed to free the mdma descriptor (0x%x)\n",
 			__func__, ret);
 	sg_free_table(&buf->sgt);
+
+	buf->prepared = false;
 }
 
 static void dcmi_buf_queue(struct vb2_buffer *vb)

---
base-commit: 870d766e75582759e2cb3d214a4c39aad4b031ea
change-id: 20261216-kbug-l2557-ac37448d6d72

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


