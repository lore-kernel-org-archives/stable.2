Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833832;
	b=aYxK44Ef5efXfztrjHcZNgW7BAHVKzCQzHvzQAKfF7sdmcDCkMVhEGB1UWVdv1NndFGZ
	 Y+JyTCnxunTe3Pt7h6YwlZLwlfag9iuN4Sq59/96HR84NYYYhPqmW3NMoPAA9T3+ImelI
	 STUIdBK3IEBDo4usHx0cGbFUMvREP0vyZWZeHW8YzB9Jb2fAD827JgzpeuHV9APts+9+X
	 saMmQOQEWaiRL3pwLUpkzoaEunh1LtPrpOxs/VWz227RFO2AwPlgGLmgPB5gzgQN+4Fmd
	 d8pqxGLINz48KWV4UtLp0dn0oOWSlOq8dEf6DGHgFHsim0er3kA6cz3txhG3o2ay6Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XM22ZCqgOdPvF2BGASWQC/LBx7dzvOEV0fkju5sOhFo=;
	b=UZPbg/cvQhudjkqoYhN9SiHBZwZDaYSYMSElDAoOmOx1xYPmo+UGooBEtnh8BrPHLBcu
	 bupj+YhN2wgiuRfVb2X7twJ7wBB9E4V1FGGeyxifk+6lvxyxxGimMiRiMiFFA626jI5Z6
	 JOLQ/rmO/2I1tMFwsJsZJ0o1ytttQiqyVTuyeEna4VnHORgDV9VhXEeqmwjNLZSsBywp6
	 j7bIALgAXZ3LMChvlgNI9uwQxu2lW+578aGWYGwa9FoyEVt9Q3l+txvKHPe+PsVbrGNUz
	 6AkiAkuZGVeP4f5n7FscW6K1zPUAPF4h8MXyoVfwWzgckJFvI/a7hn1NxOV7t2zKVGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fqFToUCh;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B596606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B596606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fqFToUCh
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-7324cbf4783so5092176eaf.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833831; x=1799438631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XM22ZCqgOdPvF2BGASWQC/LBx7dzvOEV0fkju5sOhFo=;
        b=fqFToUChTVJd8g4w0JGIGaQDi75mdfZwVvrLTVSTDNawoelaXafsnaJJDq30HIo8e5
         Z19MpePzJBouORU5e+MrkWyE3yHJYEIuV+8iV8YSuq9+757xd1e0r0OxQFHu1zbDMA19
         uHascRVeffruAkMUN5r430ihyGQNL/esjrGNANy6SZhlAE8mIKkvWkUlJoI27/SbOBQY
         FfhmEG6WZ7Q2GIm0POoZ9kCp/Uu7Zioh7TWSqjnsNqMAv3EAp6/bJIlbCIXah1Hk5rCa
         xjIGI/60MqucrIQ8VoOvvDMxvLTsunz5hkxxAwXkvTi7NSOyRbnOaKzAibWKOb3JJ6+3
         i0aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833831; x=1799438631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XM22ZCqgOdPvF2BGASWQC/LBx7dzvOEV0fkju5sOhFo=;
        b=wLAKXOnAPLt3kHN0zMRY84MnonImBBDI0iRnFvfInzDkwijZ3ukYOeh3jAXfVoAVPJ
         DwHOspS3O6yPVNPLvHf1rwKousLgMnyeUtx0YncY7szrMZCQJSQSc3e/QKkaWoI9nugE
         Jtkbe1DsnibwaCkY+qBqk7hPQKPiAIqya/Fe/9dUESbF6BBDR9o9CgzhyA7URju2pQ6e
         gUfNIVVzeP1pMHfs4jlGtGD49DZzAs+Ez30K9ZJihXFqQPQ7MdW6Mt6jk14U6gbZCQts
         uHX1xY9CVldMel+fuL1mp+KsSQ2eA3zxtAhO/LuXoHBcesCWMZdnG7dy+hg/sCGK0UX8
         YF8A==
X-Gm-Message-State: AB4q+uHT68N13U9cBK680E0mz58w0BMXcQLogMrZdyOruwKc28hpN9/W
	nAnGprfFQu/mFko2PgmlYYE4DQfFwAxZVO3ifFnvu9uWolok4eXh3tHu+GiBAD5fDVw7dO+5LSf
	sleuJrFk=
X-Gm-Gg: AZFdTZdj+I1BLtOf+1FrvC2FSyBRkPSZfWH+XTfZepq+0rhAuyi3WTSz9KzKkssaqK9
	BNtQuyxN6v1biX8MR/Rv8TkF0gLOI8zIoA2aJ3SmIBnSx/W5dtY5dwk++QmfqsmGzNYeuU2/+0J
	f7gnZ/acF+eJoCuonJJoSe5MjtVbbgLFeIPkUBA1hKMxa04n4tmeA5ZKegseUjeMwW8CY3WRTHX
	MTEKCRk03SkXXn3YzEBK6SUT9bE3C3z9varG5dvLObIsTyIRMqhwBsbru7ksFzsdVxpy/c93Kbu
	qq3pKdZQ+3IoGP1QcMncjK3Nl6P/Q6VxMnLtcpPqNuzlI5xd5+yxqJZMQEYI2Sx/hOY0JW5mHKm
	HIN5e5+N/o7/dtxbHTVLnq6qS3L7uuKz8YykQ/GKSLDoem1eNaOiQoh5zQkhOoLJuoew/xqu4Y+
	4ONigMOdAbD+kmQHapZiiIKfu7XaY7ePXnZ38fUtvYf6Wqv8WaFxBowG/CISxLwg+LGQIzmIiO8
	sGiMhebVUF2rStzifQUw26c/H8qRkGcWGtd5DYL8VQTbRsWNQVmE1f8Uf9zpiKqyDQVms3v32tz
	kQVxgsPEYmtAEQ9OZDDXul6WMqnsgyC3jz5EGFG02DIZLNRAEJ/cdt6HJUh1fQCVq85jzICdmhj
	9445Q0oxyrgkpSzGOZaAGMLdQua+GuyOXq0IYnWhDH7k7qD7QxBHwp+khUQ==
X-Received: by 2002:a05:6820:200a:b0:738:8679:446e with SMTP id 006d021491bc7-73abcd6301dmr24335610eaf.4.1798833831217;
        Fri, 01 Jan 2027 12:03:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 04/13] io_uring/msg_ring: reject CQE32 flag pass-through to normal rings
Date: Fri,  1 Jan 2027 20:03:31 +0000
Message-ID: <20270101200340.2877106-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

From: Melbin K Mathew <mlbnkm1@gmail.com>

Commit 15cd3ccf9b179f0f76948d0901be3b15028bc768 upstream.

IORING_OP_MSG_RING with IORING_MSG_RING_FLAGS_PASS allows a sender to
pass completion flags through sqe->file_index. If the sender sets
IORING_CQE_F_32 in file_index, the target-side completion path treats it
as a 32b CQE and writes big_cqe[0] and big_cqe[1] into the CQ ring
regardless of whether the target ring was created with
IORING_SETUP_CQE32 or IORING_SETUP_CQE_MIXED.

On a normal 16b CQE ring, this writes 16 extra bytes (two u64 big_cqe
fields) into the next CQE slot in the ring buffer. As the receiving ring
doesn't understand 32b CQEs, this is incorrect and they should be
rejected.

Fixes: cbeb47a7b5f0 ("io_uring/msg_ring: Pass custom flags to the cqe")
Signed-off-by: Melbin K Mathew <mlbnkm1@gmail.com>
Link: https://patch.msgid.link/20260701081145.196730-1-mlbnkm1@gmail.com
[axboe: edit commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 does not have commit bcd4c95737d1, io_msg_remote_post()
still returns an error there, keep passing that on]
---
 io_uring/msg_ring.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/io_uring/msg_ring.c b/io_uring/msg_ring.c
index 87b4d306cf1b..fc75acadbf20 100644
--- a/io_uring/msg_ring.c
+++ b/io_uring/msg_ring.c
@@ -98,19 +98,38 @@ static int io_msg_remote_post(struct io_ring_ctx *ctx, struct io_kiocb *req,
 	return 0;
 }
 
+static int io_msg_ring_cqe_flags(struct io_ring_ctx *target_ctx,
+				 const struct io_msg *msg, u32 *flags)
+{
+	*flags = 0;
+
+	if (!(msg->flags & IORING_MSG_RING_FLAGS_PASS))
+		return 0;
+
+	*flags = msg->cqe_flags;
+	if ((*flags & IORING_CQE_F_32) &&
+	    !(target_ctx->flags & (IORING_SETUP_CQE32 |
+				   IORING_SETUP_CQE_MIXED)))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int io_msg_data_remote(struct io_ring_ctx *target_ctx,
 			      struct io_msg *msg)
 {
 	struct io_kiocb *target;
-	u32 flags = 0;
+	u32 flags;
+	int ret;
 
-	target = kmem_cache_alloc(req_cachep, GFP_KERNEL | __GFP_NOWARN | __GFP_ZERO)  ;
+	ret = io_msg_ring_cqe_flags(target_ctx, msg, &flags);
+	if (ret)
+		return ret;
+
+	target = kmem_cache_alloc(req_cachep, GFP_KERNEL | __GFP_NOWARN | __GFP_ZERO);
 	if (unlikely(!target))
 		return -ENOMEM;
 
-	if (msg->flags & IORING_MSG_RING_FLAGS_PASS)
-		flags = msg->cqe_flags;
-
 	return io_msg_remote_post(target_ctx, target, msg->len, flags,
 					msg->user_data);
 }
@@ -135,8 +154,9 @@ static int __io_msg_ring_data(struct io_ring_ctx *target_ctx,
 	if (io_msg_need_remote(target_ctx))
 		return io_msg_data_remote(target_ctx, msg);
 
-	if (msg->flags & IORING_MSG_RING_FLAGS_PASS)
-		flags = msg->cqe_flags;
+	ret = io_msg_ring_cqe_flags(target_ctx, msg, &flags);
+	if (ret)
+		return ret;
 
 	ret = -EOVERFLOW;
 	if (target_ctx->flags & IORING_SETUP_IOPOLL) {
-- 
2.55.0

