Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833871;
	b=U6VI67Qgam1y938wWR7y+DWHh7BCw8cgde/osVaCOTQhoTmT8XJjgSfxXOwmpJrWj3rI
	 Inf8WPmqc6g/++C72KbAxHaQrH+1JgVnTA6ZnBr7qf5ELfevQX+BTJYewYQYWmM0BC7FJ
	 z3W94srMrQ56xD2ezWaHvtL8/rW8Se/zm0Ee1/mtNzGYByJ6+H9wQqkVioYYmHfirEiK2
	 97ZshxDktu6UwC0oOKHoWQdty5x1oBZscpv1Mt/VNQI2Lr3HGKKPT/1TWszk7e6Wg3Ths
	 ghxZrPGu7gq6R86EHbdvIyu/pNT/WWwxeIX/olX777qxYsn74VJpM6pgIZnPQ+WrTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lcngGmIvRIH2pvmfJbNAdXutxDa5Igr1pA4ntGSJkCg=;
	b=HmAGwuj7Hq7T8zN0YBk9e6SqpYv0vEcGT4Gyf01w92OSebfDTvkG6uepo57rchlJn4Fi
	 LjoV8nsjfAzFIDo1hsRyB12wRa+RxMMc3Y9fPG3UJ9J4XsTouiI7FYs2vwm2wCFpfQEKE
	 ha/p+Uo0aDndQWXCcP2zWtWJyAX4zTPyGssXdBXMRaTtB02wFMC+D5txNfVVVDcUCM4nS
	 tGiqx2O8JPvVt5RDqg3vdHFmmEHdcNjuStNnpQBDzg8xWZZAc/2rg/IZ5VyfADjibRSwr
	 oCJtahQpe39RS3NA002nWLKIWLf6f2v9fpQlh/hrWFZCVDbdqXk6+GGO5Rc+S3R5bIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=h462Gi9o;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF73606A68B
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF73606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=h462Gi9o
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8665653f0b6so6401797a34.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833870; x=1799438670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcngGmIvRIH2pvmfJbNAdXutxDa5Igr1pA4ntGSJkCg=;
        b=h462Gi9ofvyuZj662TWxhHd16gv9vG8ngo3K0mH+NQ9/OF2cfwy0QGXLbICX3kqTxP
         5rXQ7+0XOM2UfhGIAiNbtshocO/mJiI0h+1pd8LGcjcWZ2cbUop4fifOcKaS6B5hBUc4
         Nxqx5LJnXUZruw7NIOIZmlEWzmML4JXmlDxNj+TjSvX9zsU5jdbfHJ7gNGCGESMBsjFk
         EIgUSStAP8ywwtVtkF1NGG2yi5DL+27Q0JiqeqeGuj9eOKe/TyEGgqIxsBR+fDy76H9K
         faVMswEt+SuuZHlu+tqOsRnkasPmARq1fcHQ5kGKpoOZUqmeLTMGvu9Rbz9eR0GfACsz
         85cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833870; x=1799438670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lcngGmIvRIH2pvmfJbNAdXutxDa5Igr1pA4ntGSJkCg=;
        b=S81XWulPvWrZrp+H+IKW5O/K81SHnF6H/IJ/SqgqIBfetM4yenRRojd60xUtuLpIXE
         Rg1+0rAVhQdroEfNXX2SSd7K+uo8nSTXhk6Mk18OMS0WKsPtwETcgp4VDBixHzX8hPT8
         pI3i18HFw4UkJ+Fvv/vx9nIyg9Br7tOncPnWj9CLPfgvYIRe9lPpSFR9dRzMn7Q4Zgrz
         EflleyfB8JXpqATGR0GeNPOeN35mPYOSBJePA673ZE1cgbjHL/IgNdinVCrAYXYWNOKc
         w8PezG/WUZencD6ZEy1PknlEsoFdnaqOxvIcFmTFDLAmWYSnLeGid5zyW/ogkfbPzZmD
         CXhQ==
X-Gm-Message-State: AB4q+uFU/bSkTALuMNfwob3cMvIWh699d4c2aDIZqq2Ws9Za4C590M8V
	Vkjc/e6qtyHYtUDnTgHe7D66MGqReB6FHv5a52LHQHFPXpUES2VVbrCh27KpvWGMJ8Gxg4ipG5R
	4fR38XcE=
X-Gm-Gg: AZFdTZecyKMk+yysUCmyKVmqOvNCTVgqX7RKCryE1ST/JRUH4L9pxhz5KRqyTDFcBfv
	Rgfafvj8GrjevJDrwqZ1FP9dsNYUXuENP31syF/IicfbIJ7EoD2Z4GJvAqTfSiewcchXDkca0WX
	WN6CNxgC2C5CLq84ZqPjxOjsL0BM7oGhhH96ewWH9+zLOao18bABgrLuKm+HE7NGU9p3cH6zYmr
	EAGiYVLRVKf7gPWtL6JZqBq7TBOpjGLSYKN2m0tGXp/TFypAH4Kiai3gA0eSS2FSj1iXIxjC4Z9
	YRcL9RjOxguJ8AMpSfWJtq3Hntave2NMpxxnjcrz62NcSs8Rj6EZjSq2n5BrF9KVf4svdW+ob6N
	w62dgy2pOxePOwUtz4260ZGPYvAhm6M4719SBA+gX6DylCDBtQtux9TUWcgNcrEgatK5LGRJfYI
	gc+14mX4qqOrXnBu9wgSaw8pjp5313cZMnZE/3iiZqagb+U3KqMamZ43oAdqoPNkMTVn6tra4Db
	E2YxYwOfR2xnoKTBQfdZYCsRMcbrfdSVTvx0FURHCK6mSpS1kyfCLh5pwgybQ6zTo44LN+UQQZs
	3whjVk8q8p/Ah5ovKBvO8ZXhR5HbkEgY4AEzFPCD6SwC2aE2H4O73dwBgikNhdVZkDWm4HFAT5m
	z50/jrYq6wb2v/REtxs5ih9qMFeRVXgSvoUt8MYqMe5gCrOjJKKYNWbOwhA==
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id 46e09a7af769-86683fee3f5mr28136209a34.8.1798833869996;
        Fri, 01 Jan 2027 12:04:29 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 10/18] io_uring/timeout: avoid double list scan in io_timeout_update()
Date: Fri,  1 Jan 2027 20:04:02 +0000
Message-ID: <20270101200410.2880912-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Cao Kai <ck@hitmux.com>

Commit f9572951d50937b191e9652a0dc603f8bcb47212 upstream.

io_timeout_update() first locates the target request via
io_timeout_find(), validates the update flags, and then calls
io_timeout_extract() while still holding ctx->timeout_lock. Since
io_timeout_extract() invokes io_timeout_find() a second time before
cancelling the hrtimer and unlinking the entry, every timeout update
performs two O(N) traversals of the timeout list under the
IRQ-disabled raw spinlock.

Because ctx->timeout_lock is held continuously, cancel the hrtimer
directly on the already located request and move it to the tail with
list_move_tail(). Also defer computing io_kiocb_to_cmd(req, ...) until
after req has been checked for NULL and timer cancellation succeeds.

Verified with custom timeout/update functional tests, a cross-CPU
update/cancel race test exercising -EALREADY, and liburing timeout
regression tests (8/8 passing). In a 4-vCPU KVM VM pinned to CPU 0
(warmup + 11 runs, updating the tail entry among N armed timeouts):

  batch=1:   N=256:   4.64 us ->  2.38 us (-48.6%)
             N=4096: 155.0 us -> 77.3 us  (-50.1%)
  batch=16:  N=256:   3.96 us ->  2.22 us (-43.9%)
             N=1024: 23.3 us  -> 12.0 us  (-48.3%)
             N=4096: 120.2 us -> 67.6 us  (-43.8%)

Signed-off-by: Cao Kai <ck@hitmux.com>
Link: https://patch.msgid.link/20261226130103.486775-2-ck@hitmux.com
Fixes: b088ae34d4da ("io_uring/timeout: no ABS update of multishot timeouts")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/timeout.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index cdc41634c324..9bf1d0af23a4 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -496,7 +496,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 {
 	struct io_cancel_data cd = { .ctx = ctx, .data = user_data, };
 	struct io_kiocb *req = io_timeout_find(ctx, &cd);
-	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
+	struct io_timeout *timeout;
 	struct io_timeout_data *data;
 
 	if (!req)
@@ -507,9 +507,10 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 	if ((data->flags & IORING_TIMEOUT_MULTISHOT) && mode == HRTIMER_MODE_ABS)
 		return -EINVAL;
 
-	req = io_timeout_extract(ctx, &cd);
-	if (IS_ERR(req))
-		return PTR_ERR(req);
+	if (hrtimer_try_to_cancel(&data->timer) == -1)
+		return -EALREADY;
+
+	timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	/* for a multishot request this isn't a sequence, keep the repeats */
 	if (!(data->flags & IORING_TIMEOUT_MULTISHOT))
 		timeout->off = 0; /* noseq */
@@ -517,7 +518,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_add_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
-- 
2.55.0

