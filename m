Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970819;
	b=jubVnf1cef/16NWXKRO2Poe6zAegOyz1eCpxOINahLNGUjJm6PQ/tJJc/6LUOzY2vKtn
	 wseWSXXMJcvh6xv5+RH8wfWA2uEvXjkkHcxZNM1SZv585Y0s4jEeifWsGCXq3+a52pzxM
	 VB50li7XRv31GiFAPpxJvJcWdqR1iX2OnWx5UajhFc+J5bRfXLhzQt+LGotgprJgNqhgk
	 rpT9M74lVAVIIvJH0jINGvi8tf+VPAlCZ3CV8puTzGbBxKj1DVl/MxmTO15xMEIjFNmrM
	 TPjWbm8jePOuqBWv8nlMMIZd+sga13YQmrolhGemSIsRE7bLCLPwh6o/b7JXcuDneAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ux8Xq4DT4rswgop3pHVErjQ8Bb/hsBTjE5pXwK6FgaI=;
	b=UxgL91z/SngkF15OlIZnyaU7yuy2xD6q3a45gjdeGc12Fgr+Cr+TRVXVdq0NXyGHIjwl
	 TnKS1CJwR0pzeF/AaH3cJT+UTHVFyec/626UMQ7blIWkqg3ulPKHeGQNZhCpeG5w1Jy2k
	 o8uJxmZPN6INmkOt/oTIeEghIj07bM7SYY2IxjYrYK9xcCQGfjP1s+hpFTLDy2Z/GejGA
	 ywrDcWznaKhhSgL53wEeuNNo1uMUUkoUFjMmtndPkOvnLK+YgC66hRHu08JQnJ86QdZP+
	 IJZeRZj21DFeHeVKNp1PvIwBUtZUNmXBjxiqhDIxEaNE6i2xONqv1ladKirN/aJ2Ukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPXwjgZg;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C67B606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C67B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPXwjgZg
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b90fc39805so11816857b3.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970818; x=1798575618; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ux8Xq4DT4rswgop3pHVErjQ8Bb/hsBTjE5pXwK6FgaI=;
        b=WPXwjgZgtUJpbOGWkUD9t+x2IIgi8vHe4nEDZ/4lXySlS2P3s5DGWI2aSq+CwToUlM
         5+6Fds3LVoi0EYF2C8q1ZWtrlgXbP3VTj1C9oaiwLiK/6qr29Psu26eFYANnY07DQYVC
         UE6PWFodBfTSeYI72RGkY46lv+W9O23zorcR9VsaMLG4kvXh7i+Okd43PSRe5d0ENc3c
         XpAyEwl6vS0E5PJkevfk//8fMr1kPv8GzqpZWhpc/C45eyNr2Q2EXh2WqyDKqJoU0uC1
         JKVeuaswUPzPkioYbJcGXhDpJn+mzsXCtEPOpADM7XiM+jPWRG6yO/5ngHTqn8rcANu6
         +UOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970818; x=1798575618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ux8Xq4DT4rswgop3pHVErjQ8Bb/hsBTjE5pXwK6FgaI=;
        b=sHGer6iO4Y0d5QCHyOMw7q9kLP/294BzbEPZQk+9nNVz38X6Nf4PwOS8v8dzGMTP3V
         +shMPdvYFA1w933c9eSyHi2DAq8tMEf8JfD59M6Kz2Lc75QkhryeDy2g3JiutZQSzrhS
         Sq1xY3suF46idrrbuILuqhJ40HZKri19IZdK5ulD/cjNYRlrqe3ZWrbXoxfa9oeiH3dT
         gqgHiv/t9sfKRnEAkHuLlDG9bAf3cm8UXj/+Vd6xyI/6PujPIPl2roPh3doSC22FB1N4
         aHjzeqHANC3R7gZiEaLp6xHJs1sO3UKd7fXnSJtopr1qnT6rGjjQy6Y0/LA5G0tIU9Zm
         vWvg==
X-Forwarded-Encrypted: i=1; AL+hErGy/7owmc9dPp8CGlqzPMS1Vb0T9nMytjl9Mr5+U38dWR7PQ2tGQvnQaAQrex01O4NGfqyY9p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq2JWrULIUINuba9JQFCCdnnqqyf7/+IDU1Ab00TnHpOIusn+7
	ka4ykZbpo27s2c5ytptXcr/2moVH4c6ThJhSYuV9+gncarpGQOVS+31a
X-Gm-Gg: AZFdTZfrSKRiYL7LLJd5PaHUdUOrngrbBTozM//B9/+Argj4goyBtDb/M2XaDTC/Jaa
	VXSoDhYFZDfrogjkXEq0E3LgO83lB2WZhNntrij6qsgUDzdNBeN5OiNTeLZoqQn0xKa1jkjSGh7
	KipZf77j0+IZYipH9SpbMguTJ3pDTq04nmPdXJP8Mski1xpKWvIDwOv0FF7JBFHheLQSBFBf6zY
	XjbhQ10c7HnRBMfulejbZT6JWsh43RtlKdw6/QocXYthrAZU6zefPvu/Jo1qtC22GUees9BomhV
	m5RwYuRHBu1nsv80Qoy7eYKL4YKkC8ficeAtwmgqx/n5NAjUvgZXwxuxUSZ0HXfUwCTbhcO6+9R
	tN7+3Nd4w6h7IQI92ZhM4bMOHIAqs70fhkt6njMKlRl/rWFtgO7F7NTGK4w32Zvfed/VM+4qTLm
	B8N2i64084nGAKtDiAefcgwyh1Lr8OVN0bQW4ueO6jLQRepIbbPu0gPrZ5AiEhqz9Q7vgz/FkG/
	Kf1tz7OR3av4YrvMaW9LY2S59H6NQ5JUWu9rRDl355qxBLf2rIypd6n3i6PYKu14YlQulCCPZbM
	UJq+YzDfBLxro/5kWtUZd/Dkgh84rxJgFWsx6C72FAfDhzNHh97/JleWGbLQpUMd7UXyttIx9pZ
	VEkcLi2sOvAFOaqJuYLNpP2xaTduQ6thm64O+zqBklunPTEHZvfqKb1xkC6EywFhcvqzSKMsmVk
	4gZu/QIXIe
X-Received: by 2002:a05:690c:81:b0:8b4:ecc0:2fd with SMTP id 00721157ae682-8b91936b90dmr12395687b3.31.1797970817648;
        Tue, 22 Dec 2026 12:20:17 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b90da294d6sm23019467b3.18.2026.12.22.12.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:17 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:16 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:13 -0500
Subject: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback on
 big-endian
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
Message-Id: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2978; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MKmVolSCt1CQkPyes04JusFe86dLlU3ScObV3+l/VAQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btfYT1vSZ6L0SenBpddZGxSayl6dcRPOn+GVZ3XVt
 JRZ7p1sx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqs8sY/gr++Vj66/PjG+Dyu8pnnKamWQc1+fLcGtnXJVDd5cvN0cTwz9dcfc4JZ3
 yLYyl16IX+lr87L9vXSTCzju32Lfv+2v7BHYA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The CP on r600 through CIK writes its read pointer to the writeback
buffer in little-endian: CP_RB*_RPTR_ADDR is programmed without
RB_RPTR_SWAP. r600_gfx_get_rptr(), cayman_gfx_get_rptr() and
cik_gfx_get_rptr() read it without le32_to_cpu(), so on a big-endian
host a read pointer of 0x60 comes back as 0x60000000, which
radeon_ring_free_size() treats as 0 once it masks the free count.
The ring's free space is then computed from the wrong read pointer,
and radeon_ring_alloc() can wait for space that is already free or
hand out space the CP has not read yet.

The generic function these replaced had the le32_to_cpu(); restore it.
The DMA rings are not affected: they enable
DMA_RPTR_WRITEBACK_SWAP_ENABLE on big-endian.

The same commit also dropped the swaps for the CIK compute rings, with
a comment asking whether they are needed. I left those alone because I
have no CIK card to test.

Seen on an RV730 in an HP C8000 (parisc), loaded with radeon.agpmode=-1
so that writeback is enabled, where debugfs radeon_ring_gfx showed
"rptr: 0x60000000". PCIe cards on big-endian hosts hit this by default.

Fixes: ea31bf697d27 ("drm/radeon: remove generic rptr/wptr functions (v2)")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Tested on the RV730. The SI and CIK paths (cayman_gfx_get_rptr() on SI,
cik_gfx_get_rptr()) are build-tested only.
---
 drivers/gpu/drm/radeon/cik.c  | 2 +-
 drivers/gpu/drm/radeon/ni.c   | 2 +-
 drivers/gpu/drm/radeon/r600.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/radeon/cik.c b/drivers/gpu/drm/radeon/cik.c
index a13635443833..4e0c0741b828 100644
--- a/drivers/gpu/drm/radeon/cik.c
+++ b/drivers/gpu/drm/radeon/cik.c
@@ -4116,7 +4116,7 @@ u32 cik_gfx_get_rptr(struct radeon_device *rdev,
 	u32 rptr;
 
 	if (rdev->wb.enabled)
-		rptr = rdev->wb.wb[ring->rptr_offs/4];
+		rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
 	else
 		rptr = RREG32(CP_RB0_RPTR);
 
diff --git a/drivers/gpu/drm/radeon/ni.c b/drivers/gpu/drm/radeon/ni.c
index 3890911fe693..126a177210da 100644
--- a/drivers/gpu/drm/radeon/ni.c
+++ b/drivers/gpu/drm/radeon/ni.c
@@ -1451,7 +1451,7 @@ u32 cayman_gfx_get_rptr(struct radeon_device *rdev,
 	u32 rptr;
 
 	if (rdev->wb.enabled)
-		rptr = rdev->wb.wb[ring->rptr_offs/4];
+		rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
 	else {
 		if (ring->idx == RADEON_RING_TYPE_GFX_INDEX)
 			rptr = RREG32(CP_RB0_RPTR);
diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 8b62f7faa5b9..5ff6dd935edf 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -2621,7 +2621,7 @@ u32 r600_gfx_get_rptr(struct radeon_device *rdev,
 	u32 rptr;
 
 	if (rdev->wb.enabled)
-		rptr = rdev->wb.wb[ring->rptr_offs/4];
+		rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
 	else
 		rptr = RREG32(R600_CP_RB_RPTR);
 

-- 
2.56.1

