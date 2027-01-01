Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762882;
	b=TI6JIWVM4C0EolQKDrd959nl+Em7HmFStAt7d17dLb+SQ2gw8p98DEm3P9UMBHp0c8gx
	 cN2624QCxatJ7Em8FxK9kMRqUtPHOSGyOKJ9hpBN+zfaDo7YVNosMDX5+BdFfBJOfISl6
	 ZJVj7iwZsEIKxv1ItLIPBLeurKAE9OqUb6Q38m9OMSggfMaJpW1DNMCvLbtEknsFwpGqG
	 ZbLAllWYHeZTxu6ugYwHglEUYoUH3fHKjbbeW+JMxG9q/861Ry17E3KQuOlFR8CAPvKwY
	 bTwUXX6qFT2h/V9aNouj46xAYrMcW+Qk0mTmGGrSr+ZN5BxX5a5jeK2dtcbPdPI/SFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HT7gqoqPuJd8t5Xbz4vSRXIauDopnY6mrtf7bQ3QhEM=;
	b=loW3nEnHZX72C8gtumzlfVO1BPrkhdmgbq58DKANoLYESiVmqCE7OSDbQytDIvcT4o5b
	 qOAHjlGEp+wGEm7ky8kJ2LQyXyEepclgebNjkIl0NrVrGVgG9/7U5mlHHHa1rtAXJCqHp
	 OhqJKnKHe6HDi6LiNUnctoBQ2knaUMkdZyMBplvqxPWsV8aUv4iOXsa55Op+5WDZaI66c
	 K+ZWHPVTgQTQ9ZIfCjMdyaHwTG2qLtWB4UAV6jazwL+eVYGLdZmpn77YHqV/Tq3ZK8Vjr
	 t4eeQxjIjEaIY6AKmp2W6m+pqQnxSSNvw/uFK0P2psvFR3Imi9a8gSps1Y70UP7nE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKbzuhqy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7588D606A68A
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7588D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKbzuhqy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7439623f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762881; x=1799367681; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT7gqoqPuJd8t5Xbz4vSRXIauDopnY6mrtf7bQ3QhEM=;
        b=HKbzuhqyfRTudjQLxySGTTG0O/mydnu7eoKw/8LmuJ93n3HWEGDLGdZ3vX7erJvEuL
         OJdLPBNN4dc7kTI7zhDLIoWY2TyXG5Rci/aOSujKGNLprfq3I/7omg0bZC0ViCten5LQ
         HC/UAScs8/vUPW82ih/WFZ0x9sVlDcgbdRzJoRcjfj4ydxXZU5oVin6pCjLelwLo0KWU
         WsAHi5NVopp5Ls3DlHlq9/yW2vZhskq7RPFM5iTACMgDaNrJMQjghDbFfjAKu04XwUyk
         wfWW4/qQbeVqaikKrFQ5mComGeGh4crtfdyG5xbcSMndS9Ls3A0ECIn2vUiDH4WJykGc
         nxxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762881; x=1799367681;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HT7gqoqPuJd8t5Xbz4vSRXIauDopnY6mrtf7bQ3QhEM=;
        b=kKMpiwE6rroW7xUocdoivZCEKdYwj19oeHCo/M1TtX1xdURppsRQfMuDSSEHKXVV7T
         rkr4BmpriON5zNqIFbipZrNfzHXZMoPa7C7kBpYUWAGoxYhYPhPJKGYpIFvfUTU9YbNP
         on8H0CyFX3tJm11nuWGnDxep8nFzKdYgDo2T1t0wZ8c6AD1k/ZTdHfjGJKBvfjtcOXYo
         vaXDQKzCKcPJQQUXqluGlPAdNbYNhS4KLBbsmuwt+KTKyixM1W25n5A481cqMLQOKReZ
         QAD4INAwY6fvl97giX6afHemFz2i0kYolgX55tZ9P2oQfWupUzjemZAgw/+mTtOlTEEG
         ZPbw==
X-Forwarded-Encrypted: i=1; AL+hErHILT+sVwdd2P4IVmEnnmPcYyL/OyZVGwJH6SLIr+T9yxcOlTacCVc3r4q0cGeD+jLZ73Sifdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI19CxrAZlJAUTuFOBn0Jw4PJiKKQcXfo6qFIp7U3bfasdcvU/
	o520ZcQs3n/HBtLjroyAwcuu92P63dcP1XtAfSgnNHLVjn8j0q9r6GR8CmR1YM0l
X-Gm-Gg: AZFdTZfl+zDUvMfl5SFQlW3EhuMH/bzUSCHlpejQ0Kg3qXQ+kBurCzg31K8mBKufLhI
	nKKXpuyA7DjFvv3+bLP1oAdCHaTocKMaf67nCkSQx2KfDMlVgWuAfTTMVrgxpqBb6+4KF6wVESf
	Zb1ngYE/d39J5p2Ovmj9jX6ZO/BsChouW4amFt2EpJp7wGn8fYRtrwz0eMajgKSsx93HqQvdqKs
	6AZI+up9Sar2/koN6mHctmkPDSXRPexXj9EzwW3qevFvSvYm296pPV08wVT6LRYwlxDE1dFpgg1
	bhxbWIurXAldkQJcROvzAHeOrVmXMNIkG5T4dWR1p7OWxkfy+v+HxLd986cGks3C41eX0BpSj5O
	Pz88QMypQcR1sCm/HKreqRC0DSulxY5ZEk/TPBGbmML8dvRUUMrv0yuIsNS+icHbUS7sIQakwgT
	GFjolkrJNyB92S6hC9ejucivOeclBNgqFQo/B0NKcc997HRACvKJEujB+maMvq1G9xWXvzztw0g
	MN8Eu0+h84tcy6SEcVDb8xSmGg3i6rgoaXzwd8bC7LzD6BLmsWYum5t6LgpI4/xaGj7cH4ECWr3
	p2HhmMMFp0ilNzprYY2/4vS684KsAQMgh6digHmlin0ZccX/fpRa67wTZA==
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id ffacd0b85a97d-4f00dbfff8dmr48869327f8f.23.1798762880796;
        Thu, 31 Dec 2026 16:21:20 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:21:20 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:21:12 +0300
Subject: [PATCH 1/2] drm/radeon: Bound relocation indices by the number of
 relocations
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
Message-Id: <20270101-radeon-reloc-idx-v1-1-2ccc54b3363c@gmail.com>
References: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
In-Reply-To: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=3747;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=YapKF1/ZXN5e1JAf8ylx0MF0r/RdWQj6dxtTEUnVlnA=;
 b=+AAyYB1DT9A+EfVI/UWSsdKjSgeEE9cXx86YzFwlQmrOCA+qET+ivrqgLAzYlFUWalYgSKMfQ
 9oc6w3M20GgAwQ+MCMR7cL4d8M7tL0TsvuMcN5dSJPVOQ8ty6cQKgz/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

radeon_cs_parser_relocs() allocates length_dw / 4 relocations for the
RELOCS chunk, but the relocation index taken from the command stream is
only checked against length_dw itself before it is used as
&p->relocs[idx / 4]. Nothing requires length_dw to be a multiple of 4,
so with length_dw = 4 * n + 1..3 an index in the last partial group
selects p->relocs[n], one past the end of the array.

With length_dw = 1 there are no relocations at all and p->relocs is
ZERO_SIZE_PTR, so the first packet with a relocation makes the parser
dereference it. With a larger chunk the parser reads a struct
radeon_bo_list past the allocation and uses its robj pointer. Any user
with access to the render node can do this on the non-VM CS paths, and
on the UVD and VCE rings, which have the same check.

Check the index against the number of relocations that were actually
set up. The UVD and VCE helpers no longer need relocs_chunk.

Fixes: 771fe6b912fc ("drm/radeon: introduce kernel modesetting for radeon hardware")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c  | 4 ++--
 drivers/gpu/drm/radeon/radeon_uvd.c | 6 ++----
 drivers/gpu/drm/radeon/radeon_vce.c | 6 ++----
 3 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 2b3a2e3377..cba3df29d1 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -877,9 +877,9 @@ int radeon_cs_packet_next_reloc(struct radeon_cs_parser *p,
 		return -EINVAL;
 	}
 	idx = radeon_get_ib_value(p, p3reloc.idx + 1);
-	if (idx >= relocs_chunk->length_dw) {
+	if (idx >= p->nrelocs * 4) {
 		DRM_ERROR("Relocs at %d after relocations chunk end %d !\n",
-			  idx, relocs_chunk->length_dw);
+			  idx, p->nrelocs * 4);
 		radeon_cs_dump_packet(p, &p3reloc);
 		return -EINVAL;
 	}
diff --git a/drivers/gpu/drm/radeon/radeon_uvd.c b/drivers/gpu/drm/radeon/radeon_uvd.c
index ded5747a58..adf3416f20 100644
--- a/drivers/gpu/drm/radeon/radeon_uvd.c
+++ b/drivers/gpu/drm/radeon/radeon_uvd.c
@@ -562,18 +562,16 @@ static int radeon_uvd_cs_reloc(struct radeon_cs_parser *p,
 			       int data0, int data1,
 			       unsigned buf_sizes[], bool *has_msg_cmd)
 {
-	struct radeon_cs_chunk *relocs_chunk;
 	struct radeon_bo_list *reloc;
 	unsigned idx, cmd, offset;
 	uint64_t start, end;
 	int r;
 
-	relocs_chunk = p->chunk_relocs;
 	offset = radeon_get_ib_value(p, data0);
 	idx = radeon_get_ib_value(p, data1);
-	if (idx >= relocs_chunk->length_dw) {
+	if (idx >= p->nrelocs * 4) {
 		DRM_ERROR("Relocs at %d after relocations chunk end %d !\n",
-			  idx, relocs_chunk->length_dw);
+			  idx, p->nrelocs * 4);
 		return -EINVAL;
 	}
 
diff --git a/drivers/gpu/drm/radeon/radeon_vce.c b/drivers/gpu/drm/radeon/radeon_vce.c
index ed631c0e5e..71bc060803 100644
--- a/drivers/gpu/drm/radeon/radeon_vce.c
+++ b/drivers/gpu/drm/radeon/radeon_vce.c
@@ -470,18 +470,16 @@ int radeon_vce_get_destroy_msg(struct radeon_device *rdev, int ring,
 int radeon_vce_cs_reloc(struct radeon_cs_parser *p, int lo, int hi,
 			unsigned size)
 {
-	struct radeon_cs_chunk *relocs_chunk;
 	struct radeon_bo_list *reloc;
 	uint64_t start, end, offset;
 	unsigned idx;
 
-	relocs_chunk = p->chunk_relocs;
 	offset = radeon_get_ib_value(p, lo);
 	idx = radeon_get_ib_value(p, hi);
 
-	if (idx >= relocs_chunk->length_dw) {
+	if (idx >= p->nrelocs * 4) {
 		DRM_ERROR("Relocs at %d after relocations chunk end %d !\n",
-			  idx, relocs_chunk->length_dw);
+			  idx, p->nrelocs * 4);
 		return -EINVAL;
 	}
 

-- 
2.98.0

