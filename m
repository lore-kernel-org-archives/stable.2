Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199427;
	b=IXQfOvfM8poUNojeZI3HS34eu5AFn/39K23AN2qv+3E7dqZSzCulA4alH0+Z5BYEpAFe
	 +XcfN2JvwJx1pGY09EHeRWKypSGlaFWS2wdt96NCnR8za3M/UYnXYkgPFZPoJGzCNLcnP
	 gEXUqQL9LCbfZk9+CNx23jxGye3LqDNIHfhBPHzsP5VihfMwqPXZ1cebBgykQ8q0eVdVi
	 nAnSgFbF4jzSqyCqM4Li4OvSJUjCNvBk/c+vrVHUQ/k30EnJ0wAO+SRTNg9e1n0NXoK7U
	 bAmBHxwRYwzHB3E4mArcHKl8LBGnRHumQb+QSKP1Vi8NwwcSCg/I7cz6W3IExWDIylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nvYNYTles6QpjJ8mRAe18vUxHQrHdNAaYAye8WvbGbg=;
	b=wLUJd7g2JrKaWikbZOrCVScpxTn8sAkl1QHsiYxDIcPayosMYQaL2atK9TNQtOlM6HA2
	 aED5MGyabRXZuU9bf9skp80irjEgpV9o78WqX2rKcSKXGu2X47Ry7p+yacFTtB38o5yKd
	 LS+s+LIQnNBcdhiL2mO6ytGX76SPTFuxIwv1SCcqcWMBkdR2+/tqPexzfq2j27+uAVgZo
	 PStNYm/e3GN+0RAwJDW3aiwlM+Ww4wFe22vRjehUUVVD6CuK00owOeh5ckKyjVnRB4jcW
	 d/EnFI01ckpYl75QEYj50xVVRHZL1QwN/hxua+xgalNpe83Uez0rQMk+cC+pOaF6s2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fFBuNIRk;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20B8606A330
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fFBuNIRk
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8451a619da7so1738405a34.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199426; x=1797804226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nvYNYTles6QpjJ8mRAe18vUxHQrHdNAaYAye8WvbGbg=;
        b=fFBuNIRkHRwkYAQ/wS73wd2T9XIP6WIu7XQAZvtDN8euZZlO3xacEF/XfczaRq53xb
         ZnOSIZgtTSLHbvvfGgFKHKrfitW0WofDyI0b2E1g8Hmp1ZqM9rOrWwi+nCgk1VRuQn+y
         1d4Wob+dyet1D6F3+jemfBkvrGb5bjJd+hAdd7URBrUJ8T1xaYaadOBu8SYmgAeJbhjv
         VwNvP2RGX6UInMxPMCVID5l/+FLqQm/TJ0HACJF2/bB+eFSR+Wa7hXpVumflnIBlQp36
         Q9KTrO7cGk07vQc//Kui+DiZFV79HFicoM9mYW/brGn3PTla5Je275NCFkgNSU5j9j0U
         fNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199426; x=1797804226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvYNYTles6QpjJ8mRAe18vUxHQrHdNAaYAye8WvbGbg=;
        b=jJxqTjH3q40vFhZ9ukNs4eCD+EHgtLWnAITjFhrVuG7vlGdiuaRhGTR5DSELFKNdDW
         AnKckW0efDJ4RWs+qrjq+s+JjFsS/8E4uY13M9y+G5c5TB9Xi4jz1ihgJCJLb7GWv1Az
         vZzExHh97GucWz91GwRa5kQEiPVS/SRF36koQHoN/TfB9GUt6ICgflBUYO7gR/yJe1eH
         788jtBfStAwqpeXC2vT1m+X6WSaMHArT6i1A+G14xa+HpNMD1HHtTAPbqE+8VUW574QY
         AOeMe8bJlCvYisv3+2IF6LKa4jjvoxkum1Ek2d0lGIq3bBpGLxpmTKCb/ZwD7l31Mv8e
         aoIA==
X-Gm-Message-State: APuU4Z/G9q9KQVHlssZxkWPSH5LHAtTJplh0vRHWzTFf0RO1FZ7ws+GL
	8978jrEWzLU7y/kTMsWUwAiOrq7551cmvViJaXzAP/LHg8VAZ2sgK6RxNA32jz6U7N3TUw8XTYz
	00EMo7og=
X-Gm-Gg: AZFdTZdezpB7H9V9r+ms0sStRRW+mMIde1j3JUKVgXiFZSGLy7Pa3Hzp2ot8Ic7mdHA
	foruLIGxjlSZpTtU8buTS6vfRCGRD0MLaRug5fpntSCULMQUnS4iYXx5Py1O9XFC9FKl33jzghW
	pbnHdOkYiNM989tS6jBntYGosbvy09+Qv7hGlOmvNXTf4Qkpf6f9jPKW0mfwt1xRnLA9/AH2eWE
	l4OqJ57XXsaIoDW/Z3uhngtH31ByD0zSyPUrWYaHYXBJR5RijO4h9hZ1N3BdqN4GnGmR1DLnLfp
	V56i4oWFrFnSyj782Y8jMXx8+vw/uo63U+it+b/zm2Td9/gOhWorssJzj/zG+Ca8FlBvCCGt8aH
	EFt2OSaP7DESHjq6liGKV7sD82CZusBxAofLGwuj1XW/885HcDgy8WzU89Gbg8He/CGsMuSiyId
	IYpeNO1DK20EQugpbsP8rgexuEa8R5xY0p/eymT+8srQk4U/fG7OGuU/RzqJzfvVU6pPhG+gRub
	gHqwvQW5YPK5nwfujwFfkhtB/WYuPfX6uIqX2sLyLuT6OXkyahCMILINWe4/WJFMA7p75IWwdx6
	H9QaY/PdiSJzlgXup/ubmyxD6l7NGJOL864hbn0CaV0ZYscF9ZLos2g4FKhS2FZuWxdTe20D+Z1
	4P4Y1Faj3FbyNITGhOQ751CPkxHkFdItdtdaj
X-Received: by 2002:a05:6808:c3ea:b0:533:87ee:d131 with SMTP id 5614622812f47-57fedc15859mr5563994b6e.25.1797199425946;
        Sun, 13 Dec 2026 14:03:45 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 2/3] io_uring/net: recheck buffer exhaustion after bundled receives
Date: Sun, 13 Dec 2026 22:03:40 +0000
Message-ID: <20261213220341.2620734-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220341.2620734-1-axboe@kernel.dk>
References: <20261213220341.2620734-1-axboe@kernel.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

Commit 493c207696962f0914aadeaf14ae6e423f34bfce upstream.

A bundle preview can reach the published tail without consuming all of
its buffers. A short receive into an incremental buffer can leave that
same buffer available, yet REQ_F_BL_EMPTY ends the multishot request
without IORING_CQE_F_MORE. A short receive can also leave unused
ordinary ring entries from a multi-entry preview.

Validate the empty hint against the committed head before ending a
bundled receive. Keep the ring check in kbuf and leave buffer
consumption and the other receive completion paths unchanged. An empty
hint left by an -EAGAIN attempt also no longer ends the request after
the application adds buffers.

This affects single-shot bundles too: with 8192 bytes queued and one 64
KiB incremental buffer, a receive with len 4096 now returns 8192 instead
of stopping at 4096. With len 2048 and a 6144-byte multishot limit, the
first two completions keep MORE and the third is terminal, instead of
requiring a new SQE for each completion.

Commit 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties
the buffer ring") also made these bounded receives end early, so this is
in part a v7.4-rc1 regression. Real exhaustion and other terminal
conditions still end the request. No CPU or latency improvement is
claimed.

Tested the bounded cases in QEMU with the liburing-based
recv-bundle-exhaustion.c reproducer. Bundle/incremental testing was also
performed in QEMU on master and for-next.

Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.h | 12 ++++++++++++
 io_uring/net.c  |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/io_uring/kbuf.h b/io_uring/kbuf.h
index d1d00e040dfe..2ecd6443f26c 100644
--- a/io_uring/kbuf.h
+++ b/io_uring/kbuf.h
@@ -96,6 +96,18 @@ bool io_kbuf_commit(struct io_kiocb *req,
 struct io_mapped_region *io_pbuf_get_region(struct io_ring_ctx *ctx,
 					    unsigned int bgid);
 
+/* Validate a selection's empty hint after committing the consumed buffers. */
+static inline bool io_kbuf_is_empty(struct io_kiocb *req,
+				    struct io_buffer_list *bl)
+{
+	if (!(req->flags & REQ_F_BL_EMPTY))
+		return false;
+	if (!bl || !(bl->flags & IOBL_BUF_RING))
+		return true;
+	/* Paired with the producer's release-store of the tail. */
+	return bl->head == smp_load_acquire(&bl->buf_ring->tail);
+}
+
 static inline bool io_kbuf_recycle_ring(struct io_kiocb *req,
 					struct io_buffer_list *bl)
 {
diff --git a/io_uring/net.c b/io_uring/net.c
index 476ae9b38b63..3336b3a08501 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -901,7 +901,7 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		if (sr->mshot_len && sel->val >= sr->mshot_len)
 			sr->flags |= IORING_RECV_MSHOT_CAP;
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and
-- 
2.55.0

