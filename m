Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254958;
	b=LhlPwnTKwiMCqJ3x/ZidU3BN+iuBUamzNrKBimk2WATZla/vVLWQupOR0EziYiZBR5bT
	 owqZdhm/XYFmlhiJLkVxtL9sEeEbvxCGvMJPwuOIRL/BbyRj6msEVDppfDjqiC8hI5j80
	 OI5oDNgKnTIUIRw74bVAnX0Kan4ByXFiPpiBZyxcl2sIZSxWgnHUc1SbIH6ydkdMUjm3S
	 Cy6RBrXe10tEZDU1xlWIQp6Xar1SYJDzXuQY1Tvu/Hep0Rbeh034yiKNS2GFdcvr+nfw/
	 2wvvtfLvwWq8hyI+tki/fPCTlPdoJdsfpZO40kySB8XK8tLaaDsFCidjcMOOPbsiBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eHlpC5vxx9W66EajHShM3WHWLEeyIxqHul+ZIjGYq+M=;
	b=CwxyqlKCclLXr8Iu3CGCwbaMYNDwkWV4JnCLQkjpOum7air0NbQcF2R7/0NRqeC1Z9I7
	 KRgRsu1bJ9QNvMfs5LqLQWPKAPDNClAEsS8+SrcBJRmIHpCfI1kHdHfDX2+LtygFMep1D
	 Qeuyztm8ubV2LrTYp9TPQKittUTNUOrWqwSwT4NVZpe6baFIYtjOwsNR9DiidSwmyz7gj
	 sE0XJ5DJDZ0OuqRvHdALJ71F8wyOizG3Bmnr/LNMutpHNbSbl3DaAMTS9qLsODnqxdRHu
	 gI4SMbAOwh4T6+7+Cy34EREHFE6cxBV1K25bJKTbd8E9/z0ywkby/csswpGUfCbsKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lF3XLz6+;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BB2606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lF3XLz6+
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-515a87ee2c8so2515684fac.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254957; x=1798859757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHlpC5vxx9W66EajHShM3WHWLEeyIxqHul+ZIjGYq+M=;
        b=lF3XLz6+3koH3Widwu7i4XMRucxJ9MGpWQ4oexaCGp0BJrgd2TwpkC1WxmgnSmAjSa
         L/q3T67OBGW4L1FC47Jz0VNgYIDfTb2x4p+E7cU4Uv5s+pCKwujk72Th/mdE1zWshJfa
         SFlzcMVGEI1Iwf63RYdqlwc6u0J5tWkO6xajZPMDcsWgQhGoWgPCqEohR8ccsQ66Yu+D
         f74/ZUQ72q8JmrO+UZCZbyViYHDsSGDIrV57+rSytY1ohp2PLDi/KNbxiPPamIXtScg0
         CSVJOhlhhGGps/6kTo5M044OJKdO1Uc8atcj5m+jWCxKUeLpTCiy7TVG7JvfOFM0tFvp
         XY7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254957; x=1798859757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHlpC5vxx9W66EajHShM3WHWLEeyIxqHul+ZIjGYq+M=;
        b=D9ADrJQRkX5mi1pB9iBzoA7nBg230rQ7KdGKdMq3hN2eo5KMVj6F4iklk3i6CyxWqU
         V2QDj0sP2k0kSwesoRqHnsDDlnVGAxImeULebUOOhDZFZ1PO+EXiyNisE7WCAy12hNR1
         dyG/yraJ03udq/gYcUV6Uqw5CcvCCFuIY9tLh0dgv6IA9ElPaI+ZxGW5uu+T5lGuEXe1
         gFv0CuMPlZtEVeLiW71FgKmtOttATCZ2roFL86THdJTN9KAw+XcAceHSBQ4rDxJz+2Kl
         jo3v57Mr2NFfIRhDyYp9McD1PrdQdrRFxdJLX/Kc5xLiDzPUyYMQyFGzxT5sNZ4lsdFO
         3/Sg==
X-Gm-Message-State: AB4q+uH8hdGsaWFY8EfBhdZcmbDpG14yKQyKDeipnZlRowoun4EtbW57
	+cJyNn2Mnvw3sFvV4aeIVch6Q7mGUAMeeNdS27TXwOKWtP+iShXtL4gdI4M/d49pAw2ZSyIWW/m
	39Plc8QY=
X-Gm-Gg: AZFdTZe9fQrdVy5XGGAhJmgpszE8XEXmFU0GHoZ5UePTnXHZcH/lNmeQ5tba2pNo5L5
	HKk/ebvtwT5I/vjF6JZ9MVLLzBkUfjZll8ZPdGFWx4bw6XQEK0tGtf5buZDa70K17yVkxa2YFFJ
	tljPLfZ80WlL6sJTUKBPQnGDfUXUd+Otw2ZZW3h4ls6XBTC86pGDYa5NaqB21rKDpKqc2rEFbMk
	Juy27mElej0H8uh6T5CjhNng6sVRoMmwvWTloH7lmISbOFiE+lDv+dbYkPJaIhsKqzyWYGtZzcZ
	7Z1kVf34UHav9ny4H0K0FRfiljwHLWZJTynBmUDnSQHmeki1qDrC9z1hsk5op7j6B3dFjaXv9N5
	KPTE54Coq/J1faDU0R9TQSZuJpSU9BQPXZQggWcN28YPgwBabB7GoARAWlcF0jlvrRyYN/qs2gM
	3K0V3psCzPOZwY6OkS6jY5DmnwB/1FeghruR1RcfUQcoEiPf7bfFX14h9sv6erbMdPOlW8W/gWZ
	MLji2lEfOXHt4EYaFIxLS6z5WdtqD5LEHHqXQeB44aKcrUSwSr7/CJmX6EPl0fPLoWcI/L7ioer
	aan4gnycmBO3BCGDvZpd/ERz9jmHDqPia1W8Scgy0BwFMvPf6/Avlv0Axpe5fvP93L2WaRHjUFl
	dnStRDDoEizb4TKSNCHtGsQwPRNfoCRIoi8vigX4bfjD0WvaNnHGUcimH9Q==
X-Received: by 2002:a05:6871:c8c9:b0:518:6fe5:9045 with SMTP id 586e51a60fabf-51a77bfe21fmr10764392fac.29.1798254957215;
        Fri, 25 Dec 2026 19:15:57 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:56 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 14/17] io_uring/rw: don't reissue requests that were issued blocking
Date: Sat, 26 Dec 2026 03:15:16 +0000
Message-ID: <20261226031519.3145372-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

Commit ca7ab4a48cb3a1349426572659d77a74f3e35eac upstream.

io_rw_should_reissue() decides whether a read or write that completed
with -EAGAIN or -EOPNOTSUPP is retried from io-wq. It uses
io_wq_current_is_worker() to tell whether the request has already been
issued from blocking context. That only works when ->ki_complete() runs
in the io-wq worker that issued the request. When the completion runs
anywhere else, for example in the block layer completion path, in the
iomap s_dio_done_wq worker, or in a FUSE server thread answering an
async direct I/O request, the check is false and the request is
reissued even though the previous attempt was already a blocking one.
If the lower layer keeps returning the same error, the request is
reissued forever and its CQE is never posted.

Before v6.14 such completions were not reissued:
io_rw_should_reissue() returned false outside the submitting thread
group and outside task context, and a reissue flagged from an async
completion was not acted upon. The two commits in the Fixes tags made
these completions reissue from io-wq, which is what the nvme multipath
retry from a kworker needs.

The kiocb already records how the request was issued: __io_read() and
io_write() set IOCB_NOWAIT for a nonblocking attempt and clear it for a
blocking one. Use that instead of io_wq_current_is_worker(). A request
that was issued nonblocking can still be reissued once from io-wq, so
the nvme multipath case keeps working, and so does the LVM snapshot
case, where REQ_NOWAIT bios fail with -EOPNOTSUPP while the snapshot is
being created. That retry was restored by
commit 927069c4ac2c ("Revert "io_uring/rw: drop -EOPNOTSUPP check in __io_complete_rw_common()"").
IOPOLL requests keep their current behaviour.

This can be reproduced with NVMe fault injection. NVME_SC_INVALID_OPCODE
with DNR set is mapped to BLK_STS_NOTSUPP:

  cd /sys/kernel/debug/nvme0n1/fault_inject
  echo 0x02 > opcode; echo 0x01 > status; echo 1 > dont_retry
  echo 20 > times; echo 100 > probability
  fio --name=r --ioengine=io_uring --direct=1 --rw=read --bs=4k \
      --size=4k --filename=/dev/nvme0n1

Without this patch the single 4 KiB read uses up all 20 injected
failures, then completes successfully, and fio reports no error; the
loop is only bounded by the injection count. With this patch the read
fails with -EOPNOTSUPP after two attempts, one nonblocking and one
blocking. The same holds for an ext4 file on that device. A FUSE server
with FUSE_ASYNC_DIO and FOPEN_DIRECT_IO that answers READ with -EAGAIN
or -EOPNOTSUPP shows the same loop for IORING_OP_READ.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion time")
Fixes: b08e02045002 ("io_uring/rw: don't gate retry on completion context")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261215180229.100214-2-arsenova@a7snv.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no REQ_F_IOPOLL, keep the IORING_SETUP_IOPOLL check]
---
 io_uring/rw.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index 48ef87b4697b..660638ebe5dc 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -504,8 +504,9 @@ static bool io_rw_should_reissue(struct io_kiocb *req)
 
 	if (!S_ISBLK(mode) && !S_ISREG(mode))
 		return false;
-	if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &&
-	    !(ctx->flags & IORING_SETUP_IOPOLL)))
+	if ((req->flags & REQ_F_NOWAIT) ||
+	    (!(ctx->flags & IORING_SETUP_IOPOLL) &&
+	     !(rw->kiocb.ki_flags & IOCB_NOWAIT)))
 		return false;
 	/*
 	 * If ref is dying, we might be running poll reap from the exit work.
-- 
2.55.0

