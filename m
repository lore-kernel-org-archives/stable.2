Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762884;
	b=jPwxCY1ICHT3p6JHSbg7ft2d6kwiTGr6WRdUOcEkbSIEmOByF7XD9WjcaD01qnWmk5c+
	 hi0u2F6TLOQvcPwa3rkOpXvkSTDw1CWpCqN61Pvn50OqPCgZ5Pci8EeoxSxBLw+/ZpZiK
	 D3CN3C2CjMShTXSt3coGT6Ccf8YgtYFvtrtJ8b5fASV+Pa5kDOOXGIoj6hsU5/lj55RCp
	 jyrskxlQ+AfjJEhQHKZE+BPwi3l6s/Yw4z0HTgi0TSTqV7X3gthXftaF6VXq21dguDHI7
	 mWvvjki5czDTdHJ6Q766QQthI9GAWEPA47x23By3xvgFLj5vNwIrf2CSbMm9TQ/TFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JV29fnO0Lg990ytLPFJGSziGbvRzE4DmGHd0p34tDjk=;
	b=t1AYQw9gCk4U8YoL0Qo+o0XIgjyKJnstdtwE0tdZs4EdoPNnW/IcXCq3xWqDhDkwd0fa
	 lfhoG7lag3Fklx3QSnnDtaS5UfmJ+3W9SJco4W+PzyMwtDTI4LxxpQELOtACH9gXiT+/p
	 birYFMQaxJ3Z5Hmf8e4Y/NazJ6uZDgZ7r7x+ofMX7wVSxN63kY7j/XwQc4mpZ4OqxVmXZ
	 ZTux5NQHQHqKb1D6gLy/EKp7aQuT7AkJa7yOYEoKQTSfqE31/DiQhrCnVWE410rkpIj7F
	 8g8cfQ8obbV3AVtj0Fl3UQKo9QdXbC/qyYhEdlBErVNauf9Nll+d4caSBNMmBvSbKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqJXd+7m;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AE3606A68F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5AE3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqJXd+7m
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5008883f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762882; x=1799367682; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JV29fnO0Lg990ytLPFJGSziGbvRzE4DmGHd0p34tDjk=;
        b=oqJXd+7mE3OwrBbINFfDX2t/SBiLPpWhmwIe48GGJkePM7J4k/jJWUgeS4Rk/+XwC9
         t55svi7MCUYkilcWnxlVaFa5W0Plf+dku3+2ym7U53tTyY64nSXAK7/obLScgVawkfmB
         2hy1aJrmoViN2mOd/NwwZ2m//HGoGGaONR0wFfNie42jKY3vjlFgib9snhJW94WnO3iL
         JMPlgiK4oXVEzlNyQjHbOf4vtkKgq4MpOrVwmZrPDvbWiiCFQ1ltB/O+0BvOyqLPz0fd
         mTczcFGaVKcgxyPolvbF7K1Q8MThP86lcuEnPOKJglJ9ErYkGPWsLKQRXL7Fj/OQ66yE
         k02w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762882; x=1799367682;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JV29fnO0Lg990ytLPFJGSziGbvRzE4DmGHd0p34tDjk=;
        b=fLg6tBfuetn/t36WI+UXr/Gi1W1NghY8hqIDXmUtZrHTXetUjEmibtmwCGSYm1M98g
         9d0X4zqBrT8zqvTJj15WN/i2blSP/hxIQk5sO9PDYeDz+2LGbF5SBHRgp5JMpAbnMMeP
         hHFmKlUsFpxUkellSSvae9KiUC9C1mB2igtxVLc/gBijhv6WD9alcOXNlTq28mcVxSw/
         QN42fbzwNR6YtzJtdrZSJvvnoHv3+cR4gUpSJr4KttJ0FhhVRmBNNl2h6i5KTZQrpsn2
         lxdxxtuMpAIRFYuao2d669ZFwYxd2xgJ6oiLcYfNFYusBBOgu8gzBezw9kjFY0aJNsbP
         yYDg==
X-Forwarded-Encrypted: i=1; AL+hErE84P1p1i4X65qTqqqHU9bU1zb+Jlp18lS5N+twuLw6N/jHHkYwJKaZucUwR3pYsistrw/1wmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHISgz65dOVQyapFpNhgGu+yQpSGDG1Oq+1J4cTyWj4i36bXGRz
	5iuWbO1XhxDVyf3W9ySWisNhW1wiQxBzMYZUNGYlMlwn2RK9bKdn08Vg
X-Gm-Gg: AZFdTZe/UfUQz/7wFiTttTLnqPYfJHBkgm9YEKvmPNHgfoYuJmy8GAgYXj8E7IHgDbb
	n7brEW7cm+INTDH4pr5P293XDQnN44y9prTP0s5uz53bmj4BJHf2HCxOUgKZj0Ex535PYI4q46B
	Pkox/syGBUuqiRuj9JK/kdPgleG8H74wnA7ZHq/iVJb0c+o7AHokJVtY17Yc7KLkaWI0DxDF83k
	JQVNdlPYAivExz8UFyefHKj4zyP3DYlbpoM0Op4540JwO8UbMN6Oel+SyKPegq1eVmzH1loXWHr
	7aX9Jw6dZkR2gSsL04BnyeRlxU2EIhXx1ENtDVrHRsQVwlw7JuLqdSCjFOnpOWX3zTa9gTIpAUf
	37nW7s6tA1CW2ftJnw+1PIY2oj6TwoMt1M0lOy46EAkssM7/jbBiSYvXVcI9H9sGMN/+8JGZmVH
	x+yUtN0bgDPTYLG3WHHuDLDa2sDkC78/c3dzdkVvkZS311n8pS5/pT72iLypcVakFMzct/+l5NN
	oXV+IOGknetqTCdOz96pEc4zIQgnFWNHSAF6WURW3nF5c9FSovTdYtX2ZN5HuAovWaXHHU8CpBT
	IwJ1cJ+7bWEWnuuSvhUmaZLfg62WownWVp6YvJokN4xHCLc3XOQf6OHYZ7HdhTqDcAo3uLrMVJs
	djRw=
X-Received: by 2002:a05:6000:4515:b0:4f1:71dc:aca2 with SMTP id ffacd0b85a97d-4f171dcadcdmr11355389f8f.44.1798762882161;
        Thu, 31 Dec 2026 16:21:22 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:21:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:21:13 +0300
Subject: [PATCH 2/2] drm/radeon: Check that async DMA packets fit in the IB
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-radeon-reloc-idx-v1-2-2ccc54b3363c@gmail.com>
References: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
In-Reply-To: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=10562;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=Y9JYHVcEB60Ly4UJSaEGx0y0FAOpNn7sNTCTNP6m6BI=;
 b=q+lPiK/y83hj/CN46FjPtQBOTG6HhKzkY0+yFTEVYcvxYS5cmfLY57KhpXhUEFeG4j6PumaH8
 93RZ7m+a51kD0d+lB5WYuaaKEmaL/tU1JkHfezakUbdAZNq2Ic9Si5G
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

r600_dma_cs_parse() and evergreen_dma_cs_parse() only check that the
packet header is within the IB. They then read and patch the dwords at
fixed offsets after the header, up to idx + 6 on r6xx/r7xx and idx + 9
on evergreen/cayman, without checking that those are part of the IB as
well, and several of the patches happen before the buffer size checks
that can reject the packet.

So an IB that ends with, for example, a DMA_PACKET_WRITE or a tiled
DMA_PACKET_COPY header makes the parser read past the IB and add
relocation offsets to the dwords that follow it. p->ib.ptr comes from
the shared IB pool, so these are the first dwords of whatever IB was
allocated after it, possibly another client's IB that was already
checked, or the guard page at the end of the pool. Any user with access
to the render node can do this on the DMA rings of these chips.

Check that the whole packet, with the size the parsers already use to
advance to the next packet, fits in the IB before touching it.

An IB that ends in an incomplete packet used to pass when only the
header was inspected; it is now rejected. Mesa's r600 driver emits
complete DMA packets and pads DMA IBs with NOPs, so it isn't affected.

Fixes: cf4ccd016bae ("drm/radeon/kms: add 6xx/7xx CS parser for async DMA (v2)")
Fixes: d2ead3eaf8a4 ("drm/radeon/kms: add evergreen/cayman CS parser for async DMA (v2)")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/radeon/evergreen_cs.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/r600.h         |  1 +
 drivers/gpu/drm/radeon/r600_cs.c      | 31 +++++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)

diff --git a/drivers/gpu/drm/radeon/evergreen_cs.c b/drivers/gpu/drm/radeon/evergreen_cs.c
index 9196f85db9..17ec5f49da 100644
--- a/drivers/gpu/drm/radeon/evergreen_cs.c
+++ b/drivers/gpu/drm/radeon/evergreen_cs.c
@@ -2919,6 +2919,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 			switch (sub_cmd) {
 			/* tiled */
 			case 8:
+				if (!r600_dma_cs_packet_fits(p, idx, count + 7))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset <<= 8;
 
@@ -2927,6 +2929,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* linear */
 			case 0:
+				if (!r600_dma_cs_packet_fits(p, idx, count + 3))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset |= ((u64)(radeon_get_ib_value(p, idx+2) & 0xff)) << 32;
 
@@ -2958,6 +2962,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 			switch (sub_cmd) {
 			/* Copy L2L, DW aligned */
 			case 0x00:
+				if (!r600_dma_cs_packet_fits(p, idx, 5))
+					return -EINVAL;
 				/* L2L, dw */
 				src_offset = radeon_get_ib_value(p, idx+2);
 				src_offset |= ((u64)(radeon_get_ib_value(p, idx+4) & 0xff)) << 32;
@@ -2981,6 +2987,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T/T2L */
 			case 0x08:
+				if (!r600_dma_cs_packet_fits(p, idx, 9))
+					return -EINVAL;
 				/* detile bit */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					/* tiled src, linear dst */
@@ -3017,6 +3025,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2L, byte aligned */
 			case 0x40:
+				if (!r600_dma_cs_packet_fits(p, idx, 5))
+					return -EINVAL;
 				/* L2L, byte */
 				src_offset = radeon_get_ib_value(p, idx+2);
 				src_offset |= ((u64)(radeon_get_ib_value(p, idx+4) & 0xff)) << 32;
@@ -3040,6 +3050,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2L, partial */
 			case 0x41:
+				if (!r600_dma_cs_packet_fits(p, idx, 9))
+					return -EINVAL;
 				/* L2L, partial */
 				if (p->family < CHIP_CAYMAN) {
 					dev_warn_once(p->dev, "L2L Partial is cayman only !\n");
@@ -3054,6 +3066,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2L, DW aligned, broadcast */
 			case 0x44:
+				if (!r600_dma_cs_packet_fits(p, idx, 7))
+					return -EINVAL;
 				/* L2L, dw, broadcast */
 				r = r600_dma_cs_next_reloc(p, &dst2_reloc);
 				if (r) {
@@ -3091,6 +3105,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T Frame to Field */
 			case 0x48:
+				if (!r600_dma_cs_packet_fits(p, idx, 10))
+					return -EINVAL;
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					dev_warn_once(p->dev, "bad L2T, frame to fields DMA_PACKET_COPY\n");
 					return -EINVAL;
@@ -3129,6 +3145,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T/T2L, partial */
 			case 0x49:
+				if (!r600_dma_cs_packet_fits(p, idx, 12))
+					return -EINVAL;
 				/* L2T, T2L partial */
 				if (p->family < CHIP_CAYMAN) {
 					dev_warn_once(p->dev, "L2T, T2L Partial is cayman only !\n");
@@ -3152,6 +3170,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T broadcast */
 			case 0x4b:
+				if (!r600_dma_cs_packet_fits(p, idx, 10))
+					return -EINVAL;
 				/* L2T, broadcast */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					dev_warn_once(p->dev, "bad L2T, broadcast DMA_PACKET_COPY\n");
@@ -3191,6 +3211,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T/T2L (tile units) */
 			case 0x4c:
+				if (!r600_dma_cs_packet_fits(p, idx, 9))
+					return -EINVAL;
 				/* L2T, T2L */
 				/* detile bit */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
@@ -3228,6 +3250,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy T2T, partial (tile units) */
 			case 0x4d:
+				if (!r600_dma_cs_packet_fits(p, idx, 13))
+					return -EINVAL;
 				/* T2T partial */
 				if (p->family < CHIP_CAYMAN) {
 					dev_warn_once(p->dev, "L2T, T2L Partial is cayman only !\n");
@@ -3239,6 +3263,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T broadcast (tile units) */
 			case 0x4f:
+				if (!r600_dma_cs_packet_fits(p, idx, 10))
+					return -EINVAL;
 				/* L2T, broadcast */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					dev_warn_once(p->dev, "bad L2T, broadcast DMA_PACKET_COPY\n");
@@ -3287,6 +3313,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				dev_warn_once(p->dev, "bad DMA_PACKET_CONSTANT_FILL\n");
 				return -EINVAL;
 			}
+			if (!r600_dma_cs_packet_fits(p, idx, 4))
+				return -EINVAL;
 			dst_offset = radeon_get_ib_value(p, idx+1);
 			dst_offset |= ((u64)(radeon_get_ib_value(p, idx+3) & 0x00ff0000)) << 16;
 			if ((dst_offset + (count * 4)) > radeon_bo_size(dst_reloc->robj)) {
diff --git a/drivers/gpu/drm/radeon/r600.h b/drivers/gpu/drm/radeon/r600.h
index c3e7ef4e0e..db7e2278e9 100644
--- a/drivers/gpu/drm/radeon/r600.h
+++ b/drivers/gpu/drm/radeon/r600.h
@@ -54,5 +54,6 @@ void r600_hdmi_enable(struct drm_encoder *encoder, bool enable);
 
 int r600_dma_cs_next_reloc(struct radeon_cs_parser *p,
 			   struct radeon_bo_list **cs_reloc);
+bool r600_dma_cs_packet_fits(struct radeon_cs_parser *p, u32 idx, u32 ndw);
 
 #endif				/* __R600_H__ */
diff --git a/drivers/gpu/drm/radeon/r600_cs.c b/drivers/gpu/drm/radeon/r600_cs.c
index 17b2ff2387..60e1026b75 100644
--- a/drivers/gpu/drm/radeon/r600_cs.c
+++ b/drivers/gpu/drm/radeon/r600_cs.c
@@ -2373,6 +2373,25 @@ int r600_dma_cs_next_reloc(struct radeon_cs_parser *p,
 #define GET_DMA_COUNT(h) ((h) & 0x0000ffff)
 #define GET_DMA_T(h) (((h) & 0x00800000) >> 23)
 
+/**
+ * r600_dma_cs_packet_fits() - check that a DMA packet is within the IB
+ * @p:		parser structure holding parsing context.
+ * @idx:	index of the packet header.
+ * @ndw:	size of the packet in dwords.
+ *
+ * The DMA parsers read and patch dwords at fixed offsets from the packet
+ * header, so make sure the whole packet is part of the IB first.
+ **/
+bool r600_dma_cs_packet_fits(struct radeon_cs_parser *p, u32 idx, u32 ndw)
+{
+	if ((u64)idx + ndw <= p->chunk_ib->length_dw)
+		return true;
+
+	dev_warn_once(p->dev, "DMA packet at %d past CS end %d !\n",
+		      idx, p->chunk_ib->length_dw);
+	return false;
+}
+
 /**
  * r600_dma_cs_parse() - parse the DMA IB
  * @p:		parser structure holding parsing context.
@@ -2412,12 +2431,16 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				return -EINVAL;
 			}
 			if (tiled) {
+				if (!r600_dma_cs_packet_fits(p, idx, count + 5))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset <<= 8;
 
 				ib[idx+1] += (u32)(dst_reloc->gpu_offset >> 8);
 				p->idx += count + 5;
 			} else {
+				if (!r600_dma_cs_packet_fits(p, idx, count + 3))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset |= ((u64)(radeon_get_ib_value(p, idx+2) & 0xff)) << 32;
 
@@ -2443,6 +2466,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				return -EINVAL;
 			}
 			if (tiled) {
+				if (!r600_dma_cs_packet_fits(p, idx, 7))
+					return -EINVAL;
 				idx_value = radeon_get_ib_value(p, idx + 2);
 				/* detile bit */
 				if (idx_value & (1 << 31)) {
@@ -2469,6 +2494,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				p->idx += 7;
 			} else {
 				if (p->family >= CHIP_RV770) {
+					if (!r600_dma_cs_packet_fits(p, idx, 5))
+						return -EINVAL;
 					src_offset = radeon_get_ib_value(p, idx+2);
 					src_offset |= ((u64)(radeon_get_ib_value(p, idx+4) & 0xff)) << 32;
 					dst_offset = radeon_get_ib_value(p, idx+1);
@@ -2480,6 +2507,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 					ib[idx+4] += upper_32_bits(src_reloc->gpu_offset) & 0xff;
 					p->idx += 5;
 				} else {
+					if (!r600_dma_cs_packet_fits(p, idx, 4))
+						return -EINVAL;
 					src_offset = radeon_get_ib_value(p, idx+2);
 					src_offset |= ((u64)(radeon_get_ib_value(p, idx+3) & 0xff)) << 32;
 					dst_offset = radeon_get_ib_value(p, idx+1);
@@ -2513,6 +2542,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				dev_warn_once(p->dev, "bad DMA_PACKET_WRITE\n");
 				return -EINVAL;
 			}
+			if (!r600_dma_cs_packet_fits(p, idx, 4))
+				return -EINVAL;
 			dst_offset = radeon_get_ib_value(p, idx+1);
 			dst_offset |= ((u64)(radeon_get_ib_value(p, idx+3) & 0x00ff0000)) << 16;
 			if ((dst_offset + (count * 4)) > radeon_bo_size(dst_reloc->robj)) {

-- 
2.98.0

