Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254994;
	b=y50bgwQCzwhyeJpeB5rbIAcbPDgNsRoO9smG3lmNrPVEzkbxGQaejgzGBZQI2i5tEuXH
	 QlTj4Fd8yftMkbxa2cG5jBeH8Xq84OvvOUOsGNjhJxTGsK92ZAv1Erz4uHNmiGDw5IIZF
	 qD31DJpSa9dV+6I+UZA4vP6NVglydXHKToqG04FlVJUULSgxsjnH/zZzbqahXan877Pwl
	 4KVxVArhgNA/y5zVpEoT+REgDuyVR49FWH+oMQWd+2YpGf+wcuBPgIla6HC57kMDmiDwN
	 QnTxuEJ3Fjsm2gAMHk2qFVwi7qJUd318Lly+M/j2IaYX18YpfR65cdKaONR8ehAND8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b79dRdeec5SPmLfBFpqT0qVz5bhZBWCbW3CCVtBIVrU=;
	b=PkZW2tewWZYRUsuExPFmC3CYzJbKiu6VrwOqxxhewolOYrr69+wQNRdpD2siJVc52xNb
	 qeyXS+RUi18Rmt3dNVYoh/xGhDUFfjcm9m2FOQgn9QhsTs6aBccZfgrW22eYBw5D5YO/s
	 QKLw0uR+5b0ztev901LVffdYuGCXbIlnsoPnzZiwy712MZ+/ZGHS7jNeNMPYfWKU+/Ngu
	 Uy3E8CbpSKjS1bwrCQDC4SLx0ia/MEhFr4kO49kic9JyC6D37bhV1VB4mo72U5bqJAHQD
	 va+OHZBIUun05jUF3w8ii10+7vRBLsyN7Iz1ysX6Sp375CPowsCfwR5k4EI7II8YLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zhfUgEsn;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26540606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26540606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zhfUgEsn
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86658ca4d68so2596027a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254993; x=1798859793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b79dRdeec5SPmLfBFpqT0qVz5bhZBWCbW3CCVtBIVrU=;
        b=zhfUgEsnysYBNnCplE6Y3aM75OZyw6iDjOdbrDdFKo2MLcjPzIVUQVbvuA1WgHBScX
         xFKc+Ml0EfHUwlwc7GKu0v4mg4E7ThlGsvAnMRAwS+i1Ck6iNafr0oNZfETGk2SQMe3H
         H/ixAza7s4ZadljwZs1sKgAlYfKvde+yJVbQy0OqT8fXPmvzds0eN54qpQP24KAje1hm
         Gxdl5qlmwG/qPaLRX5SPkguD1snTs57IWD6gEuQd1QcTwvlouHG5ErzDZ6iS97bTLX3w
         HnkkOouL5sPb5X6OUZJIOnFf/oIqBLVu1jyhEwAkem86KLkNcB9ya8EWtonbgenwePE/
         921w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254993; x=1798859793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b79dRdeec5SPmLfBFpqT0qVz5bhZBWCbW3CCVtBIVrU=;
        b=j8876nOzZFH0APevTK+EzquVr5f11STxERV6zW/WZUJWTMj/M2qU+pS+eSuMUHSnOQ
         X1FQvK+P6N7xiGHzL4OhTjfg8QLowjyw4BSVz3P2poDNXXmq5mAglO/A/T8IcJhm2yee
         mPAsIUKvOZOUEegMcnF84oU3jkEr/U1qkiznm+PTQQ6XnUNG1jlPJ+NfE3lUNRYSRSnm
         G+9chWetli60CVl1Srnrn5jXFRfC5M2SiXAodif17eABS40vWnsHgzNB3S5Az3Jtdbt3
         3MmSA8QKDauDUkZYciZdtrXsW20EushtL9hCeGexY76RlsC4Gge3uiu7280phN4XIXm9
         92BQ==
X-Gm-Message-State: AB4q+uF45b6qzoDenbLs1YyeqgszA7Ki2KKZ2D7p4fj2CsMDib86r4dr
	s0Z0SxnKRkNqrFKTqeDOqqvTPwefPj5x1Y3SDHJJ/YQRYHQ/SwHCGJnAoZPcu+8ArQ4COFaS0B2
	iAneI8Nc=
X-Gm-Gg: AZFdTZdM+8iz9EpMlmkV8BhbSRmuX8mBHOaEmOk1C0OxComfunP61Oqex+KgpFxA3OD
	pKSRP+PeT5z7Y/DK0Q9e8PIbiOW8RgLDk8z0QT1PZWkT2jTclZII5LEi0BzDAAOo3xlZq1ioREd
	wfG1gv6MCjPZnoMnxg6LFY2l2e9HlAEO/Lhku/qVXQRrs6723uPQcKdNpLxCB2yyMBCUOkyRe3x
	9gK/d9STKVVK2YyumCIw8KbDBbYD1z1ojDcgzO8H7syplcOmH7QTR7vHpSCzoCI1DE12aLBBY2L
	8aFXTRUPFCQwDhcdt7n9iWnGHNYmMn0l1mBVLA+IiebFx/1r8ogruLG0eGVAgt0BTTL9MHmTaoV
	fyjHua0DTMLWTwEwEUk+AlYT6mo6Ql5diXzpqzJozGGPvFfv/Vq5CYs/Oa3aUJiJPzXqi9FGpqR
	PCBfAjGB+Ht3zBQHCDlIF7O4nozFuISLzpXPzfG4VYw0BBOQQy7w6vGO+PAjiHtd2z3lTx5gyC4
	AnVWmhdNgzxSJOhEeNWHRdDbG6EuuGdK5AocMt4Z8aEJq/Q83kYfV2i/wR6IdKLPKIf7lAysMpX
	m8XZcil4q2v+5fazCFUi8qIvjRnnk9xuqOFYpSjmlUlwFKnoUY/IUTvlU8kFK18Ue70LP+jn1mv
	sY/bEaiOuvivYDc21Jl1MbmngFTyxhm8vAgQqyk7m3l5hqUJae6QxBNpyug==
X-Received: by 2002:a05:6830:2302:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86684008460mr11904375a34.13.1798254993210;
        Fri, 25 Dec 2026 19:16:33 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 12/13] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:16:08 +0000
Message-ID: <20261226031609.3146085-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Forest Huang <foresthhys@163.com>

Commit 9d846c814d90a97e98cc3e20e9b2b1be00293ac9 upstream.

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Forest Huang <foresthhys@163.com>
Link: https://patch.msgid.link/20261217080740.1878908-1-foresthhys@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index b14dda95aa9b..66dcc0aa4c14 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -544,7 +544,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*
-- 
2.55.0

