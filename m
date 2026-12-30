Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653121;
	b=XQPqe601XPmDE9UpmZ5mRUtFjNcd3TXWBIzDE56F7TWoZu432UfatpOTKCoWRknr2zpK
	 uE0558/PfefXJmXXm6GyLPrvCfELTyql8WmLr53lF+w2MsqwHQOXyd6GViUNLrnTFyfZg
	 zTEFjoxu+LPpw5CVMKXIb+T3AUQu4TcEvIebJbpjW2UKU6sDGWsndHjGtahOn2VsddFFE
	 rnR3iZ0Fe7VqTCc0ipGq+47XF5NPBWrQ3BM5TfVAguUxnvVpHfeY2p1UJRAercjlV46Ix
	 GUO+wDxJtI5hcMnCNaafxGUfuVjj57q+Tot+AY7WG0sfGbWLoBCrmgpMX7S5nJysYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9KBehUOpb23tRJwzoR5wD+XJaGwNMQO71gJXmDL3pY=;
	b=k38oJ3lMj2kmDH2lReBGjHmmlDhxaTgBA9sn/hoCJQglfy+9tOKKAZYIxK4m5VFA/ONR
	 YJ8AGrOh0a8t8+x7sraV1k6U8mACJLTYxwvWQUXXprRlklopmyS9nPmD16dH+dEZAs6Xg
	 VG/OccG3iG9jeiN0vewRMy3brKHxpMF96+Xdf5oIOqC/pTZ+Q3PkGFIlHmzXlbx6qk4Y3
	 /VeQW2laQqZLfXD5PRoZz9Sj3EGT2RIZY7hYVSR2FFev9Tjy534dq9rmN2yrQopoSPHuL
	 7jp/xDvdOyBLZ6VJXSR4zEBfIHuGCw6AScNmHTzfFpmJ5riDiiUlTyyZXEFPtjmFH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FSOZZsn;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C497D606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C497D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FSOZZsn
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f71bcc2762so40890445ad.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653119; x=1799257919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9KBehUOpb23tRJwzoR5wD+XJaGwNMQO71gJXmDL3pY=;
        b=0FSOZZsn31kPaC/ZM6K6EKz8NgRdk5qTMA/H9f4aSuq14Y58BVuRxANH7PLX0jcCaf
         K/XX/kuFlzlrQH6R13KnqBTAc8Khl1qc96xjmctI6xbOFgh6vHYR6dqcgSKPQ23H/XHP
         kdVdUgp63OxPdnwxS0FVSEcUm6hydqoJS9k/ODNiCbFJv2hKUh1U1u2Z77aEQI6mpqvG
         A9vxwEhrfvzEFkK6yCtZXuKKk7Q5dCIh/7zID5rt6pcgRfLzDjD5b6m1ZIMIUon77fXx
         RcREgywMMuyboY5fA4RRqThutaE5JPz4aIH1i9oebQUQwMs3BycUomsiyXUthCnXhDbX
         4Zvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653120; x=1799257920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9KBehUOpb23tRJwzoR5wD+XJaGwNMQO71gJXmDL3pY=;
        b=xP6I3QPJkGty7YVmgAGEVxv8whs1RFNpSin31wRd9ZmtlPpnB90RbyuLhqLP2i7+RI
         G+NQeOE5R0E3gpNxqCUh9FPWU9wZdKpUi9M+j2GXmhOQgzVfdbsecsxmGbRW+thuhNdO
         dmgaH2+QjrllTFMooBisrQLByUbkRTxhT7i+NiIFjOQQJ13Ypq+l5ZKvpp/tC/SKbFj6
         kcuOoNDWMz/AhlgrjundE+L3Kzr+Vy5Uj+gToGUCe+sdooHZXS8CUqPyUGWgGAK62F+L
         NCjJFJI4+ChOxjWwJcA3dNMe2eFSR2CdPJNZ1esixwFnkc2oE1WKiv2UmWaSVOpju8I6
         vCsA==
X-Forwarded-Encrypted: i=1; AL+hErGZcBB8Sk27uWUvHjppWoWYWXeZ5oS/cnnYNo1s/LzfwSrr+zGaNLpvqciny0Bfm/5Qz+P8hGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGELnbkQG0SinwsrahtT20hUhQoTaMgqnP4BDuy2ckH0BaEuFwG
	0S+M40x79jAFkIYDfYxi/a1zQJmrryBt+x6S4TX0LLDpQm92LDdJ5XES
X-Gm-Gg: AZFdTZd4VMpSQ4xCWnDIdNbx2B6OQP+bQBOE9EgapQGSDvinN7O4eFcXrcV9dke7Y4P
	D/xSZaVvNP/6AggQLBWIP64PjMFoZmYR3S9UsD6068aVkR87IJqVy6J7HhDkeLNVzRNi4F7Eq50
	2d7+Y03MPuR4rda76m+KxpPGnVb6Pegv2oT2RBEr33MDOmI9j7BjhkPBjLtPJnpcOErEWpjW8Yn
	pDDDa1oAHbrLJ8FXqbKrDza687FjNViLEdk5m/h9GBDKz7RRfyDOW55SB5COwxdH6LHYtRXI0fb
	u/9aFnX7B0cf1p9U6P/x/wFEtNf/Ld453G5e+Kjk4R7bmqvwmt1IJyMQg5Y2ToxC1A3DBqtj3hP
	B3pm05fW4Cvb3duYPCe2/oSW8ZAggoI6NobwwvyDuSS0HwhkGhnyd/Fgnl/fGVxBnR3fapDlIkI
	3xihu1zdYR0wV4/nl62dPmqlHld+0MSMA/jFtacZNJgVi6L2BmXFibHl31VwvphGtfC/4YUoG9N
	DQbNr28dwrVDg+Lw2p4uB2McEolczMGRp6tMDshz8wtWNc0lz75AvSN9WrzBUFgczdr/b9AkETc
	Yv0lLqZpzJcq89d1BwmDqpyVm2fw4s3Ih7AzX5mWR4vtrvfPIdTTNKzN
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr214858185ad.28.1798653119509;
        Wed, 30 Dec 2026 09:51:59 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm236719025ad.73.2026.12.30.09.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:51:59 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Fan Wu <fanwu01@zju.edu.cn>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: ti: vpe: unregister video device and free IRQ before freeing stream
Date: Thu, 31 Dec 2026 01:51:55 +0800
Message-ID: <20261230175155.1827064-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

free_stream() calls vip_quiesce_stream() before video_unregister_device()
without holding dev->mutex, and uses video_unregister_device() instead of
vb2_video_unregister_device(). While the video device is still
registered, a concurrent VIDIOC_STREAMON can enter vip_start_streaming(),
re-enabling recovery_work and stream interrupts right before
free_stream() frees the stream. An already active capture stream is also
not stopped by video_unregister_device().

In addition, vip_remove() tears down ports and streams and disables
runtime PM while the devm-managed vip_irq handler remains registered
until devres_release_all() runs after vip_remove() returns.

Free each slice's devm-managed IRQ in vip_remove() before tearing down
its ports, and call vb2_video_unregister_device() before
vip_quiesce_stream() in free_stream() so new opens and ioctls are
blocked and active streaming is stopped first.

This does not cover a file descriptor opened before unbind and closed
after remove returns: stream is freed directly in free_stream(), so
vip_release() can still access freed stream state until stream lifetime
is tied to video_device release.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_VIDEO_TI_VIP=y/m, make W=1, 0 warnings). Reproduced pre-fix
  KASAN slab-use-after-free in vip_overflow_recovery_work and verified
  10/10 clean iterations post-fix in QEMU with a DT-overlay harness;
  not tested on physical hardware.

 drivers/media/platform/ti/vpe/vip.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
index 4bac34e..c884374 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3165,9 +3165,10 @@ static void free_stream(struct vip_stream *stream)
 
 	dev = stream->port->dev;
 	/*
-	 * Quiesce the IRQ handler and recovery worker, then drop the stream
-	 * from cap_streams[], before releasing stream-owned resources.
+	 * Unregister the video device and stop any active streaming before
+	 * quiescing the stream and releasing stream-owned resources.
 	 */
+	vb2_video_unregister_device(stream->vfd);
 	vip_quiesce_stream(stream);
 	stream->port->cap_streams[stream->stream_id] = NULL;
 
@@ -3179,8 +3180,6 @@ static void free_stream(struct vip_stream *stream)
 		list_del(pos);
 		kfree(buf);
 	}
-
-	video_unregister_device(stream->vfd);
 	vpdma_hwlist_release(dev->shared->vpdma, stream->list_num);
 	kfree(stream);
 }
@@ -3667,6 +3666,7 @@ static void vip_remove(struct platform_device *pdev)
 		if (!dev)
 			continue;
 
+		devm_free_irq(&pdev->dev, dev->irq, dev);
 		free_port(dev->ports[VIP_PORTA]);
 		free_port(dev->ports[VIP_PORTB]);
 	}
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

