Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833904;
	b=DxN+LNPvBugNrGnBR3eHEBQ4/g90ozdFywkibNXloIpXXY5HWbwSbAYE79CrCpGlNoRr
	 kZPcDjMr6fES9yQhoDwWcttl5ORkijcEJcXMLZk/i7wXnkhcpCPL/1cNOqObRbSKZSb2C
	 7hTRjSxWZdlXm4HLzwQcR93lN0G0ZTVy0JhqZghSv/sGXvUYLA7x35B1+goqDDubt9K15
	 PeF4iWQve0sQt6Q0Jo9FR1mlTj6l1UOMIK8LfRK/oWet6TTLpTqO2XGL+4NMd8qbYy4yQ
	 QKJpPI8Xvryh3FswZWquQ1UpAsi20LXnOyAYtVVKEgpSK6ruhOGUn8dH7F003G4Xqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZPegQ5qgQer2p5su9CIc8baLtIIB5AptOSJynbdGuOI=;
	b=ScfnpMEDq3ySDWj8qrQeF7OChCM1Cq1PwuhQwQBXYHc+UVxjGaiEOCXLT5LdQUVg9O9R
	 4HlvzZGl6QtZMEIJ1RIWqS+xrNAyLNe4iUyRdQ2T0bVh8Pb7TWGqqXA3WYneh+Ar/XqyG
	 lM1aA+kcroW2U5nSBXP98J2LAX1LutiDFrVN72BS9nDjInwmGYtmMdX3tMWghxahss8KV
	 itQ5gtx1r8X/PNFA1VUTG/QO6JTrNge6p0iu+EfR/sY6wx/FiR3ytCCucxewU8R6Qs8Ki
	 /fbSaeD80OkhaQeMS0DylEkNYkN5H9AMsOouz2M1+StVqRGp6KHRYa6L40KHxYIV3ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LWkmOnzN;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46898606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46898606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LWkmOnzN
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86672d0af34so3734419a34.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833903; x=1799438703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZPegQ5qgQer2p5su9CIc8baLtIIB5AptOSJynbdGuOI=;
        b=LWkmOnzNgAFLPqn8NNN5RfumvPnGm1yYffgxAZUoiOxaGGmaO/wZkyW+j0eY7L8gBl
         CVhv2fHitdYCpwULP5AQb3cnY/GspR2aCUlhxefaOQpsSmhGV1YxM3sNa47SXirhGf8x
         80uzgR+g3XrfMrqcPDaSRM7GmmLv+WTZ5s72FNCzxv1iwy9KesaaNJEGXN7JZXAN7eqa
         bm4w6y+bEKzSGjyygPMdPoMpZPOGnqB4QjMVl6rIt7FDxIeZKfrpZ3Bqw56VfltCYaHc
         C4MNqhs2J5NFctf7IKIseMvXvaJHnATb1nq08NS4KWmgaraGPr8U/Zof/x8XQwDB0vCJ
         +KFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833903; x=1799438703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZPegQ5qgQer2p5su9CIc8baLtIIB5AptOSJynbdGuOI=;
        b=Maj9BY/QovpvmlCw557jYh6mIylJt8Loc17DADKZ6AQOiGEEEiyFnbOevERjKx+a0E
         /+mxQE3Ty0LnseJjdUPb8YuWBjMiU2cQB0Z5LPOJBtOkkpuQzvK2OEQuYwF+KxHeXWQ/
         /enhweYo20akN9gdqLLhmkeFMzvay/OkkZYXdkVdRRyO3Jh2tjuOtoYPPhDpx9dPqQpw
         FEEoG9i6/WHRjCV6h/oR1vb3UVBALolR4qq+NPmXpDd4ILvP/gCtOnsN+bk3d7QdsfLr
         f2J23HeoNdnudGV/Vu90Ka1rTJYj21uQ9oUg2HGvT/YBhgu+baBnwj73Syo/5tYHv8ir
         52pg==
X-Gm-Message-State: AB4q+uEtaS5IPk72Ff3l09ZuEff20LvQBVAs7xm/7EFrZEmATTPlLRNb
	GcO2LTrR9XV1WTTbA7iE1EQMh5TtazTeLg3J2TEpOFza0wVeIHtDKHNsYA5dm3jgTx+1DGEQZBs
	R1GMi5Ic=
X-Gm-Gg: AZFdTZcejUghmy64T3CcLNeoqNcK+Ul4nigD4WIRIFYvacIZ89ll+xVuwKXVDmOci/X
	eIreGIpas15wos0NFTt5bIUx3ORWgSqwKjPpfN+B8Vz6cNlhuJM0XybS0Nyxaxo5soTELlvaWFB
	bljgJ4yVLeew884fFaMHK9U2Hwzt+z9ESRn5WgImdXPexcJ33dc0o8OraMN66BiQL2urJ5sPQwb
	it2WEPrsmlJM2JMpIP974LOdgRD8dLxxFv/XDnR9m0wcvkVwAyzaBr9VB45jIThwFRxajCF7JKa
	mtaTUtNNH4f+yV54R1gOX426X68Sm324C5xirf0Vomfimcq4+wdQ0ASWVmKtpIwxc2rricFEqBg
	rN++E/c0oBLtTa0r/ZdqgbuiFEsqd2MAjA3YuoA/cE/p/OxvDhqAEkE4iYvhzf5seSnLTuzI66K
	zNTTU7iW/PFderXsRvQPT9+odavcd+3BtrMyplCPpywAGEc8jRJeCN/0S3vW/bholUGZnG4PABa
	oxWJMCJFsL+KFBrBSEGHYsckKR0401uzxjZsOfDkAac2rmFXHrEfD7rizqHTe+90ZjIlP5w3cXI
	z1cipDYoYbYJPw3zsjTOo8smAu4/lQA8XFJKeo4BeElABoVZ69duS1UZycI2HYjlA6b2fZoFB8I
	zsqvCm+FI8GiH2vtO3s8UF1jROazhgTOs2fKlH3AKenn3i/1RI8YTHjac6A==
X-Received: by 2002:a05:6808:1905:b0:4d6:90f3:74b2 with SMTP id 5614622812f47-5899e1b9d54mr24851770b6e.50.1798833903333;
        Fri, 01 Jan 2027 12:05:03 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 08/21] io_uring: defer request file release for task completions
Date: Fri,  1 Jan 2027 20:04:33 +0000
Message-ID: <20270101200446.2885154-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Commit d8d90e5c1d36b6f92921781642adf3e9986d152a upstream.

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Keep the synchronous release for SQPOLL, where deferred task work would
delay the release until after the completion is visible to userspace.
For task submitters use deferred fput in the completion flush paths so
->release runs after uring_lock is dropped.

Fixes: aa001b5a2660 ("io_uring: put request files before posting the completions")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Link: https://patch.msgid.link/179807563564.84257.4255806979003968176@mail.gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.4 doesn't have the single-pass flush for a lockless CQ, so
there's only the one put to change]
---
 io_uring/io_uring.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e14b69e09d65..9122e4d1c82d 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1251,10 +1251,13 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	struct io_submit_state *state = &ctx->submit_state;
 	struct io_wq_work_node *node;
 	bool drain_done = false;
+	bool sync_fput = !!(ctx->flags & IORING_SETUP_SQPOLL);
 
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
+	 * Drop the files before the CQEs are posted.  SQPOLL needs the
+	 * release done before the completion becomes visible, but for task
+	 * submitters defer it so a blocking ->release (e.g. FUSE writeback)
+	 * runs after uring_lock is dropped.  Not for requests that are
 	 * requeued or still referenced, those aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
@@ -1262,7 +1265,7 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 					    comp_list);
 
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, sync_fput);
 	}
 
 	__io_cq_lock(ctx);
-- 
2.55.0

