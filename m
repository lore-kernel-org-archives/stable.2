Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199415;
	b=NITkOhed4D5rmv5+BKKqBTCpQvEVQtxieJW9m0hS1uemNJuTMYo1Ys+cbI2+cPb2qcuZ
	 P6R4IyBoY669JTUyRdHI59DAvXauXyHTtpOUbmUGcZM98ipLu6iit1BdRoIjHGqXF14fe
	 SS/4MlIpDpBZjyqEe6fQXrnN7aheR1LiZpqfMYzWOJaBLYcchVQZW9wPpneE9/YDeVcX6
	 TIhAjnS86ngy8qkJPRs7hn+6jgnQbeM8xyygfSvaj7iywYWpMcBznDipJtX4HxIo+NNR1
	 GPk4tcZq/EeQrqFo7lEzao08AQmNEi1XvxhuODKy95A5GXWSDGtupwa21NNMm3+UJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YOBJMyC9OfUQUlipZOJWtvIC/+7R/LI4jCQnK9zKyew=;
	b=2ZcUl3P8MjVVB/ay9SWWdR7BkiateZZtA43RBYiSxyk2aaOwXVUrDEchshmpQB3bfcTh
	 5sTrhMazvGNuyI3VEPIpQ/bqhozIEoXuMWvvvF8lPYWWnhVdFDboTE0yP6fGcTC1czlvu
	 Q8IznI3zbTrXz4xNglA0U2z2nvhw5mN3iDLynxwB7D34mUyYdWVS02pmnGr/7qkjOS9su
	 EX3eWPbmX0B8btDapKETptse+y1fK3ZyTMltmRM/HzXDCXeNi1VqtCRRGGn5EAWJpd/Bs
	 vMJDp0U3JWy68aLaOLB6CPkagGnZ6yV9ZWnSxXWm29iu9ptQHHMPixlAGWq+k+bMWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iM4UGRln;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A35606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A35606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iM4UGRln
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86288992de5so1811330a34.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199414; x=1797804214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOBJMyC9OfUQUlipZOJWtvIC/+7R/LI4jCQnK9zKyew=;
        b=iM4UGRln5AiD2vTWXe0gNSMYd2LcnQfUv4GKl09UB92d3Cc8MUeTQeMh9aC/9c5GnO
         HbqYyy1bt7ZzzxXufFj5qWVaGRk7IszQjXCmgLmVM+4fhpftON84ryhn63bF+ZDvqsnU
         yufddAV4Qw13kb8v3sTU6d8alX/hqdBXIcLSSXxBmZkwhygJAmTm/hnrPWnYLuF/Cvw5
         I86YkoFauChVIQLDZDx2UXB72BUzO/dwHoemoFeCWUfFBXfKQiPs6QgKWo9NDoPwJEvB
         aJLweGN4CybeQHqHhBLHfQIF3z08KmLrdZr529rPdCcd7YFtC3/mhPB6vBdAaLcIWUv6
         bYqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199414; x=1797804214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOBJMyC9OfUQUlipZOJWtvIC/+7R/LI4jCQnK9zKyew=;
        b=olnelJjXGi/Abht+Q7qTmrrwurRTMLgLfV2ggoCJJCJqpPtALZxRh33w5Qje6JUlPp
         qmkRH5vdwblEGDv7ZkL37fpPhj8Fetmpn5YIjgxID3kcvGFHGx20RMEuGd1p0zn2wCJY
         imrajOnCTAQh7YYmC21BpYfN0+wMIPcUgc/xFtfLZMW542YL5KXg+/FS5N9e2ixb+QB+
         uVn/phAaysswg++b3JSvXLvfToab4HOQ9nSwjS3us/KqYMDhP3QXWTxBWJmiOv5sxXbo
         ZX0ejDT9eqJv83dsjP+F00LASj+oQEAEOK0zroUpCjfHoxx0Q2oU3HASVvEIVRYArAc4
         rKLg==
X-Gm-Message-State: APuU4Z+sEPZ1Uu0r8iQ8/sGa0OPWawlyrEz5j+ggQISEFJlYsQfhi+1w
	dl74kWb+a9sguHyPUJhkLwlNTyf2tRDBXunDZDsBp1YtcfPuQ619Pgcgykj9ojz9c3QOIVak2oe
	tTXcLm/Q=
X-Gm-Gg: AZFdTZd5LZrCEmkQjUi77qliQdIeAYJRhQPpuUh38yZJwN2tQGh4/IqVm4CkyVf0+vt
	dYaSjV0u5A8Ut7xsf8FXP1uFrEJJ1hW2O4IzaE/67ij6Bm0HlhafUTf2RoYVEb733WadgmgOFIZ
	B8Wx9rkMmlvEeyIjN4tdKFsaXP86dVPi1hpW02oE3kfot7H9IDf281fxiU6QkcpWFyTRa4ImU78
	XrfAGf+nY697nXax4t+2cNOMWlUYPyVZBt7iOoeQAAKKA5NbvukFZqgNZoTixLBwc1v6ycMTJZf
	bma5k+6sOU5SC/fqeWFiuSqd4WgGTyDHusPS/vfJ6tUR+GATKc7IYT5+Yn9SBauFeD/G4PlFQLb
	WhxtlrNbWWHz9XdnQulaUNHRRKrH31AuRxQYvoZ335t1icjUzCxofACtz4oD9qN9/HKltPVEMXN
	fjj9EMEmPM/Ddp7DJAHZxKklxQ0qJPAnqPKQcBNtuSudTH81iNAkbL7Xx+Fkes75irkJrJ60iQV
	J7et3e98qxV+FC91nffKTmF9CaLNyryHv3WImq2plvNE0oZw1erDYmOJXPVdHgK/w5EV70Bbts1
	Ks6iMGvaMvPNQm5I4vj4dWQyGz0aqUkHZjlIfMuT8ZlZE/HZGu8KhIQ9cTS/CF+KNKivfkOpFaR
	9XsQA/LDi4FVUXPmcjBFja0sDlnL8xJ9sjELO9A==
X-Received: by 2002:a05:6830:230f:b0:862:a53e:6f51 with SMTP id 46e09a7af769-8646c53b98amr5313896a34.11.1797199414399;
        Sun, 13 Dec 2026 14:03:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 2/5] io_uring/net: recheck buffer exhaustion after bundled receives
Date: Sun, 13 Dec 2026 22:03:26 +0000
Message-ID: <20261213220329.2620146-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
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
index 95c9137550a7..ed28b7f02a6b 100644
--- a/io_uring/kbuf.h
+++ b/io_uring/kbuf.h
@@ -120,6 +120,18 @@ struct io_buffer_list *io_pbuf_get_bl(struct io_ring_ctx *ctx,
 				      unsigned long bgid);
 int io_pbuf_mmap(struct file *file, struct vm_area_struct *vma);
 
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
index 6564d24e49c2..db693e150c03 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -889,7 +889,7 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		if (sr->retry_flags & IO_SR_MSG_RETRY)
 			cflags = req->cqe.flags | (cflags & CQE_F_MASK);
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and
-- 
2.55.0

