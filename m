Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254886;
	b=w2AGrD4/LJGt8fCMrGQ8usQq+PSMFyDi9G50IGv8Ed3vu6oBwcSlzZxCYeXlgk32hhVP
	 a7yw/OQc7zGqRwDV7w7ULBFpT0VNdszUwtLWXuUH3bTnFRZRwUHobzlJ/gkGj7mSo9Izr
	 6At8KEMqkzqemVxn/EDsxCX+lz0KKozotJRAFzGtpKI/56XGvBGwgL99aXauRxhk+7zU3
	 Zf61lH1dob54EZo3+gTjkGi5XGmiXEMs1dMmPq67TSufAVrP12twQjQzf6VGi2/I+0s4W
	 y918JFTo0t4VdoFek7A5KCOMRDH7Kf3CSBB8CxXj4ODPkVgmcINrgpVYAAfb4X44mzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
	b=Oxl4k0mqDYaH4ub6Gr1qnFh1CKIeHXMZRT6269fWUfieWq5apALolOBvpftwMJsaqU1F
	 sZNSa6JliEGilDjpbpzJZPv8UawN0SgvJ5OAd6ZAmAmY6VPOzbJMBcZEJiy9Kxb2jq58q
	 wbTvgtFzJmJ4qUWR007pzVYJTEbvSvMWtRMIKzJ+/ob6UUqSWZwpFAsTCm0Xoipm6m/k1
	 v8uA5O1tBtabX1bXU5fGZ3YgMpPDET4ifrXZmupGV3Ni0e77delwbTJrTTUOqzuTDguzr
	 jgj1+HrrDmf0oNUnTdq5FWMkVA4DCk1FYdXkzDqnylc7rg5k6Iezldo1HKdJxtXzDYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dMV8jlaX;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADD0606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADD0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dMV8jlaX
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-721201be263so1775777eaf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254885; x=1798859685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=dMV8jlaX5oO4xmc5YX4GtuT21ObmrDSLpHAYJ+z1QymAbMMFVlZaEyO14sTfUCKbOm
         AhBCCGOqEvSspcetJcjcolpx/N7f32RxMFrLyAKGtGeHeEk88SxOfSlwSAqtr9P+Sp68
         BFurXGMtYdeJoxL0Xp/Y4Su8QIPMBq+GgjqzWetQg/oW4FCP/2+Yi4A9/KVGKQWDaDMs
         qXgeVUBkSDVOh/mA4SYRpdN9LBAff6LtrxUEbjUgzg0zJpebES14+ZCwzX3fjg6aQSIO
         P4+NE7FPfA7d+8WjK6GaPMEUtuCTGxie+WyzGAiQ1EYIY9f+bwVUEMhpoueAiyT6TjlA
         53Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254885; x=1798859685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpUFZpn9tzO1MXF89tGGE6/EIrIQ0M4xYcC6kXklZCU=;
        b=dsrwMDzNH8Nra9xFZFDONpPrmZfsOE2PDCnPizC/LLD1DSOF0pI/9Gb63sJGmz35hs
         nffuLx4cLn6QQEC5umPlQYOvrfzHdoiCIyEFG8EakMS09VniL7bFyj7HJzNY7kSEFRlg
         AMH4yMOPAPRONCz7TOdNwh9TPUWxWvm8+4Ap5+11ZVJmaR89MiMyDwcai0Io/I8+Am8P
         iKVlQtEt0J+kEBDZztq9h55WWIc+E6xX+2BNsL7B9DUdZsq344zG9XNpEpIso9k1nTmJ
         8JbWrfffjJgdeNZmcD2LeFHLZlLNFTCJutAHSj5y2U3bqxpSA5q4Op555xKZCvtPcLwl
         co9A==
X-Gm-Message-State: AB4q+uE/E1wLvDmRCyTZNxBaueCwnobxMns7i/Wah0BYhPS86ROxmeRm
	/7cAs+UU9ELM7B8aWnfHYLAH8Ny8Lm7dUZdqG1fbbj0pS0JZu9Vpn8ztOPbRy6+JfPAAx36utO7
	u1gjlYz0=
X-Gm-Gg: AZFdTZcWph2FOe5zuiCSvsSuY5ZFQuOwQ0yYbaJHnSwy5a64kaO/6kEHWBrxGm8ny4s
	LTkYIcRpIxZ1U2bbdzxuws/8wzYauTcgl0Tf+wDJn/kTYQQufiueRL+geZp3hs9IQRjWkMnxgHL
	Lmz0H4TtWo8iAygardU2NAU498RlcnCBJuOHHjbZ1ZFeyt8b3rESrQQsPI39l/7bwG/jZb966+z
	9s04/jAjlQdeHoyMV1B6KOag+9RHxpWGogScGgNZN974jMtobJOShb8ATvEs7JThORdMmZp11uv
	KOcrUiHYDid0YFW7jq3sJPZfD44ukuHsgouG2FGxAkIShDAd9JnT5sbQ14m9HmwAr4q2Xpj0xWE
	6n9WPormSfgILsQbsfOqA774rA46634OGPy8VEar6aACkQ9fLk0FVr7prgnuTjT2tEd3wNod7Qm
	Dn3bApnPlaiEGwMSklQXARCkIkxpL0hMBHWGRs9bNHETQXAMwD+nN7fr1yz32KdJiw5T+8U9YzN
	5sLW3YNnyLNbSf6mlM5cDrc91uG2EnGhnt7rPuMrPYtqaB/DrwRnHH9cKREk6acLIVQHLWufp4P
	f0bjueu91MPMHcdRwprvQIN7u5brZQTtDBaUHrmDjdZb9DWntRnqALBGHOjSCEeFH3WoLdAYEc0
	Wp/PiVKDXHSn1Yn8GEQ8hWCWZiYv9UM5MNUKo9PXFhPPjXbre23gfh4LjBg==
X-Received: by 2002:a05:6820:83d9:10b0:71d:ff53:212 with SMTP id 006d021491bc7-73ac76d80d2mr7209062eaf.77.1798254884744;
        Fri, 25 Dec 2026 19:14:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 04/21] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sat, 26 Dec 2026 03:14:16 +0000
Message-ID: <20261226031434.3144574-5-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 0ec58253028f932b478a218298e02808f5aac8db upstream.

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Reviewed-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Link: https://patch.msgid.link/20261206042101.2023015-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 615eaa9104b1..10cd09712b5e 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -47,7 +47,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -107,7 +112,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;
-- 
2.55.0

