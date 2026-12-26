Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254910;
	b=GbcugqD5p/NE8RgU2jitRRMT9Ygvu6J1Rs3+7fLGIybVi32ecwbxOWHYC1/jxw7YN4uN
	 KtLI9Yrz8oGywoCoY74tFW7zLoD8d49rrnCHSOJTuCfPde1LBL9dwLIkR1SDGIUSaUnGg
	 mFwWCOPdV24YXxCCgYqtdHkWc/5csCnuk2MMI/RUZJUQavBNKJn3M3QXyCreu5d4LZeJV
	 rJu6YqKOfbvBi6Hly7zCRB+Icoheds8zt1oQzUpFYWYsDkZdHU66M8CiNVbOXS9WH/vM+
	 MiiSBQjuK/yUKcYFx0AwxqF4wmqlT/kROgRQ9bHt93EbBaail2ngcKcZQ6N4gX2FTyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+24nFVSm6PQso0s6G8lJVFkK+UTFO8MvzB5Em96Wxw=;
	b=k97uyLpr9OyNBf2Pb7w73YZEwFV12qmJyWcuHYMaPnaGAbyUt4ec+VpG+QB+hqniEazJ
	 QAHbEYGga1N48/u4XpIE5dEgGj5dBJttNkr3u8Y+3fnKehkQP9cMEYFwc1E8HZylotyY6
	 +kumDwnCNuOqOqZ7fEkB/gQ6Zplvh3lu/IUv2zGo9DLzP8uFhUJz5hzhmQ6ash3y//Ryp
	 tNpASQZO1SIc+xZik8dV1g1v5waW3/oXViunYb/VS9MkQBR3KNGEsCHzfSezi8K52v2Ha
	 eLJx+n6a7astj3C5n7NYNvbJQFk1T4qKqpQb4lnySDAm+Q27Q5OHRf9bF1hyj7z6GBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FKsBtgeH;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C223D606A324
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C223D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FKsBtgeH
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8661bde0190so2687505a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254909; x=1798859709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+24nFVSm6PQso0s6G8lJVFkK+UTFO8MvzB5Em96Wxw=;
        b=FKsBtgeH+0JfkVrWomWCoUNFcpajyi1W4/HXqccY352wBospzfC73zRRiGVgG0gZms
         C2XN/JFwrYv6J3v3rMXl4eVP8VLzY6cH31WdtJ5uVyyXznQNyU3DrXnPue1WlYgxAowf
         arryt7sRn+s5siFnTG25kj+6MbpEiQmERWP+drkk15t4IXmVTWiIkvbhXlelzCBEeEJQ
         85AdPiXz5PKMQoNCAx1ifvguVgTtOTFLs8OPb/bmHUYlJcQGdzSFJ1GKKUqYGdTzs/PI
         0qiy87HOZPNIJl83Wsl4cyc9rrjtcRWK7ZszL3qcOaTA5ezPZUMIWhK1Qr+BGAo7C6ya
         eU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254909; x=1798859709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+24nFVSm6PQso0s6G8lJVFkK+UTFO8MvzB5Em96Wxw=;
        b=qHzpwaxhNqOuIiBqw1uVKYERNDeZ9z/b/k+rMRvpsV9a0m2pu/qT+rApJAkzxsId0+
         xUnQEd/Akxn9B+ffa1AKZ/y/KQWVzBXoJoTI+raP8aLhWDXISzNgsC9zcPFB87rdzrNT
         QAC0kuUJvKjJFsOvEuobPqW/LqzYlXQ+qYFVJVC93+KXgL9o+a4BiwQTKKhUTQBLpCJz
         hk3omUhQVJ/r15syFNI0ynTYEgDqDZvSl0v/psXRu1z8xj8QZUp3eznLhCq8bw++VPqh
         aQo2kKnxXSzgOkBvvjwe8YxpUI4w5lux5b9Ox0bpje8RYnCfy1Gn6WoIfQGzri76UtLf
         gAJA==
X-Gm-Message-State: AB4q+uFf57pV9IY34U1GAuwX2Uto4rFedWq00Oh7IPR2PPLRWMqUS1XY
	es9/nrBvCioCF8s/0CoEe5ux+unm4TqodGZekqSx1K2lY5sEAQ8c8Cs65lmdOAdJFx+b8Tj6pQk
	ced9AKM4=
X-Gm-Gg: AZFdTZf2waiEFmdJYPf39gHWvyskRf6c8gSF3z/oROHTEpvtv/ODDgQIKbapUl1gEku
	epSLcpy1s8x/2/LR3TP9CjGSalxW8IadA6hC7qs+0Qmj28ap4hXreJmbzYofevkEeuVnSjUYxoW
	GbBygsaEZgWoNbW916rayTf4PsSvKCNrGJr1i3Jlz3FZ5srBljIL1mA+gZ3U5AzZV7AEKH7cnTf
	gMhyMZ3eBLuHYWAZmvDvD5bYhnEJlib1SMD+bai+CJ1g1BtnaWvZpVjBemDuky/jbXCEATVdE1n
	dEtX2qqV/jGwKERfjzpAvKb5l4LW4esL3dIsvyWhHuQYVj960Zb/WVEYxvL6Nu83t0wXgwABB4Q
	4oLLWISoL5UwUOUMFpn31CccfT3tx14sKsPSfL8C6NBodUI5blnCN9TE1Qy4NYUUaOaXTO8GgRs
	c1ztA9XULq4lmD59DlfYy0y/I86KXeTDt2MfntlbR1LdcTQzgwD/vSGrs6gc90REQU8F/704BqE
	0yCdeI509Gt0x67grVS9DnNA2pQ5PndlUN25hoo68xASdPJUsx+CuViS37A4WPThSPdEpUeKKUi
	VrpJCrj3vK4bFfMdC/pNvn0OWrGRalkXDWIVacdiIYVPEu+XpBSQEIQ+ciWqI1/6wDiLBT+nbhk
	nNg4p5ajZa14iR6u80iOgqoy0+vqFsUVlq28wok+yvhmnQcT2DH8tj8cnsQ==
X-Received: by 2002:a05:6830:4407:b0:865:c65:42b5 with SMTP id 46e09a7af769-8668404a145mr11401137a34.27.1798254908790;
        Fri, 25 Dec 2026 19:15:08 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 17/21] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Date: Sat, 26 Dec 2026 03:14:29 +0000
Message-ID: <20261226031434.3144574-18-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Yun Wang <arsenova@a7snv.com>

Commit ebb178754d2d0c7dedf06571fd9c1d54f7b43c4d upstream.

When a read or write is reissued, io_free_batch_req() clears
REQ_F_REISSUE and queues the request to io-wq, but leaves
REQ_F_FORCE_ASYNC set. For a request submitted with IOSQE_ASYNC on a
file that implements ->poll(), io_wq_submit_work() then issues it with
IO_URING_F_NONBLOCK again, so the retry that should be blocking is
another nonblocking attempt with IOCB_NOWAIT set. io_rw_should_reissue()
allows a reissue after a nonblocking attempt, so such a request is
still reissued forever when its completion keeps returning -EAGAIN or
-EOPNOTSUPP.

REQ_F_REISSUE means the nonblocking attempt has been made and the
request should now be issued from blocking context. Clear
REQ_F_FORCE_ASYNC together with it, so that io-wq issues the retry
blocking. The request is already being queued to io-wq at this point;
the only other effect is that the retry no longer sets
IO_WQ_WORK_CONCURRENT.

FUSE regular files implement ->poll(). With a FUSE server that has
FUSE_ASYNC_DIO and FOPEN_DIRECT_IO and answers every READ with
-EOPNOTSUPP or -EAGAIN, an IORING_OP_READ with IOSQE_ASYNC is still
reissued until the server stops failing with the previous patch alone.
With both patches it fails after two attempts.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-3-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 7.3 has no io_free_batch_req() or io_req_clear_flags(), clear
the flag in io_free_batch_list() with a plain mask instead]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 180f61938769..3cde25ac500c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1173,7 +1173,7 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
 		if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 			if (req->flags & REQ_F_REISSUE) {
 				node = req->comp_list.next;
-				req->flags &= ~REQ_F_REISSUE;
+				req->flags &= ~(REQ_F_REISSUE | REQ_F_FORCE_ASYNC);
 				io_queue_iowq(req);
 				continue;
 			}
-- 
2.55.0

